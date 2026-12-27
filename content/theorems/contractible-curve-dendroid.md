---
name: Every contractible curve is a dendroid
kind: general
concerns:
  properties: [compact, nondegenerate, contractible, metrizable, dim-at-most-one, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.of_contractible
---
## Statement

Every nondegenerate compact contractible metric space of dimension
at most one is a [dendroid](dendroid-endpoints-exist.md).

## Proof

Contractibility gives path connectedness and hence arc connectedness
in a metric space. It remains to prove hereditary unicoherence.

Suppose the intersection of two subcontinua $A,B$ splits into
disjoint nonempty closed sets $P,Q$. Choose a continuous real function
$u$ taking values $0$ on $P$ and $1$ on $Q$. The function equal to
$\exp(2\pi i u)$ on $A$ and $1$ on $B$ is continuous on $A\cup B$.
It [extends to the space](circle-extension-dimension-one.md) and
lifts to a continuous real function $v$ by contractibility, with
the same exponential convention.

Now $v-u$ is integer-valued on $A$ and $v$ is integer-valued on
$B$, so each is constant there. This would make $u$ constant on
$A\cap B$, a contradiction. $\blacksquare$
