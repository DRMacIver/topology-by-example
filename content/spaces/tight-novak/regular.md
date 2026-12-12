---
value: false
status: lean
lean: TopologyByExample.TightNovak.not_regularSpace
---
## Proof

Write $X$ for the [original space](../novak-space/index.md) and $Y$
for its refinement. Let $D$ denote the principal ultrafilters, which
are [countable and dense in both topologies](separable.md).

For $V$ open in $Y$, put $W=X\setminus\overline{D\setminus V}^{\,X}$.
Since the closure of a countable set is unchanged, $V\subseteq W$.
Also $W\cap D\subseteq V$. Density in $X$ and openness of $W$ in $X$
give
$$
W\subseteq\overline{W\cap D}^{\,X}
 =\overline{W\cap D}^{\,Y}\subseteq\overline V^{\,Y}.
$$
If $Y$ were regular, every point of a $Y$-open set $U$ would have a
$Y$-open neighbourhood $V$ with $\overline V^{\,Y}\subseteq U$.
The corresponding $W$ would be an $X$-open neighbourhood inside $U$.
Thus the topologies would coincide, contrary to
[countable tightness in $Y$](countable-tightness.md) and
[its failure in $X$](../novak-space/countable-tightness.md).
