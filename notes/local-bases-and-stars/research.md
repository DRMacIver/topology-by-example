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

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
