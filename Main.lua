(function() {
    let run = false;
    let minimized = false;
    
    // 1. GUI WL HUB - DUAL NEON + MINIMIZE FEATURE
    const gui = document.createElement('div');
    gui.id = "wl-hub-main";
    gui.innerHTML = `
        <div id="wl-header" style="display:flex;justify-content:space-between;align-items:center;cursor:move;padding-bottom:5px;border-bottom:1px solid #333;margin-bottom:10px;">
            <span style="color:#fff;font-family:Arial;font-weight:900;text-shadow:0 0 8px #fff;font-size:14px;">WL Hub</span>
            <button id="qM" style="background:none;border:none;color:#fff;cursor:pointer;font-weight:bold;font-size:16px;">[–]</button>
        </div>
        <div id="wl-content">
            <div style="margin-bottom:10px;">
                <label style="color:#888;font-size:10px;">SPEED MULTIPLIER:</label>
                <input type="number" id="qSpd" value="20" style="width:100%;background:#000;color:#0f0;border:1px solid #333;padding:5px;font-weight:bold;margin-top:3px;">
            </div>
            <button id="qS" style="width:100%;padding:10px;background:#000;color:#0f0;border:1px solid #0f0;cursor:pointer;font-weight:bold;margin-bottom:5px;box-shadow:0 0 8px #0f0;">START GRAB</button>
            <button id="qX" style="width:100%;padding:10px;background:#000;color:#f00;border:1px solid #f00;cursor:pointer;font-weight:bold;margin-bottom:5px;box-shadow:0 0 8px #f00;">STOP GRAB</button>
            <button id="qL" style="width:100%;padding:8px;background:#111;color:#0ff;border:1px solid #0ff;cursor:pointer;font-weight:bold;font-size:10px;">LEAVE SERVER</button>
        </div>
    `;

    Object.assign(gui.style, {
        position:'fixed', top:'15%', left:'30px', width:'170px', padding:'12px',
        backgroundColor:'rgba(5,5,5,0.98)', zIndex:'1000000', borderRadius:'8px',
        borderLeft:'4px solid #f00', borderRight:'4px solid #0f0',
        boxShadow:'-12px 0 20px -5px rgba(255,0,0,0.7), 12px 0 20px -5px rgba(0,255,0,0.7)',
        userSelect:'none', transition:'height 0.3s'
    });

    document.body.appendChild(gui);

    // 2. AUTO-GRAB ENGINE (INSTANT)
    const proc = () => {
        if (!run) return;
        const targets = document.querySelectorAll('.Item_Container, .loot-drop, [class*="Item"], .brainrot-object');
        const spd = parseInt(document.getElementById('qSpd').value) || 1;

        for (let t of targets) {
            const r = t.getBoundingClientRect();
            if (r.width > 0 && r.top >= 0) {
                for(let i = 0; i < spd; i++) {
                    const x = r.left + r.width/2;
                    const y = r.top + r.height/2;
                    const e = {view:window, bubbles:true, cancelable:true, clientX:x, clientY:y, pressure:1};
                    t.dispatchEvent(new PointerEvent('pointerdown', e));
                    t.click();
                }
            }
        }
        requestAnimationFrame(proc);
    };

    // 3. LOGIC MINIMIZE
    document.getElementById('qM').onclick = () => {
        const content = document.getElementById('wl-content');
        if(!minimized) {
            content.style.display = "none";
            gui.style.height = "25px";
            document.getElementById('qM').innerText = "[+]";
        } else {
            content.style.display = "block";
            gui.style.height = "auto";
            document.getElementById('qM').innerText = "[–]";
        }
        minimized = !minimized;
    };

    // 4. LOGIC BUTTONS
    document.getElementById('qS').onclick = () => { if(!run){ run = true; proc(); console.log("WL HUB: START"); } };
    document.getElementById('qX').onclick = () => { run = false; console.log("WL HUB: STOP"); };
    document.getElementById('qL').onclick = () => { window.location.href = "about:blank"; };

    // 5. DRAG CONTROL
    let dragging = false, offset = [0,0];
    document.getElementById('wl-header').onmousedown = (e) => {
        dragging = true;
        offset = [gui.offsetLeft - e.clientX, gui.offsetTop - e.clientY];
    };
    document.onmouseup = () => dragging = false;
    document.onmousemove = (e) => {
        if(dragging){
            gui.style.left = (e.clientX + offset[0]) + 'px';
            gui.style.top = (e.clientY + offset[1]) + 'px';
        }
    };
})();
