# Local bases, isolated points and stars

## Starting point

Take arbitrary topological spaces, including the empty space. Use the
273 properties counted at `4412d00cca` and the [81 additions](../property-expansion/properties.txt)
as two separate lists. The question is how many assignments on a
roughly balanced selection survive the known implications but fail to
have a topological example.

For a first test, the following command uses all the intervening
properties in the catalogue, including those outside the five named
ones.

```sh
uv run python -m topology_by_example.rows project --properties dense-isolated-points,locally-ccc,locally-separable,countable-pi-character,sigma-locally-finite-pi-base
```

The starting projection has 18 possibilities with 15 unconditional
examples in the row index. Each missing combination requires the
isolated points to be dense, and each fails either local separability
or countable π-character despite the local countable chain condition.
The open singletons in a ccc neighbourhood exclude both failures.
The checked projection now has exactly 15 possibilities and a ZFC
example for each.

On star-compactness,
feeble compactness, quasi-regularity and R₀ the starting projection
allows all sixteen assignments. Again, the two ways of finding small
closed sets suggest restrictions invisible in the single-premise
implications.

## A larger local test

Include both kinds of network and their local counterparts. This
intentionally favours the recent additions, with seven out of ten.
The following command gives 138 candidates at the starting revision,
of which 47 are witnessed in ZFC in the row index. After the
neighbourhood implications the same projection has 72 candidates.
Thus 66 exclusions require no new examples. Of the remaining 25
assignments without indexed ZFC examples, one had a conditional
example. All 25 now have unconditional constructions.

```sh
uv run python -m topology_by_example.rows project --properties dense-isolated-points,locally-ccc,locally-lindelof,locally-separable,countable-pi-character,sigma-locally-finite-network,sigma-locally-finite-pi-base,locally-countable-network,locally-countable-k-network,sigma-locally-finite-k-network
```

## Arguments and next tests

* [Countability on neighbourhoods](parcels/neighbourhoods.md)
* [Star selections and locally finite families](parcels/stars.md)

For a joint projection, first establish an upper bound. To do this,
enter the proved implications and project the full implication theory
again. For the lower bound, on properties preserved and reflected by
finite disjoint sums it suffices to maximise the positive requirements
for each individual failure and to supply a space with every property. A space supplying that failure need only
satisfy the required positive properties. Unspecified properties cannot
block a failure supplied by another summand. Check the full resulting
assignments by replaying the constructions. The general criterion is
[proved for finite families](../../content/theorems/maximal-sets-of-properties-omitting-one.md).

## The ten-property classification

The [study](../../content/slices/local-networks.md) lists thirteen
implications. Enumerating their models gives exactly the 72
assignments admitted by the whole theory. Omitting any one admits
more assignments. The maximal positive sets omitting each property,
together with the full set, give sixteen distinct requirements.
Three spaces supply the missing cases.

* [Particular point layers](../../content/spaces/particular-point-layers/index.md)
  give a separable space without a Lindelöf neighbourhood at the limit.
* [Finite labels](../../content/spaces/labelled-cones/index.md)
  give the countable chain condition without local separability.
* [Columns of refined rationals](../../content/spaces/refined-rational-columns/index.md)
  have countable neighbourhoods and countable π-character but lack a
  σ-locally finite π-base. Using a free ultrafilter prevents a compact
  set from meeting infinitely many columns.

The stored constructions use sixteen individual spaces, 39 sums of two
and seventeen sums of three. The following checks the thirteen laws on
their own and the family of sixteen spaces, then compares the full
projection with all the constructions.

```sh
uv run pytest tests/test_local_network_study.py
uv run python -m topology_by_example.study_replay local-networks
```

## Star covers and closed points

[The star-cover study](../../content/slices/star-covers.md) has five
properties from each list. The original projection allowed 213 of the
1,024 assignments. The fifteen implications in the study leave 162.
On star-compactness, feeble compactness, quasi-regularity and R₀
the count falls from sixteen to thirteen. A star-compact space which
fails feeble compactness must fail both separation conditions.

```sh
uv run python -m topology_by_example.rows project --properties star-compact,star-lindelof,t-half,quasi-regular,r0,limit-point-compact,countable-extent,feebly-compact,collectionwise-normal,pseudonormal
```

