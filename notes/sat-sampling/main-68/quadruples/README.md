# Quadruple gaps after the 68-property triple search

At `095cff972` on 16 December 2026, **61,778** signed quadruples have
no known witness even though each of their four triples has one.
Another 287 contain one of [three missing triples](triples.csv).
The total is 62,065 out of 10,276,395 allowed quadruples. A gap means
that no single unconditional profile in this search establishes all
the requested signs. Several gaps can have the same explanation.

[Follow-up with four ZFC examples](resolutions/README.md) records the
solutions of the three triples and the most frequent quadruple. The
counts below describe the search before those examples were added.

## Comparing the searches

| Search | Allowed rows | Complete witnesses | Pair gaps | Triple gaps | Minimal quadruple gaps |
|---|---:|---:|---:|---:|---:|
| [Before the triple search](../narrow/README.md) | 8,303,457 | 2,299 | 0 | 297 | 70,074 |
| [Original formula with the five decisions](../coverage/README.md), current witnesses | 8,249,275 | 2,369 | 0 | 0 | 59,721 |
| [Recomputed restrictions](search.cnf), same current witnesses | 9,004,782 | 2,369 | 0 | 3 | 61,778 |

Holding the earlier search fixed apart from the five decisions isolates
the effect of completing the triples and improving the witness pool.
Of the earlier 70,074 gaps, 53,224 remain on that comparison. Another
6,497 now have all their triples witnessed and first appear as gaps of
size four. Recomputing the restrictions also lets formerly excluded
assignments back in. Relative to the middle line, 763,202 rows enter
and 7,695 leave. All 100 original draws still pass.

## How far a uniform draw gets

| Smallest unwitnessed subset | [First 100 draws](sample.csv) | Exact number of rows |
|---|---:|---:|
| One or two signs | 0 | 0 |
| Three | 2 | 207,662 |
| Four | 95 | 8,565,859 |
| Five or more | 3 | 228,892 |
| Whole row witnessed | 0 | 2,369 |

Of the three draws that got past four, two first failed at five and
one at six. Five of the first 10,000 draws had complete witnesses.
The exact fraction is about one in 3,801. The median distance to the
nearest complete witness in the first hundred was seven signs.
The first hundred encountered 9,416 distinct minimal quadruple gaps,
with a median of 158 per draw. Requiring witnesses for every four
signs would leave just 231,261 rows, of which 2,369 are witnessed in
full. This is a diagnostic test only. The missing quadruples must not
be treated as impossibility clauses.

The [100 most frequent minimal gaps](top-100.csv) are ranked by the
exact number of allowed rows containing each combination. The first
asks for a semiregular, nonseparable space satisfying the countable
chain condition and failing to be functionally Hausdorff. It occurs
in 1,344,095 rows. The first seven share the three signs other than
failure of functional Hausdorffness. Together they occur in only
1,365,618 distinct rows.

[All quadruple gaps](gaps.csv) uses the signed variable numbers in the
comments of the [DIMACS file](search.cnf). The four signs form a
conjunction. A negative number asks for failure of that property.
The columns `current` and `frozen` count full rows containing the
combination in the last and middle searches respectively. Zero means
the combination is excluded in that search. The last two columns
refer to the current search. A 1 in `minimal` means all four triples
are witnessed, 0 means some triple lacks a witness, and a blank means
the quadruple is excluded. The 80 frozen-only gaps are at the end.
The search formula includes research exclusions as well as theorems.

## Why three triples reappear

All [297 earlier decisions](../coverage/coverage.csv) still hold.
The new gaps were outside that query list.

* The main properties use [injective paths](../../../../content/properties/arc-connected.md)
  and [their local version](../../../../content/properties/locally-arc-connected.md).
  TBE-OP-9957 and TBE-OP-11082 now ask about embedded arcs. They no
  longer set aside the corresponding main-property triples. One asks
  for local injective path connectedness with a countable dispersion
  set but without countable tightness. The other asks for a
  hyperconnected, locally injectively path connected space that is
  not injectively path connected.
* [TBE-OP-10534](../../../../data/open-problems/solutions/TBE-OP-10534.yaml)
  now has a witness for strong connectedness, local relative compactness
  and failure of countable paracompactness. The stronger demand of
  failure of countable metacompactness therefore passes the open-question
  filter but still lacks a witness in this pool.

## Inputs and checks

Use the [earlier projection and sampling method](../narrow/README.md)
with the [pair recipes](../../../../notes/pair-completion/recipes.txt)
and [triple recipes](../coverage/recipes.txt) included. The 11,361
ordinary profiles, 185 additional pair recipes and 36 additional
triple recipes give 11,582 profiles, or 9,284 distinct partial or
complete assignments on the main properties. Two details of the
evidence matter for this rerun.

* The [private separability lemma](../../../../lean/TopologyByExample/OpenProblems/Resolved/MultiCataloguePart03.lean#L4313)
  used for TBE-OP-9927 and TBE-OP-10396 assumes only injective paths.
  Add its implication from arc connectedness and a countable dispersion
  set to separability before closing profiles and projecting. The public
  catalogue statements now assume embedded arcs. This extra Lean result
  completes one more profile and lowers the frozen count from 59,760
  to 59,721.
* Follow equivalence awards to the surviving question. For example,
  [TBE-OP-5011](../../../../data/open-problems/solutions/TBE-OP-5011.yaml)
  merged into the [half-solved TBE-OP-0700](../../../../data/open-problems/solutions/TBE-OP-0700.yaml).
  Retain the original signed combination as a filter while its survivor
  remains open or half solved. This adds 50 to the 957 directly open
  or half-solved combinations. Ten are already refuted. As before,
  exclude a row only if the unconditional theory forces a whole
  combination. This cannot cover arbitrary unparsed questions.

For comparison, using only the extracted public statements and direct
open or half-solved statuses gives 9,827,907 rows, seven triple gaps and
61,912 minimal quadruple gaps. The two adjustments above apply only to
this experiment. No catalogue records or deduction rules were changed.

Intersect projections over the recorded consistency contexts separately.
The unconditional projection allows 11,069,108 rows. The axiom contexts
leave 9,694,224, the 210 signed consistency exclusions leave 9,691,738,
and the 22 open combinations in content leave 9,690,657 before the
catalogue filter. The final 337-clause formula was checked by SAT for
equivalence to the filtered projection, irredundancy and literal minimality.
Both unrestricted and restricted samples were checked separately against
the original constraints and the forced signs. Sampling used the same
variable order, biodivine-aeon 1.4.2 and seed 1, with replacement.

For each of the $16\binom{68}{4}=13{,}030{,}160$ signed quadruples,
intersect the four sets of profiles carrying the signs. Check extension
to the search formula by a compatible profile or SAT. Test the four
triples of each surviving gap the same way. Count rows avoiding all
small gaps by intersecting decision diagrams with the corresponding
clauses. Independently traverse all rows in blocks, intersecting bit sets
of rows for each quadruple to obtain its frequency. The two methods
agree on the 231,261 rows surviving through width four.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
