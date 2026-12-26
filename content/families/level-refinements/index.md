---
name: Ideal refinements of βℕ by levels
aliases: [level refinements of the Stone–Čech compactification]
parameters: 'a function $h:\beta\mathbb N\to\mathbb N$'
conditions:
  - id: splitting
    statement: '$h$ takes infinitely many values on each infinite closed set of $\beta\mathbb N$'
    lean: '(TopologyByExample.LevelRefinement.Splits h)'
  - id: bounded-principals
    statement: 'the principal ultrafilters have bounded height'
    lean: "(Set.Finite (h '' TopologyByExample.NovakAccumulation.principals))"
  - id: distinct-principals
    statement: 'the principal ultrafilters have pairwise distinct heights'
    lean: '(Set.InjOn h TopologyByExample.NovakAccumulation.principals)'
    implies: [unbounded-principals]
    implies_proof: 'TopologyByExample.LevelRefinement.Beta.unbounded_of_distinct h_distinct_principals'
  - id: unbounded-principals
    statement: 'the principal ultrafilters have unbounded height'
    lean: "(Set.Infinite (h '' TopologyByExample.NovakAccumulation.principals))"
  - id: many-large-levels
    statement: 'infinitely many levels each contain infinitely many principal ultrafilters'
    lean: '(Set.Infinite (TopologyByExample.LevelRefinement.Beta.large h))'
    implies: [unbounded-principals]
    implies_proof: 'TopologyByExample.LevelRefinement.Beta.unbounded_of_large h_many_large_levels'
  - id: bounded-remainder
    statement: 'the free ultrafilters have bounded height'
    lean: "(Set.Finite (h '' TopologyByExample.NovakAccumulation.principalsᶜ))"
lean:
  binders: '(h : Ultrafilter ℕ → ℕ)'
  space: TopologyByExample.LevelRefinement.Space h
  module: TopologyByExample.Spaces.LevelRefinements
references:
  - source: njamcul-pavlovic-2023-ideal-expansion
    locator: 'Preprint, §2, p. 2'
    note: 'The standard topology given by an ideal, whose basic sets are open sets minus members of the ideal.'
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Definitions 4.9, 4.33 and 4.34, and §6, Questions 2, 5 and 6'
    note: 'Relative compactness and its relation to selection games on compact covers.'
forms:
  subject: a level refinement of the Stone–Čech compactification of the natural numbers
---
## Definition

Assign each point $p$ of the
[Stone–Čech compactification $\beta\mathbb N$](../../spaces/stone-cech-naturals/index.md)
a height $h(p)\in\mathbb N$. The points of height $n$ form the $n$th level.
Write $D$ for the principal ultrafilters and $R$ for the
[remainder](../../spaces/stone-cech-remainder/index.md).

Call a set $S$ **small** if it meets each level in finitely many points
and its points admit a point-finite family of open neighbourhoods in
$\beta\mathbb N$. This means that one can choose an open set $V_s\ni s$
for each $s\in S$ such that each point of $\beta\mathbb N$ belongs to
$V_s$ for only finitely many indices $s$.

The **level refinement** $X_h$ has the same points as $\beta\mathbb N$
and basic open sets $U\setminus S$ with $U$ open in $\beta\mathbb N$
and $S$ small. The small sets form an ideal. A subset inherits its
neighbourhoods, and for a union of two small sets one can use the
first choice on the overlap. The index set at any point lies in a union
of two finite sets. Finite sets are small. Thus the basic sets include
the original opens and are closed under finite intersections.

Call $h$ **splitting** if it takes infinitely many values on each infinite
closed subset of $\beta\mathbb N$. This condition is compatible with
[any prescribed heights on $D$](results/splitting-heights.md).

## Description

Every $X_h$ is [metacompact](values/metacompact.md) and
[$\sigma$-relatively compact](values/sigma-relatively-compact.md).
A [compact set](../../theorems/level-ideal-compactness.md) must have
bounded height. For splitting heights it is therefore finite, making
$X_h$ [Markov $k$-Menger](values/markov-k-menger.md).
Yet $X_h$ maps continuously onto a [real interval](results/interval.md)
and in the splitting case [fails $k$-Rothberger selection](values/not-k-rothberger.md).

The heights on $D$ decide [extremal disconnectedness](results/extremal.md)
and [pseudocompactness](results/pseudocompact.md).
When they are bounded, $D$ is [dense](results/dense-principals.md).
When they are unbounded, $X_h$ fails the
[countable chain condition](values/not-countable-chain-condition.md)
and has [uncountable $\pi$-character](values/not-countable-pi-character.md).

The heights on $R$ decide [semiregularity](results/semiregular.md).
When they are bounded, $R$ retains its
[original compact topology](results/compact-remainder.md) and $X_h$ has
[a sequence of compact Hausdorff tests](values/k-omega-3-space.md).
In this case [weak local compactness](results/local-compactness.md) depends
on how many levels contain infinitely many principal ultrafilters.
