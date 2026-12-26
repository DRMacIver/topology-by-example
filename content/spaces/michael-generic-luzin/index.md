---
name: Michael modification with a generic Luzin set
aliases: [Michael modification of the first Luzin summand]
family: michael-modifications
requires: [ch]
hypothesis: [nonempty, metrizable, second-countable, perfect, zero-dimensional, dense-retained, dense-isolated, large, concentrated, countable-retained, generic]
hypothesis_phrase: '$X$ is nonempty, perfect, zero-dimensional, second countable and metrizable, $D$ is countable dense, $L\setminus D$ is dense of size $\mathfrak c$, and $L$ is concentrated on $D$ and satisfies the tail condition'
witness:
  X: 'ℕ → ℤ'
  D: 'TopologyByExample.MichaelModification.seed 0'
  L: 'TopologyByExample.MichaelModification.left'
witness_proofs:
  dense-retained: TopologyByExample.MichaelModification.dense_seed 0
  dense-isolated: TopologyByExample.MichaelModification.dense_difference TopologyByExample.MichaelModification.chosenPair.1
  countable-retained: TopologyByExample.MichaelModification.countable_seed 0
  large: TopologyByExample.MichaelModification.large_of_luzin (TopologyByExample.MichaelModification.countable_seed 0) (TopologyByExample.MichaelModification.left_luzin required_pos_ch) required_pos_ch
  concentrated: TopologyByExample.MichaelModification.concentrated_of_luzin (TopologyByExample.MichaelModification.dense_seed 0) (TopologyByExample.MichaelModification.left_luzin required_pos_ch)
  generic: TopologyByExample.MichaelModification.left_generic required_pos_ch
example: 'the first of two generic Luzin summands in $\mathbb Z^{\mathbb N}$ enlarged by the eventually one sequences, with the eventually zero sequences retained'
example_name: 'the Michael modification of the first Luzin summand'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelProfiles
forms:
  subject: 'a Michael modification with a generic Luzin set'
---
## Definition

Let $X$ be a nonempty zero-dimensional second-countable metrizable
space without isolated points. Take a countable dense $D\subseteq X$
and a set $L$ concentrated on $D$ such that $L\setminus D$ is dense
of cardinality $\mathfrak c$. Suppose $L$ is the range of a sequence
satisfying the [tail condition](../../families/michael-modifications/index.md)
in every finite power of $X$. Then $L$ is a
[Luzin set](../../families/michael-modifications/results/luzin.md).
Form the [Michael modification](../../families/michael-modifications/index.md)
$M(D,L)$.

For an example assume the [continuum hypothesis](../../axioms/ch.md).
In $X=\mathbb Z^{\mathbb N}$, with the product of discrete topologies,
choose [two such ranges with full sumset](results/summands.md). Take
$D$ to consist of the eventually zero sequences. Enlarge the first
range by the eventually one sequences to obtain $L$. Each of these
two sets of eventually constant sequences is countable and dense,
since every finite initial segment has exactly one extension by a
given constant from then on. The two sets are disjoint. The enlargement
[preserves the tail condition](../../families/michael-modifications/results/enlargement.md).
The Luzin property gives [concentration](../../families/michael-modifications/results/luzin-concentration.md)
and uncountability of $L$. Removing $D$ leaves an uncountable set,
of size $\mathfrak c$ under the continuum hypothesis.

## Description

The tail condition gives the
[$\omega$-Rothberger property](../../families/michael-modifications/values/omega-rothberger.md).
The modification has a
[$G_\delta$-diagonal](../../families/michael-modifications/values/gdelta-diagonal.md)
and is [not hereditarily Lindelöf](../../families/michael-modifications/values/not-hereditarily-lindelof.md).
In the example the modification formed from the second summand is
also $\omega$-Rothberger, yet their
[product fails to be Menger](results/product.md).
