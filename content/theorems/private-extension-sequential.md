---
name: Sequentiality in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.PrivateExtension.sequential_iff
---
## Statement

The [private extension](../operators/private-extension.md) is sequential
if and only if $X$ is sequential.

## Proof

If $X$ is sequential, a sequentially closed set has closed trace on
$X$. Whenever the set contains a leaf it also contains the corresponding
original point, by considering a constant sequence. Hence its complement
is open. Conversely, $X$ is a closed subspace of the extension. $\blacksquare$
