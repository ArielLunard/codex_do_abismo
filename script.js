/**
 * Códex do Abismo - SCRIPT INTEGRADO DEFINITIVO
 * Home + Calculadora + Famílias + Livro 3D
 */

document.addEventListener('DOMContentLoaded', function () {

    // ============================================================
    // 1. NAVEGAÇÃO & INTERFACE HOME
    // ============================================================
    const nav = document.getElementById('nav');
    const navToggle = document.getElementById('navToggle');
    const navLinks = document.getElementById('navLinks');

    function setNavScrolled() { 
        if (nav) nav.classList.toggle('scrolled', window.scrollY > 50); 
    }
    window.addEventListener('scroll', () => requestAnimationFrame(setNavScrolled));

    if (navToggle) {
        navToggle.addEventListener('click', () => {
            const isOpen = navLinks.classList.toggle('active');
            navToggle.querySelectorAll('span').forEach((s, i) => {
                if(i===0) s.style.transform = isOpen ? 'rotate(45deg) translate(5px, 5px)' : '';
                if(i===1) s.style.opacity = isOpen ? '0' : '1';
                if(i===2) s.style.transform = isOpen ? 'rotate(-45deg) translate(5px, -5px)' : '';
            });
        });
    }

    // ============================================================
    // 2. EFEITOS DO OLHO (Siga o Mouse + Piscar)
    // ============================================================
    const eyePupil = document.querySelector('.eye-pupil');
    const eyePortal = document.querySelector('.eye-portal');
    const eyeLid = document.querySelector('.eye-lid');

    if (eyePupil && eyePortal) {
        document.addEventListener('mousemove', (e) => {
            const rect = eyePortal.getBoundingClientRect();
            const centerX = rect.left + rect.width / 2;
            const centerY = rect.top + rect.height / 2;
            const moveX = Math.max(-5, Math.min(5, (e.clientX - centerX) / 50));
            const moveY = Math.max(-5, Math.min(5, (e.clientY - centerY) / 50));
            eyePupil.style.transform = `translate(${moveX}px, ${moveY}px)`;
        });
    }

    if (eyeLid) {
        function triggerBlink() {
            eyeLid.classList.add('eye-blink');
            setTimeout(() => eyeLid.classList.remove('eye-blink'), 150);
            setTimeout(triggerBlink, Math.random() * 4000 + 3000);
        }
        setTimeout(triggerBlink, 2000);
    }

    // ============================================================
    // 3. CALCULADORA DE ATRIBUTOS
    // ============================================================
    const attributes = { vigor: 0, sanidade: 0, resiliencia: 0, mente: 0, presenca: 0, sabedoria: 0, forca: 0, pontaria: 0, arcaismo: 0 };
    const pointsDisplay = document.getElementById('pointsRemaining');
    
    function updateCalculator() {
        const used = Object.values(attributes).reduce((a, b) => a + b, 0);
        const rem = 20 - used;
        if (pointsDisplay) pointsDisplay.textContent = rem;
        
        const pv = document.getElementById('calcPV');
        const def = document.getElementById('calcDEF');
        const ps = document.getElementById('calcPS');
        
        if(pv) pv.textContent = 50 + (10 * attributes.vigor);
        if(def) def.textContent = 10 + attributes.resiliencia;
        if(ps) ps.textContent = 30 + (10 * attributes.sanidade);

        document.querySelectorAll('.attr-row').forEach(row => {
            const attr = row.dataset.attr;
            if(!attr) return;
            const valueEl = row.querySelector('.attr-value');
            const minusBtn = row.querySelector('.attr-minus');
            const plusBtn = row.querySelector('.attr-plus');
            
            if(valueEl) valueEl.textContent = attributes[attr];
            if(minusBtn) minusBtn.disabled = attributes[attr] <= 0;
            if(plusBtn) plusBtn.disabled = attributes[attr] >= 4 || rem <= 0;
        });
    }

    document.querySelectorAll('.attr-row').forEach(row => {
        const attr = row.dataset.attr;
        if(!attr) return;
        row.querySelector('.attr-minus').onclick = () => { attributes[attr]--; updateCalculator(); };
        row.querySelector('.attr-plus').onclick = () => { attributes[attr]++; updateCalculator(); };
    });

    const resetBtn = document.getElementById('resetBtn');
    if(resetBtn) {
        resetBtn.onclick = () => {
            Object.keys(attributes).forEach(k => attributes[k] = 0);
            updateCalculator();
        };
    }
    updateCalculator();

    // ============================================================
    // 4. CARREGAMENTO de FAMÍLIAS
    // ============================================================
    async function loadFamilies() {
        const grid = document.getElementById('familiesGrid');
        if(!grid) return;

        try {
            const response = await fetch('api.php?resource=familias');
            if (!response.ok) throw new Error('Erro na resposta da API');
            const families = await response.json();
            
            grid.innerHTML = '';
            if (families.error) throw new Error(families.error);

            families.forEach(fam => {
                const card = document.createElement('article');
                const colorClass = 'family-' + (fam.essenciaCor || '').toLowerCase();
                card.className = `family-card ${colorClass}`;
                card.innerHTML = `
                    <h3 class="family-title">${fam.nome}</h3>
                    <p class="family-trait">${fam.tracoGenetico}</p>
                    <div class="family-meta">
                        <span class="family-tag">Essência ${fam.essenciaCor}</span>
                        <span class="family-tag">Porte ${fam.essenciaPorte}</span>
                    </div>
                `;
                grid.appendChild(card);
            });
        } catch (e) {
            console.error("Erro Famílias:", e);
            grid.innerHTML = `<div class="family-placeholder">Erro ao carregar famílias: ${e.message}</div>`;
        }
    }
    loadFamilies();

    // Inicia o menu de lombadas
    loadCaminhosMenu();
});

