# How far does the theory of the 68 main properties reach?

On 16 December 2026, main at `876cd3a37` admits **11,175,899** different
assignments on the 68 main properties under the unconditional rules used
here. Our witness pool covers **2,299** of these in full, about one in
4,861. The gap measures what this pool and this theory leave undecided.
A missing example can mean an impossible combination, a missing
construction, an incomplete profile or dependence on extra axioms.

* [DIMACS formula](main-68.cnf) gives one irredundant basis with the
  property names in the comments. [Forbidden combinations](main-forbidden.txt)
  gives the same clauses in the same order, with every sign reversed.
  Each line describes a conjunction to avoid. A tilde negates a property.
* [100 uniform draws](sample.csv) gives the full assignments, a smallest
  unwitnessed subset per unwitnessed row, and distances to witnesses.
* [Pair and triple gaps](pairs-and-triples.csv) lists **all** minimal
  unwitnessed pairs and triples allowed by the theory, including ones
  missed by the sample. The frequency column counts draws containing them.

## How soon can one see a gap?

For each row, find the smallest number of its signs that no single profile
in the pool witnesses together. Different subsets can use different spaces.
Testing all small subsets is much easier than exhibiting the whole row.

| First gap | First 100 draws | Exact number of allowed rows |
|---|---:|---:|
| Two signs | 12 | 1,336,936 |
| Three | 51 | 5,418,899 |
| Four | 33 | 4,262,726 |
| Five or more | 3 | 155,039 |
| Whole row witnessed | 1 | 2,299 |

All three sampled rows in the fourth category had a gap of size five.
The Michael line supplied the one complete witness, at zero-based index
65. The next 9,900 draws had no complete witness. The median minimum
Hamming distance to a complete witness was seven in the first hundred.
For a partial profile required to have no disagreement, the median number
of main signs known in the best such profile was 34. The separate
`most_agreements` column permits disagreements.

All 136 individual signs are witnessed. Among 9,112 signed pairs, 282 are
excluded and 8,823 witnessed. The seven others have evidence in both
directions under different hypotheses in the pair audit. Each involves
cardinality below the continuum. Every row containing one of these gaps
has uncountable cardinality below the continuum. Forbidding this in the
unconditional theory would incorrectly impose a consequence of CH.

Of the 400,928 signed triples, 40,764 are excluded and 358,787 witnessed.
Of the remaining 1,377, only 529 have all three pairs witnessed. The first
hundred draws found 190 of the 529. There are 76,727 minimal gaps of size
four, of which the sample found 17,119. Those counts need not correspond
to distinct mathematical explanations.

**Even if every pair and triple gap were forbidden**, 4,420,064 rows would
remain. Requiring witnesses for every four signs as well leaves 157,338.
These are diagnostic filters only. A single new example may cover many
gaps, whereas proving an exclusion removes every row containing it.

## Calculation and checks

The input uses the pair-audit routines in `src/topology_by_example/pair_coverage.py`
from `1c7999f04`, applied to the data and library at `876cd3a37`.
The two revisions have identical property records. All 948 pinned π-Base
queries replay on main. The source contributes no assumptions. Use
`canonical_rules`, `supplemental_rules`, `catalogue_evidence` and
`_joint_theory` as in the unconditional part of the pair audit. The
3,653 distinct clauses include the CH case splits valid unconditionally.
Use named spaces, existence results and the unconditional sparse-study
recipes, closing each profile under SAT consequences. These give 11,007
profiles before projection and deduplication. There is no open-question
filter, informal ledger, conditional witness or random partner search.

Eliminate each non-main variable by keeping the clauses omitting it and
adding all non-tautological resolvents between its positive and negative
occurrences. Skip consequences of retained clauses by SAT. Choose the
least product of positive and negative occurrence counts, breaking ties
by variable number. This computes existential projection. Sampling full
models then discarding the other signs would favour main rows with many
extensions. Repeating with reversed tie-breaking gave a SAT-equivalent
projection. Shorten clauses while they are still implied, then remove
redundant clauses. The resulting basis has 84 pairs, 136 triples, 55
clauses of width four, 28 of width five and two of width six. SAT checked
equivalence, irredundancy and literal minimality. No claim is made that
305 is the fewest possible clauses.

Build a reduced ordered binary decision diagram in the property order
in the DIMACS file. Count valuations exactly and use the uniform valuation
sampler from biodivine-aeon 1.4.2, seed 1, with replacement. The first
100 assignments are distinct and all extend to models of the original
theory. Every complete witness satisfies the projection. To count rows
passing each size test, intersect witness bitsets for each signed subset,
then exclude the unwitnessed combinations from a copy of the diagram.
For rows still unresolved after size four, minimize a hitting set of the
signs absent from each profile. Check every reported gap against the
profiles, including a witness for every one-sign deletion.

As a sensitivity check, combining the two branches' unconditional rules
and witness pools, including the pair branch's additional recipes, gives
11,175,887 allowed assignments, 2,342 witnessed assignments and 462
minimal triple gaps. The distribution of the first gap over 100 draws
with the same seed is unchanged. The combined calculation is experimental
and does not represent a merged Lean build.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
