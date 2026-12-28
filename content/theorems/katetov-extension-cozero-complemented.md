---
name: Cozero complementation in Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: cozero-complemented
status: lean
lean: TopologyByExample.KatetovExtension.cozeroComplemented_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[cozero complemented](../properties/cozero-complemented.md) if and
only if $X$ is.

## Proof

Every cozero set in the extension has cozero trace on $X$. Conversely,
given a cozero set defined by $f\colon X\to\mathbb R$, replace $f$ by
$\min(1,|f|)$ to obtain a map to $[0,1]$ with the same cozero set.
[Extend that map continuously](katetov-extension-compact-target.md).
The cozero set of the extension has the prescribed trace.

Two cozero sets in the extension are disjoint if and only if their
traces are disjoint. Indeed, their intersection is open and
[$X$ is dense](katetov-extension-dense.md). Their union is dense if
and only if the union of their traces is dense in $X$, since $X$ is
also [open](katetov-extension-embedding.md).

Thus a cozero complement of the trace can be extended to a cozero
complement. In the other direction, extend the given cozero set first
and then restrict a cozero complement. $\blacksquare$
