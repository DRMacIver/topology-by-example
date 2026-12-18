---
name: Non-extremally-disconnected finite T₀ biconnected spaces are semiregular
kind: implication
hypotheses: [finite, t0, biconnected, ~extremally-disconnected]
conclusion: semiregular
status: lean
lean: TopologyByExample.FiniteT0.semiregularSpace_of_finite_t0_biconnected_not_ed
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) [biconnected](../properties/biconnected.md) space that is not [extremally disconnected](../properties/extremally-disconnected.md) is [semiregular](../properties/semiregular.md).

## Proof

In the specialization order (where open sets are upper sets), failure of extremal disconnectedness provides an element lying below two distinct maximal elements $a \neq b$. Because $X$ is finite and biconnected, its specialization order cannot be a chain and therefore has a star centre $p$. That centre cannot be a greatest element (otherwise $a = p = b$), so $p$ is the unique least element and every point $x \neq p$ is maximal. Thus each $\{x\}$ for $x \neq p$ is regular open, and the only open neighbourhood of $p$ is $X$ itself, which is regular open; hence $X$ is semiregular. $\blacksquare$