The last example needed was a feebly compact T₁ space of countable
extent that fails star-compactness. In the [punctured columns](../../content/spaces/punctured-columns/index.md),
sequences of column numbers have cluster points in the Stone–Čech
compactification even after a single free ultrafilter is omitted.
The omitted point nevertheless supplies an ideal of sets of columns
which controls the finite selections of an open cover.

The twenty-one starting examples include five applications of unary
operators. Pairwise sums add 99 combinations, and three summands give
the remaining 42. To check the fifteen implications, their irredundancy
and the constructions, use

```sh
uv run pytest tests/test_star_cover_study.py
uv run python -m topology_by_example.study_replay star-covers
```

## Isolated points, clopen sets and real images

The [sixteen-property study](../../content/slices/isolated-points-and-real-images.md)
joins three sources of constraints. Isolated points force members of
a network. A bound on the clopen sets can control continuous real
images. Limit point compactness becomes much stronger in the presence
of the closed point condition T₁/₂. The choice keeps eight counted
properties and eight from the recent expansion, with no implication
between individual properties.

To reproduce the initial projection at `4412d00cca` and the final
projection on the same columns, run the following in the corresponding
checkout.

```sh
uv run python -m topology_by_example.rows project --properties basically-disconnected,countably-many-clopen-sets,countably-metacompact,frechet-urysohn,limit-point-compact,locally-ccc,locally-sigma-compact,projectively-rothberger,pseudocompact,sigma-locally-finite-pi-base,t-half,dense-isolated-points,sigma-locally-finite-network,weakly-first-countable,star-lindelof,density-at-most-c
```

| Properties retained | Initial possibilities | Realisable |
| --- | ---: | ---: |
| All sixteen | 50,856 | 22,260 |
| Omit pseudocompactness and T₁/₂ | 16,384 | 9,752 |
| Omit Fréchet–Urysohn, T₁/₂, weak first countability and star-Lindelöfness | 4,096 | 2,024 |

In both smaller selections the original theory allowed every assignment.
The full selection eliminates 28,596 previously possible combinations.
For a partial assignment with positive part $A$, intersect all surviving
supersets of $A$ to get $C(A)$. The initial projection was checked directly
to contain every such intersection. For the realised assignments
this follows from the disjoint sum rule. Summing $2^{16-|C(A)|}$ over $A$ gives
40,705,200 possible partial assignments before and 30,930,048 afterwards,
out of 43,046,721. Thus 9,775,152 additional partial assignments have
been ruled out.

Closing sets under the eighteen implications suffices. For a fixed
conclusion, retaining every inclusion-minimal set of other properties
which forces it gives 28 implications in all, with 9 pairs, 13 triples
and 6 quadruples of hypotheses. Only 4 of these already followed from
the initial projection. The study gives a shortest simultaneous list.
Its lower bound applies even if a clause may contain several positive
literals.

These are the 36 necessary combinations for generation by nonempty
finite sums. Each word follows the column order in the command above,
with 1 for true. The last entry supplies the all-true combination.
Starting with these alone requires up to nine summands. The published
recipes use additional examples to stay within seven summands,
counting each named space as one.

