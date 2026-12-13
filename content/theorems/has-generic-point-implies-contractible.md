---
name: Every space with a generic point is contractible
kind: implication
hypotheses: [has-generic-point]
conclusion: contractible
cross_ids:
  pi-base: [T000591]
status: lean
lean: TopologyByExample.HasGenericPoint.contractible
---
## Statement

Every space with a generic point is contractible.

## Proof

Let $p$ be generic. Put $H(0,x)=x$ and $H(t,x)=p$ for $0<t\le 1$.
For every nonempty open set $U$ the inverse image $H^{-1}(U)$ is
$$
([0,1]\times U)\cup ((0,1]\times X),
$$
which is open in $[0,1]\times X$. Thus $H$ is a homotopy from the identity
to the constant map at $p$. $\blacksquare$
