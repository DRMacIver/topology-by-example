---
name: 'Covering a compact section by the star of a subfamily'
kind: general
concerns:
  properties: [star-compact, star-lindelof]
status: lean
lean: TopologyByExample.StarCover.FamilyStar.compact_section
---
## Statement

Let $X$ be [star-compact](../properties/star-compact.md) or
[star-Lindelöf](../properties/star-lindelof.md), let $K\subseteq Y$ be
compact and let $\mathcal U$ be an open cover of $X\times Y$. There is
a finite or countable subfamily, respectively, whose union has star
containing $X\times K$.

## Proof

For each $x$ choose $A_x$ and $\mathcal F_x$ as in the
[compact section lemma](star-cover-compact-section.md).
Take a finite or countable set $S\subseteq X$ such that the star of
$\bigcup_{s\in S} A_s$ in the cover $(A_x)$ is $X$. Select all the
families $\mathcal F_s$ for $s\in S$.

For $(z,y)\in X\times K$, choose $x$ with $z\in A_x$ and
$a\in A_x\cap A_s$ for some $s\in S$. Some member of $\mathcal F_x$
contains both $(z,y)$ and $(a,y)$. Since $(a,y)$ also lies in a
member of $\mathcal F_s$, the star of the selected union contains
$(z,y)$. $\blacksquare$