| Word | One representative |
| --- | --- |
| `0011011111111111` | [split-tree-traces](../../content/spaces/split-tree-traces/index.md) |
| `0011111111011111` | `product(split-tree-traces,closed-extension(two-point-indiscrete))` |
| `0011111111110111` | [cantor-branch-double](../../content/spaces/cantor-branch-double/index.md) |
| `0111011001111111` | [rational-tips](../../content/spaces/rational-tips/index.md) |
| `0111111001011111` | [doubled-ground-rational-tips](../../content/spaces/doubled-ground-rational-tips/index.md) |
| `0111111011111111` | [compactification-interval-remainder](../../content/spaces/compactification-interval-remainder/index.md) |
| `0111111111111111` | [multi-fan](../../content/spaces/multi-fan/index.md) |
| `1010011011111011` | [strong-ultrafilter](../../content/spaces/strong-ultrafilter/index.md) |
| `1010111011011011` | [doubled-katetov-remainder](../../content/spaces/doubled-katetov-remainder/index.md) |
| `1010111011110011` | [stone-cech-naturals](../../content/spaces/stone-cech-naturals/index.md) |
| `1011011001111101` | [discrete-reals](../../content/spaces/discrete-reals/index.md) |
| `1011011101111111` | [discrete-naturals](../../content/spaces/discrete-naturals/index.md) |
| `1011111001011101` | `product(discrete-reals,indiscrete-pair-closed-extension)` |
| `1011111101011111` | `product(discrete-naturals,closed-extension(two-point-indiscrete))` |
| `1101011111111111` | [countable-two-level-space](../../content/spaces/countable-two-level-space/index.md) |
| `1101111111011111` | [scott-leaves](../../content/spaces/scott-leaves/index.md) |
| `1110111111111111` | [arens-with-bridges](../../content/spaces/arens-with-bridges/index.md) |
| `1111000111111111` | [shared-tail-bridges](../../content/spaces/shared-tail-bridges/index.md) |
| `1111010111111111` | [baire-pair-tips](../../content/spaces/baire-pair-tips/index.md) |
| `1111011111111101` | [row-tail-bridges](../../content/spaces/row-tail-bridges/index.md) |
| `1111011111111110` | [wide-tail-bridges](../../content/spaces/wide-tail-bridges/index.md) |
| `1111011111111111` | [kirch-private](../../content/spaces/kirch-private/index.md) |
| `1111100111011111` | [shared-tail-bridges-doubled](../../content/spaces/shared-tail-bridges-doubled/index.md) |
| `1111101110110111` | [either-or](../../content/spaces/either-or/index.md) |
| `1111110111011111` | [baire-pair-tips-doubled](../../content/spaces/baire-pair-tips-doubled/index.md) |
| `1111110111110111` | [omega-one-power-closed-extension](../../content/spaces/omega-one-power-closed-extension/index.md) |
| `1111111110101111` | [cofinite-reals](../../content/spaces/cofinite-reals/index.md) |
| `1111111110110110` | [capped-trees](../../content/spaces/capped-trees/index.md) |
| `1111111110110111` | [khalimsky-omega-one-open](../../content/spaces/khalimsky-omega-one-open/index.md) |
| `1111111111011101` | [row-tail-bridges-doubled](../../content/spaces/row-tail-bridges-doubled/index.md) |
| `1111111111011110` | [wide-tail-bridges-doubled](../../content/spaces/wide-tail-bridges-doubled/index.md) |
| `1111111111011111` | [ordered-sum-wr](../../content/spaces/ordered-sum-wr/index.md) |
| `1111111111101111` | [coherent-fan](../../content/spaces/coherent-fan/index.md) |
| `1111111111110111` | [omega-one-closed-extension](../../content/spaces/omega-one-closed-extension/index.md) |
| `1111111111111011` | `closed-extension(almost-disjoint-noetherian-nat)` |
| `1111111111111111` | [one-point-space](../../content/spaces/one-point-space/index.md) |

To check the implications and the two minimum bounds, then replay
the constructions, use

```sh
uv run pytest tests/test_finite_study_theories.py
uv run python -m topology_by_example.study_replay isolated-points-and-real-images
```

## Compact neighbourhoods and separation

The [second sixteen-property study](../../content/slices/compact-neighbourhoods-and-separation.md)
uses eight of the 273 counted properties and eight of the 81 additions.
The choice starts with twelve properties that were completely free in
the initial projection. Reproduce the projection at `4412d00cca` and
in the present checkout with the following command, shortening the list
to compare the initial segments.

```sh
uv run python -m topology_by_example.rows project --properties basically-disconnected,collectionwise-hausdorff,core-compact,countable-type,locally-ccc,projectively-rothberger,pseudonormal,sigma-discrete,sigma-locally-finite-k-network,sigma-locally-finite-pi-base,strongly-star-compact,weakly-locally-compact,first-countable,dense-isolated-points,countably-many-clopen-sets,t0
```

| Number of properties | Initially possible | Realisable |
| ---: | ---: | ---: |
| 12 | 4,096 | 1,842 |
| 14 | 14,336 | 5,504 |
| 15 | 26,368 | 8,924 |
| 16 | 50,624 | 17,596 |

