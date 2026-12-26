---
name: Sequentially compact strongly KC spaces are sequential
kind: implication
hypotheses: [sequentially-compact, strongly-kc]
conclusion: sequential
status: lean
lean: TopologyByExample.sequentialSpace_of_seqCompactSpace_stronglyKC
references:
  - {source: dow-2017-c-closed, locator: 'Section 2', note: 'statement, for regular Hausdorff spaces'}
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md)
[strongly KC](../properties/strongly-kc.md) space is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Every sequence in $A$ has a subsequence
converging in the ambient space, and the limit must belong to $A$. Thus
$A$ is itself sequentially compact, hence
[countably compact](sequentially-compact-implies-countably-compact.md). The strong
KC property makes $A$ closed. $\blacksquare$
