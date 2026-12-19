---
name: Pseudonormal Lindelöf D-spaces are paracompact
kind: implication
hypotheses: [pseudonormal, lindelof, van-douwen-d-space]
conclusion: paracompact
status: lean
lean: TopologyByExample.MinimalSeparation.paracompact_of_vanDouwen
lean_proof: "@TopologyByExample.MinimalSeparation.paracompact_of_vanDouwen X t h1 h2 h3"
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [paracompact](../properties/paracompact.md).

## Proof

Fix $x\in X$ and put $C=\overline{\{x\}}$. Assign the neighbourhood
$X$ to each point of $C$ and $X\setminus C$ to each point outside $C$.
A closed discrete set whose assigned neighbourhoods cover $X$ must
meet $C$. Any point $y$ of this intersection is closed in $X$, so
$\overline{\{y\}}=\{y\}$. The
[countable class criterion](countable-minimal-specialisations-paracompact.md)
applies. $\blacksquare$
