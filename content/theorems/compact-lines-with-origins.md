---
name: 'Compact sets in a family of lines with common limits'
kind: general
concerns:
  properties: [coherent]
status: lean
lean: TopologyByExample.Alpha.OriginLines.isCompact_iff
---
## Statement

For a point $x$ of a space $X$, construct the
[family of lines $Y_x$](alpha-lines-with-origins.md), allowing $X$
to be arbitrary. A subset $K$ of $Y_x$ is compact if and only if
both of the following hold.

- Every trace $K_b$ is compact in the usual real topology.
- For every nonempty open $U\subseteq Y_x$, the set $K\setminus U$
  meets only finitely many lines.

## Proof

*Necessity.* Each line is closed since its complement omits only one index.
An ordinary open subset of this line together with all the other
lines is open in $Y_x$, so the induced topology is the usual one.
Thus compactness implies the first condition.

Given a nonempty open $U$, adjoining one whole line to $U$
preserves openness. These enlargements form an open cover of $K$.
If $K$ is compact, finitely many suffice, giving the second condition.

*Sufficiency.* Suppose both conditions hold. If $K$ is empty it is
compact. Otherwise choose
one member of an open cover that meets $K$. The uncovered part lies
on finitely many lines. The whole trace of $K$ on each such line has
a finite subcover by the first condition. Together these and the
chosen member cover $K$.
$\blacksquare$
