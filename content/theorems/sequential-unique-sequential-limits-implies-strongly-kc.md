---
name: 'Countably compact subsets of sequential spaces with unique limits'
kind: implication
hypotheses: [sequential, unique-sequential-limits]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SequenceLimits.stronglyKC
cross_ids:
  pi-base: [T000235]
---
## Statement

Every sequential space with unique sequential limits is strongly KC.

## Proof

Let $A$ be countably compact and suppose a sequence in $A$
converges to $x$. The set $K$ of its terms together with $x$ is compact,
hence closed since sequential spaces with unique sequential limits are KC.
Then $A\cap K$ is countably compact as a closed subset of $A$. Being
countable it is Lindelöf, hence compact and therefore closed. It contains
the entire sequence, so it contains $x$. Thus $A$ is sequentially closed
and hence closed. $\blacksquare$
