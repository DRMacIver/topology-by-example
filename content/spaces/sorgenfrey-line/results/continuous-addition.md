---
name: Addition is continuous
status: lean
lean: TopologyByExample.SorgenfreyLine.instContinuousAdd
order: 5
---
## Statement

The map $\mathbb{S} \times \mathbb{S} \to \mathbb{S}$, $(x, y) \mapsto x + y$, is
continuous, where $\mathbb{S} \times \mathbb{S}$ carries the product topology.

## Proof

Let $x, y \in \mathbb{R}$, and let $N$ be a neighbourhood of $x + y$ in
$\mathbb{S}$. It contains a basic interval $[a, b)$ with $a \le x + y < b$, and
hence the interval $[x + y, x + y + \varepsilon)$, where
$\varepsilon = b - (x + y) > 0$. The set
$[x, x + \varepsilon/2) \times [y, y + \varepsilon/2)$ is an open neighbourhood
of $(x, y)$ in $\mathbb{S} \times \mathbb{S}$. If $(x', y')$ lies in it, then
$x + y \le x' + y' < x + y + \varepsilon$, so $x' + y' \in N$. Hence addition is
continuous at $(x, y)$. $\blacksquare$

In particular, for each $c \in \mathbb{R}$ the translation $x \mapsto x + c$ is
continuous on $\mathbb{S}$, being the composite of the continuous map
$x \mapsto (x, c)$ and addition. Its inverse is the translation $x \mapsto x - c$,
so every translation is a homeomorphism of $\mathbb{S}$ onto itself.
