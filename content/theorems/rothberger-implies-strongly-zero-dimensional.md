---
name: 'Rothberger spaces are strongly zero-dimensional'
kind: implication
hypotheses: [rothberger]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.of_rothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) space
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $f$ be a continuous real-valued function. For each $n\ge 0$
pull back the cover of the real line by all open intervals of radius
$2^{-n}$. Select one member from each cover to cover the space.
Then the corresponding intervals cover the image of $f$. Their lengths
sum to $4$, so they miss some point of $[0,5]$. Hence
[disjoint zero sets have clopen separators](strongly-zero-dimensional-from-interval-omission.md). $\blacksquare$
