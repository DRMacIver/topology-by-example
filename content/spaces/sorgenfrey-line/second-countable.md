---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_secondCountableTopology
---
## Proof

We show that every base $\mathcal{B}$ of $\mathbb{S}$ is uncountable. For each
$x \in \mathbb{R}$ the open set $[x, x + 1)$ contains $x$, so there is
$B_x \in \mathcal{B}$ with $x \in B_x \subseteq [x, x + 1)$. Then
$x = \min B_x$. Hence $x$ is determined by $B_x$, the map $x \mapsto B_x$ is
injective, and $\mathcal{B}$ is uncountable. $\blacksquare$

Being separable and not second countable, the line is not metrizable, since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
