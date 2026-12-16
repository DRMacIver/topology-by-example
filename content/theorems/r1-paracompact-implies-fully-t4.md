---
name: Paracompact $R_1$ spaces are fully T₄
kind: implication
hypotheses: [r1, paracompact]
conclusion: fully-t4
status: lean
lean: TopologyByExample.fullyT4_of_r1_paracompact
cross_ids:
  pi-base: [T000170]
---
## Statement

Every [paracompact](../properties/paracompact.md) [$R_1$](../properties/r1.md)
space is [fully T₄](../properties/fully-t4.md).

## Proof

Suppose each point of a closed set $A$ has an open neighbourhood whose
closure misses a set $B$. Add the complement of $A$ to these neighbourhoods
and take a locally finite open refinement. The union of the members meeting
$A$ covers $A$, and its closure misses $B$ since local finiteness makes the
closure of the union equal to the union of the closures. Thus $A$ and $B$
have disjoint open neighbourhoods.

Apply this first with $B$ a single point outside $A$. The hypothesis holds
by $R_1$, since $A$ distinguishes its points from that point. Thus each
point outside $A$ has an open neighbourhood whose closure misses $A$.
Applying the argument again to any closed subset of the complement of $A$
and to $A$ gives normality. Now [normal paracompact spaces are fully T₄](normal-paracompact-implies-fully-t4.md).
$\blacksquare$
