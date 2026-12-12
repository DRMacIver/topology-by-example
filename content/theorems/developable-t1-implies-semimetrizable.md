---
name: 'Developable $T_1$ spaces are semimetrizable'
kind: implication
hypotheses: [developable, t1]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.Develop.semi
---
## Statement

Developable $T_1$ spaces are semimetrizable.

## Proof

Use the stars at level $n$ as $B_n(x)$. Membership is symmetric since
$y\in B_n(x)$ means that some member of the cover contains both $x$ and $y$.
The stars form a neighbourhood base by definition. $\blacksquare$
