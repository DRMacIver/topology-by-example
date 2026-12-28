---
name: A disjoint sum is feebly compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [feebly compact](../properties/feebly-compact.md) if and only if both $X$ and $Y$ are feebly compact.

## Proof

*From the summands to the sum.* Let $(U_n)$ be a sequence of nonempty open sets of $X\sqcup Y$.
Infinitely many terms meet the same summand. Restrict these terms to that summand and
apply feeble compactness there. The resulting point has every neighbourhood in the sum
meeting infinitely many terms of the original sequence.

*From the sum to the summands.* Each nonempty summand is a retract, by sending the other
summand to a fixed point in it. Apply [preservation under maps with dense image](feebly-compact-dense-images.md)
to these retractions. The empty space is feebly compact since it has no sequence of nonempty open sets. $\blacksquare$
