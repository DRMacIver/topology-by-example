---
name: Fréchet–Urysohn $T_1$ spaces have the Reznichenko property
kind: implication
hypotheses: [frechet-urysohn, t1]
conclusion: reznichenko
status: lean
lean: TopologyByExample.ReznichenkoSpace.of_frechet
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$T_1$ space](../properties/t1.md) has the
[Reznichenko property](../properties/reznichenko.md).

## Proof

Let $x\in\overline A\setminus A$ and take a sequence of points of
$A$ converging to $x$. Its range is infinite, since a finite range
would be closed and would have to contain $x$. Choose countably
many distinct points of the range. Their singletons are disjoint
and every neighbourhood of $x$ meets all but finitely many of them. $\blacksquare$
