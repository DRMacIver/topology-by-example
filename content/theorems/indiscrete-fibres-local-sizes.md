---
name: Local sizes in spaces with indiscrete fibres
kind: general
concerns: {properties: [locally-finite, locally-countable]}
status: lean
lean: TopologyByExample.IndiscreteFibres.local_sizes
---
## Statement

Suppose $p:Y\to X$ exhibits $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md).
Then $Y$ is [locally finite](../properties/locally-finite.md)
exactly when $X$ is locally finite and every fibre is finite.
It is [locally countable](../properties/locally-countable.md) exactly
when $X$ is locally countable and every fibre is countable.

## Proof

A neighbourhood of a point contains its entire fibre. Its image is a
neighbourhood of the projected point, since the projection is open.
This proves necessity in each case.

Conversely, a finite neighbourhood lifts to a finite union of fibres,
and a countable neighbourhood to a countable union of fibres.
The assumed bounds on the fibres give the corresponding bounds
on these neighbourhoods. $\blacksquare$
