---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
---
Let $x \ne y$ be points of $X$. We find disjoint open sets $U \ni x$ and
$V \ni y$ with $U \cup V = X$.

It suffices to find a set $W$, open and closed, containing exactly one of $x$
and $y$; then $W$ and $X \setminus W$ will do. Every singleton is closed, since
the space is [Hausdorff](t2.md).

- If $x$ is a natural number, let $W = \{x\}$, which is open.
- If $y$ is a natural number, let $W = X \setminus \{y\}$.
- If both are indices, say $x < y$ after exchanging the roles of $x$ and $y$,
  let $W = D_x$, which is [open and closed](results/basic-sets-compact-clopen.md) and
  contains $x$ but not $y$. $\blacksquare$

Being Hausdorff and [weakly locally compact](weakly-locally-compact.md), the space is
therefore zero-dimensional, since
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md)
and [totally separated spaces are totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
