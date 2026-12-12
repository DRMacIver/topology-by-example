---
name: Every space with a focal point is contractible
kind: implication
hypotheses: [has-focal-point]
conclusion: contractible
cross_ids:
  pi-base: [T000601]
status: lean
lean: TopologyByExample.HasFocalPoint.contractible
---
## Statement

Every space with a focal point is contractible.

## Proof

Let $p$ be focal. Put $H(t,x)=x$ for $0\le t<1$ and $H(1,x)=p$.
Every proper open set $U$ misses $p$, so $H^{-1}(U)=[0,1)\times U$ is open
in $[0,1]\times X$. Thus $H$ is a homotopy from the identity to the constant
map at $p$. $\blacksquare$
