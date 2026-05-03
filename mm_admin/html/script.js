// DOM Elements
const $navItems = $('.nav-item');
const $pages = $('.page');
const $toggleItems = $('.toggle-item');
const $actionItems = $('.action-item');
const $playerActionsModal = $('#player-actions-modal');
const $modalCloseButtons = $('.modal-close');
const $actionTypeSelect = $('#action-type');
const $banDurationGroup = $('#ban-duration-group');
const $executeActionBtn = $('#execute-action');
const $commandTabs = $('#commands .tab');
const $sanctionTabs = $('#sanctions .tab');
const $actionTabs = $('#player-actions-modal .tab');
const $wrapper = $('.wrapper')

let adminstuff = {
    aduty: false,
    admintag: false,
    invisible: false,
    superspeed: false,
    esp: false,
    autoRadio: false,
};

window.addEventListener('message', function (event) {
    const data = event.data;

    if (data.action === 'setAdmin') {
        $('#admin-name').text(data.adminName);
        $('#group').text(data.group.charAt(0).toUpperCase() + data.group.slice(1));
    } else if (data.action === 'toggleMenu') {
        const $wrapper = $('.wrapper');
        if ($wrapper.css('display') === 'none' || !$wrapper.css('display')) {
            $wrapper.fadeIn();
            loadInitialData();
        } else {
            $wrapper.fadeOut();
        }
    } else if (data.action === 'updateUi') {
        adminstuff = data.adminStuff;

        $('.toggle-item[data-action="aduty"] input').prop('checked', adminstuff.aduty);
        $('.toggle-item[data-action="admintag"] input').prop('checked', adminstuff.admintag);
        $('.toggle-item[data-action="invisible"] input').prop('checked', adminstuff.invisible);
        $('.toggle-item[data-action="superspeed"] input').prop('checked', adminstuff.superspeed);
        $('.toggle-item[data-action="esp"] input').prop('checked', adminstuff.esp);
        $('.toggle-item[data-action="autoRadio"] input').prop('checked', adminstuff.autoRadio);

        const isAdutyOn = adminstuff.aduty;
        $('.toggle-item:not([data-action="aduty"])').each(function () {
            const $toggle = $(this).find('input');
            if (!isAdutyOn) {
                $toggle.prop('disabled', true);
                $(this).addClass('disabled-toggle');
            } else {
                $toggle.prop('disabled', false);
                $(this).removeClass('disabled-toggle');
            }
        });

        $('.action-item').each(function () {
            if (!adminstuff.aduty) {
                $(this).addClass('disabled-action');
            } else {
                $(this).removeClass('disabled-action');
            }
        });
    }
});


function initAdminMenu() {
    setupEventListeners();
}

function filterPlayers(e) {
    const searchValue = $(e.target).val().toLowerCase();
    const $players = $('#players-list tr');

    $players.each(function () {
        const $player = $(this);
        const playerName = $player.children().eq(1).text().toLowerCase();
        const playerJob = $player.children().eq(2).text().toLowerCase();
        const playerGroup = $player.children().eq(3).text().toLowerCase();

        if (playerName.indexOf(searchValue) > -1 || playerJob.indexOf(searchValue) > -1 || playerGroup.indexOf(searchValue) > -1) {
            $player.css('display', '');
        } else {
            $player.css('display', 'none');
        }
    });
}

$(window).on('keydown', (e) => {
    if (e.key === 'Escape') {
        closeAdminMenu();
    }
});

function closeAdminMenu() {
    $('.wrapper').fadeOut();
    $('#player-actions-modal').fadeOut();
    $.post('https://drp_admin/closeMenu', JSON.stringify({}))
        .fail(error => console.error('Error:', error));
}

