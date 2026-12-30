---
name: The Pytkeev property passes to subspaces
kind: general
concerns: {properties: [pytkeev]}
status: lean
lean: TopologyByExample.Independence.pytkeev_subtype
---
## Statement

Every subspace of a space with the [Pytkeev property](../properties/pytkeev.md)
has the Pytkeev property.

## Proof

If $A\subseteq Y\subseteq X$ and $x\in Y$ belongs to the closure of
$A$ in $Y$ but not to $A$, then $x$ belongs to the ambient closure too.
Take a Pytkeev family of infinite subsets of $A$ at $x$ in $X$.
Every neighbourhood of $x$ in $Y$ contains the trace of an ambient
neighbourhood and hence contains one of the same infinite sets. $\blacksquare$
