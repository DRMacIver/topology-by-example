---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses.irrPlane_cdh
---
Write $Q=\mathbb Q^2$. Given countable dense sets $A,B$ in the complement
of $Q$, both are dense in the plane. Match the two colours $Q,A$ to $Q,B$
by a back-and-forth construction.

At each step take the first unmatched point in the source or target,
alternating sides. A small open ball about its current image avoids the
finitely many images already fixed and contains an unused point of the
required colour. A homeomorphism supported in the ball moves the image
to that point. For a step in the other direction apply this argument to
the inverse.

Choose the balls small enough that both the homeomorphism and its inverse
change uniformly by less than $2^{-n}$ at step $n$. This is possible by
continuity of the current inverse at the centre of the ball. The uniform
limits are mutual inverses, and each individual match is eventually
constant. The resulting homeomorphism preserves $Q$ and takes $A$ onto
$B$, so its restriction gives the required map. $\blacksquare$
