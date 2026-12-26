---
name: "The Lindelöf degree of a finite lower Vietoris hyperspace"
kind: general
concerns: {properties: [lindelof]}
status: lean
lean: TopologyByExample.FiniteLower.lindelofDegree_eq
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ has the same Lindelöf degree as $X$. This degree is the least
infinite cardinal $\kappa$ such that every open cover has a subcover
of size at most $\kappa$.

## Proof

From an open cover $(U_i)$ of $X$ take the hit sets $(H(U_i))$.
The same sets of indices give subcovers, since covering all
singletons is necessary and sufficient for covering every
nonempty finite subset.

Conversely, from an open cover $(V_i)$ of the hyperspace take
$U_i=\{x:\{x\}\in V_i\}$. These traces are open because the
[singleton map](finite-lower-frechet-urysohn.md) is continuous.
Every $V_i$ is upward closed under inclusion, so once more the
same sets of indices give subcovers in both spaces. $\blacksquare$
