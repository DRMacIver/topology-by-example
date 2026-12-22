---
name: Fundamental groups of cocountable copies
kind: general
concerns:
  operators: [cocountable-copies]
  properties: [finite-fundamental-group, torsion-free-fundamental-group, finitely-generated-fundamental-group, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CocountableCopies.fundamental
---
## Statement

The central inclusion $c:X\to E(X)$ into the space of
[cocountable copies](../operators/cocountable-copies.md) induces an
isomorphism $\pi_1(X,x)\to\pi_1(E(X),c(x))$ for every $x\in X$.

## Proof

Forgetting the index [takes paths and homotopies to continuous maps](cocountable-copies-projection.md),
since the interval and square are separable. This proves injectivity.

Given a loop $p$ at $c(x)$, project it to $X$ and lift the result back
to the central copy. The new loop is homotopic to $p$ relative to the
endpoints. Use $p$ until the last instant, then switch to the new loop.
At that instant continuity follows because any open set containing
a central point contains all its outer mates. This proves surjectivity.
$\blacksquare$
