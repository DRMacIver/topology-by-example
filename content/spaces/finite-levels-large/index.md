---
name: 'Subsets of size two to four from a set of size $2^{\mathfrak c}$'
aliases: ['Two to four sets of reals']
family: bounded-finite-subsets
hypothesis: [several, pairs, positive, large, three, wide, twofour]
hypothesis_phrase: '$|D|=2^{\mathfrak c}$, $k=2$ and $n=4$'
witness:
  D: 'TopologyByExample.FiniteLevels.Large'
  k: '2'
  n: '4'
witness_proofs:
  twofour: 'by decide'
  three: 'by decide'
  wide: '(Cardinal.cantor Cardinal.continuum).le.trans_eq TopologyByExample.FiniteLevels.large_card.symm'
  several: 'by decide'
  pairs: 'by decide'
  positive: 'by decide'
  large: 'TopologyByExample.FiniteLevels.large_card'
example: 'the space of two to four sets of reals'
example_name: 'Two to four sets of reals'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteLevelsContinuum
forms:
  subject: 'the space of subsets of size two to four from a set of size $2^{\mathfrak c}$'
---
## Definition

Take the [space of bounded finite subsets](../../families/bounded-finite-subsets/index.md)
$B_{2,4}(D)$ where $|D|=2^{\mathfrak c}$. For example, take $D$ to be
the power set of the reals. A binary coordinate for each element of $D$
records membership in the finite subset.

## Description

The [density and weight](../../families/bounded-finite-subsets/results/sizes.md)
are both $2^{\mathfrak c}$. Fixing one element of $D$ gives a family
of pairs containing it that witnesses the
[failure of realcompactness](../../families/bounded-finite-subsets/values/realcompact.md).
