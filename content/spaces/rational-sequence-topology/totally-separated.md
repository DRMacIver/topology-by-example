---
value: true
status: lean
lean: TopologyByExample.RationalSequence.instTotallySeparatedSpace
---
Let $x \ne y$ be points of $\mathbb{R}$. We find disjoint open sets $U \ni x$ and
$V \ni y$ with $U \cup V = \mathbb{R}$.

It suffices to find a set $U$, open and closed, with $x \in U$ and $y \notin U$,
and to take $V = \mathbb{R} \setminus U$.

- If $x$ is rational, let $U = \{x\}$: it is open, and closed since the space is
  [Hausdorff](t2.md).
- If $y$ is rational, let $U = \mathbb{R} \setminus \{y\}$, which is open and
  closed for the same reasons.
- If both are irrational, let $U = B(x, 0)$, which is
  [open and closed](results/basic-neighbourhoods-clopen.md); it does not contain $y$,
  since its only irrational point is $x$. $\blacksquare$

Being Hausdorff and [weakly locally compact](weakly-locally-compact.md), the space is
therefore zero-dimensional, since
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md)
and [totally separated spaces are totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
