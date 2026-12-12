---
value: true
status: lean
lean: TopologyByExample.Spaces.GapGrid.refined_abelian
---
The original order can be read off from the refined topology. We have
$x\le y$ precisely when each neighbourhood of $x$ contains all but finitely
many points of some neighbourhood of $y$. In the forward direction use
$\uparrow y\subseteq\uparrow x$.

Conversely, if the horizontal comparison fails, increasing the vertical
coordinate of $y$ by any integer at least two gives infinitely many points
of $\uparrow y\setminus\uparrow x$. If the vertical comparison fails,
increase the horizontal coordinate instead. In either case every
neighbourhood of $y$ has infinitely many points outside $\uparrow x$.

Every homeomorphism thus preserves the order in both directions, and
every order automorphism preserves the basic neighbourhoods with finite
deletions. The homeomorphisms are therefore precisely the translations,
as for the [original grid](../gap-grid/uniquely-homogeneous.md). Translations
commute by commutativity of addition in each coordinate. $\blacksquare$
