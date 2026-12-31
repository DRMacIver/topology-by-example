---
name: 'Pseudoradial submaximal spaces are radial'
kind: implication
hypotheses: [pseudoradial, submaximal]
conclusion: radial
status: lean
lean: TopologyByExample.SubmaximalSpace.radial
lean_proof: >-
  @TopologyByExample.SubmaximalSpace.radial X t h1 h2
---
## Statement

A [pseudoradial](../properties/pseudoradial.md)
[submaximal](../properties/submaximal.md) space is
[radial](../properties/radial.md).

## Proof

Let $x\in\overline A\setminus A$. The set $B=\overline A\setminus\{x\}$
contains $A$ and is not closed. By pseudoradiality there is a transfinite
sequence in $B$ converging outside $B$, necessarily to $x$.

Since $A\cup\{x\}$ is [locally closed](submaximal-iff-locally-closed.md),
an open neighbourhood of $x$ meets $\overline A$ only in $A\cup\{x\}$.
Thus a tail of the sequence lies in $A$ and converges to $x$.
$\blacksquare$