The full choice eliminates 33,028 assignments. The number of possible
partial specifications falls from 40,523,652 to 28,028,736. Closing the
same positive set forces more conclusions in 46,052 of 65,536 cases.
The minimal premises for a single conclusion give 36 implications,
of which 34 were absent from the initial theory. There are 15 pairs,
9 triples, 4 quadruples and 8 quintuples of hypotheses. For all conclusions
together 26 clauses with 108 literal occurrences suffice. Both bounds
are attained simultaneously.

The difficult cases concern pseudonormality without collectionwise
Hausdorffness. A Luzin family gives a closed discrete set that cannot
be separated. Changing the neighbourhoods of its points or adjoining a
connected part preserves this obstruction while changing compactness
and the real images. The 32 necessary sets of properties are listed
below in the order of the command, with 1 for true. Seventeen assignments
require nine summands with just these generators. Additional examples
give constructions with at most seven.

| Word | One representative |
| --- | --- |
| `1011111001011110` | [luzin-fence](../../content/spaces/luzin-fence/index.md) |
| `1111111111111110` | [indiscrete-pair-closed-extension](../../content/spaces/indiscrete-pair-closed-extension/index.md) |
| `1011101001010101` | [luzin-ultrafilters](../../content/spaces/luzin-ultrafilters/index.md) |
| `1111101001110101` | [stone-cech-naturals](../../content/spaces/stone-cech-naturals/index.md) |
| `0011111101011101` | [luzin-traces](../../content/spaces/luzin-traces/index.md) |
| `1111101111011101` | [discrete-reals](../../content/spaces/discrete-reals/index.md) |
| `1111111111011101` | [discrete-naturals](../../content/spaces/discrete-naturals/index.md) |
| `0111111101111101` | [escaping-branches](../../content/spaces/escaping-branches/index.md) |
| `1101111110110011` | [open-extension-rigid-tree-layer](../../content/spaces/open-extension-rigid-tree-layer/index.md) |
| `1111111111111011` | [gap-grid](../../content/spaces/gap-grid/index.md) |
| `1000111111000111` | [column-branches](../../content/spaces/column-branches/index.md) |
| `1110111101110111` | `closed-extension(finite-set-words)` |
| `1111111101110111` | [branch-tip-private](../../content/spaces/branch-tip-private/index.md) |
| `1100111111110111` | `finite-support-extension(linked-grid-rows)` |
| `1101111111110111` | [countable-scott-lattice](../../content/spaces/countable-scott-lattice/index.md) |
| `1001111101001111` | [luzin-branches](../../content/spaces/luzin-branches/index.md) |
| `1101011111101111` | `finite-support-extension(fence-fan)` |
| `1111111111101111` | `finite-support-extension(duplicate-coded-cylinder-space)` |
| `0011101001011111` | [height-leaves](../../content/spaces/height-leaves/index.md) |
| `0111101111011111` | [sequence-bridges](../../content/spaces/sequence-bridges/index.md) |
| `1111111111011111` | [open-branching-fence](../../content/spaces/open-branching-fence/index.md) |
| `1111011100111111` | [either-or](../../content/spaces/either-or/index.md) |
| `1111111100111111` | `finite-support-extension(wide-psi)` |
| `1110111001111111` | `finite-support-extension(closed-extension(cantor-intervals))` |
| `1111111101111111` | `open-extension(layer-psi)` |
| `0111101011111111` | [chevron-cantor-tree](../../content/spaces/chevron-cantor-tree/index.md) |
| `1111111011111111` | `closed-extension(chen-dcpo)` |
| `1011110111111111` | [pseudocircle](../../content/spaces/pseudocircle/index.md) |
| `1111110111111111` | `closed-extension(small-induced-labels)` |
| `1101111111111111` | `open-extension(multi-fan)` |
| `0111111111111111` | [second-limit-ordinal](../../content/spaces/second-limit-ordinal/index.md) |
| `1111111111111111` | [one-point-space](../../content/spaces/one-point-space/index.md) |

## Isolated points and local compactness

The [fifteen-property study](../../content/slices/isolated-points-and-local-compactness.md)
uses seven counted properties and eight additions. The projection at
`4412d00cca` contains every assignment. There are exactly 16,532 realisable
assignments out of 32,768, and 11,674,080 realisable partial specifications
out of 14,348,907. All twelve minimal implications are required. They
use 46 literal occurrences. Two properties remain freely variable even
when the other thirteen are fixed, giving 4,133 possibilities on those
thirteen.

