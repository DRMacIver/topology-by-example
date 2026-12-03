---
name: Continuous images of separable spaces
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.countable_range
order: 3
---
## Statement

If $Y$ is a separable space and $f : Y \to X$ is continuous, then $f(Y)$ is countable.

## Proof

Let $D \subseteq Y$ be a countable dense subset. The set of countable ordinals in $f(D)$ is countable, so it has a countable upper bound $\beta < \omega_1$. The set $(\beta, \omega_1) = [\beta + 1, \omega_1] \setminus \{\omega_1\}$ is basic open in $X$ and disjoint from $f(D)$. Its preimage $f^{-1}((\beta, \omega_1))$ is open in $Y$ and disjoint from the dense set $D$, hence empty. Thus $f(Y) \subseteq [0, \beta] \cup \{\omega_1\}$, which is countable. $\blacksquare$
