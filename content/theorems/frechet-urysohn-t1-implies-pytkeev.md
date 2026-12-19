---
name: Fréchet–Urysohn T₁ spaces have the Pytkeev property
kind: implication
hypotheses: [frechet-urysohn, t1]
conclusion: pytkeev
status: lean
lean: TopologyByExample.pytkeev_of_frechet
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$T_1$](../properties/t1.md) space has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Given $x\in\overline A\setminus A$, take a sequence in $A$ converging
to $x$. The range of each tail is infinite, since a finite set would
be closed and would have to contain $x$. Every neighbourhood of $x$
contains one of these ranges. $\blacksquare$
