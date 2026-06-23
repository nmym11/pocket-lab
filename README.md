# Pocket Lab — 口袋实验室

基于HTML5的交互式科学探索平台

## 项目概述

Pocket Lab 是一个面向青少年的互动科普平台，包含物理、化学、生物三大实验室，共6个原创互动科普展项。

## 技术栈

- React 18 + TypeScript, Vite 5, TailwindCSS 3, React Router 6
- Framer Motion 11, Zustand 4
- Canvas API, Web Audio API

## 快速开始

```bash
cd pocket-lab
npm install
npm run dev
```

访问 http://localhost:5173

## 6个互动展项

1. 过冷水实验 — 点击瓶身触发结晶，观察过冷水瞬间冰冻
2. 重力迷宫 — 拖放天体扭曲时空网格，发射弹球穿越引力场
3. 元素合成大爆炸 — 拖拽元素入烧杯，触发化学反应视觉效果
4. pH侦探 — 滴加紫甘蓝试剂检测液体酸碱度，分类挑战
5. 病毒追击战 — WASD操控白细胞，点击发射抗体消灭病原体
6. DNA拼图工厂 — 碱基配对拼图，突变模式挑战

## 路由

| 路径 | 页面 |
| :--- | :--- |
| `/` | 首页 — 未来科学馆大厅 |
| `/physics` | 物理实验室 |
| `/physics/supercooling` | 过冷水实验 |
| `/physics/gravity-maze` | 重力迷宫 |
| `/chemistry` | 化学实验室 |
| `/chemistry/synthesis` | 元素合成大爆炸 |
| `/chemistry/ph-detective` | pH侦探 |
| `/biology` | 生物实验室 |
| `/biology/virus-battle` | 病毒追击战 |
| `/biology/dna-puzzle` | DNA拼图工厂 |
| `/encyclopedia` | 科学图鉴 |
| `/achievements` | 成就墙 |

## 设计理念

看见科学 → 触碰科学 → 操控科学 → 理解科学 → 记住科学
