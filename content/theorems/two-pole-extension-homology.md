---
name: Two-pole extensions shift positive singular homology up one degree
kind: general
concerns:
  operators: [two-pole-extension]
  properties: [finitely-generated-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.TwoPoleExtension.shifted
---
## Statement

Let $S(X)$ be the [two-pole extension](../operators/two-pole-extension.md)
of $X$. For every commutative ring $R$ and every $n\ge 1$,
$$
H_{n+1}(S(X);R)\cong H_n(X;R).
$$

## Proof

The complements of the two poles are open and
[contractible](open-extension-contractible.md), and their intersection
is [homeomorphic to $X$](two-pole-extension-open-embedding.md).
The homology groups of both open sets vanish in degrees $n$ and $n+1$,
so the connecting map from $H_{n+1}(S(X);R)$ to $H_n(X;R)$ in the
Mayer–Vietoris sequence is an isomorphism. $\blacksquare$
