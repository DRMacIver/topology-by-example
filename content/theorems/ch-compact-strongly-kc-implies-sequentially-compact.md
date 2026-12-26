---
name: Under CH compact strongly KC spaces are sequentially compact
kind: implication
hypotheses: [compact, strongly-kc]
conclusion: sequentially-compact
axioms: [ch]
status: lean
lean: TopologyByExample.StronglyKCSpace.seqCompact_of_ch
references:
  - {source: dow-2017-c-closed, locator: 'abstract', note: 'reports the theorem of Ismail and Nyikos that compact Hausdorff strongly KC spaces are sequential if $2^{\mathfrak t}>2^\omega$'}
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [compact](../properties/compact.md)
[strongly KC](../properties/strongly-kc.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The range of a sequence lies in a
[countably compact subspace of size at most the continuum](small-countably-compact-sets.md).
This subspace is closed by the strongly KC property and therefore compact.
By the continuum hypothesis it is either
[countable](compact-countable-implies-sequentially-compact.md) or of
[size $\aleph_1$](compact-aleph-one-sequentially-compact.md). In either
case it is sequentially compact, so the sequence has a convergent
subsequence. $\blacksquare$
