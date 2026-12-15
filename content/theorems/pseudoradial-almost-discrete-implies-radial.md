---
name: A space that is pseudoradial and almost discrete is radial
kind: implication
hypotheses:
- pseudoradial
- almost-discrete
conclusion: radial
status: lean
lean: TopologyByExample.ForbiddenTriples.r5_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_3 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is pseudoradial](../properties/pseudoradial.md) and [is almost discrete](../properties/almost-discrete.md), then $X$ [is radial](../properties/radial.md).

## Proof

Let $p$ be the unique nonisolated point. For every $A\subseteq X$ we
have $\overline A\setminus A\subseteq\{p\}$, since an isolated point
outside $A$ has an open singleton missing $A$. If $x\in\overline A$
belongs to $A$, the constant sequence at $x$ suffices. Otherwise $A$
is not closed and $x=p$. Pseudoradiality gives a transfinite sequence
in $A$ converging to a point of $\overline A\setminus A$, which must
be $x$. $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is pseudoradial.
* [Appert space](../spaces/appert-space/index.md) is almost discrete and is not radial.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is pseudoradial and is not radial.
