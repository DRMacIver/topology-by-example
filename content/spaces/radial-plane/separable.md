---
value: true
status: lean
lean: TopologyByExample.RadialPlane.separableSpace
---
Let $D_1, D_2 \subseteq \mathbb{R}$ be dense; we show that $D_1 \times D_2$ is dense, and take
$D_1 = D_2 = \mathbb{Q}$. For $y \in D_2$, the horizontal line at height $y$ is
[continuous](results/lines-continuous.md), so it maps the closure $\mathbb{R}$ of $D_1$ into the
closure of $D_1 \times D_2$: the closure contains $\mathbb{R} \times \{y\}$. Then for each
$x$, the vertical line $y \mapsto (x, y)$ maps $D_2$ into the closure of $D_1 \times D_2$, by
the first step, and so, being continuous, maps the closure $\mathbb{R}$ of $D_2$ into it; so the
closure contains $\{x\} \times \mathbb{R}$. $\blacksquare$