```sh
uv run python -m topology_by_example.rows project --properties basically-disconnected,countably-many-clopen-sets,frechet-urysohn,limit-point-compact,locally-ccc,locally-sigma-compact,projectively-rothberger,sigma-locally-finite-pi-base,dense-isolated-points,sigma-locally-finite-network,weakly-first-countable,star-lindelof,density-at-most-c,core-compact,sigma-discrete
```

The 27 necessary combinations below generate all possibilities. Fourteen
assignments need ten summands using only these generators. The constructions
in the study use at most seven with the additional examples.

| Word | One representative |
| --- | --- |
| `100111011001110` | [stone-cech-naturals](../../content/spaces/stone-cech-naturals/index.md) |
| `111110111111110` | `closed-extension(hofmann-lawson-space)` |
| `110111111111110` | [cofinite-mad-markers](../../content/spaces/cofinite-mad-markers/index.md) |
| `111111111111110` | `closed-extension(torus)` |
| `100111011101101` | [rational-ultrafilter-pairs](../../content/spaces/rational-ultrafilter-pairs/index.md) |
| `111100111111101` | [twin-apex-full](../../content/spaces/twin-apex-full/index.md) |
| `111110111111101` | [twin-apex](../../content/spaces/twin-apex/index.md) |
| `110111111111101` | [arens-with-bridges](../../content/spaces/arens-with-bridges/index.md) |
| `111111111111101` | [dispersion-tail-one-point-nat](../../content/spaces/dispersion-tail-one-point-nat/index.md) |
| `111111111111011` | [shared-sequence-fans](../../content/spaces/shared-sequence-fans/index.md) |
| `101111011110111` | [real-point-pairs](../../content/spaces/real-point-pairs/index.md) |
| `111111111110111` | [outer-sequence-fans](../../content/spaces/outer-sequence-fans/index.md) |
| `100110011001111` | [rational-ultrafilter-levels](../../content/spaces/rational-ultrafilter-levels/index.md) |
| `110111111101111` | [lower-mad-private](../../content/spaces/lower-mad-private/index.md) |
| `111111111101111` | [branch-tip-private](../../content/spaces/branch-tip-private/index.md) |
| `111101101011111` | [either-or](../../content/spaces/either-or/index.md) |
| `111111101011111` | `finite-support-extension(all-sequence-tips)` |
| `111110111011111` | [generic-intervals](../../content/spaces/generic-intervals/index.md) |
| `110111111011111` | [layered-mad-markers](../../content/spaces/layered-mad-markers/index.md) |
| `111111111011111` | `open-extension(layer-psi)` |
| `111111100111111` | [staircase-rows](../../content/spaces/staircase-rows/index.md) |
| `111111110111111` | [gap-grid](../../content/spaces/gap-grid/index.md) |
| `011111011111111` | [rational-column-bridges](../../content/spaces/rational-column-bridges/index.md) |
| `111011111111111` | [ray-tip](../../content/spaces/ray-tip/index.md) |
| `101111111111111` | `private-extension(indiscrete-double(discrete-naturals))` |
| `011111111111111` | [two-limit-sequence](../../content/spaces/two-limit-sequence/index.md) |
| `111111111111111` | [one-point-space](../../content/spaces/one-point-space/index.md) |

An exploratory sixteenth property was countable metacompactness. This
left a gap between the projection and the examples. Submetacompactness
instead gives the finite-order argument for the π-base and two local
σ-compactness criteria. Inserting `submetacompact` as the third column
in the command above gives 65,536 initially possible assignments and
30,748 remaining candidates. The search did not supply representatives
for the maximal omissions `1101110111111110`, `1010110011001111` and
`1111110111011111`. The complete classification above omits this
sixteenth property. The search alone does not decide these three cases.

To check the implication lists, clause bounds and necessary generators,
then replay the examples, use

```sh
uv run pytest tests/test_finite_study_theories.py
uv run python -m topology_by_example.study_replay compact-neighbourhoods-and-separation
uv run python -m topology_by_example.study_replay isolated-points-and-local-compactness
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
