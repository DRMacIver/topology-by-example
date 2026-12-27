---
name: 'Partial rows of countable spread and density above the continuum'
family: partial-row-spaces
requires: [ch]
hypothesis: [long, dense, hereditary, few]
hypothesis_phrase: '$|L|=2^{\mathfrak c}$, $\operatorname{cf}L>\mathfrak c$ and $D$ is a dense hereditarily Lindelöf subspace of $2^L$ of size less than $\operatorname{cf}L$'
witness:
  L: TopologyByExample.InitialRows.LongIndex
  D: 'TopologyByExample.InitialRows.longRows required_pos_ch'
witness_proofs:
  long: '⟨TopologyByExample.InitialRows.long_size, TopologyByExample.InitialRows.long_cof⟩'
  dense: 'TopologyByExample.InitialRows.long_dense required_pos_ch'
  hereditary: 'TopologyByExample.InitialRows.long_hereditary required_pos_ch'
  few: '(TopologyByExample.InitialRows.rows_small required_pos_ch).trans_lt TopologyByExample.InitialRows.long_cof'
example: 'the hereditarily Lindelöf rows of the cube on $\mathcal P(\omega_1)$, with its columns indexed by the initial ordinal of $2^{\mathfrak c}$'
example_name: 'the prefixes of the hereditarily Lindelöf matrix'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.InitialRowsProfiles
references:
  - source: juhasz-shelah-1986-how-large
    locator: 'Theorem 1, pp. 356–359'
    note: 'Background on dense hereditarily Lindelöf families of full rows obtained by forcing.'
forms:
  subject: 'a space of partial rows of countable spread and density above the continuum'
---
## Definition

In the [space of partial rows](../../families/partial-row-spaces/index.md)
take a well-order $L$ of cardinality $2^{\mathfrak c}$ and cofinality
greater than $\mathfrak c$. Choose a dense hereditarily Lindelöf
subspace $D\subseteq 2^L$ with $|D|<\operatorname{cf} L$.

For an example assume the [continuum hypothesis](../../axioms/ch.md).
Use the [hereditarily Lindelöf rows](../wide-lindelof/index.md)
of the cube with columns $\mathcal P(\omega_1)$. They form a dense
set since [every finite pattern occurs](../wide-lindelof/results/rows.md).
There are at most $\aleph_1$ rows and exactly $2^{\mathfrak c}$ columns.
Order the columns by a bijection with the initial ordinal of
$2^{\mathfrak c}$. Its cofinality exceeds $\mathfrak c$ by König's
theorem. Reindexing the columns is a homeomorphism of cubes.

## Description

The prefix space is [hereditarily Lindelöf](../../families/partial-row-spaces/values/hereditarily-lindelof.md)
and
[semiregular](../../families/partial-row-spaces/values/semiregular.md).
It has [countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md).
Its [density](../../families/partial-row-spaces/results/exact-density.md)
is $\operatorname{cf} L>\mathfrak c$, and its
[cardinality](../../families/partial-row-spaces/values/cardinality-2-to-c.md)
is $2^{\mathfrak c}$. A single prefix with uncountable domain already
prevents [countable $\pi$-character](../../families/partial-row-spaces/values/not-countable-pi-character.md).
The space also [fails countable tightness](../../families/partial-row-spaces/values/not-countable-tightness.md).
