# Covers and domains

## Proposed projection

After the homology study, take the following list in order, on
arbitrary spaces.

```
countably-paracompact countably-metacompact metacompact paracompact
subparacompact submetacompact meta-lindelof
compact-open-basis core-compact c-space b-space sober well-filtered coherent scott
extremally-disconnected baire weakly-lindelof
```

A preliminary count at `b0c0546d4` gives 591 unconditional profiles among
5,338 candidates. All eighteen properties pass in both directions over
nonempty finite sums. The aim is to narrow the projection itself as well
as to produce the maximal examples for each omitted property.

## First round

Work on three obstructions in parallel.

1. [Well-filtered C-spaces](parcels/scott.md). The directed set
   argument should require no separation axiom.
2. [Baire components](parcels/baire.md). Point-finite stars at a
   single stage of a sequence of covers can give compactness of a
   whole component.
3. [Compact open sets in Scott spaces](parcels/compact-open.md).
   Test how far compactness of the basic opens falls short of
   generation by principal upper sets.

In parallel, examine countable covering conditions and the examples
needed after each reduction of the upper bound. Every implication must
have a checked theorem. Each witness must pass all eighteen signed tests.

## The twenty-property projection

The survey above suggested two distinct questions. In particular, the
case of countable paracompactness on locally compact extremally
disconnected spaces leads towards questions about when countable
paracompactness implies paracompactness. Keep those for a separate
investigation. Here take the other seventeen properties, adding
quasi-sobriety to test the role of separation, the Alexandrov property
to test the order, and strong paracompactness to distinguish even
paracompact examples.

```
countably-metacompact metacompact paracompact subparacompact
submetacompact meta-lindelof compact-open-basis core-compact
c-space b-space sober well-filtered coherent scott
extremally-disconnected baire weakly-lindelof quasi-sober
alexandrov strongly-paracompact
```

Projecting the same starting catalogue at `b0c0546d4` gives 4,220
candidates, 632 with unconditional examples, one with only a conditional
example and 3,587 with none. Thus the gap is 3,588. All twenty properties
hold on a nonempty finite sum exactly when they hold on every summand.

## Resolution

The new implications leave 3,336 candidates. In particular the Scott
condition forces a paracompact space to have compact neighbourhoods,
and it then has star-finite open refinements. For each negative
coordinate, maximise the set of positive coordinates subject to the
implications. After removing repetitions there are 36 maximal examples,
17 missing from the starting inventory. They include the
[crossed extensions](parcels/crossed-extension.md) and three families
of incidence and ultrafilter spaces.

Starting from the empty family, combine each family of the current
length with one more example. Keep only the first occurrence of a
pattern, breaking ties by recipe length and then lexicographically.
Use a point for the empty family. The numbers by shortest positive
length in this collection are as follows.

| Length | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Patterns | 37 | 303 | 863 | 1,128 | 735 | 234 | 34 | 2 |

The [witnesses](../../content/certificates/covers-and-domains/witnesses.json)
give every one of these 3,336 patterns unconditionally. The independent
projection and recipe check is
`uv run python -m topology_by_example.study_replay covers-and-domains`.
This excludes the other 1,045,240 assignments. The distinction between
this projection and the exploratory eighteen-property question matters.
The latter includes countable paracompactness and is outside this count.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
