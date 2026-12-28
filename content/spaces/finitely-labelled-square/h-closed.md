---
value: true
status: lean
lean: TopologyByExample.LabelSquare.hClosed
---
The refined topology contains the usual Hausdorff topology.
Every point $p\in V$ belongs to the closure of $P(V,F)$.
Indeed, for any ordinary open neighbourhood $W$ of $p$, the set
$V\cap W$ contains a point above the bottom edge with label
$F\cup L(p)$. This point belongs to both $P(V,F)$ and
$P(W,L(p))$.

Given an open cover, choose at each point $p$ a basic
neighbourhood $P(V_p,L(p))$ inside a member of the cover.
By compactness of the ordinary square, finitely many of the
$V_p$ cover. The corresponding cover members have closures
covering the square. $\blacksquare$
