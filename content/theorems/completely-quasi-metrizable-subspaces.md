---
name: Closed sets intersected with countable intersections of open sets
kind: general
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.of_inter
concerns:
  properties: [completely-quasi-metrizable]
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 22", note: "for all $\\Pi^0_2$ subspaces"}
---
## Statement

If $X$ is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md), then so is each subspace $S=F\cap\bigcap_n V_n$ with $F$ closed and each $V_n$ open.

## Proof

Fix a compatible Smyth-complete quasi-metric $d$. Let
$$r_n(x)=\inf(\{1\}\cup\{d(x,z):z\notin V_n\}).$$
Then $r_n$ is positive on $V_n$, zero outside, and
$r_n(x)-r_n(y)\le d(x,y)$. Put $a_n=1/r_n$ on $S$ and use the distance
$$d(x,y)+\sup_n\min\{1/(n+1),\max(0,a_n(y)-a_n(x))\}.$$
Each added term satisfies the triangle inequality, as does their supremum. Only finitely many terms matter at a fixed positive scale. For each such term the inequality for $r_n$ bounds the increase of $a_n$ near $x$ in the forward topology. Thus the topology is unchanged.

A forward Cauchy sequence has a symmetric limit for $d$ in $F$. For each $n$ the values of $a_n$ on a tail are bounded above, since any later increase is eventually smaller than $1/(n+1)$. The corresponding radii stay away from zero and converge to the radius of the limit by the two-sided distance bound. Thus the limit is in every $V_n$. Each reciprocal converges, and the caps tending to zero give symmetric convergence for the new distance. $\blacksquare$
