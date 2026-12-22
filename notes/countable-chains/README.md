# Countable hereditarily connected Alexandrov T₀ spaces

Status: the exclusions are proved in Lean and recorded in `content/theorems/` (22 December 2026). The
realisation half is open work: 10 of the 85 remaining profiles are realised by recorded spaces, 75 are not.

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

Rows of the main properties not excluded by the content's implications, counted with an exact model counter with the
continuum hypothesis assumed (so that the conditional clauses form one theory):

| assignment | before | after |
|---|---|---|
| `hereditarily-connected & t0 & alexandrov & countable` | 723 | 85 |
| `hereditarily-connected & t0 & alexandrov` | 61,540 | 17,375 |

Sixteen implications do this. For the countable case each one is needed: leaving any one out admits further rows.
The Lean is in `CountableChainOrbits`, `CountableChainOrders` and `CountableChainSpaces` under
`lean/TopologyByExample/Theorems/`. The central fact is that in a countable linear order with countably many
automorphisms, only finitely many points of an orbit lie between two of its points. Consequently each orbit is a
point or a copy of the integers, and the group is abelian.

## What remains: witnesses

A classification by hand gives an order for each of the 85 profiles. **It is expected, not verified**: each witness needs its
own check. The shape of that classification, for infinite orders that are neither well-ordered, reversely
well-ordered nor homogeneous:

- With HF, by endpoints and S: 60 profiles. Without HF: 11.
- Within each group the profiles differ by the automorphism group: rigid; countable; uncountable abelian;
  nonabelian; each with finitely or infinitely many orbits, and with or without a point of trivial stabiliser.
- The remaining 14 are 5 finite, 3 well-ordered, 3 reversely well-ordered and 3 homogeneous (ℤ, ℚ and ℤ·ℚ).

Building blocks that should cover them: finite sums of `ℤ`, `ℚ`, `ℤ·ℚ`, `ω`, `ω*` and finite orders, and the products
`(ℤ+1)·ω`, `1+(ℤ+1)·ℤ+1`, `ω·ℤ`, `(ω+ω*)·ℤ`, `ℤ·ω`. The efficient route is a family of ordered sums with lemmas
for each property of a sum, not a separate space for each profile.

## The 85 profiles

min = `compact`; max = `has-generic-point`; S = `scott`; WO = `noetherian`; RWO = `sober`; FPP = `fixed-point-property`; HF = `homeomorphism-fixed-point-property`; H = `homogeneous`; FO = `finitely-many-orbits`; ST = `nontrivial-point-stabilizers`; R = `rigid`; AB = `abelian-homeomorphism-group`; CG = `countable-homeomorphism-group`; TOR = `toronto`. A `1` means that the property holds. The columns do not separate every pair of profiles.

| finite | min | max | S | WO | RWO | FPP | HF | H | FO | ST | R | AB | CG | TOR | realised by |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | 1 | 1 | 1 | `one-point-space` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `right-order-reverse-well-ordered` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `one-point-open-extension`, `sierpinski-space` |
| 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | · | 1 | · | 1 | 1 | 1 | 1 | `four-point-chain` |
| 1 | 1 | · | 1 | 1 | 1 | · | · | 1 | 1 | 1 | 1 | 1 | 1 | 1 | `empty-space` |
| · | 1 | 1 | 1 | · | 1 | 1 | 1 | · | · | · | 1 | 1 | 1 | · | `left-ray-omega-plus-one`, `open-extension(right-order-reverse-naturals)` |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | 1 | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | 1 | 1 | · | 1 | · | 1 | 1 | · | · | · | 1 | 1 | 1 | · | `nat-upper-closed-extension` |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | 1 | · | · | · | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | 1 | · | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | 1 | · | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | 1 | · | · | · | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | 1 | 1 | · | · | · | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | 1 | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | 1 | · | 1 | 1 | · | · | 1 | · | · | · | 1 | 1 | 1 | 1 | `nat-upper-alexandrov`, `right-order-naturals` |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | 1 | · | · | · | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | 1 | · | · | 1 | 1 | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | · | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | 1 | · | · | 1 | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | · | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | 1 | · | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · |  |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | 1 | · | · | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | 1 | · | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | 1 | · | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | · | 1 | 1 | · | 1 | · | 1 | · | · | · | 1 | 1 | 1 | 1 | `right-order-reverse-naturals` |
| · | · | 1 | 1 | · | 1 | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | · | 1 | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | · | 1 | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | · | 1 | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | · | 1 | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | · | 1 | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · |  |
| · | · | 1 | · | · | · | · | 1 | · | 1 | · | · | 1 | 1 | · |  |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | · | 1 | · | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | · | 1 | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | · | 1 | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | · | · | 1 | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | · | · | 1 | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | · | 1 | 1 | 1 | · | · | · | · |  |
| · | · | · | 1 | · | · | · | · | 1 | 1 | · | · | 1 | 1 | · | `right-order-integers` |
| · | · | · | 1 | · | · | · | · | · | 1 | 1 | · | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | · | · | 1 | 1 | · | · | · | · |  |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | 1 | 1 | · |  |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | 1 | · | · |  |
| · | · | · | 1 | · | · | · | · | · | · | 1 | · | · | · | · |  |
| · | · | · | 1 | · | · | · | · | · | · | · | · | 1 | 1 | · |  |
| · | · | · | · | · | · | · | 1 | · | 1 | 1 | · | 1 | 1 | · |  |
| · | · | · | · | · | · | · | 1 | · | 1 | 1 | · | · | · | · |  |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | 1 | 1 | · |  |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | 1 | · | · |  |
| · | · | · | · | · | · | · | 1 | · | · | 1 | · | · | · | · |  |
| · | · | · | · | · | · | · | 1 | · | · | · | 1 | 1 | 1 | · |  |
| · | · | · | · | · | · | · | 1 | · | · | · | · | 1 | 1 | · |  |
| · | · | · | · | · | · | · | · | 1 | 1 | 1 | · | · | · | · |  |
| · | · | · | · | · | · | · | · | · | 1 | 1 | · | · | · | · |  |
| · | · | · | · | · | · | · | · | · | · | 1 | · | 1 | 1 | · |  |
| · | · | · | · | · | · | · | · | · | · | 1 | · | 1 | · | · |  |
| · | · | · | · | · | · | · | · | · | · | 1 | · | · | · | · |  |
| · | · | · | · | · | · | · | · | · | · | · | · | 1 | 1 | · |  |

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
