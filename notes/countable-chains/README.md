# Countable hereditarily connected Alexandrov T₀ spaces

The classification of 22 December 2026 gives 85 profiles. It now extends to
393 of the 394 properties. Each of the 85 profiles has a witness with
**all 394 signs** known. The sole extra coordinate that can still split a
profile is whether the topology is countable.

## Counting cuts

With CH as in the original enumeration, the full theory allows 141
profiles. The [56 remaining cases](cut-gaps.csv) ask for the indicated
space’s other 393 signs together with uncountably many open sets. These
are gaps in the classification. Satisfiability of the implications alone
does not establish that a space exists.

* [Upper sets of the rational chain](../../content/spaces/rational-upper-sets/countably-many-open-sets.md)
  number exactly the continuum. In fact a [homogeneous chain without the Scott
  topology](../../content/theorems/homogeneous-alexandrov-chain-countable-opens-scott.md)
  contains a rational suborder.
* The [ordered sums of blocks](../../content/families/ordered-sums-of-blocks/values/countably-many-open-sets.md)
  have countably many cuts. An upper set that splits an integer block has
  a least member. The other upper sets come from the order of the blocks.
* There are countably many opens under [quasi-sobriety](../../content/theorems/countable-quasi-sober-hereditarily-connected-countable-opens.md),
  the [fixed-point property](../../content/theorems/countable-alexandrov-chain-fixed-point-countable-opens.md),
  or [finitely many orbits and countably many automorphisms](../../content/theorems/countable-alexandrov-chain-finite-orbits-countable-opens.md).
  [Noetherian spaces with countable $k$-network](../../content/theorems/noetherian-countable-k-network-imply-countable-opens.md)
  also have countably many opens.

The test [enumerates every coordinate](../../tests/test_countable_chains.py),
compares the full assignments with complete examples and the indicated
gaps, and checks that the 393-property projection is still exact.

## Why this assignment

`hereditarily-connected`, `t0`, `alexandrov` together say that the space is a linear order whose open sets are the
upper sets (`content/theorems/alexandrov-chain-linear-order.md`). Every property then becomes a statement about a
linear order and its automorphism group. With `countable` added, back-and-forth arguments control the group.

| property | meaning for the order |
|---|---|
| `compact` | least element, or empty |
| `has-generic-point` | greatest element |
| `noetherian` | well-ordered |
| `quasi-sober`, `sober`, `artinian` | reversely well-ordered |
| `scott` | every element other than a least one has an immediate predecessor |
| `fixed-point-property` | nonempty and complete, with both endpoints |
| `anticompact` | every final segment `[x, ∞)` is finite |
| `finite-cantor-bendixson-rank` | finite |
| homeomorphism | automorphism |

## Counts

Rows of all 312 recorded properties, the secondary ones included, that the content's theorems allow. They were
enumerated on 22 December 2026 with the continuum hypothesis assumed (so that the conditional clauses form one theory).
"Before" leaves out the seventeen implications of this classification and keeps every other theorem:

| assignment | before | after |
|---|---|---|
| `hereditarily-connected & t0 & alexandrov & countable` | 657 | 85 |
| `hereditarily-connected & t0 & alexandrov` | 47,418 | 12,240 |

Seventeen implications do this. In the countable case thirteen of them are needed: leaving any one out admits further
rows. The other four follow there from the remaining theorems, and leaving out all four together still gives 85 rows:

- `alexandrov-chain-anticompact-implies-toronto`
- `countable-alexandrov-chain-trivial-stabilizer-no-generic-point-implies-compact`
- `hereditarily-connected-alexandrov-quasi-sober-implies-artinian`
- `hereditarily-connected-finite-cantor-bendixson-rank-implies-finite`

The test still checks this equality on the original vocabulary as part of the larger projection.

The Lean is in `CountableChainOrbits`, `CountableChainOrders` and `CountableChainSpaces` under
`lean/TopologyByExample/Theorems/`. The central fact is that in a countable linear order with countably many
automorphisms, only finitely many points of an orbit lie between two of its points. Consequently each orbit is a
point or a copy of the integers, and the group is abelian.

## Witnesses

Earlier spaces realise 10 profiles. The other 75 have one new space each:

- 74 are ordered sums `A + N·ω + Z·ℤ + B`, given by four finite words in the blocks `1`, `ω`, `ω*`, `ℤ`. Their
  homeomorphisms are known explicitly, so each property is a condition on the words that Lean settles by `decide`. They
  are divided into three families: `finite-ordered-sums-of-blocks` (33 members), `omega-ordered-sums-of-blocks`
  (16, with `Z` empty) and `ordered-sums-of-blocks` (25, the general family, which has the full proofs). A single family
  of 74 members would give a page of 21 MB on the site.
- The other is `rational-upper-sets`. Its profile (homogeneous, without the Scott topology) is not that of any such sum.

A space's id spells its words with `1` = point, `w` = `ω`, `r` = `ω*`, `z` = `ℤ`: `ordered-sum-1-1z-times-integers-1r` is
`1 + (1+ℤ)·ℤ + 1 + ω*`. The Lean is in `BlockSums` and `BlockSumWords` under `lean/TopologyByExample/Theorems/` and in
`lean/TopologyByExample/Spaces/RationalUpperSets.lean`.

The uncountable case (12,240 rows) is untouched. `BlockSums` allows any linearly ordered index set, but its description of
the homeomorphisms says nothing about dense blocks.

## The 85 profiles

