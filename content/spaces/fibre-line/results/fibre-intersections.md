---
name: Intersections of a locally finite family with fibres
order: 2
status: lean
lean: TopologyByExample.FibreLine.almost_all_finite
---
## Statement

Given a locally finite family of subsets of the
[line with uncountable fibres](../index.md), only countably many
fibres meet infinitely many members.

## Proof

At each $(x,0)$ choose a basic neighbourhood $P((x,0),V)$ meeting
only finitely many members of the family. Every fibre $F_y$ for
$y\in V\setminus\{x\}$ lies in this neighbourhood. Thus the
exceptional coordinates form a discrete subspace of the usual
real line and are countable. $\blacksquare$
