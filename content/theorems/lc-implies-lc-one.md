---
name: A space that is $LC$ is $LC^1$
kind: implication
hypotheses:
- lc
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.a5_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

Let $U$ be a neighbourhood of $x$. Choose a neighbourhood $W\subseteq U$
of $x$ and a homotopy $H\colon W\times[0,1]\to U$ from the inclusion to
a constant map. Since [$LC$ implies local path connectedness](lc-implies-locally-path-connected.md),
there is a path connected neighbourhood $V$ of $x$ inside $W$.

For a path $p$ in $V$ from $a$ to $b$, consider the map
$(s,t)\mapsto H(p(s),t)$ on the unit square. The bottom edge maps to
$p$. The route up the left edge, across the top and down the right
edge maps to a path depending only on $a$ and $b$, since the top edge
maps to a point. Give each of these three edges a third of the time.
Straight-line interpolation in the square between the two routes
fixes the bottom corners. Composing with the map to $U$ thus gives a
homotopy relative to the endpoints from $p$ to the same path for every
choice of $p$ from $a$ to $b$. Hence any two such paths are homotopic
in $U$ relative to their endpoints. $\blacksquare$
