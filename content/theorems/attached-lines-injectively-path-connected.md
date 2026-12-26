---
name: "Attaching lines preserves injective path connectedness"
kind: transfer
operator: attached-lines
rule: all-implies
property: injectively-path-connected
status: lean
lean: TopologyByExample.AttachedLines.injectivelyPathConnected
---
## Statement

If $X$ is [injectively path connected](../properties/injectively-path-connected.md),
so is $L(X)$ with [attached lines](../operators/attached-lines.md).

## Proof

Two distinct points of the same line are joined by a segment. For
different lines, travel first to the origin, then along an injective
path in the zero section to the other origin, then out to the endpoint.
Omit segments of length zero. The remaining paths meet only at
successive endpoints, so their concatenation is injective. $\blacksquare$
