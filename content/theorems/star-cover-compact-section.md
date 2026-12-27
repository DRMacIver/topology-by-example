---
name: 'A finite family around a compact vertical section'
kind: general
concerns:
  properties: [star-compact, strongly-star-compact, star-lindelof, strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.compact_section
---
## Statement

Let $\mathcal U$ be an open cover of $X\times Y$ and let $K\subseteq Y$
be compact. For each $x\in X$ there is an open neighbourhood $A_x$
of $x$ and a finite subfamily $\mathcal F_x$ of $\mathcal U$ such that
every $y\in K$ has an open neighbourhood $B$ in $Y$ for which
$A_x\times B$ lies in a member of $\mathcal F_x$.

## Proof

At every $(x,y)$ with $y\in K$, take an open rectangle about the point
inside a cover member. Choose finitely many of these rectangles whose
vertical sides cover $K$. Take the corresponding members as
$\mathcal F_x$ and the intersection of the horizontal sides as $A_x$,
using $X$ for the empty intersection. $\blacksquare$
