---
name: The Pytkeev property passes to subspaces
kind: general
concerns: {properties: [pytkeev]}
status: lean
lean: TopologyByExample.PytkeevSpace.of_embedding
---
## Statement

If $X$ embeds in a space $Y$ with the
[Pytkeev property](../properties/pytkeev.md), then $X$ has the
Pytkeev property.

## Proof

Identify $X$ with its image. For $A\subseteq X$ any point of
$\overline A^X\setminus A$ also belongs to $\overline A^Y\setminus A$.
The witnessing infinite subsets of $A$ in $Y$ work in $X$, since
each neighbourhood in $X$ contains the intersection of $X$ with a
neighbourhood in $Y$. $\blacksquare$
