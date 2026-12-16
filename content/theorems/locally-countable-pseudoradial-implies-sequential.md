---
name: 'Well-ordered nets in countable neighbourhoods'
kind: implication
hypotheses: [locally-countable, pseudoradial]
conclusion: sequential
status: lean
lean: TopologyByExample.SequenceLimits.sequential
cross_ids:
  pi-base: [T000210]
---
## Statement

Every locally countable pseudoradial space is sequential.

## Proof

Let $A$ be sequentially closed. Consider a well-ordered net of
points of $A$ converging to $x$. A countable neighbourhood of
$x$ contains a tail of the net. If a value occurs cofinally, the constant
sequence at that value converges to $x$, so $x\in A$. Otherwise, for each
value on this tail choose an index beyond which it never occurs. These
countably many indices are cofinal, since a common upper bound on the
tail would exclude every value. Enumerating the indices with repetitions
and taking successive maxima gives a cofinal sequence.
The corresponding sequence in $A$ converges to $x$, so $x\in A$.
Pseudoradiality now gives closedness. $\blacksquare$
