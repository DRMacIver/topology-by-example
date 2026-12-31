---
name: ω-bounded spaces with open orbits are R₀
kind: implication
hypotheses: [open-orbits, omega-bounded]
conclusion: r0
status: lean
lean: TopologyByExample.OpenOrbitsSpace.r0_of_omegaBounded
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

For any point $x$ the set $K=\overline{\{x\}}$ is compact by
ω-boundedness. Every chain of nonempty closed subsets of $K$ has
nonempty intersection by compactness, so Zorn's lemma gives a minimal
nonempty closed subset $F$ of $K$. Since $K$ is closed, the closure
in the whole space of each point of $F$ is exactly $F$.

Choose $p\in F$. Its orbit is an open neighbourhood of $p$ and hence
contains $x$, since $p\in\overline{\{x\}}$. A homeomorphism carrying
$p$ to $x$ takes $F=\overline{\{p\}}$ to $\overline{\{x\}}$. Thus
each point of $\overline{\{x\}}$ has the same closure as $x$, which
gives R₀. $\blacksquare$
