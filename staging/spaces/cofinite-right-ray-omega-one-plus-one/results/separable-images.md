---
name: Continuous images of separable spaces
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.countable_range
order: 3
---
## Statement

If $Y$ is separable and $f:Y\to X$ continuous, then $f(Y)$ is countable.

## Proof

Take a countable dense set $D\subseteq Y$. The countable ordinals in $f(D)$ have some countable upper bound $\beta$. The open set $(\beta,\omega_1)=[\beta+1,\omega_1]\setminus\{\omega_1\}$ misses $f(D)$. Its open preimage misses $D$ and therefore is empty. Thus $f(Y)\subseteq[0,\beta]\cup\{\omega_1\}$, a countable set. $\blacksquare$
