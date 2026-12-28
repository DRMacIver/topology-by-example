---
name: Feeble compactness with dense isolated points gives countable pracompactness
kind: implication
hypotheses: [feebly-compact, dense-isolated-points]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.countablyPracompact
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space with
[dense isolated points](../properties/dense-isolated-points.md) is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

Take the isolated points as the dense set. Given a sequence $(x_n)$
of these points, apply feeble compactness to the singletons $\{x_n\}$.
There is a point each of whose neighbourhoods contains $x_n$ for
infinitely many $n$. This is a cluster point of the sequence.
$\blacksquare$
