---
name: R₁ spaces are quasi-sober
kind: implication
hypotheses: [r1]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.quasiSober_of_r1
---
## Statement

Every [R₁](../properties/r1.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set and fix $x\in F$.
If some $y\in F$ lay outside $\overline{\{x\}}$, then $x$ and $y$
would be topologically distinguishable. By R₁ they would have disjoint
open neighbourhoods. Their intersections with $F$ would be disjoint
nonempty relatively open sets, contradicting irreducibility.
Thus $F=\overline{\{x\}}$. $\blacksquare$
