---
name: Compact support for singular homology classes
kind: general
concerns:
  properties: [compact, acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.compact_support_singularHomology
---
## Statement

For any class in $H_n(X;R)$ over a commutative ring $R$ there is a
[compact](../properties/compact.md) subspace $K$ of $X$ such that
the class lies in the image of $H_n(K;R)\to H_n(X;R)$.

## Proof

Choose a cycle representing the class. Its finitely many simplices
have compact images, so their union $K$ is compact. The cycle lifts
to a chain in $K$. Inclusion of $K$ is injective on chains, since
distinct simplices stay distinct. Consequently the lifted chain
still has zero boundary. $\blacksquare$
