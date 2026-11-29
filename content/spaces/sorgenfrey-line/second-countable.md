---
value: false
status: proved
---
## Proof

Let $\mathcal{B}$ be any base. For each $x \in \mathbb{R}$, the open set
$[x, x + 1)$ contains $x$, so some $B_x \in \mathcal{B}$ satisfies
$x \in B_x \subseteq [x, x + 1)$. Then $x = \min B_x$, so $x \mapsto B_x$ is
injective and $\mathcal{B}$ is uncountable. $\blacksquare$

Being separable and not second countable, the line is not metrizable (derived
via [separable-metrizable-implies-second-countable](../../theorems/separable-metrizable-implies-second-countable.md)).
(Mathlib's `Counterexamples.SorgenfreyLine` also proves both negative facts.)
