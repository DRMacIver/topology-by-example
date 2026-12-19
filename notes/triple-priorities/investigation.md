# Investigating the ranked triples

The input ranks are frozen in [triples.csv](triples.csv). The ranking is
evidence of a gap at `5fac2c6ac` within a bounded search. It supplies no
proof of impossibility. The first comparison uses main at `158809e22`.
A new main revision may already supply a witness or an exclusion. Measure
each contribution against its own base, keeping changes on main separate.

## First parcels

* Covers. Start with 1, 10, 17, 19 and 23. For 1, analyse the failure
  of shrinking in a nonregular Lindelöf space. Check whether local finiteness
  alone suffices to group an indexed refinement.
* Compact tests. Start with 3, 4, 6, 7 and 12. Test the universal
  implications and possible examples with nonclosed diagonals against
  the actual definitions of the separation properties.
* Paths. Start with 2, 5, 8, 11, 14, 15, 16, 18, 20 and 22. Check
  local contractibility, path images and the known non-Hausdorff
  counterexamples, including the interval with absorbing tails.

Each parcel aims at a written mathematical argument first. Record usable
statements and witnesses with ranks, unresolved obstacles and evidence.
Keep drafts in staging and proof development in Wip until checked.
The coordinator owns updates to the comparison, further searches, the
catalogue, integration, independent review and validation.

## Rank 21

In a [Rothberger space with countable pseudocharacter](../../content/theorems/rothberger-gdelta-compact-subsets.md)
every compact subset is countable. Applying this to the image of a path
settles rank 21. Two other consequences concern countable tightness in
compactly coherent spaces and countability under σ-relative compactness.

At `ecad5720a` there were 5,647,019,300,467,124,549 ZFC profiles. For
each implication in the order below, count profiles satisfying its
hypotheses and the negation of its conclusion, then add the implication
before counting the next. The second column of counts uses all the
conditional clauses as well. These are exact counts using PyGanak on
the 305-variable formulas, with the equivalence checks in
[prepare.py](prepare.py). None of the nine ranked triples already
excluded on this base (32, 124, 466, 704, 764, 787, 811, 948, 988)
contributes to these reductions.

| Consequence | ZFC rows removed | Rows removed with conditional clauses |
| --- | ---: | ---: |
| [Constant paths](../../content/theorems/rothberger-gdelta-paths.md) | 95,208,700,952,218,688 | 13,106,653,623,802,968 |
| [Countability](../../content/theorems/rothberger-gdelta-sigma-relative.md) | 85,788,060,161,792 | 11,416,031,578,980 |
| [Countable tightness](../../content/theorems/rothberger-gdelta-compact-tests.md) | 14,651,330,635,872 | 2,774,350,178,206 |
| **Total** | **95,309,140,343,016,352** | **13,120,844,005,560,154** |

This removes 1.6878% of the ZFC bound, leaving 5,551,710,160,124,108,197.

## Rank 73

Every [σ-compact pseudoradial space is compactly coherent](../../content/theorems/pseudoradial-sigma-compact-implies-k1-space.md).
A transfinite sequence witnessing failure of compact coherence would
eventually avoid every compact set. A countable compact exhaustion
would give it a cofinal subsequence indexed by the natural numbers,
whose range with its limit is itself compact.

Using the same counting procedure after rank 21 gives 154,549,703,820,688,684
further ZFC rows removed (2.7838% of the remainder), leaving
5,397,160,456,303,419,513. With the conditional clauses the further reduction
is 59,698,738,007,554,348 rows. The counts for rank 73 alone on `ecad5720a`
are identical, so the two checkpoints have disjoint effects.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
