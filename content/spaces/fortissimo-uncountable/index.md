---
name: Fortissimo space on an uncountable set
aliases: [fortissimo space, 'fortissimo space on $\mathbb{R}$', 'one-point Lindelöfication of an uncountable discrete space']
family: fortissimo-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 1
witness: {X: "ℝ"}
example: "the real line with one point added"
example_name: 'the fortissimo space on $\mathbb{R}$'
cross_ids:
  steen-seebach: [25]
  pi-base: [S000022, S000155, S000157]
construction: base
lean:
  module: TopologyByExample.Theorems.FortissimoSpaces
forms:
  subject: the fortissimo space on an uncountable set
---
## Definition

Let $X$ be an uncountable set and $p$ a point not in $X$. In the fortissimo space on
$X \cup \{p\}$ every subset of $X$ is open, and a set containing $p$ is open when its complement
is countable. The example is $X = \mathbb{R}$, the real line with one point added.

## Description

This is the Lindelöf cousin of the uncountable [Fort space](../fort-uncountable/index.md): the
point $p$ has neighbourhoods omitting countably many points instead of finitely many. The space is
[Lindelöf](../../families/fortissimo-spaces/values/lindelof.md) and
[zero-dimensional](../../families/fortissimo-spaces/values/zero-dimensional.md), and
[almost discrete](../../families/fortissimo-spaces/values/almost-discrete.md): $p$ is its only point
that is not isolated. Being almost discrete and uncountable, it does not satisfy the countable
chain condition, since
[an almost discrete space satisfying the countable chain condition is countable](../../theorems/almost-discrete-countable-chain-condition-implies-countable.md).

The space is [anticompact](../../families/fortissimo-spaces/values/anticompact.md), so it is not
compact, and since
[anticompact T₁ spaces are sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md),
a sequence converges only if it is eventually constant. As $p$ is not isolated, the space is not
discrete, so it is not Fréchet–Urysohn, since
[sequentially discrete Fréchet–Urysohn spaces are discrete](../../theorems/sequentially-discrete-frechet-urysohn-implies-discrete.md),
and hence not first countable, since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md).
It is also
[not extremally disconnected](../../families/fortissimo-spaces/values/not-extremally-disconnected.md).
