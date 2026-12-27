---
name: Lindelöf P-spaces have the γ property
kind: implication
hypotheses: [lindelof, p-space]
conclusion: gamma-space
status: lean
lean: TopologyByExample.PSpace.omegaGamma
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md)
has the [Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

Choose a countable $\omega$-subcover $\mathcal V$, using
[ω-Rothberger selection](lindelof-p-space-implies-omega-rothberger.md).
For each point $x$, the intersection $O_x$ of those members of $\mathcal V$
containing $x$ is open by the P-space property. By Lindelöfness,
countably many $O_{x_i}$ cover the space.

Choose $V_n\in\mathcal V$ containing $x_0,\ldots,x_n$, repeating points
if necessary in a finite list. A point in $O_{x_i}$ belongs to $V_n$
for all $n\ge i$. No proper set can be selected infinitely often,
so the selected sets form a $\gamma$-cover. $\blacksquare$
