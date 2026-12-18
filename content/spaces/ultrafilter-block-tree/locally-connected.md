---
value: true
status: lean
lean: instance
---
Let $U$ be open and $x\in U$. Take $x$ and all its siblings in $U$,
then repeatedly add all children in $U$ of the points already taken.
Call the resulting set $V$.

Whenever $V$ meets $B(y,b)$, either $y\in V$ or $x$ is a child in
that block. In either case $V$ contains every child in $U$ of that
block, so $V$ is open.

A separation of $V$ cannot split two points in a common block. Indeed,
both sides are open in the tree, so each would contain the children
indexed by a member of $\mathcal F$ in that block. Those two index sets
must meet. Thus all initial points are on the same side as $x$, and
induction puts every subsequent point there too. $\blacksquare$
