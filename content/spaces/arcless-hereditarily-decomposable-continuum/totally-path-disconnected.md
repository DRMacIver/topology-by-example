---
value: true
status: lean
lean: instance
---
Each $D_n$ meets every nondegenerate subcontinuum of $X_n$.
For $D_0$, this follows because every nondegenerate subcontinuum of
$I$ contains an interval with a rational point. Suppose it holds for
$D_n$. A nondegenerate subcontinuum of $X_{n+1}$ either lies in one
inserted interval or has nondegenerate projection to $X_n$.
In the first case its height image contains a rational. In the second,
its projection meets $D_n$, and the
[sine-fibre crossing property](../../theorems/sine-resolution-atomicity.md)
puts an entire inserted interval inside it. This proves the assertion
for $D_{n+1}$.

A path in $X_{n+1}$ with nonconstant projection would have a
nondegenerate compact connected image in $X_n$, meeting $D_n$ at
some $a$. Forgetting all height coordinates except the one indexed by
$a$ gives a path in the radial resolution at $a$. The
[path obstruction](../../theorems/sine-resolution-path-obstruction.md)
forces its projection to stay at $a$, a contradiction.
Thus every path in $X_{n+1}$ projects constantly to $X_n$.

For a path in $M$, its $n$th coordinate is the projection under $p_n$
of its $(n+1)$st coordinate path. Every coordinate is therefore constant,
and so is the path. $\blacksquare$