// ============================================================
// SISTEMA DO LIVRO 3D (Funções Globais)
// ============================================================
let flippedCount = 0;

function escapeHtml(value) {
    return String(value ?? '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#039;');
}

const BibliotecaRegras = {
    "logica": {
        nome: "Compêndio de Lógica",
        cor: "linear-gradient(90deg, #1a1a1a 0%, #444 40%, #1a1a1a 100%)",
        paginas: [
            { 
                title: "O Sistema de Glifos", 
                content: `
                    <p class="concept-text">A magia neste mundo não é um dom místico, mas uma ciência de programação da realidade. Ela opera através da escrita de glifos alimentados por energia vital extraída da morte.</p>
                    <hr style="margin: 15px 0; border: 0; border-top: 1px solid rgba(139, 69, 19, 0.3);">
                    <h3 class="page-title" style="font-size: 1.2rem; text-align: left;">1. O Combustível: As Essências</h3>
                    <p class="concept-text">A magia consome Essências, resíduos energéticos deixados por seres vivos.</p>
                    <strong style="color: #4a3728">A. A Cor — Natureza da Energia</strong>
                    <ul class="concept-text" style="list-style: none; padding-left: 5px; margin-top: 5px;">
                        <li>• <b style="color: #22c55e;">Verde (Vegetal):</b> estável e regenerativa. Ideal para cura, crescimento e efeitos duradouros.</li>
                        <li>• <b style="color: #ef4444;">Vermelha (Animal):</b> impulsiva e vigorosa. Ideal para dano, força física e explosões.</li>
                        <li>• <b style="color: #f4e4a1;">Branca (Consciente):</b> complexa e densa. Ideal para manipulação mental, distorção da realidade e controle do “Código”.</li>
                    </ul>
                ` 
            },
            { 
                title: "O Porte e a Estrutura", 
                content: `
                    <strong style="color: #4a3728">B. O Porte — Quantidade de Energia</strong>
                    <p class="concept-text">O porte é determinado pelo poder da criatura que morreu:</p>
                    <ul class="concept-text" style="list-style: none; padding-left: 10px;">
                        <li>• Pequeno</li>
                        <li>• Médio</li>
                        <li>• Grande</li>
                    </ul>
                    <p class="concept-text" style="font-style: italic; font-size: 0.9rem;">Exemplos: uma erva, uma árvore e um Ent.</p>
                    <hr style="margin: 15px 0; border: 0; border-top: 1px solid rgba(139, 69, 19, 0.3);">
                    <h3 class="page-title" style="font-size: 1.2rem; text-align: left;">2. A Estrutura: Tipos de Glifos</h3>
                    <p class="concept-text">Os glifos são as instruções que dizem à essência o que fazer.</p>
                    <strong style="color: #4a3728">A. Categorias de Execução</strong>
                    <ul class="concept-text" style="list-style: none; padding-left: 5px; margin-top: 5px;">
                        <li>• <b>Instantâneos:</b> efeito imediato. Consomem a essência e o glifo desaparece.</li>
                        <li>• <b>Desencadeamento (Gatilhos):</b> permanecem latentes e ativam um efeito quando uma condição é atingida.</li>
                        <li>• <b>Encantamento:</b> alteram permanentemente as propriedades de um objeto ou ser.</li>
                    </ul>
                ` 
            },
            { 
                title: "Natureza e Equação", 
                content: `
                    <strong style="color: #4a3728">B. Natureza do Efeito</strong>
                    <ul class="concept-text" style="list-style: none; padding-left: 5px; margin-top: 5px;">
                        <li>• <b>Mecânicos:</b> possuem valores numéricos (dano, cura, bônus).</li>
                        <li>• <b>Narrativos:</b> alteram a cena ou percepção (sussurros, medo).</li>
                    </ul>
                    <hr style="margin: 15px 0; border: 0; border-top: 1px solid rgba(139, 69, 19, 0.3);">
                    <h3 class="page-title" style="font-size: 1.2rem; text-align: left;">3. A Equação de Poder</h3>
                    <p class="concept-text">A força de um feitiço depende de quem a processa: o glifo.</p>
                    <div style="background: rgba(0,0,0,0.05); padding: 10px; border: 1px solid #bda782; text-align: center; font-family: monospace; margin: 10px 0;">
                        (Tamanho do Glifo) + (Porte da Essência) = Potência
                    </div>
                    <p class="concept-text"><b>Tamanhos de Glifo:</b> Micro, Pequeno, Médio, Grande.</p>
                    <p class="concept-text" style="font-size: 0.9rem; border-left: 2px solid var(--accent-gold); padding-left: 10px;">
                        <i>Ex: Um Glifo Micro com Essência Grande gera um ataque cirúrgico e devastador.</i>
                    </p>
                ` 
            },
            { 
                title: "Lógica de Programação", 
                content: `
                    <h3 class="page-title" style="font-size: 1.2rem; text-align: left;">4. Sobreposição e Loops</h3>
                    <p class="concept-text">Glifos podem ser desenhados uns sobre os outros, criando scripts complexos.</p>
                    <strong style="color: #4a3728">A. A Pilha de Execução</strong>
                    <ul class="concept-text" style="list-style: none; padding-left: 5px; margin-top: 5px;">
                        <li>• <b>Camada Base:</b> define a função primária. (Ex: Mina explosiva)</li>
                        <li>• <b>Camada Superior:</b> define modificadores ou reações. (Ex: Glifo de Restauração)</li>
                    </ul>
                    <strong style="color: #4a3728">B. Interação e Loops</strong>
                    <p class="concept-text">Um glifo pode interagir com outro. Se um Glifo de Restauração for sobreposto a um de Explosão, ele pode reescrever o glifo inferior sempre que for ativado.</p>
                ` 
            },
            { 
                title: "O Risco do Crash", 
                content: `
                    <h3 class="page-title" style="font-size: 1.2rem; text-align: left;">5. Crash de Código</h3>
                    <p class="concept-text">O que causa um Crash?</p>
                    <ul class="concept-text" style="list-style: none; padding-left: 5px;">
                        <li>• <b>Esgotamento:</b> tentar restaurar um glifo sem essência suficiente.</li>
                        <li>• <b>Incompatibilidade:</b> sobrepor glifos cuja lógica se anula.</li>
                    </ul>
                    <div style="background: rgba(220, 38, 38, 0.1); border-left: 3px solid #dc2626; padding: 10px; margin-top: 15px;">
                        <strong style="color: #dc2626;">Consequências do Crash:</strong>
                        <ul class="concept-text" style="list-style: none; padding-left: 5px; font-size: 0.9rem;">
                            <li>• Liberação caótica de energia.</li>
                            <li>• Explosões imprevisíveis.</li>
                            <li>• Atração de entidades do Abismo.</li>
                        </ul>
                    </div>
                ` 
            }
        ]
    },
    "combate": {
        nome: "Manual de Combate",
        cor: "linear-gradient(90deg, #300 0%, #600 40%, #300 100%)",
        paginas: [
            { title: "Iniciativa", content: "<p class='concept-text'>Conteúdo de combate será adicionado aqui...</p>" }
        ]
    }
};