min = `compact`; max = `has-generic-point`; S = `scott`; WO = `noetherian`; RWO = `sober`; FPP = `fixed-point-property`; HF = `homeomorphism-fixed-point-property`; H = `homogeneous`; FO = `finitely-many-orbits`; ST = `nontrivial-point-stabilizers`; R = `rigid`; AB = `abelian-homeomorphism-group`; CG = `countable-homeomorphism-group`; TOR = `toronto`. A `1` means that the property holds. The columns do not separate every pair of profiles.

| finite | min | max | S | WO | RWO | FPP | HF | H | FO | ST | R | AB | CG | TOR | realised by |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | 1 | 1 | 1 | `one-point-space` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `four-point-chain` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `one-point-open-extension`, `sierpinski-space` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `right-order-reverse-well-ordered` |
| 1 | 1 | · | 1 | 1 | 1 | · | · | 1 | 1 | 1 | 1 | 1 | 1 | 1 | `empty-space` |
| · | 1 | 1 | 1 | · | 1 | 1 | 1 | · | · | · | 1 | 1 | 1 | · | `left-ray-omega-plus-one` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-1zzr` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-1-z-times-omega-r` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-1-z-times-integers-r` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-wr` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-1zr` |
| · | 1 | 1 | · | 1 | · | 1 | 1 | · | · | · | 1 | 1 | 1 | · | `nat-upper-closed-extension` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-1z1z1` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-1-1z-times-integers-1` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | · | · | 1 | 1 | · | `ordered-sum-1z1` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-1z1zw1` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-1z-times-omega-1` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | · | · | · | `ordered-sum-1-1z-times-integers-1r` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-w1r` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-1rz1` |
| · | 1 | 1 | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-1zz1` |
| · | 1 | 1 | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-1-z-times-integers-1` |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-wzz1` |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-wz-times-omega-1` |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-w-z-times-integers-1` |
| · | 1 | 1 | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-wwr` |
| · | 1 | 1 | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-wz1` |
| · | 1 | · | 1 | 1 | · | · | 1 | · | · | · | 1 | 1 | 1 | 1 | `nat-upper-alexandrov`, `right-order-naturals` |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-1zz` |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-1-z-times-integers` |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | · | · | 1 | 1 | · | `ordered-sum-1z` |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-wzz` |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-1-z-times-omega` |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-w-z-times-integers` |
| · | 1 | · | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-1-r-times-omega` |
| · | 1 | · | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-wz` |
| · | 1 | · | · | 1 | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-ww` |
| · | 1 | · | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-1z1z` |
| · | 1 | · | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-1-1z-times-integers` |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-1zwz` |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-1z-times-omega` |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-w-times-omega-z-times-integers` |
| · | 1 | · | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-1-r-times-omega-w` |
| · | 1 | · | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-1zw` |
| · | · | 1 | 1 | · | 1 | · | 1 | · | · | · | 1 | 1 | 1 | 1 | `right-order-reverse-naturals` |
| · | · | 1 | 1 | · | 1 | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-rr` |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-zzr` |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-z-times-omega-r` |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-z-times-integers-r` |
| · | · | 1 | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-r-times-omega-r` |
| · | · | 1 | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-zr` |
| · | · | 1 | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-zz1` |
| · | · | 1 | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-z-times-integers-1` |
| · | · | 1 | · | · | · | · | 1 | · | 1 | · | · | 1 | 1 | · | `ordered-sum-z1` |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-rzz1` |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-z-times-omega-1` |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-z-times-integers-1r` |
| · | · | 1 | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-r-times-omega-1` |
| · | · | 1 | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-rz1` |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-rzz` |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-rz-times-omega` |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-r-z-times-integers` |
| · | · | · | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-r-times-omega` |
| · | · | · | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-rz` |
| · | · | · | 1 | · | · | · | · | 1 | 1 | 1 | · | · | · | · | `ordered-sum-z-times-integers` |
| · | · | · | 1 | · | · | · | · | 1 | 1 | · | · | 1 | 1 | · | `right-order-integers` |
| · | · | · | 1 | · | · | · | · | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-zz` |
| · | · | · | 1 | · | · | · | · | · | 1 | 1 | · | · | · | · | `ordered-sum-z-times-integers-z` |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | 1 | 1 | · | `ordered-sum-r-times-integers-z` |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | 1 | · | · | `ordered-sum-z-times-omega` |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | · | · | · | `ordered-sum-rz-times-integers` |
| · | · | · | 1 | · | · | · | · | · | · | · | · | 1 | 1 | · | `ordered-sum-r-times-integers` |
| · | · | · | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · | `ordered-sum-z1z` |
| · | · | · | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · | `ordered-sum-z-times-integers-1z` |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · | `ordered-sum-zwz` |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · | `ordered-sum-z-times-omega-w` |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | · | · | · | `ordered-sum-z-times-integers-w` |
| · | · | · | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · | `ordered-sum-r-times-omega-w` |
| · | · | · | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · | `ordered-sum-zw` |
| · | · | · | · | · | · | · | · | 1 | 1 | 1 | · | · | · | · | `rational-upper-sets` |
| · | · | · | · | · | · | · | · | · | 1 | 1 | · | · | · | · | `ordered-sum-1z-times-integers` |
| · | · | · | · | · | · | · | · | · | · | 1 | · | 1 | 1 | · | `ordered-sum-w-times-integers-z` |
| · | · | · | · | · | · | · | · | · | · | 1 | · | 1 | · | · | `ordered-sum-z-times-omega-w-times-integers` |
| · | · | · | · | · | · | · | · | · | · | 1 | · | · | · | · | `ordered-sum-wz-times-integers` |
| · | · | · | · | · | · | · | · | · | · | · | · | 1 | 1 | · | `ordered-sum-w-times-integers` |

This note was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
