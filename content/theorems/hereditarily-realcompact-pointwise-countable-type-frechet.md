---
name: Hereditarily realcompact spaces of pointwise countable type are Fréchet–Urysohn
kind: implication
hypotheses: [hereditarily-realcompact, pointwise-countable-type]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_realcompact_type
lean_proof: "@TopologyByExample.Alpha.frechet_of_realcompact_type X t h1 h2"
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

For $x\in\overline A$ take an ultrafilter $p$ converging to $x$ and
containing $A$. By the [proof for $\alpha_3$](hereditarily-realcompact-pointwise-countable-type-alpha-3.md)
there are decreasing sets $B_n\in p$ such that every neighbourhood
of $x$ contains some $B_n$. Choose $x_n\in B_n\cap A$. Every
neighbourhood of $x$ contains a tail of this sequence. $\blacksquare$