async function loadCaminhosMenu() {
    const menuEl = document.getElementById('pathSeals');
    if(!menuEl) return;

    try {
        const response = await fetch('api.php');
        const data = await response.json();
        if(data.error) throw new Error(data.error);

        menuEl.innerHTML = '';
        menuEl.className = 'grimorio-container';

        // --- SEÇÃO 1: LIVROS DE REGRAS (Dinâmico) ---
        const rulesSection = document.createElement('div');
        rulesSection.innerHTML = `<h2 class="section-title text-gold-gradient" style="text-align:center; margin-bottom: 1rem;">Manuais de Regras</h2>`;
        
        const rulesShelf = document.createElement('div');
        rulesShelf.className = 'book-shelf';

        // Loop para criar cada livro de regra da nossa biblioteca
        Object.keys(BibliotecaRegras).forEach(key => {
            const livro = BibliotecaRegras[key];
            const bookSpine = document.createElement('div');
            bookSpine.className = 'book-spine';
            bookSpine.style.background = livro.cor;
            bookSpine.innerHTML = `
                <div class="spine-title">${livro.nome}</div>
                <div class="spine-decoration" style="border-color: #fff;"></div>
            `;
            bookSpine.onclick = () => initRuleBook(key); // Chama a função com a chave do livro
            rulesShelf.appendChild(bookSpine);
        });

        rulesSection.appendChild(rulesShelf);
        menuEl.appendChild(rulesSection);

        // --- SEÇÃO 2: CAMINHOS DO PODER (Classes) ---
        const pathsSection = document.createElement('div');
        pathsSection.style.marginTop = '4rem';
        pathsSection.innerHTML = `<h2 class="section-title text-gold-gradient" style="text-align:center; margin-bottom: 1rem;">Caminhos do Poder</h2>`;
        
        const pathsShelf = document.createElement('div');
        pathsShelf.className = 'book-shelf';

        Object.keys(data).forEach(slug => {
            const path = data[slug];
            const bookSpine = document.createElement('div');
            bookSpine.className = 'book-spine';
            bookSpine.innerHTML = `
                <div class="spine-title">${path.pathName}</div>
                <div class="spine-decoration"></div>
            `;
            bookSpine.onclick = () => initBook(path.caminhoId);
            pathsShelf.appendChild(bookSpine);
        });

        pathsSection.appendChild(pathsShelf);
        menuEl.appendChild(pathsSection);

    } catch (e) {
        console.error("Erro no menu:", e);
        menuEl.innerHTML = `<p style="color:white; text-align:center">Erro ao carregar o grimório.</p>`;
    }
}


