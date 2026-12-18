---
name: Two-pole extensions preserve torsion-free homology
kind: transfer
operator: two-pole-extension
clauses:
  - [~arg1.torsion-free-homology, result.torsion-free-homology]
status: lean
lean: TopologyByExample.TwoPoleExtension.torsionFreeHomologySpace
lean_proof: "fun h ↦ @TopologyByExample.TwoPoleExtension.torsionFreeHomologySpace _ _ h"
---
## Statement

If $X$ has [torsion-free homology](../properties/torsion-free-homology.md), then so does
its [two-pole extension](../operators/two-pole-extension.md) $S(X)$.

## Proof

The zeroth homology group $H_0(S(X); \mathbb{Z})$ is free abelian on the path components
of $S(X)$ and is therefore torsion-free. By Mayer–Vietoris for the cover of $S(X)$ by two
[contractible open extensions](open-extension-contractible.md) meeting in
[a copy of $X$](two-pole-extension-open-embedding.md), $H_1(S(X); \mathbb{Z})$ embeds as
a subgroup of the free abelian group $H_0(X; \mathbb{Z})$ and is therefore torsion-free.
For every $n \ge 1$, $H_{n+1}(S(X); \mathbb{Z}) \cong H_n(X; \mathbb{Z})$ by the
[homology shift](two-pole-extension-homology.md), which is torsion-free by hypothesis.
$\blacksquare$
