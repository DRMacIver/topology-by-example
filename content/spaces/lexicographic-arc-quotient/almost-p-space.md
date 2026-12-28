---
value: true
status: lean
lean: TopologyByExample.LexicographicArcQuotient.almostP
---
First $F$ has empty interior. Otherwise take a nonempty open
$U\subseteq F$. If $U\setminus D$ were nonempty, it would be a
nonempty $G_\delta$ since $D$ is countable and $X$ is T₁.
It would have nonempty interior by the
[almost P property of $X$](../connected-lexicographic-cube-kappa/almost-p-space.md),
contrary to $U\subseteq\overline D$. Thus $U$ would be countable.
Each point of $U$ would then be a $G_\delta$ singleton in $X$ and
hence isolated, impossible in a nontrivial connected Hausdorff space.

Now the inverse image of a nonempty $G_\delta$ in $Q$ has nonempty
interior in $X$. Removing $F$ from this interior gives a nonempty open
set which is saturated, since all its points have singleton fibres.
Its image is a nonempty open subset of the given $G_\delta$.
$\blacksquare$
