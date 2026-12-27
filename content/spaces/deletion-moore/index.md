---
name: Countable deletions on a Rothberger L-space with countable closures
aliases: ["Moore's L-space with countable deletions"]
family: countable-deletions
hypothesis: [uncountable, aleph-one, hausdorff, regular, hereditarily-lindelof, countable-tightness, rothberger, gdelta, countable-closures, isolated, noncompact, frechet, large-region, totally-separated]
hypothesis_phrase: "$X$ is a noncompact totally separated regular Hausdorff Fréchet–Urysohn Rothberger $L$-space of cardinality $\\aleph_1$ with an isolated point, the $G_\\delta$ property and countable closures of countable sets"
witness:
  X: "TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace"
witness_proofs:
  frechet: "TopologyByExample.CountableDeletion.Moore.frechet"
  large-region: "TopologyByExample.CountableDeletion.Moore.large"
  totally-separated: "TopologyByExample.CountableDeletion.Moore.totallySeparated"
  aleph-one: TopologyByExample.CountableDeletion.Moore.cardinality
  uncountable: "TopologyByExample.CountableDeletion.Moore.uncountable"
  hausdorff: "TopologyByExample.BasicSeparation.mooreZfcLSpace_t2"
  regular: "TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_regular"
  hereditarily-lindelof: "TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_hereditarilyLindelof"
  countable-tightness: "TopologyByExample.CountableDeletion.Moore.countablyTight"
  rothberger: "TopologyByExample.CountableDeletion.Moore.rothberger"
  gdelta: "TopologyByExample.CountableDeletion.Moore.original_gdelta"
  countable-closures: "TopologyByExample.CountableDeletion.Moore.countable_closure"
  isolated: "TopologyByExample.CountableDeletion.Moore.isolated"
  noncompact: "TopologyByExample.BasicSeparation.mooreZfcLSpace_not_compact"
example: "Moore's $L$-space"
example_name: "Moore's $L$-space with countable deletions"
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.DeletionRefinements
forms:
  subject: "the countable-deletion refinement of a Rothberger L-space with countable closures"
---
## Definition

Take a noncompact, totally separated regular Hausdorff $L$-space $X$
of cardinality $\aleph_1$ with an isolated point. Thus $X$ is hereditarily
Lindelöf and nonseparable. Suppose $X$ is Fréchet–Urysohn and Rothberger,
each closed set is a $G_\delta$ and each countable set has countable closure.
Give $X$ the [countable-deletion refinement](../../families/countable-deletions/index.md).

An example is [Moore's $L$-space](../moore-zfc-l-space/index.md).
It is [Rothberger](../moore-zfc-l-space/rothberger.md) and its
[countable sets have countable closure](../moore-zfc-l-space/results/countable-closures.md).

## Description

There is a nonempty open subspace of $X$ in which all nonempty open
sets are uncountable. Indeed, the union of all countable open sets is
countable by hereditary Lindelöfness. Its closure is countable too,
so the complement of the closure works. Thus the refinement
[fails extremal disconnection](../../families/countable-deletions/values/not-extremally-disconnected.md).

The refinement is [Hausdorff](../../families/countable-deletions/values/t2.md),
[hereditarily Lindelöf](../../families/countable-deletions/values/hereditarily-lindelof.md)
and [Rothberger](../../families/countable-deletions/values/rothberger.md).
Every [closed set is a $G_\delta$](../../families/countable-deletions/values/gdelta-space.md).
Yet every [semiregular subspace](../../families/countable-deletions/results/semiregular-subspaces.md)
is countable. In particular the refinement is
[not countable-dimensional](../../families/countable-deletions/values/not-countable-dimensional.md).