// ============================================================
// SISTEMA DE INTERAÇÃO DO LIVRO (Zonas de Clique)
// ============================================================

// Função global para processar cliques no livro
function handleBookClick(e) {
    const bookEl = document.getElementById('book');
    if (!bookEl) return;

    const rect = bookEl.getBoundingClientRect();
    const clickX = e.clientX - rect.left;
    const centerX = rect.width / 2;

    if (window.innerWidth <= 768) {
        // MODO CELULAR: Divide a tela em duas metades
        if (clickX < centerX) {
            // CLIQUE NA ESQUERDA -> VOLTAR PÁGINA
            goBackPage();
        } else {
            // CLIQUE NA DIREITA -> AVANÇAR PÁGINA
            goForwardPage();
        }
    } else {
        // MODO PC: Mantém a lógica original de clicar na página específica
        // O evento de clique original nas páginas via HTML continuará funcionando 
        // se você mantiver o onclick="flipPage(this)" no HTML do PC
    }
}

function goForwardPage() {
    const bookEl = document.getElementById('book');
    // Encontra a primeira página que ainda NÃO foi virada
    const pages = Array.from(bookEl.querySelectorAll('.codex-page'));
    const nextBlink = pages.find(p => !p.classList.contains('codex-flipped'));
    
    if (nextBlink) {
        flipPage(nextBlink);
    }
}

