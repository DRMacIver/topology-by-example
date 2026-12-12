---
name: Weak local compactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.weaklyLocallyCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[weakly locally compact](../properties/weakly-locally-compact.md) if and
only if $X$ is weakly locally compact.

## Proof

A compact neighbourhood of $x$ has [compact preimage](alexandroff-duplicate-compact.md)
under the projection $p$, giving a compact neighbourhood of both points
over $x$. Conversely, if $A$ is a compact neighbourhood of $i(x)$,
then $p[A]$ is compact and contains the neighbourhood $i^{-1}(A)$ of $x$. $\blacksquare$
