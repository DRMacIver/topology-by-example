---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_secondCountableTopology
---
## Proof

Let $\mathcal{B}$ be any base. For each $x \in \mathbb{R}$, the open set
$[x, x + 1)$ contains $x$, so some $B_x \in \mathcal{B}$ satisfies
$x \in B_x \subseteq [x, x + 1)$. Then $x = \min B_x$, so $x \mapsto B_x$ is
injective and $\mathcal{B}$ is uncountable. $\blacksquare$

Being separable and not second countable, the line is not metrizable (by
[separable-metrizable-implies-second-countable](../../theorems/separable-metrizable-implies-second-countable.md)).
(Both negative facts also follow from the non-normality of the
[Sorgenfrey plane](../sorgenfrey-plane/index.md).)