function goBackPage() {
    const bookEl = document.getElementById('book');
    // Encontra a última página que FOI virada
    const pages = Array.from(bookEl.querySelectorAll('.codex-page'));
    const lastFlipped = pages.reverse().find(p => p.classList.contains('codex-flipped'));
    
    if (lastFlipped) {
        flipPage(lastFlipped);
    }
}

// MODIFICAÇÃO NAS FUNÇÕES DE INICIALIZAÇÃO
async function initBook(caminhoId) {
    const bookEl = document.getElementById('book');
    const readingArea = document.getElementById('reading-area');
    if(!bookEl || !readingArea) return;

    try {
        const response = await fetch(`api.php?id=${caminhoId}&format=book`);
        const data = await response.json();
        const coverUrl = data.fotoCapa.startsWith('http') ? data.fotoCapa : `img/${data.fotoCapa.replace('img/', '')}`;
        
        flippedCount = 0;
        bookEl.className = 'codex-book';
        
        // REMOVIDO: onclick="flipPage(this)" -> Agora usamos o handleBookClick
        let bookHTML = `
            <div class="codex-page codex-flipped" style="z-index: 1;" data-page="1">
                <div class="codex-front codex-cover" style="background-image: url('${coverUrl}')">
                    <div class="codex-cover-title">
                        <h1 style="color: var(--gold);">${escapeHtml(data.nome)}</h1>
                        <p style="color: var(--gold); font-style: italic;">Toque para fechar</p>
                    </div>
                </div>
                <div class="codex-back">${data.pag1 || ''}<span class="page-number">1</span></div>
            </div>`;

        const habs = data.habilidades_paginas || [];
        let pageIndex = 2;
        let zIndex = 9;

        for (let i = 0; i < habs.length; i += 2) {
            const frente = habs[i];
            const verso = habs[i + 1] || '<div class="page-title">Continuação...</div><p class="text-center">Fim das habilidades.</p>';
            bookHTML += `
                <div class="codex-page" style="z-index: ${zIndex};" data-page="${pageIndex}">
                    <div class="codex-front">${frente}<span class="page-number">${pageIndex}</span></div>
                    <div class="codex-back">${verso}<span class="page-number">${pageIndex + 1}</span></div>
                </div>`;
            pageIndex += 2;
            zIndex--;
        }

        bookHTML += `
            <div class="codex-page" style="z-index: 1;" data-page="${pageIndex}">
                <div class="codex-front">${data.pagMagias || ''}<span class="page-number">${pageIndex}</span></div>
                <div class="codex-back">
                    <h1 style="text-align:center">O Selo do Abismo</h1>
                    <p style="text-align:center">Este registro foi extraído do Codex.</p>
                    <span class="page-number">${pageIndex + 1}</span>
                </div>
            </div>
            <div class="codex-page" style="z-index: 0;" data-page="${pageIndex + 1}">
                <div class="codex-front">
                    <h1 style="text-align:center">Arquivado</h1>
                    <span class="page-number">${pageIndex + 2}</span>
                </div>
                <div class="codex-back codex-cover">
                    <h1 style="color: var(--gold); font-size: 3rem;">FIM</h1>
                </div>
            </div>`;

        bookEl.innerHTML = bookHTML;
        bookEl.classList.add('codex-book-open');
        flippedCount = 1;
        readingArea.style.display = 'flex';
        readingArea.scrollIntoView({ behavior: 'smooth', block: 'center' });

        // ADICIONA O ESCUTADOR DE CLIQUE NO LIVRO
        bookEl.onclick = handleBookClick;

    } catch (e) { alert(`Erro ao abrir o livro: ${e.message}`); }
}

