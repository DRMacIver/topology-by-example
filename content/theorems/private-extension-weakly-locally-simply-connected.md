---
name: Simply connected neighbourhoods in a private extension
kind: transfer
operator: private-extension
rule: all-implies
property: weakly-locally-simply-connected
status: lean
lean: TopologyByExample.PrivateExtension.weakLocalSimple
lean_proof: TopologyByExample.PrivateExtension.weakLocalSimple h1
---
## Statement

The [private extension](../operators/private-extension.md) of a
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md)
space is weakly locally simply connected.

## Proof

At a point projecting to $x$, expand a simply connected neighbourhood
$U$ of $x$ by adding the two leaves over each of its points. This is
a neighbourhood by continuity of the projection. It retracts onto
$U$ by sending each leaf to the point beneath it. Each leaf specialises
to that point, so the retraction followed by inclusion is homotopic to
the identity. Thus the expanded neighbourhood is simply connected.
$\blacksquare$
