---
name: 'Selective pseudocompactness when the isolated points are dense'
kind: implication
hypotheses: [selectively-pseudocompact, dense-isolated-points]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.countablyPracompact
---
## Statement

A [selectively pseudocompact](../properties/selectively-pseudocompact.md) space
with [dense isolated points](../properties/dense-isolated-points.md) is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

Take the isolated points as the dense set. Given any sequence $(x_n)$ of
these points, apply selective pseudocompactness to the open singletons
$\{x_n\}$. The only possible choices give the original sequence, which
therefore has a cluster point. $\blacksquare$
