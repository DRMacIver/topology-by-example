---
name: A space that is basically disconnected is strongly zero-dimensional
kind: implication
hypotheses:
- basically-disconnected
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.f2_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $A$ and $B$ be disjoint zero sets of continuous real functions
$f$ and $g$, respectively. The set $U=\{x : |f(x)|<|g(x)|\}$ is the
cozero set of the continuous function $\max\{|g|-|f|,0\}$.
Thus $\overline{U}$ is open as well as closed. It contains $A$, since
$g$ is nonzero there, and lies in the closed set $\{x : |f(x)|\le |g(x)|\}$,
which misses $B$. $\blacksquare$