function setupEventListeners() {
    $navItems.on('click', function () {
        $navItems.removeClass('active');
        $(this).addClass('active');
        $pages.removeClass('active');
        const pageId = $(this).data('page');
        $(`#${pageId}`).addClass('active');

        switch (pageId) {
            case 'online-admins':
                loadOnlineAdmins();
                break;
            case 'players':
                loadPlayers();
                break;
            case 'commands':
                loadCommands('all');
                break;
            case 'factions':
                loadFactions();
                break;
        }
    });

    $commandTabs.on('click', function () {
        $commandTabs.removeClass('active');
        $(this).addClass('active');
        const category = $(this).data('category');
        loadCommands(category);
    });

    $toggleItems.each(function () {
        const $switchInput = $(this).find('input[type="checkbox"]');

        $switchInput.on('change', function (e) {
            const action = $(this).closest('.toggle-item').data('action');
            const state = $(this).is(':checked');

            if (!adminstuff.aduty && action !== 'aduty') {
                return;
            }

            $.post('https://drp_admin/executeSelfAction', JSON.stringify({
                action: action,
                state: state
            })).fail(error => console.error('Error:', error));

            if (action === 'autoRadio') {
                $.post('https://drp_admin/toggleAutoRadio', JSON.stringify({ state: state }))
                    .fail(error => console.error('Error:', error));
            }
        });
    });

    $actionItems.on('click', function () {
        const action = $(this).data('action');

        if (!adminstuff.aduty) {
            return;
        }
        $.post('https://drp_admin/executeSelfAction', JSON.stringify({
            action: action,
            state: true
        })).fail(error => console.error('Error:', error));
    });

    $modalCloseButtons.on('click', function () {
        $playerActionsModal.css('display', 'none');
    });

    $actionTypeSelect.on('change', function () {
        if ($(this).val() === 'ban') {
            $banDurationGroup.css('display', 'block');
        } else {
            $banDurationGroup.css('display', 'none');
        }
    });

    $('.btn-action').on('click', function () {
        const playerId = $('#modal-player-id').text();
        const action = $(this).data('action');

        if (!adminstuff.aduty) {
            return;
        }

        if (action === 'kick') {
            kickPlayerId = playerId;
            $kickReasonInput.val('');
            $kickReasonModal.css('display', 'flex');
        } else {
            executePlayerAction(playerId, action);
        }
        $('#player-actions-modal').hide();
        $wrapper.hide();
    });

    function executePlayerAction(playerId, action, reason = null) {
        let data = {
            playerId: playerId,
            action: action,
        };

        if (reason) {
            data.reason = reason;
        }

        if (!adminstuff.aduty) {
            return;
        }

        $.post('https://drp_admin/executePlayerAction', JSON.stringify(data))
            .fail(error => console.error('Error:', error));

        $('#player-actions-modal').hide();
        $wrapper.hide();


    }

    $kickReasonSubmit.on('click', function () {
        const reason = $kickReasonInput.val().trim();
        if (!reason) {
            return;
        }

        executePlayerAction(kickPlayerId, 'kick', reason);
        $kickReasonModal.hide();
    });

    $kickReasonCancel.on('click', function () {
        $kickReasonModal.hide();
    });

    $actionTabs.on('click', function () {
        $actionTabs.removeClass('active');
        $(this).addClass('active');
        const tabName = $(this).data('action-tab');
        $('#actions-tab-content').hide();
        $('#vehicles-tab-content').hide();
        $('#inventory-tab-content').hide();
        $('#sanctions-tab-content').hide();
        $('#warn-tab-content').hide();

        if (tabName === 'actions') {
            $('#actions-tab-content').show();
        } else if (tabName === 'vehicles') {
            $('#vehicles-tab-content').show();
            loadPlayerVehicles($('#modal-player-id').text());
        } else if (tabName === 'inventory') {
            $('#inventory-tab-content').show();
            loadPlayerInventory($('#modal-player-id').text());
        } else if (tabName === 'sanctions') {
            $('#sanctions-tab-content').show();
            loadPlayerSanctions($('#modal-player-id').text());
        } else if (tabName === 'warn') {
            $('#warn-tab-content').show();
            loadPlayerWarn($('#modal-player-id').text());
        }
    });

    function loadPlayerVehicles(playerId) {
        $.post('https://drp_admin/getPlayerVehicles', JSON.stringify({ playerId: playerId }))
            .done(vehiclesByJob => {
                const $civilVehiclesList = $('#civil-vehicles-list');
                const $jobVehiclesContainer = $('#job-vehicles');

                $civilVehiclesList.empty();
                $jobVehiclesContainer.empty();

                if (Object.keys(vehiclesByJob).length === 0) {
                    $civilVehiclesList.append('<tr><td colspan="5">Nincs jármű</td></tr>');
                    return;
                }

                Object.entries(vehiclesByJob).forEach(([job, vehicles]) => {
                    if (job === 'civ') {
                        vehicles.forEach(vehicle => {
                            $civilVehiclesList.append(`
                                <tr>
                                    <td>${vehicle.plate}</td>
                                    <td>${vehicle.vehiclename}</td>
                                    <td>${vehicle.stored ? 'Igen' : 'Nem'}</td>
                                    <td>${vehicle.garage}</td>
                                    <td>${vehicle.valtonev || 'N/A'}</td>
                                </tr>
                            `);
                        });
                    } else {
                        const jobSection = $(`
                            <div class="job-vehicles-section">
                                <h4>Frakció: ${job} (${vehicles.length})</h4>
                                <table class="vehicles-table">
                                    <thead>
                                        <tr>
                                        <th>Rendszám</th>
                                        <th>Jármű</th>
                                        <th>Tárolt</th>
                                        <th>Garázs</th>
                                        <th>Váltó név</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        ${vehicles.map(vehicle => `
                                            <tr>
                                                <td>${vehicle.plate}</td>
                                                <td>${vehicle.vehiclename}</td>
                                                <td>${vehicle.stored ? 'Igen' : 'Nem'}</td>
                                                <td>${vehicle.garage}</td>
                                                <td>${vehicle.valtonev || 'N/A'}</td>
                                            </tr>
                                        `).join('')}
                                    </tbody>
                                </table>
                            </div>
                        `);
                        $jobVehiclesContainer.append(jobSection);
                    }
                });
            })
            .fail(error => console.error('Error loading vehicles:', error));
    }


    function loadPlayerInventory(playerId) {
        $.post('https://drp_admin/getPlayerInventory', JSON.stringify({ playerId: playerId }))
            .done(inventory => {
                const $hotbar = $('#inventory-hotbar');
                const $inventoryList = $('#inventory-list');
                $hotbar.empty();
                $inventoryList.empty();

                if (inventory.length === 0) {
                    $hotbar.append('<p>Nincs tárgy a gyorselérésben</p>');
                    $inventoryList.append('<p>Nincs tárgy az inventoryban</p>');
                    return;
                }

                inventory.forEach(item => {
                    const itemHtml = `
                        <div class="inventory-item">
                            <img src="${item.image}" alt="${item.name}" class="inventory-item-image" />
                            <div class="inventory-item-info">
                                <h4>${item.label}</h4>
                                <p>Mennyiség: ${item.count}</p>
                            </div>
                        </div>
                    `;

                    if (item.slot >= 1 && item.slot <= 5) {
                        $hotbar.append(itemHtml);
                    } else {
                        $inventoryList.append(itemHtml);
                    }
                });
            })
            .fail(error => console.error('Error loading inventory:', error));
    }

    function loadPlayerSanctions(playerId) {
        $.post('https://drp_admin/getPlayerSanctions', JSON.stringify({ playerId: playerId }))
            .done(sanctions => {
                const $sanctionsList = $('#sanctions-list');
                $sanctionsList.empty();

                if (sanctions.length === 0) {
                    $sanctionsList.append('<p>Nincs szankció a játékoshoz rendelve</p>');
                    return;
                }

                    sanctions.forEach(sanction => {
                        const sanctionTypeLabel = sanction.type === 'community_service' ? 'Közmunka' : sanction.type;
                        const endDate = sanction.time
                            ? new Date(sanction.time * 1000).toLocaleString('hu-HU')
                            : (sanction.endDate || 'N/A');

                        // Icon and color by type
                        let icon = 'fa-gavel', color = 'badge-primary';
                        if (sanction.type === 'ban') { icon = 'fa-ban'; color = 'badge-danger'; }
                        else if (sanction.type === 'community_service') { icon = 'fa-hands-helping'; color = 'badge-warning'; }
                        else if (sanction.type === 'kick') { icon = 'fa-user-slash'; color = 'badge-danger'; }
                        else if (sanction.type === 'mute') { icon = 'fa-volume-mute'; color = 'badge-warning'; }
                        else if (sanction.type === 'jail') { icon = 'fa-lock'; color = 'badge-danger'; }

                        const sanctionHtml = `
                            <div class="sanction-card glass-card mb-4 p-4 rounded-lg border border-gray-700 shadow flex items-center gap-4 animate-fadeIn">
                                <div class="flex-shrink-0">
                                    <span class="badge ${color} px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
                                        <i class="fa-solid ${icon}"></i> ${sanctionTypeLabel}
                                    </span>
                                </div>
                                <div class="flex-1">
                                    <div class="mb-1 text-sm text-gray-300"><strong>ID:</strong> <span class="text-white">${sanction.id}</span></div>
                                    <div class="mb-1 text-sm text-gray-300"><strong>Indok:</strong> <span class="text-white">${sanction.reason}</span></div>
                                    <div class="mb-1 text-sm text-gray-300"><strong>Mennyiség:</strong> <span class="text-white">${sanction.amount}</span></div>
                                    <div class="mb-1 text-sm text-gray-300"><strong>Admin:</strong> <span class="text-accent font-bold">${sanction.admin}</span></div>
                                    <div class="mb-1 text-sm text-gray-300"><strong>Dátum:</strong> <span class="text-white">${endDate}</span></div>
                                </div>
                            </div>
                        `;
                        $sanctionsList.append(sanctionHtml);
                    });
            })
            .fail(error => console.error('Error loading sanctions:', error));
    }

    function loadPlayerWarn(playerId) {
    $.post('https://drp_admin/getPlayerWarn', JSON.stringify({ playerId: playerId }))
        .done(rawData => {
            // rawData lehet már parsed JSON vagy string
            let warns = rawData;

            // Ha stringként jön: próbáljuk meg parse-olni
            if (typeof warns === 'string') {
                try {
                    warns = JSON.parse(warns);
                } catch (e) {
                    console.error('Failed to parse warn JSON:', e, rawData);
                    warns = [];
                }
            }

            // Ha nem tömb, abortálunk és logolunk
            if (!Array.isArray(warns)) {
                console.error('Invalid warns payload (not an array):', warns);
                warns = [];
            }

            const $warnList = $('#warn-list');
            $warnList.empty();

            if (!warns || warns.length === 0) {
                $warnList.append('<p>Nincs szankció a játékoshoz rendelve</p>');
                return;
            }

            // HTML escape to prevent XSS
            function esc(text) {
                return String(text === null || text === undefined ? '' : text)
                    .replace(/&/g, '&amp;')
                    .replace(/</g, '&lt;')
                    .replace(/>/g, '&gt;')
                    .replace(/"/g, '&quot;')
                    .replace(/'/g, '&#039;');
            }

            // Date formatter
            const dtf = new Intl.DateTimeFormat('hu-HU', {
                year: 'numeric', month: '2-digit', day: '2-digit',
                hour: '2-digit', minute: '2-digit', second: '2-digit'
            });

            warns.forEach(warn => {
                // Biztos alapértékek
                const type = warn.type || 'warn';
                const reason = warn.reason || 'Nincs megadva';
                const id = warn.id || 'Nincs ID';
                const admin = warn.admin || (warn.admin_identifier ? esc(warn.admin_identifier) : 'Ismeretlen');
                const amount = (warn.amount !== undefined && warn.amount !== null) ? warn.amount : '—';

                // Dátum: elfogadjuk unix timestampet (seconds), vagy ISO stringet (endDate), vagy 'time' nélkül N/A
                let dateStr = 'N/A';
                if (warn.time) {
                    // Ha szám (valószínű unix sec)
                    if (typeof warn.time === 'number') {
                        try {
                            dateStr = dtf.format(new Date(warn.time * 1000));
                        } catch (e) {
                            dateStr = String(warn.time);
                        }
                    } else {
                        // ha stringként jön
                        const parsed = Date.parse(warn.time);
                        dateStr = isNaN(parsed) ? String(warn.time) : dtf.format(new Date(parsed));
                    }
                } else if (warn.endDate) {
                    const parsed = Date.parse(warn.endDate);
                    dateStr = isNaN(parsed) ? String(warn.endDate) : dtf.format(new Date(parsed));
                }

                // Icon/color mapping
                let icon = 'fa-gavel', color = 'badge-primary';
                if (type === 'ban') { icon = 'fa-ban'; color = 'badge-danger'; }
                else if (type === 'community_service') { icon = 'fa-hands-helping'; color = 'badge-warning'; }
                else if (type === 'kick') { icon = 'fa-user-slash'; color = 'badge-danger'; }
                else if (type === 'mute') { icon = 'fa-volume-mute'; color = 'badge-warning'; }
                else if (type === 'jail') { icon = 'fa-lock'; color = 'badge-danger'; }

                const warnsTypeLabel = (type === 'warn') ? 'Warn' : esc(type);

                const warnsHtml = `
                    <div class="warns-card glass-card mb-4 p-4 rounded-lg border border-gray-700 shadow flex items-center gap-4 animate-fadeIn">
                        <div class="flex-shrink-0">
                            <span class="badge ${esc(color)} px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
                                <i class="fa-solid ${esc(icon)}"></i> ${warnsTypeLabel}
                            </span>
                        </div>
                        <div class="flex-1">
                        <div class="mb-1 text-sm text-gray-300"><strong>ID:</strong> <span class="text-white">${esc(id)}</span></div>
                            <div class="mb-1 text-sm text-gray-300"><strong>Indok:</strong> <span class="text-white">${esc(reason)}</span></div>
                            <div class="mb-1 text-sm text-gray-300"><strong>Admin:</strong> <span class="text-accent font-bold">${esc(admin)}</span></div>
                            <div class="mb-1 text-sm text-gray-300"><strong>Dátum:</strong> <span class="text-white">${esc(dateStr)}</span></div>
                        </div>
                    </div>
                `;
                $warnList.append(warnsHtml);
            });
        })
        .fail(error => {
            console.error('Error loading warns:', error);
            const $warnList = $('#warn-list');
            $warnList.empty();
            $warnList.append('<p>Hiba történt a figyelmeztetések betöltése közben.</p>');
        });
}

    $(window).on('click', function (e) {
        if (e.target === $playerActionsModal[0]) {
            $playerActionsModal.css('display', 'none');
        }
    });

    $('#reset-dimension').on('click', function () {
        const playerId = $('#modal-player-id').text();

        if (!adminstuff.aduty) {
            return;
        }
        $.post('https://drp_admin/executePlayerAction', JSON.stringify({
            playerId: playerId,
            action: 'resetdim'
        }))
    });


    $('#player-search').on('input', function () {
        const searchValue = $(this).val().toLowerCase();
        const $players = $('#players-list tr');

        $players.each(function () {
            const $player = $(this);
            const playerId = $player.children().eq(0).text().toLowerCase();
            const playerName = $player.children().eq(1).text().toLowerCase();
            const playerJob = $player.children().eq(2).text().toLowerCase();
            const playerGroup = $player.children().eq(3).text().toLowerCase();

            if (
                playerId.includes(searchValue) ||
                playerName.includes(searchValue) ||
                playerJob.includes(searchValue) ||
                playerGroup.includes(searchValue)
            ) {
                $player.show();
            } else {
                $player.hide();
            }
        });
    });
}

function loadInitialData() {
    loadOnlineAdmins();
    loadPlayers();
    loadCommands('all');
    loadFactions();
}

function loadFactions() {
    fetch('https://drp_admin/getFactions', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({})
    }).then(resp => resp.json()).then(factions => {
        const factionsContainer = document.getElementById('factions-container');
        factionsContainer.innerHTML = '';

        Object.entries(factions).forEach(([factionName, factionData]) => {
            const accordionItem = document.createElement('div');
            accordionItem.className = 'accordion-item glass-card rounded-lg mb-2 p-2';

            const accordionHeader = document.createElement('div');
            accordionHeader.className = 'accordion-header flex justify-between items-center cursor-pointer p-2 rounded-lg hover:bg-accent/10 transition';
            accordionHeader.innerHTML = `
                <h4 class="font-bold text-accent">${factionData.label} <span class="text-xs text-textColor/60">(${factionData.members.length})</span></h4>
                <i class="fas fa-chevron-down text-accent"></i>
            `;

            const accordionContent = document.createElement('div');
            accordionContent.className = 'accordion-content px-2 pb-2';

            const membersList = document.createElement('div');
            membersList.className = 'members-list flex flex-col gap-1';

            if (factionData.members.length === 0) {
                membersList.innerHTML = '<p class="no-members text-textColor/60 italic">Nincsenek elérhető tagok</p>';
            } else {
                const seenNames = new Set();

                factionData.members.forEach(member => {
                    if (seenNames.has(member.name)) return;
                    seenNames.add(member.name);

                    const memberElement = document.createElement('div');
                    memberElement.className = 'member-item flex justify-between items-center p-1 rounded hover:bg-accent/10';
                    memberElement.innerHTML = `
                    <span class="member-name font-medium">${member.name} <span class="text-xs text-textColor/40">(${member.id})</span></span>
                    <span class="member-grade font-semibold" style="color: ${'#b99ae4'}">
                        ${member.gradeLabel} <span class="text-xs">(${member.grade})</span>
                    </span>
        `;
                    membersList.appendChild(memberElement);
                });
            }

            accordionContent.appendChild(membersList);
            accordionItem.appendChild(accordionHeader);
            accordionItem.appendChild(accordionContent);
            factionsContainer.appendChild(accordionItem);

            accordionHeader.addEventListener('click', () => {
                accordionItem.classList.toggle('active');
                const icon = accordionHeader.querySelector('i');
                if (accordionItem.classList.contains('active')) {
                    icon.classList.remove('fa-chevron-down');
                    icon.classList.add('fa-chevron-up');
                    accordionContent.style.maxHeight = accordionContent.scrollHeight + 'px';
                } else {
                    icon.classList.remove('fa-chevron-up');
                    icon.classList.add('fa-chevron-down');
                    accordionContent.style.maxHeight = null;
                }
            });
        });
    }).catch(error => console.error('Error loading factions:', error));
}


function loadOnlineAdmins() {
    $.post('https://drp_admin/getOnlineAdmins', JSON.stringify({}))
        .done(admins => {
            const $onlineAdminsList = $('#admins-list');
            $onlineAdminsList.empty();

            const adminsArray = Object.values(admins);

            adminsArray.forEach(admin => {
                const statusText = admin.dutyState ? 'Szolgálatban' : 'Szolgálaton kívül';
                const statusColor = admin.dutyState ? 'text-green-400' : 'text-red-400';
                $onlineAdminsList.append(`
                    <tr class="hover:bg-accent/10 transition">
                        <td class="p-2">${admin.adminName}</td>
                        <td class="p-2"><span class="font-semibold ${admin.adminTag.color ? '' : 'text-accent'}" style="color: ${admin.adminTag.color};">${admin.adminTag.label}</span></td>
                        <td class="p-2"><span class="font-semibold ${statusColor}">${statusText}</span></td>
                        <td class="p-2">${admin.dutyideje || 'N/A'}</td>
                    </tr>
                `);
            });
        })
        .fail(error => console.error('Error:', error));
}

function loadPlayers() {
    $.post('https://drp_admin/getPlayers', JSON.stringify({}))
        .done(response => {
            const $playersList = $('#players-list');
            $playersList.empty();
            let players = Object.values(response);
            const $playerCount = $('#player-count');
            $('#player-counts').text(`${players.length} játékos`);
            $('#player-count').text(`${players.length} játékos`);

            players.forEach(player => {
                $playersList.append(`
                    <tr class="hover:bg-accent/10 transition">
                        <td class="p-2">${player.serverId}</td>
                        <td class="p-2">${player.name}</td>
                        <td class="p-2">${player.job?.label || 'N/A'}</td>
                        <td class="p-2">${player.group || 'N/A'}</td>
                        <td class="p-2">
                            <button class="btn btn-sm btn-primary player-action-btn px-3 py-1 rounded bg-accent text-white hover:bg-accent/80 transition shadow" data-player-id="${player.serverId}">
                                Műveletek
                            </button>
                        </td>
                    </tr>
                `);
            });

            $('.player-action-btn').on('click', function () {
                const playerId = $(this).data('player-id');
                openPlayerActionsModal(playerId);
            });
        })
        .fail(error => console.error('Error loading players:', error));
}


function openPlayerActionsModal(playerId) {
    $.post('https://drp_admin/getPlayerData', JSON.stringify({
        playerId: playerId
    }))
        .done(player => {
            $('#modal-player-id').text(player.id);
            $('#modal-player-name').text(player.name);
            $('#modal-player-ic_name').text(player.ic_name);
            $('#modal-player-faction').text(`${player.job.name} - ${player.job.grade}`);
            $('#modal-player-group').text(player.group || 'N/A');
            $('#modal-player-money').text(`${player.money} $`);
            $('#modal-player-bank').text(`${player.bank} $`);
            $('#modal-player-blackmoney').text(`${player.black_money} $`);
            $('#modal-player-bucket').text(player.routingBucket);
            $('#modal-player-phone_number').text(player.phone_number);
            $('#modal-player-osszkozi').text(player.osszkozi);
            $('#modal-player-premiumWeaponCount').text(player.premiumWeaponCount);
            $('#modal-player-comserv').text(player.comserv);
            $('#modal-player-radio').text(player.radio);
            $('#modal-player-connect').text(player.connect);
            $('#modal-player-comserv').text(
                player.comserv?.count
                    ? `${player.comserv.count} - ${player.comserv.reason || 'N/A'} - ${player.comserv.admin?.name || 'N/A'}`
                    : 'Nincs közmunka'
            );

            $('#player-actions-modal').css('display', 'flex');
        })
        .fail(error => {
            console.error('Hiba a játékos adatainak lekérésekor:', error);
        });
}

function loadCommands(category) {
    $.post('https://drp_admin/getCommands', JSON.stringify({ category: category }))
        .done(response => {
            const commands = response.commands;
            const userGroup = response.userGroup;
            const $commandsList = $('#commands-list');
            $commandsList.empty();

            if (!commands || commands.length === 0) {
                $commandsList.append('<p class="text-center text-accent">Nincs parancs ebben a kategóriában</p>');
                return;
            }

            const filteredCommands = commands.filter(cmd => {
                if (category !== 'all' && cmd.category !== category) {
                    return false;
                }
                if (cmd.groups) {
                    const groupData = cmd.groups[userGroup];
                    if (!groupData) return false;

                    if (groupData.needDuty && !adminstuff.aduty) {
                        return false;
                    }
                }

                return true;
            });

            if (filteredCommands.length === 0) {
                $commandsList.append('<p class="text-center text-accent">Nincs elérhető parancs ebben a kategóriában</p>');
                return;
            }

            filteredCommands.forEach(cmd => {
                $commandsList.append(`
                    <div class="glass-card rounded-lg p-4 mb-2 shadow border border-accent/20 bg-black/20">
                        <div class="command-name font-bold text-accent text-lg mb-1">/${cmd.name}</div>
                        <div class="command-desc text-textColor/80 mb-1">${cmd.description}</div>
                        <div class="command-usage text-xs text-textColor/60">Használat: <span class="font-mono">${cmd.usage}</span></div>
                    </div>
                `);
            });
        })
        .fail(error => console.error('Error loading commands:', error));
}

let $kickReasonModal = $('#kick-reason-modal');
let $kickReasonInput = $('#kick-reason-input');
let $kickReasonSubmit = $('#kick-reason-submit');
let $kickReasonCancel = $('#kick-reason-cancel');
let kickPlayerId = null;

$('.btn-action').on('click', function () {
    const playerId = $('#modal-player-id').text();
    const action = $(this).data('action');

    if (action === 'kick') {
        kickPlayerId = playerId;
        $kickReasonInput.val('');
        $kickReasonModal.css('display', 'flex');
    }
});

function executePlayerAction(playerId, action, reason = null) {
    let data = {
        playerId: playerId,
        action: action,
    };

    if (reason) {
        data.reason = reason;
    }

    if (!adminstuff.aduty) {
        return;
    }

    $.post('https://drp_admin/executePlayerAction', JSON.stringify(data))
        .done(() => {
            $('#playerActionsModal').hide();
        })
        .fail(error => console.error('Error:', error));
}

$kickReasonSubmit.on('click', function () {
    const reason = $kickReasonInput.val().trim();
    if (!reason) {
        return;
    }

    executePlayerAction(kickPlayerId, 'kick', reason);

    $kickReasonModal.hide();
    $('#playerActionsModal').hide();
});

$kickReasonCancel.on('click', function () {
    $kickReasonModal.hide();
});


$(document).ready(function() {
    // Set initial active nav item and page
    $navItems.removeClass('active');
    $pages.removeClass('active');
    $navItems.first().addClass('active');
    $pages.first().addClass('active');
    // Set initial active tab in player modal
    $actionTabs.removeClass('active');
    $actionTabs.first().addClass('active');
    $('#actions-tab-content').show();
    $('#vehicles-tab-content').hide();
    $('#inventory-tab-content').hide();
    initAdminMenu();
});

document.addEventListener('DOMContentLoaded', function () {
    const $wrapper = $('.wrapper');
    $wrapper.css('display', 'none');
});