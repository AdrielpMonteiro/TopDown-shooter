# 🎮 Godot TopDown Shooter

Projeto desenvolvido na disciplina de **Game Development**, utilizando a engine **Godot 4**.

O jogo consiste em um shooter top-down com sistema de combate, múltiplas armas, inimigos com perseguição automática, ambientação de cenário e sistema de loot.

---

# 👥 Integrantes

## Joice Barbosa Santos
Responsável por:

- Variedade de Arsenal
  - Implementação de 05 armas distintas
  - Configuração de atributos individuais:
    - dano
    - cadência
    - velocidade do projétil
    - tamanho do projétil

- Ambientação de Cenário
  - Construção do mapa
  - Implementação do chão utilizando TileMap
  - Estruturação visual do cenário
  - Organização de obstáculos e ambientação

---

## Adriel Pereira Monteiro

GitHub:
:contentReference[oaicite:0]{index=0}

Responsável por:

- Gerenciamento de Inimigos (Spawner)
  - Sistema automático de geração de inimigos

- Sistema de Loot (Drops)
  - Probabilidade de drop de armas ao derrotar inimigos
  - Instanciação automática das armas no cenário

---

# 🕹️ Funcionalidades

- Movimentação do personagem
- Sistema de combate
- Sistema de armas
- Troca de armas
- Inimigos com perseguição
- Sistema de morte
- Sistema de loot
- Spawn automático de inimigos
- Ambientação pixel art
- Colisão em obstáculos
- Câmera dinâmica

---

# 🔫 Arsenal

O jogo possui 05 armas diferentes:

| Arma | Características |
|---|---|
| Pistol | Arma equilibrada |
| MachineGun | Alta cadência |
| Shotgun | Alto dano |
| Sniper | Longo alcance e dano elevado |
| RocketLauncher | Alto dano e projétil grande |

---

# 🧠 Tecnologias Utilizadas

- Godot 4
- GDScript
- Git
- GitHub

---

# 📁 Estrutura do Projeto

```bash
topdown-22/
│
├── prefabs/
│   ├── bullet.tscn
│   ├── enemy.tscn
│   └── pistol.tscn
│
├── scenes/
│   └── main.tscn
│
├── scripts/
│   ├── bullet.gd
│   ├── enemy.gd
│   ├── gun.gd
│   ├── player.gd
│   └── spawner.gd
│
├── sprites/
│   ├── Characters/
│   ├── Enemy/
│   ├── Enviroment/
│   └── Guns.png
│
└── project.godot
```

---

# 🌌 Assets Utilizados

Os assets do cenário foram baixados gratuitamente da plataforma:

:contentReference[oaicite:1]{index=1}

Utilizando versões free de assets pixel art.

---

# ▶️ Como Executar o Projeto

## 1. Clonar o repositório

```bash
git clone https://github.com/JoiceBsantos/godot-topdown-shooter.git
```

---

## 2. Abrir o projeto na Godot

- Abrir a Godot Engine 4
- Clicar em:
  - Import
- Selecionar a pasta do projeto
- Abrir o arquivo:

```bash
project.godot
```

---

## 3. Executar

Pressione:

```bash
F5
```

ou clique em:

```bash
Run Project
```

---

# 🎯 Objetivo Acadêmico

Projeto desenvolvido para fins acadêmicos na disciplina de **Game Development**, aplicando conceitos de:

- Game Design
- Programação Orientada a Objetos
- Física e Colisão
- Sistemas de Spawn
- Loot System
- Organização de Projeto
- Estruturação de Cena
- Pixel Art Game Development

---

# 📌 Repositório

:contentReference[oaicite:2]{index=2}
