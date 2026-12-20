---
value: true
status: lean
lean: TopologyByExample.MarkedLine.closed_retracts
---
Let $r:X\to X$ be a retraction. The [labels](results/labels.md)
are dense in $Y$, since every open neighbourhood in either copy
allows a basic product neighbourhood with only finitely many
restricted coordinates. Thus the marked line is dense in $X$.
We distinguish cases according to its image under $r$.

**Continuous images of the line.** For any continuous $f:\mathbb R\to X$,
the inverse image of $Y$ is both open and closed. For openness, the set
of half-integers $\mathbb Z+\tfrac12$ is closed in $X$ since it misses
all the markers. Around any parameter mapped into $Y$, take an interval
whose image misses the half-integers. Each open interval between
consecutive half-integers is clopen in their complement in $X$, since
its ordinary closure is a [closed interval in $X$](weak-hausdorff.md).
Connectedness now puts the whole image of the parameter interval in $Y$.

Consequently $f$ takes values either entirely on the line or entirely in
$Y$. In the latter case, project to $P$ and then to any coordinate $V$.
This gives a constant map since $V$ is
[countable and $T_1$](../../theorems/countable-t1-implies-totally-path-disconnected.md).
Thus $f$ lies in a single fibre over $P$. Each fibre has at most two
points and is discrete, so $f$ is constant.

**Bounded image on the line.** If $r$ is constant on the line then it
is constant on $X$, by density and the
[$T_1$ property](../../theorems/weak-hausdorff-implies-t1.md)
of [weak Hausdorff spaces](weak-hausdorff.md). Otherwise $r$ maps the
line to itself. Its image there is an ordinarily closed interval $I$,
since it is connected and is the fixed point set of the restriction.
If $I$ is bounded, it is closed in $X$. Density and continuity then
give $r(X)=I$.

**Unbounded image on the line.** Now $I$ contains a ray, so for every
$i$ one of the two sequences of markers with label $b_i$ consists
eventually of fixed points. The sequence converges to $b_i$ and,
by continuity, also to $r(b_i)$. A weak Hausdorff space is
[$k_2$-Hausdorff](../../theorems/weak-hausdorff-implies-k2-hausdorff.md)
and therefore has [unique sequential limits](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md).
Thus every label is fixed.

It remains to show that $r$ fixes $Y$. It takes $Y$ into $Y$, since
$Y$ is closed and contains the dense set of fixed labels. Suppose
$y\in Y$ has image $z\ne y$. In a copy of $P$ containing $y$, form a
closed set $C$ by fixing finitely many coordinates to their values
at $y$. If the projections of $y,z$ to $P$ differ, fix a coordinate
on which they differ. If they agree, $z$ is outside the chosen copy.
In either case also fix the coordinate given by one injective sequence
$\mathbb N\to V$. This allows at most one evaluation point in $C$.
Thus $C$ is closed on both copies, hence closed in $Y$, and misses $z$.

Every neighbourhood of $y$ in $Y$ contains a label in $C$, by the
finite coordinate property. But $r^{-1}(Y\setminus C)\cap Y$ is a
neighbourhood of $y$ containing no such label, a contradiction.
Hence $r(X)=I\cup Y$, closed because its complement is open on
the open line. $\blacksquare$
