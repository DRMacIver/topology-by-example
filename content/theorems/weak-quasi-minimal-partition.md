---
name: Weak quasi-minimality for partition topologies
kind: general
concerns:
  properties: [finite, t0, indiscrete, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.weak_partition_iff
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Let $(B_i)_{i\in I}$ partition an infinite set $X$ into nonempty
blocks. Give $X$ the topology of all unions of blocks. Suppose $X$
is neither [T₀](../properties/t0.md) nor [indiscrete](../properties/indiscrete.md).
Write $\kappa=|X|$. Then $X$ embeds in every subspace of size $\kappa$
if and only if
$$
|I|=\operatorname{cf}(\kappa)<\kappa,\qquad |B_i|<\kappa\quad(i\in I).
$$

## Proof

*Necessity.* The blocks are exactly the classes of indistinguishable
points, so the conclusion follows by [counting those classes](weak-quasi-minimal-classes.md).

*Sufficiency.* In any subset of size $\kappa$ we can
[fit a copy of every block](singular-copy-partition.md), sending
distinct blocks into distinct blocks. This injection is an embedding
since the open sets in its image are precisely the unions of the
traces of the target blocks. $\blacksquare$
