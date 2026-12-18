---
name: 'Attaching lines preserves copies of βℕ'
kind: transfer
operator: attached-lines
rule: all-implies
property: contains-beta-nat
status: lean
lean: TopologyByExample.AttachedLines.containsBetaNat
---
## Statement

If $X$ [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
then so does the space with [attached lines](../operators/attached-lines.md) $L(X)$.

## Proof

Compose the given embedding with the [zero section](attached-lines-zero-section.md). $\blacksquare$
