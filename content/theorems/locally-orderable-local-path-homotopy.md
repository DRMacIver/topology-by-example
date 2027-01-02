---
name: 'Local homotopy of parallel paths in locally orderable spaces'
kind: implication
hypotheses: [locally-orderable]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.of_locallyOrderable
---
## Statement

Every [locally orderable](../properties/locally-orderable.md)
space has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Choose an open neighbourhood contained in an orderable neighbourhood.
Follow one path there and then the reverse of a parallel path. This
loop has connected separable image in a linearly ordered space, so
its image is itself [linearly orderable](go-space-connected-implies-linearly-orderable.md) and
[contractible](connected-nonempty-linearly-orderable-separable-implies-contractible.md).
The loop therefore represents the identity. Cancelling the reversed
path in the fundamental groupoid gives a homotopy between the two
paths relative to their endpoints. $\blacksquare$
