---
name: 'Locally Hausdorff Rothberger spaces cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [locally-hausdorff, rothberger]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactSequence.local_rothberger
lean_proof: >-
  @TopologyByExample.CompactSequence.local_rothberger X t h1 h2
---
## Statement

No [locally Hausdorff](../properties/locally-hausdorff.md)
[Rothberger](../properties/rothberger.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

All [compact subspaces are scattered](locally-hausdorff-rothberger-compact-subspaces.md).
An embedded copy of $\beta\mathbb N$ would be compact and
[not scattered](contains-beta-nat-implies-not-scattered.md).
$\blacksquare$
