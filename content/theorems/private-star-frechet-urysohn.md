---
name: The Fréchet–Urysohn property of private stars
kind: transfer
operator: private-star
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.PrivateStar.frechet_iff
---
## Statement

The [private star](../operators/private-star.md) is Fréchet–Urysohn
if and only if $X$ is Fréchet–Urysohn.

## Proof

Suppose $X$ is Fréchet–Urysohn. At points of the open
[private extension](private-extension-frechet-urysohn.md), a sequence
from the trace of any set accumulating there suffices. If $r$ belongs
to the closure of $A$, choose $z\in R\cap A$. The constant sequence
at $z$ converges to $r$. Conversely, the property passes to subspaces. $\blacksquare$
