---
name: Compact T₀ spaces with open homeomorphism orbits are T₁
kind: implication
hypotheses: [compact, t0, open-orbits]
conclusion: t1
status: lean
lean: TopologyByExample.t1Space_of_compact_t0_openOrbits
---
## Statement

Every [compact](../properties/compact.md) [T₀](../properties/t0.md) space
with [open homeomorphism orbits](../properties/open-orbits.md)
is [T₁](../properties/t1.md).

## Proof

For any $x$, compactness and Zorn's lemma give a minimal nonempty closed
subset of $\overline{\{x\}}$. All of its points have that same closure,
so by T₀ it consists of a single point $y$. The orbit of $y$ is an open
neighbourhood of $y$ and hence contains $x$. Thus a homeomorphism
carries the closed singleton $\{y\}$ to $\{x\}$. $\blacksquare$
