---
name: Continuous images of powerfully Lindelöf spaces
kind: general
concerns: {properties: [powerfully-lindelof]}
status: lean
lean: TopologyByExample.PowerfullyLindelof.image
---
## Statement

Every continuous image of a [powerfully Lindelöf](../properties/powerfully-lindelof.md) space is powerfully Lindelöf.

## Proof

A continuous surjection $f:X\to Y$ gives a continuous surjection
$X^{\mathbb N}\to Y^{\mathbb N}$ by applying $f$ coordinatewise.
Lindelöfness passes to continuous images. $\blacksquare$
