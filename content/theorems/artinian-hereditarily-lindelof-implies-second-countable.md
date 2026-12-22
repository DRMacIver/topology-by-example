---
name: Hereditarily Lindelöf Artinian spaces are second countable
kind: implication
hypotheses: [artinian, hereditarily-lindelof]
conclusion: second-countable
status: lean
lean: TopologyByExample.ArtinianSpace.secondCountable_of_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[Artinian](../properties/artinian.md) space is second countable.

## Proof

The space is [Alexandrov](artinian-implies-alexandrov.md), so every point
$x$ has a least open neighbourhood $K(x)$. These neighbourhoods form a base.
Suppose there are uncountably many distinct ones. Choose a minimal open
set $U$ for which $\{K(x) : x \in U\}$ is uncountable.

By [hereditary Lindelöfness](../properties/hereditarily-lindelof.md),
countably many proper open subsets of $U$ have the same union as all
its proper open subsets. Each contributes only countably many distinct
least neighbourhoods by minimality. Every $x \in U$ outside their union
has $K(x)=U$, giving at most one more. This contradicts the choice of
$U$. $\blacksquare$
