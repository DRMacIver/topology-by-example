---
name: 'Covering a compact section by the star of a set of points'
kind: general
concerns:
  properties: [strongly-star-compact, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.PointStar.compact_section
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
or [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
and suppose $Y$ has a finite or countable dense set, respectively.
For a compact $K\subseteq Y$ and an open cover of $X\times Y$, there
exists a finite or countable set of points of $X\times Y$, respectively,
whose star contains $X\times K$.

## Proof

Let $D$ be the dense set in $Y$. For each $x$ take the neighbourhood
$A_x$ given by the [compact section lemma](star-cover-compact-section.md).
Choose a finite or countable set $P\subseteq X$ whose star for the
cover $(A_x)$ is $X$. Take $P\times D$.

For $(z,y)\in X\times K$, choose $x$ with $z\in A_x$ and
$P\cap A_x\ne\varnothing$. Some open neighbourhood $B$ of $y$ in
$Y$ satisfies $A_x\times B\subseteq U$ for a cover member $U$.
Since $D$ meets $B$, the set $U$ contains $(z,y)$ and meets $P\times D$. $\blacksquare$
