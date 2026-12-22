---
name: Second-category Lindelöf locally connected sequentially discrete spaces with a countable dispersion set
origin: here
literature_search: 'We checked sequence-split Erdős graphs, Bernstein sine-network constructions, and gated continua, without finding a ZFC example of a non-discrete regular Lindelöf connected locally connected sequentially discrete space of second category with a countable dispersion set or a theorem ruling one out.'
status: open
properties: [regular, t1, lindelof, connected, locally-connected, sequentially-discrete, has-countable-dispersion-set, second-category, discrete]
combinations:
  - [regular, t1, lindelof, connected, locally-connected, sequentially-discrete, has-countable-dispersion-set, second-category, ~discrete]
---
## Statement

Can one construct in ZFC a non-[discrete](../properties/discrete.md) [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [connected](../properties/connected.md) [locally connected](../properties/locally-connected.md) [sequentially discrete](../properties/sequentially-discrete.md) space of [second category](../properties/second-category.md) that has a [countable dispersion set](../properties/has-countable-dispersion-set.md)?

## What is known

Relaxing any single structural requirement yields a ZFC example. Dropping second category yields the [tame dispersion graph](../spaces/tame-dispersion-graph/index.md), which is a meagre countable union of sequence-split Erdős graphs sharing every other property. Dropping sequential discreteness yields the [Bernstein sine continuum network](../spaces/bernstein-sine-network/index.md), which is separable metrizable, Baire (hence of second category), connected, locally connected, and has a countable dispersion set. Dropping the countable dispersion set yields the [gated continuum](../spaces/gated-continuum/index.md), which is compact (hence of second category), connected, locally connected, and sequentially discrete.

In any nontrivial regular T₁ connected locally connected space with a countable dispersion set, no point can be isolated and no nonempty open subset can have compact closure (otherwise a connected open subset inside it would have compact connected closure with a countable dispersion set, which is impossible for a nontrivial compact Hausdorff space). Thus second category cannot be supplied by any locally compact piece, while forming a countable increasing union of nowhere-dense subgraphs as in the tame dispersion graph always yields a meagre space.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [connected](../properties/connected.md), [locally connected](../properties/locally-connected.md), [sequentially discrete](../properties/sequentially-discrete.md), [having a countable dispersion set](../properties/has-countable-dispersion-set.md), [of second category](../properties/second-category.md), and [not discrete](../properties/discrete.md).
