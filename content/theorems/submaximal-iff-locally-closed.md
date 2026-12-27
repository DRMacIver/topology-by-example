---
name: Submaximality is equivalent to local closedness of every subset
kind: general
concerns:
  properties: [submaximal, t-d]
status: lean
lean: TopologyByExample.SubmaximalSpace.iff_locallyClosed
---
## Statement

A space $X$ is [submaximal](../properties/submaximal.md) if and only if
every subset of $X$ is *locally closed*, that is, an intersection of an open
set and a closed set.

## Proof

*If $X$ is submaximal.* Let $A\subseteq X$. The set
$U=A\cup(X\setminus\overline A)$ is dense, since its closure contains
both $\overline A$ and the complement of $\overline A$. Thus $U$ is open
and $A=U\cap\overline A$.

*If every subset is locally closed.* Write a dense set $D$ as $U\cap F$
with $U$ open and $F$ closed. Then $F$ contains $\overline D=X$, so
$D=U$ is open. $\blacksquare$
