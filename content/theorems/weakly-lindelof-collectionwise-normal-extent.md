---
name: Weakly Lindelöf collectionwise normal spaces have countable extent
kind: implication
hypotheses: [weakly-lindelof, collectionwise-normal]
conclusion: countable-extent
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.countable_extent
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[collectionwise normal](../properties/collectionwise-normal.md) space
has [countable extent](../properties/countable-extent.md).

## Proof

Let $D$ be closed and discrete. Its singletons are closed and form a discrete
family, since points outside $D$ have a neighbourhood missing $D$.
Take a [discrete open expansion](collectionwise-normal-discrete-open-expansions.md)
of this family. Its members are nonempty and distinct. The expansion is
locally finite, so [it is countable](weakly-lindelof-locally-finite-countable.md).
Hence $D$ is countable. $\blacksquare$
