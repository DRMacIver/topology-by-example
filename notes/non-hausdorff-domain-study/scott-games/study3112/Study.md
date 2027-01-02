# Adding W after PR 3112

This is a separate calculation against
[revision bd2ce81](https://github.com/DRMacIver/topology-by-example/tree/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd).
Append `w-space` after the 27 existing properties and keep the ambient $T_0$ hypothesis. The
registered study and monograph are unchanged.

## 1. The 28-property trial

| Selection | Candidates | ZFC yes | ZFC no | Independent |
|---|---:|---:|---:|---:|
| All | 2,299 | 2,200 | 67 | 32 |
| Scott topology | 638 | 565 | 41 | 32 |
| Scott dcpo | 279 | 245 | 18 | 16 |
| Locally compact Scott dcpo | 127 | 101 | 14 | 12 |

The project replay confirms **2,174** unconditional recipes and the four conditional recipes of PR
3112. The 121 other candidates are decided as follows.

* Exclude 52 using $W+G\Rightarrow$ first countability, then 15 more using W with a compact-open
  basis and Scott topology. Ten of the first 52 also fail the second test.
* Supply 26 unconditional examples. Use 24 sums with the unrestricted height lattice, the space of
  rows with tips, and the existing `spec-reals` witness.
* Supply 28 conditional examples. Use 24 sums with the restricted height lattice and the four
  variants of the nonsober Scott W dcpo.

**Why the transfers work.** In a W-space failing first countability all four new bits of PR 3112 are
false. Quasi-metrizability would give first countability, and so would convergent strong Choquet
play. This also rules out complete quasi-metrizability and quasi-Polishness. Thus one can forget the
four bits, carry out the old 24-property argument, and restore them as zeros. In the sum recipes the
other summand is an existing first-countable witness of the trial, explicitly identified in
[decisions.tsv](decisions.tsv).

The only other conditional profiles are the original four in PR 3112. They all require first
countability and hence W. By the [equivalence theorem](../Expanded.md) each of the 32 conditional
profiles is individually equivalent over ZFC to $\neg\mathsf S$. Thus **2,200 and 2,232 are the only
possible totals**. Both are possible at $\mathfrak c=2^{\aleph_1}=\aleph_2$. Of the 1,973 original
profiles, 1,714 have a unique possible W bit and 259 admit both. The 2,200 unconditional examples
project onto exactly the old 1,969 unconditional profiles.

## 2. Eight rules determine the extensions

Give each of the 1,973 original profiles both values of W. The following eight implications select
exactly the 2,232 possible extensions. In the table $F$ denotes first countability, $G$ convergent
strong Choquet play, and $D$ the $d$-space property. The last column counts assignments rejected by
just that rule.

| Premises | Conclusion | Extra if omitted |
|---|---|---:|
| $F$ | W | 1,293 |
| W, countable | $F$ | 191 |
| W, C-space | $F$ | 26 |
| W, $G$ | $F$ | 42 |
| W, Scott, compact-open basis | $F$ | 15 |
| W, well-filtered | sober | 28 |
| W, core-compact, coherent, $D$ | locally compact | 12 |
| W, well-filtered, coherent, $T_1$ | Hausdorff | 8 |

The fourth and fifth rules are proved in
[Choquet.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/Expanded/Choquet.lean) and
[CompactOpen.lean](../../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/CompactOpen.lean).
The first three use the elementary game implications and countable tightness in a C-space. The last
three use the project's
[quasi-sobriety](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/content/theorems/well-filtered-w-space-quasi-sober.md),
[local compactness](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/content/theorems/coherent-core-compact-d-space-w-space-implies-locally-compact.md)
and
[preregularity](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/content/theorems/well-filtered-coherent-r0-w-space-r1.md)
theorems. The six old rules alone reproduce the 2,299 candidates.

Under $\mathsf S$ strengthen the fifth rule to W, Scott and core-compact imply $F$. This removes 28
further profiles. Add $F$, locally compact, Scott and $D$ imply $G$, removing the remaining four
conditional profiles. Only eight rules are needed if one starts from the 1,969 unconditional old
profiles. From the same 1,973 inputs as before this takes nine.

The two new rules would make a small addition to the existing study. A monograph treatment could put
the failed intersection comparison beside the successful compact tests for convergent play. Both are
uses of countably many neighbourhoods, with different requirements on which points the player
controls.

## 3. Why no shorter lists work

Consider two ways to count rules, always using just the given coordinates. A **positive
implication** allows a conjunction of positive bits on either side. A **clause** is one disjunction
of literals of either sign. An implication with a single conclusion counts as one clause. Multiple
conclusions can cost several clauses.

| Inputs | Target | Minimum positive implications | Minimum clauses |
|---|---|---:|---:|
| 1,973 profiles and both W bits | 2,232 | 8 | 8 |
| Same inputs | 2,200 | 9 | 9 |
| 1,494 profiles and five settings | 1,973 or 1,969 | 16 | 17 |
| Also both W bits | 2,232 or 2,200 | 24 | 25 |
| 1,494 profiles and all 16 settings | 1,973 or 1,969 | 17 | 21 |
| Also both W bits | 2,232 or 2,200 | 25 | 29 |

Here the five settings are the $Q,M,G,P$ strings $0000,1000,0010,1110,1111$ of
[the PR's proof guide](https://github.com/DRMacIver/topology-by-example/blob/bd2ce8130f18ea0ff8af0a6f4d8cdb017fbd27bd/notes/non-hausdorff-domain-study/quasi-polish.md).
Its sixteen lines suffice. The $G,T_D$ line has two conclusions. With all settings allowed, also
impose $M\Rightarrow Q,G$, $Q,G\Rightarrow M$ and $P\Rightarrow M$, grouping identical premises.
Under $\mathsf S$ strengthen the PR's compact-open Scott rule to the locally compact one. This
explains why the minimum from 1,494 inputs stays the same.

**Lower bounds.** For clauses, take a list of excluded words such that for each pair $x,y$ some
unconditional example agrees with every bit common to $x,y$. A clause false at both would be false
on that example. Thus each clause can exclude at most one listed word.

For positive implications intersect the positive bits of all unconditional examples extending the
common positive bits of $x,y$. The second certificate ensures the intersection is contained in $x$
or in $y$, identifying each word with its positive bits. Any implication applicable to both words
can only conclude bits in the intersection. Thus it cannot be violated by both words. These
arguments prove minimality among all rules of the specified forms, even allowing replacements for
the entire list.

Run `python3 -B check.py` and `python3 -B minimal.py` here. The second checks both the upper bounds
and [lower-bound certificates](lower.tsv). To verify the initial enumeration and the 2,174 + 4
catalogue witnesses run `PYTHONPATH=src python -B /path/to/scott-games/study3112/check.py --project`
in the root of the pinned checkout with its dependencies installed. New Lean results, project replay
and the finite calculation are separate checks.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
