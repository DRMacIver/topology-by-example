---
name: Sequential discreteness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: sequentially-discrete
status: lean
lean: TopologyByExample.AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ is
sequentially discrete.

## Proof

The property passes to the inner subspace. Conversely, suppose $X$ is sequentially
discrete. A convergent sequence projects to a sequence eventually equal to the
projection of its limit. The corresponding two-point fibre is discrete because the
outer singleton is clopen. Thus the sequence itself is eventually equal to its limit.
$\blacksquare$
