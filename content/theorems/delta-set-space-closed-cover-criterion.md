---
name: "Closed refinements and the $\\Delta$ property"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.iff_closed_covers
---
## Statement

A space $X$ is a [$\Delta$-space](../properties/delta-set-space.md) if and only if every increasing cover
$X=\bigcup_{n\in\mathbb N}H_n$ by arbitrary sets admits closed sets
$F_n\subseteq H_n$ with $X=\bigcup_{n\in\mathbb N}F_n$.

## Proof

The complements of the $H_n$ decrease to the empty set. Open
expansions with empty intersection correspond by complementation
to closed refinements that cover the space. $\blacksquare$
