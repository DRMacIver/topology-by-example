---
value: true
status: lean
lean: instance
---
Let $A$ be any subset of the tree, covered by open sets. For each
$x\in A$ choose a box $B(x,a,b,F)$ inside a member of the cover.
In the [metrizable coordinates](submetrizable.md) the larger box
$B(x,a,b,\emptyset)$ is open in the image of the tree. It restricts
the height to an open interval and the signs of finitely many coordinates.

The coordinate space $\mathbb R\times\mathbb R^{\mathbb N}$ is
second countable, so the image of $A$ is
[Lindelöf](../../theorems/second-countable-implies-hereditarily-lindelof.md). Countably many of the larger boxes
therefore cover $A$. The corresponding original boxes miss at most
countably many points of $A$, all in the union of their exceptional
sets. Take their chosen cover members and one further member for
each missed point. $\blacksquare$
