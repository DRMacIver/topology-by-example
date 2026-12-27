---
name: 'An ultrafilter test for convergence in pseudocompact spaces'
kind: general
concerns:
  properties: [completely-regular, pseudocompact]
status: lean
lean: TopologyByExample.OpenClusters.convergence
---
## Statement

Let $X$ be completely regular and pseudocompact. Suppose an
ultrafilter $p$ contains open sets $U_n$, $n\in\mathbb N$, such
that $\bigcap_n\overline{U_n}$ has at most one point. Then $p$
converges in $X$.

## Proof

The finite intersections $V_n=\bigcap_{j\le n}U_j$ belong to $p$
and are nonempty. Their closures have a [common point](pseudocompact-open-intersection.md)
$x$, necessarily the only point common to all $\overline{U_n}$.

If some closed neighbourhood $C$ of $x$ did not belong to $p$,
its open complement would. Applying the same argument to the
nonempty open sets $V_n\setminus C$ gives a common closure point
outside the interior of $C$. This would give another point in
every $\overline{U_n}$. Thus all closed neighbourhoods of $x$
belong to $p$, giving convergence by regularity. $\blacksquare$
