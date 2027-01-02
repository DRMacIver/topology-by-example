---
name: The homeomorphisms preserve the summands
order: 1
status: lean
lean: TopologyByExample.SharpGraphs.PrimeGraphSum.homeomorphisms
---
## Statement

The spaces $A_p$ are connected, have more than one point and are pairwise not homeomorphic. For every homeomorphism $f$ of $A_p$ other than the identity and every $x\in A_p$, the points
$x,f(x),\dots,f^{p-1}(x)$ are pairwise different and $f^p(x)=x$.

Every homeomorphism $f$ of $X$ satisfies $f(A_p)=A_p$ for all primes $p$. So the homeomorphisms of $X$ are exactly the unions of homeomorphisms of
the summands.

## Proof

The graph $A_p$ is [connected](../../../theorems/transversal-graph-no-cut-points.md). It has more than one point, since it has
[uncountably many homeomorphisms](../../quadratic-transversal-graphs/values/not-countable-homeomorphism-group.md).

By the description of the [homeomorphisms](../../quadratic-transversal-graphs/values/uniquely-homogeneous.md) of $A_p$, every homeomorphism $f$ of
$A_p$ satisfies $\pi_*(f(y))=\pi_*(y)+v$ for a vector $v$ that does not depend on $y$. The coordinate $\pi_*$ determines the points of $A_p$. Since $pv=0$, the map $f^p$ is the identity. Let $f$ be different from the identity.
Then $v\ne0$, and $nv\ne0$ for $0<n<p$. So $f^n(x)\neq x$ for these $n$ and all $x$. The points $x,\dots,f^{p-1}(x)$ are therefore
pairwise different.

By homogeneity $A_p$ has a homeomorphism other than the identity, and its order is $p$. All homeomorphisms of $A_q$ other than the identity have order $q$. So $A_p$ and $A_q$ are not homeomorphic for
$p\neq q$. The claim on $X$ follows from the theorem on [sums of pairwise nonhomeomorphic connected spaces](../../../theorems/sum-nonhomeomorphic-connected-pieces.md). $\blacksquare$
