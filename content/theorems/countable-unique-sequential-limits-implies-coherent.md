---
name: Countable spaces with unique sequential limits are coherent
kind: implication
hypotheses: [countable, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.coherentSpace_of_countable_uniqueSequentialLimits
---
## Statement

Every [countable](../properties/countable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

First, every countable compact space is sequentially compact. Otherwise,
starting with a sequence having no convergent subsequence, go through
the points in turn. At each point, pass to a subsequence missing some
open neighbourhood of that point. This is possible since the current
subsequence does not converge to that point. The chosen neighbourhoods
cover the space, yet no finite subfamily covers it, contradicting compactness.

Now let $A,B$ be compact subsets of our space. Every sequence in
$A\cap B$ has a subsequence converging to a point of $A$, and this
subsequence has a further subsequence converging to a point of $B$.
Uniqueness of sequential limits makes the two points equal. Thus
$A\cap B$ is sequentially compact. It is also countable, hence
Lindelöf, so it is
[compact](lindelof-countably-compact-implies-compact.md). $\blacksquare$
