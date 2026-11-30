---
name: The deleted comb is not path connected
status: lean
lean: TopologyByExample.DeletedCombSpace.not_joined_top_origin
order: 4
---
## Statement

In the deleted comb $D = C \setminus \{(0, y) : 0 < y < 1\}$, no path joins
$(0, 1)$ to the origin.

## Proof

Let $\gamma : [0, 1] \to D$ be a path with $\gamma(0) = (0, 1)$, and let
$S = \{t : \gamma(t) = (0, 1)\}$. We show that $S = [0, 1]$; then
$\gamma(1) = (0, 1)$, which is not the origin.

The set $S$ is closed, since $\gamma$ is continuous and points are closed, and it
contains $0$. It is also open. Let $t \in S$. By continuity there is an interval
$J$, open in $[0, 1]$ and containing $t$, such that every point of $\gamma(J)$ has
second coordinate greater than $1/2$. The set $\gamma(J)$ is connected and lies in
$C$ above the base, so
[it lies in a single tooth](connected-sets-in-one-tooth.md): its points all have
the first coordinate $0$ of $\gamma(t) = (0, 1)$. The only point of $D$ with first
coordinate $0$ and positive second coordinate is $(0, 1)$, so $J \subseteq S$.
Since $[0, 1]$ is connected, $S = [0, 1]$. $\blacksquare$
