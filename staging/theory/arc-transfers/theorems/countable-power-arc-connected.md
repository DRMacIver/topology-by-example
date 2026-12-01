---
name: Countable powers of arc connected spaces are arc connected
kind: transfer
operator: countable-power
rule: all-implies
property: arc-connected
status: lean
lean: instance
---
## Statement

Countable powers of arc connected spaces are arc connected.

## Proof

Given two distinct sequences of points, choose a coordinate in which they differ. Join the endpoints in each coordinate by a path, choosing an injective path in the distinguished coordinate. The coordinate paths define a continuous path in the product topology, and the distinguished coordinate makes it injective. $\blacksquare$
