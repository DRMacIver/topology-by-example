---
name: Approximating the identity of a dendroid by nullhomotopic idempotents
kind: general
concerns:
  properties: [compact, metrizable, contractible]
status: lean
lean: TopologyByExample.Dendroids.id_mem_closure
---
## Statement

For a [dendroid](dendroid-endpoints-exist.md) $X$, the identity
lies in the compact-open closure of the nullhomotopic idempotents
in $C(X,X)$.

## Proof

Choose a compatible metric on $X$. The compact-open topology agrees
with uniform convergence since $X$ is compact. Apply
[endpoint avoidance](dendroid-endpoint-avoidance.md) with
arbitrarily small displacement. $\blacksquare$
