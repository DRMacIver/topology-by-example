---
value: true
status: lean
lean: TopologyByExample.MarkedLineSquare.closed_retracts
---
Let $r:X\to X$ be a retraction. First consider its restriction to
the line. The inverse image of $Y$ on the line is closed, and
it is also open. Indeed the half-integers form a closed set of
$X$ missing $Y$ and all markers. Around any parameter mapped into
$Y$ there is an interval whose image misses the half-integers.
Each open interval between consecutive half-integers is clopen in
their complement in $X$, since
[bounded closed intervals are closed in $X$](weak-hausdorff.md).
By connectedness the parameter interval maps entirely into $Y$.

It follows that $r$ takes the line into $Y$ or into the line.
In the former case the restriction is constant since $Y$ is
[countable and $T_1$](../../theorems/countable-t1-implies-totally-path-disconnected.md).
Density of the line makes $r$ constant, since the
[weak Hausdorff](weak-hausdorff.md) space $X$ is
[$T_1$](../../theorems/weak-hausdorff-implies-t1.md).

Otherwise the image of the restriction is an ordinarily closed
interval $I$. It is connected, and it is the fixed point set of a
continuous self-map of the real line. If $I$ is bounded then it is
closed in $X$, so density of the line gives $r(X)=I$.

If $I$ is unbounded it contains a ray. For each $i$, one of the
sequences $\pi(i,n)$ and $-\pi(i,n)$ thus consists eventually of
fixed points. It converges to $b_i$ and hence also to $r(b_i)$.
By [uniqueness of sequential limits](index.md), $b_i$ is fixed.
Since these are all points of $Y$, the range of $r$ is $I\cup Y$,
whose complement is open on the open line. $\blacksquare$
