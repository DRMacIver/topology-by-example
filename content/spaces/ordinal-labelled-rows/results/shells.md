---
name: 'Positive support at an accumulation point'
status: lean
lean: TopologyByExample.Alpha.NoethTower.positive_of_rich
---
## Statement

Call $S\subseteq D$ *positive at* $p=(\delta,u)$ if
$f_p[S\cap D_\delta]$ meets infinitely many members of $\mathcal M$
in infinite sets.

Suppose every $q$ in a set $Q\subseteq E$ is an accumulation point
of $g[S]$, and $p$ is an accumulation point of $Q$.
Then $S$ is positive at $p$.

## Proof

Fix $m$. Choose $q\in Q$ different from $p$ in the interior of
$U_{p,m}\cap([0,\delta]\times K)$. This is possible since
$[0,\delta]$ is open. By the Hausdorff property choose $k$ so
that some neighbourhood of $q$ misses $U_{p,k}$. Intersecting with
the previous interior gives a neighbourhood containing infinitely
many points of $g[S]$ whose nodes have shell numbers strictly above
$m$ and at most $k$. Some shell in this finite range therefore
contains infinitely many nodes of $S$.

Thus infinitely many shells have infinite trace. The injective map
$f_p$ sends them into distinct reserved members, proving positivity.
$\blacksquare$
