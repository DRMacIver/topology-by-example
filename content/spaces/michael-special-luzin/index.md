---
name: Michael modification with a full sumset image
aliases: [Michael modification of the special Luzin set]
family: michael-modifications
requires: [ch]
hypothesis: [nonempty, metrizable, second-countable, perfect, zero-dimensional, dense-retained, dense-isolated, large, concentrated, countable-retained, full-pair]
hypothesis_phrase: '$X$ is nonempty, perfect, zero-dimensional, second countable and metrizable, $D$ is countable dense, $L\setminus D$ is dense of size $\mathfrak c$, $L$ is concentrated on $D$ and a continuous map on $X$ sends $L$ to a set with full sumset in $\mathbb Z^{\mathbb N}$'
witness:
  X: 'ℕ → ℤ'
  D: 'TopologyByExample.MichaelModification.seed 0'
  L: 'TopologyByExample.MichaelModification.special'
witness_proofs:
  dense-retained: TopologyByExample.MichaelModification.dense_seed 0
  dense-isolated: TopologyByExample.MichaelModification.dense_difference TopologyByExample.specialLuzinSet
  countable-retained: TopologyByExample.MichaelModification.countable_seed 0
  large: TopologyByExample.MichaelModification.large_of_luzin (TopologyByExample.MichaelModification.countable_seed 0) (TopologyByExample.MichaelModification.special_luzin required_pos_ch) required_pos_ch
  concentrated: TopologyByExample.MichaelModification.concentrated_of_luzin (TopologyByExample.MichaelModification.dense_seed 0) (TopologyByExample.MichaelModification.special_luzin required_pos_ch)
  full-pair: TopologyByExample.MichaelModification.special_full required_pos_ch
example: 'the special Luzin set in $\mathbb Z^{\mathbb N}$ enlarged by the eventually one sequences, with the eventually zero sequences retained'
example_name: 'the Michael modification of the special Luzin set'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.MichaelProfiles
references:
  - source: just-miller-scheepers-szeptycki-1995
    locator: 'Lemma 2.6, pp. 11–12'
    note: 'The underlying Luzin set with full sumset.'
forms:
  subject: 'a Michael modification with a full sumset image'
---
## Definition

Let $X$ be a nonempty zero-dimensional second-countable metrizable
space without isolated points. Take a countable dense $D\subseteq X$
and a set $L$ concentrated on $D$ such that $L\setminus D$ is dense
of cardinality $\mathfrak c$. Suppose some continuous
$f:X\to\mathbb Z^{\mathbb N}$ satisfies
$f[L]+f[L]=\mathbb Z^{\mathbb N}$. Form the
[Michael modification](../../families/michael-modifications/index.md)
$M(D,L)$.

For an example assume the [continuum hypothesis](../../axioms/ch.md).
Take the [special Luzin set](../special-luzin-set/index.md) in the
product $X=\mathbb Z^{\mathbb N}$ of countably many discrete spaces.
Adjoin the eventually one sequences to it to obtain $L$.
This countable addition preserves the Luzin property, since it adds
at most countably many points to the intersection with each meagre
set. The identity map works for $f$ by the
[full sumset property](../special-luzin-set/results/full-sumset.md).
Take $D$ to consist of the eventually zero sequences. Each of these
two sets of eventually constant sequences is countable and dense,
by extending arbitrary finite initial segments. They are disjoint.
Thus $L\setminus D$ is dense and uncountable, of cardinality
$\mathfrak c$ under the continuum hypothesis. The Luzin property
gives [concentration](../../families/michael-modifications/results/luzin-concentration.md).

## Description

The modification is
[Rothberger](../../families/michael-modifications/values/rothberger.md)
but fails the
[$\omega$-Menger property](../../families/michael-modifications/values/not-omega-menger.md).
Its [square fails to be Menger](../../families/michael-modifications/results/square.md).
Every [compact subset](../../families/michael-modifications/results/compact-sets.md)
of the modification is countable.
