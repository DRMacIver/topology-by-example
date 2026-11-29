---
name: Totally separated
status: lean
lean: TopologyByExample.RationalSequence.instTotallySeparatedSpace
order: 4
---
## Statement

For any two distinct points $x, y$ there are disjoint open sets $U \ni x$ and
$V \ni y$ with $U \cup V = \mathbb{R}$.

## Proof

It suffices to find a set $U$, open and closed, with $x \in U$ and $y \notin U$,
and to take $V = \mathbb{R} \setminus U$.

- If $x$ is rational, let $U = \{x\}$: it is open, and closed since the space is
  [Hausdorff](../t2.md).
- If $y$ is rational, let $U = \mathbb{R} \setminus \{y\}$, which is open and
  closed for the same reasons.
- If both are irrational, let $U = B(x, 0)$, which is
  [open and closed](basic-neighbourhoods-clopen.md); it does not contain $y$,
  since its only irrational point is $x$. $\blacksquare$