function initRuleBook(bookKey) {
    const bookData = BibliotecaRegras[bookKey];
    if(!bookData) return;

    const bookEl = document.getElementById('book');
    const readingArea = document.getElementById('reading-area');
    if(!bookEl || !readingArea) return;

    flippedCount = 0;
    bookEl.className = 'codex-book';

    // Montando as páginas do livro escolhido
    let bookHTML = `
        <div class="codex-page codex-flipped" style="z-index: 1;" data-page="1">
            <div class="codex-front codex-cover">
                <div class="codex-cover-title">
                    <h1 style="color: var(--gold);">${bookData.nome}</h1>
                    <p style="color: var(--gold); font-style: italic;">Toque para fechar</p>
                </div>
            </div>
            <div class="codex-back">
                <h2 class="page-title">${bookData.paginas[0].title}</h2>
                ${bookData.paginas[0].content}
                <span class="page-number">1</span>
            </div>
        </div>`;

    let pageIdx = 2;
    let zIdx = 9;

    for (let i = 1; i < bookData.paginas.length; i += 2) {
        const frente = bookData.paginas[i];
        const verso = bookData.paginas[i + 1] ? bookData.paginas[i + 1] : { title: "Fim do Registro", content: "<p class='text-center'>Conhecimento selado.</p>" };
        bookHTML += `
            <div class="codex-page" style="z-index: ${zIdx};" data-page="${pageIdx}">
                <div class="codex-front">
                    <h2 class="page-title">${frente.title}</h2>
                    ${frente.content}
                    <span class="page-number">${pageIdx}</span>
                </div>
                <div class="codex-back">
                    <h2 class="page-title">${verso.title}</h2>
                    ${verso.content}
                    <span class="page-number">${pageIdx + 1}</span>
                </div>
            </div>`;
        pageIdx += 2;
        zIdx--;
    }

    // Página Final
    bookHTML += `
        <div class="codex-page" style="z-index: 1;" data-page="${pageIdx}">
            <div class="codex-front">
                <h1 style="text-align:center">Arquivado</h1>
                <span class="page-number">${pageIdx}</span>
            </div>
            <div class="codex-back codex-cover">
                <h1 style="color: var(--gold); font-size: 3rem;">FIM</h1>
            </div>
        </div>`;

    bookEl.innerHTML = bookHTML;
    bookEl.classList.add('codex-book-open');
    flippedCount = 1;
    readingArea.style.display = 'flex';
    readingArea.scrollIntoView({ behavior: 'smooth', block: 'center' });
    bookEl.onclick = handleBookClick;
}

// ============================================================
// LÓGICA DE ANIMAÇÃO E FECHAMENTO (Essencial para o funcionamento)
// ============================================================

function flipPage(pageEl) {
    const bookEl = document.getElementById('book');
    if (!bookEl) return;

    const pageNum = parseInt(pageEl.dataset.page);
    const totalPages = bookEl.querySelectorAll('.codex-page').length;
    
    if (!pageEl.classList.contains('codex-flipped')) {
        pageEl.classList.add('codex-flipped');
        // A página que vira vai para o fundo da pilha
        pageEl.style.zIndex = pageNum; 
    } else {
        pageEl.classList.remove('codex-flipped');
        // A página que desvira volta para o topo
        pageEl.style.zIndex = totalPages - pageNum + 1; 
    }
    
    flippedCount = document.querySelectorAll('.codex-flipped').length;
    bookEl.classList.toggle('codex-book-open', flippedCount > 0);
}

function closeBook() {
    const readingArea = document.getElementById('reading-area');
    const bookEl = document.getElementById('book');
    if(readingArea) readingArea.style.display = 'none';
    if(bookEl) bookEl.innerHTML = '';
    flippedCount = 0;
}

// AJUSTE NA HANDLEBOOKCLICK PARA O PC TAMBÉM FUNCIONAR
// Substitua a sua handleBookClick por esta versão completa:
function handleBookClick(e) {
    const bookEl = document.getElementById('book');
    if (!bookEl) return;

    const rect = bookEl.getBoundingClientRect();
    const clickX = e.clientX - rect.left;
    const centerX = rect.width / 2;

    if (window.innerWidth <= 768) {
        // MODO CELULAR: Caderno (Esquerda volta, Direita avança)
        if (clickX < centerX) {
            goBackPage();
        } else {
            goForwardPage();
        }
    } else {
        // MODO PC: Para manter a imersão, no PC clicamos 
        // no lado direito para avançar e esquerdo para voltar, 
        // simulando o toque nas páginas.
        if (clickX < centerX) {
            goBackPage();
        } else {
            goForwardPage();
        }
    }
}
