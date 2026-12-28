---
name: Weak compact-boundedness suffices at finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, weakly-compact-bounded]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_weakly
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [compact-bounded](../properties/compact-bounded.md).

## Proof

Let $(U_n)$ be nonempty open sets. The space has
[finitely many irreducible components](finite-regular-open-algebra.md).
For each such component $Z$ put
$$
V_n=\bigcap\{U_i:i<n,\ U_i\cap Z\ne\emptyset\},
$$
taking $V_n=X$ when the family is empty. Each $V_n$ is open and
meets $Z$, since in the hyperconnected subspace $Z$ any finitely
many nonempty open sets have nonempty intersection.

Some compact set $K_Z$ meets infinitely many $V_n$, hence all of
them since they decrease. Thus it meets every $U_i$ meeting $Z$.
The union of the finitely many $K_Z$ is compact and meets every
$U_i$, since the components cover $X$. $\blacksquare$
