---
name: Split order over the lexicographic continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SplitLexicographicContinuum.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.SplitLexicographicContinuum.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SplitLexicographicContinuum.nontrivial}
lean:
  type: TopologyByExample.SplitLexicographicContinuum.Space
  module: TopologyByExample.Spaces.SplitLexicographicContinuum
forms:
  subject: the split order over the lexicographic continuum
---
## Definition

Let $\kappa$ be the least cardinal with $2^\kappa>\mathfrak c$.
Identify each adjacent pair in the lexicographically ordered
binary cube $\{0,1\}^\kappa$ to obtain the
[connected lexicographic cube](../connected-lexicographic-cube-kappa/index.md)
$K$.

Replace each $x\in K$ by two consecutive points $x^-<x^+$. Thus
$x^+<y^-$ whenever $x<y$ in $K$. Give this ordered set the
order topology.

## Description

The [complete order](complete-linearly-orderable.md) gives a
[compact space](compact.md). Its [density is at most
$\mathfrak c$](density-at-most-c.md), yet its [weight exceeds
$\mathfrak c$](weight-at-most-c.md). The pairs $x^-,x^+$ force a
different basic open set for each point of $K$.
