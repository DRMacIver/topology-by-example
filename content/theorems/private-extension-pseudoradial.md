---
name: Pseudoradiality in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: pseudoradial
status: lean
lean: TopologyByExample.PrivateExtension.pseudo_iff
---
## Statement

The [private extension](../operators/private-extension.md) is pseudoradial
if and only if $X$ is pseudoradial.

## Proof

Continuous preimages of radially closed sets are radially closed, since
continuous maps preserve limits of transfinite sequences. Suppose $X$ is
pseudoradial. A radially closed set in the extension has closed trace on
$X$. For each leaf in the set, the constant sequence at that leaf
converges to its original point, which therefore belongs to the set too.
These two facts make the complement open.

Conversely, if the extension is pseudoradial, pull any radially closed
subset of $X$ back along the projection. The resulting set is radially
closed, hence closed. Its trace on $X$ is the given set. $\blacksquare$
