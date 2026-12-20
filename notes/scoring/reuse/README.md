# Getting more out of the formalised library

Review of `158809e22964f3fd288ebb8fbafc7fb8edbe453d` on 19 December 2026.

See the [implementation and validation](implementation.md) for the follow-up
on updated inputs. The measurements below record the original experiment.
For a historical replay use revision `8abcd5674`, where the counter was
`notes/scoring/reuse/count.cpp`. Its production version is now
[`finite_sums.cpp`](../../../src/topology_by_example/finite_sums.cpp).

**Start by feeding partial rows and study constructions to the lower-bound counter.**
I get a lower bound of
**12,206,543,234** distinguishable profiles on the 305 properties. This is 7.96 times the
1,533,568,591 obtained with the existing sum calculation on the same content. Reusing partial
information and constructions closes 2.13 bits. Distinguishing sums by the homeomorphism fixed
point property closes another 0.86 bits. The 54 upper-bound clauses I tested together close
0.0082 bits. Several are nevertheless valuable for finishing individual studies.

These are external calculations and proposals for integration. I used the recorded proof
statuses, checked source statements and replayed deductions. I did not rebuild Lean or
check declarations against compiled modules in this checkout. The general marker argument
below still needs a checked connection to the count. The upper-bound scenarios include
candidates extracted from source signatures. No result, score or award is being published here.

## Comparison on a common baseline

The [saved history](../../../data/bounds-history/snapshots.yaml) ends at `5fac2c6ac`,
before five subsequent merges. It gives 1,434,744,303 for the lower bound and a blended gap
of 31.7034 bits. Comparing directly to that entry would also credit changes already on the branch.

| Scenario at the reviewed revision | ZFC upper | Conditional intersection | Lower used for each half | ZFC gap in bits | Blended gap in bits |
| --- | ---: | ---: | ---: | ---: | ---: |
| Recomputed theory and current sum counter | 6,304,244,285,525,673,130 | 2,189,255,383,487,234,994 | 1,533,568,591 | 31.9368 | 31.1738 |
| Reuse witnesses and separate the two families | same | same | 12,206,543,234 | 28.9441 | 28.1812 |
| Also assume the 54 proposed clauses | 6,262,815,256,631,857,251 | 2,178,791,998,602,136,651 | 12,206,543,234 | 28.9346 | 28.1729 |

The current search found no symbolic quotient reductions on all 305 properties. The last column uses
the [scoring convention](../../../src/topology_by_example/scoring.py), averaging the two
base-two logarithmic gaps. The conditional intersection counts profiles surviving **every**
applicable exclusion context. A witness that exists under one extra axiom can fail this
test. Keep the two upper counts distinct and retain the guards on conditional witnesses.

I would integrate this in three steps. First extend `exact_sum_semilattice_count` with
the partial-row test and replayed recipes. Keep the old count as a regression check.
Next verify the variable-marker construction and count the two HFPP classes separately.
Finally promote the KC theorem and the study-specific results below. These steps can
be checked independently. Only the first two affect the proposed lower bound.

## 1. Recover the missing summands

[The current counter](../../../src/topology_by_example/profile_dag.py) finds 211 properties
that combine by AND or OR on nonempty binary sums, including the guard that the result is
nonempty. Its best projection keeps 200. Only **628 of 2,245** eligible unconditional named
spaces have all 200 entries. A missing entry can be harmless. For example, failure of
compactness on one summand proves failure on the sum regardless of the others.

Normalise each AND column by marking failure and each OR column by marking success.
A finite nonempty sum changes exactly the union of the changed sets of its summands.
For a partial row $s$, let $D_s$ be its certain changes and $M_s$ its certain changes
together with all its unknown entries. To certify an output $Y$ using just these data, form

$$
E(Y)=\{s:M_s\subseteq Y\}.
$$

The test is $E(Y)\ne\varnothing$ and $Y=\bigcup_{s\in E(Y)}D_s$.
Indeed, every selected summand must belong to $E(Y)$ to guarantee the unchanged bits,
and every changed bit needs a supplier. Conversely, sum **all** eligible rows. No bit
outside $Y$ can change, and each bit inside it has already changed on a summand.
This handles the all-neutral output too, which needs an actual summand.
It is an exact test for this information model. Additional mathematical relations can
supply further witnesses. Distinct projections distinguish full profiles even when
we do not know the remaining entries.

This generalises the argument of
[ProjectionSums.realisable_iff](../../../lean/TopologyByExample/Theorems/ProjectionSums.lean)
on 28 coordinates. Its natural inputs include the **6,390** distinct compound recipes from
the unconditional manifests of the ten sparse studies. Each already has a replayable
construction. Evaluate its whole row, retaining only determined values. This includes
products, wedges and blowups as well as sums. Validate transitive axiom requirements
before evaluation, since the permissive evaluator can itself assume the axioms of its leaves.

| Input to the counter | Properties | Distinct input vectors | Distinguishable outputs |
| --- | ---: | ---: | ---: |
| Complete named inputs on the saved projection | 200 | 330 | 1,533,568,591 |
| Partial named inputs on the same projection | 200 | 1,516 | 2,151,088,674 |
| Partial named inputs on all sum columns | 211 | 1,589 | 2,141,636,384 |
| Include the replayed compound recipes | 211 | 7,680 | 6,717,608,612 |
| Omit `h-space` and `cardinality-less-than-c` | 209 | 7,661 | 6,719,551,448 |
| Also infer every forced single value by SAT | 209 | 7,663 | 6,719,551,615 |

The 209-property choice is a heuristic. More columns can prevent a partial sum from
being counted at all. Keep the maximum across trials and preserve the winning projection.
The last pass adds 630 forced values over 8,443 distinct partial assignments, for just
167 additional outputs here. Replaying the recipes has much higher priority.

### Two disjoint classes from the same sums

Use the homeomorphism fixed point property (HFPP) as an extra coordinate. It is absent
from the 209. The following two constructions give opposite answers on it.

* **HFPP false.** For each certified sum $X$, take $X\sqcup X$. The exchange of copies
  has no fixed point. All 209 coordinates are unchanged by idempotence.
* **HFPP true.** Use only connected or totally disconnected nonempty summands. Require at
  least one connected, nonsingleton summand $M$ with HFPP. Keep one such $M$ and discard
  every other summand homeomorphic to it. This preserves the actual 209 values because
  each property is invariant under homeomorphism and its sum law is idempotent. No
  decision procedure for homeomorphism is required. A connected clopen copy of $M$ in
  the remainder would lie in one summand. It cannot lie in a totally disconnected one,
  and in a connected one it would be the whole summand. The deletion excluded this.
  Every homeomorphism therefore preserves $M$ and has a fixed point there. If only $M$
  remains the assertion is immediate.

The ingredients are [MarkerAvoids and the exchange map](../../../lean/TopologyByExample/Theorems/ProjectionMarker.lean),
[sum_hfpp_of_left_of_inv](../../../lean/TopologyByExample/Theorems/HomeomorphismGroupOperators.lean)
and the [interval construction](../../../lean/TopologyByExample/Theorems/ProjectionFree.lean).
The wider application uses a *variable* marker. All 211 sum properties have recorded
invariance declarations. Check those declarations and the finite deletion step during
integration. In particular, a connectedness record means preconnectedness here and needs
the nonempty guard.

A mandatory final OR column records the presence of a suitable marker. Requiring it
gives 5,486,990,928 outputs without the extra SAT pass and 5,486,991,619 with it.
The two classes are disjoint by HFPP. This is the one addition in the calculation.

$$
6{,}719{,}551{,}615 + 5{,}486{,}991{,}619 = 12{,}206{,}543{,}234.
$$

The existing independent projection family gives 33,857,152 unconditionally and
45,227,056 under failure of CH. Neither is known disjoint from these sums. Do not add
them, or add the nested trials in the table. A useful next experiment is to admit the
two extra AND coordinates in [ProjectionGroups](../../../lean/TopologyByExample/Theorems/ProjectionGroups.lean),
finitely many orbits and the compact-open homeomorphism group property, on sums
with **finitely many clopens**. Connected inputs meet that hypothesis. An unrestricted
disconnected input needs a separate proof.

## 2. Which exclusions matter globally?

I compared 25,127 ZFC clauses (including those induced by characterisations) and
37 guarded clauses with four sources. The [full table](upper.tsv) lists each retained
disjunction, its provenance and the number of *additional* excluded assignments in each
count. A tilde negates a property. Counts are disjoint by construction. At step $i$,
count models satisfying all earlier clauses and falsifying clause $i$, then add it.
Individual attribution depends on order. The total does not.

| Source | Inputs tested | Left after removing implications of the rest within that source |
| --- | ---: | ---: |
| Resolved existence questions whose forbidden conjunction still passes SAT | 57 | 25 |
| Index hits outside Wip | 16 | 9 |
| Consequences by cases on CH | 182 | 4 |
| Inputs impossible for a total operator | 23 | 22 |
| All four sources together | 278 | 54 |

This is an inclusion-irredundant selection. Other selections can give the same models.
I checked that each of the 2,375 named rows, all 6,390 replayed constructions, and the
4,239 parsed positive existence answers still separately admit an extension under the
proposed clauses. I also checked the supplemented named rows. These checks detect
conflicts with known examples. They cannot establish a proposed theorem.

**Start with the KC lemma.** In the measured order,
[local injective path connectedness on a KC space implies local arc connectedness](../../../lean/TopologyByExample/Theorems/UniqueSequentialPaths.lean#L140)
accounts for 29,038,082,743,936,628 of the 41,429,028,893,815,879 ZFC exclusions.
It subsumes the needs of TBE-OP-9475 and TBE-OP-9421 in the theory. Prefer this subject
lemma to importing the solution modules. Other readily identifiable sources are

* [unique sequential limits and a countable dispersion set imply well-filteredness](../../../lean/TopologyByExample/Theorems/DispersionSetWellFiltered.lean#L100),
* [the weight bound for perfectly normal σ-compact spaces](../../../lean/TopologyByExample/Theorems/SigmaCompactPerfectlyNormalWeight.lean#L39),
* [sequential compactness together with KC or R₁ excludes a copy of βℕ](../../../lean/TopologyByExample/OpenProblems/Resolved/ProfilesMulti.lean#L89),
* [TBE-OP-11083](../../../data/open-problems/solutions/TBE-OP-11083.yaml), which gives
  the countable chain condition for extremally disconnected sequentially compact spaces.

Preserve the Lean universes, notably `Type` in the weight result and in catalogue
existentials. Move needed proofs out of `OpenProblems` into subject modules or check
the original declarations through the catalogue workflow. Never import that subtree
back into the main library.

**Eliminate an axiom with a case split.** For clauses $A$ under CH and $B$ under its
negation, $A\lor B$ holds unconditionally. Include the three further clauses enabled
by the recorded CH consequence `~continuum-power-aleph-one`. The 14 by 13 pairs give
four independent additions in this selection. For example, a space of cardinality
$\aleph_1$ whose cardinality is not less than the continuum forces CH. If it is a P-space
of weight at most the continuum, it is therefore well-based. These additions remove no
further profiles from the conditional intersection. Do not combine incompatible guards
as premises of a single proof.

**Project operators backwards.** A real input has an image under each total construction.
If its proposed values admit no image satisfying the transfer laws and the ordinary
theory, the input is impossible. An exploratory search for inconsistent inputs gave
[23 small sets of premises](operator-inputs.txt) for the Kolmogorov quotient and one-point
compactification. Replay checks each against the entire corresponding operator formula.
For instance, the quotient test rules out a countable Gδ-space failing asphericity,
and a pseudocompact collectionwise normal locally relatively compact space failing
countable compactness. Sampling found candidates only. No counts use sample frequencies.
Iterating this test with the strengthened theory is a useful search beyond the 23 inputs.

The combined ZFC reduction is 0.6572%. The conditional intersection falls by
10,463,384,885,098,343 assignments, or 0.4779%. These are small relative gains in comparison
with the lower-bound experiment. The large absolute counts in the table should be read
against the common baseline.

## 3. Study work that can be reused immediately

I projected the joint exclusions onto all 16 registered studies. Only two candidate
counts fell. For the [Lipham study](../../../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer051.lean#L278),
second countability and countable dense homogeneity imply metrizability, removing four
patterns (687 to 683). For Polish spaces, [contractible topological groups are locally
path connected](../../../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer053.lean#L1776),
removing thirteen (2,511 to 2,498). TBE-OP-8707 and TBE-OP-9049 remove the same thirteen.
No removed pattern had a replayed witness.

The table compares the **current unconditional manifests** with the other proof sources.
Conditional-only means that the study supplies a conditional recipe but no unconditional
recipe for that pattern. The last two columns count further unconditional patterns, looking
first at named spaces and then at other studies' recipes. These are opportunities to update
the manifests. The scorer can already find a named space or construct the same pattern
independently, and a further unconditional pattern can overlap the conditional column.

| Sparse study | Candidates before exclusions | Unconditional | Conditional only | Further named | Further recipes |
| --- | ---: | ---: | ---: | ---: | ---: |
| Biconnected Polish | 125 | 9 | 0 | 0 | 0 |
| Compact connected CW complexes | 443 | 188 | 0 | 0 | 0 |
| Compact Hausdorff | 598 | 179 | 259 | 3 | 0 |
| Connectedness, separation and covering | 1,467 | 1,456 | 11 | 0 | 0 |
| Homeomorphism groups | 3,044 | 466 | 0 | 0 | 11 |
| Lipham | 687 | 64 | 4 | 0 | 0 |
| Non-Hausdorff domain theory | 1,510 | 1,426 | 0 | 0 | 0 |
| Other properties | 5,226 | 3,171 | 51 | 33 | 14 |
| Polish | 2,511 | 516 | 0 | 8 | 0 |
| Weak separation | 249 | 218 | 31 | 0 | 0 |

* **Share a recipe pool across studies.** The 44 named and 25 other recipe matches are
  distinct within each study. For instance, the sum of the Cantor set and βℕ gives word
  458784 in homeomorphism groups, and the product of the circle and the long line gives
  749024. Recheck the ambient requirements and every signed value at the destination.
* **Thread through conditional witnesses.** The [study replay](../../../src/topology_by_example/study_replay.py)
  already validates them. The study collector in [profile_dag.py](../../../src/topology_by_example/profile_dag.py#L2571)
  takes only unconditional manifest patterns. Feed the conditional ones into the
  conditional side, retaining consistency evidence and the treatment of two-sided
  independence. Compact Hausdorff alone has 438 patterns with a recipe of some kind.
  Deduplicate against the actual closure before claiming a score change. Never combine
  summands across guards without recorded joint consistency.
* **Promote existing named-space answers.** Of 309 parsed named questions with a
  `proved` or `disproved` answer, 90 signed values are absent on unconditional named
  rows. Of these, 51 concern `compact-open-homeo-group`. The two negative answers
  [5698](../../../data/open-problems/solutions/TBE-OP-5698.yaml) and
  [5700](../../../data/open-problems/solutions/TBE-OP-5700.yaml) complete word 2039008
  for the pseudo-arc. [5724](../../../data/open-problems/solutions/TBE-OP-5724.yaml)
  completes word 27712 for `right-order-reals-times-discrete-reals`. Neither is among
  the eleven other recipe matches. Recheck the precise declarations before promoting them.

### Finite T₀ spaces

The dedicated study already goes far beyond what generic deduction recovers. The
[main library](../../../lean/TopologyByExample/Slices/FiniteT0/UpperBoundFinal.lean#L37)
has the exact 230-pattern theorem for the 23-property projection. The
[32-property upper bound](../../../lean/TopologyByExample/Wip/FiniteT0FullUpperBoundFinal.lean#L46)
and [matching classification and witnesses](../../../lean/TopologyByExample/Wip/FiniteT0Compact.lean#L44)
are in Wip. Check their build separately before relying on them in the main library.

I mapped the [coordinate definitions](../../../lean/TopologyByExample/Slices/FiniteT0/BundlePart04.lean#L1949)
to the canonical predicates and imposed both finiteness and T₀. The empty bit is
`empty-space-property`, and size one is equivalent here to nonempty and subsingleton.
That auxiliary bit is uniquely determined. **20 of the 83 clauses** can each fail under
the current generic theory. Adding the full set gives the following exact counts.

| Scope within finite T₀ | Current candidates | With all 83 clauses |
| --- | ---: | ---: |
| 23 projected coordinates | 353 | 230 |
| All 32 study coordinates | 5,485 | 2,260 |
| All 305 canonical properties | 11,058 | 4,548 |

The 4,548 are possible extensions. Only the 32-property projection has the matching
2,260-witness classification here. Use the clauses under their ambient hypotheses. The
6,510 full assignments excluded overlap other proposed rules and are not included as a
separate gain in the headline. This is primarily a way to align the general solver with
the dedicated study and to avoid rediscovering settled finite cases.

## Scope and replay

The [signature index](../../../docs/knowledge-tooling.md) covered 4,282 files and
255,721 declarations across the canonical, Wip and textbook tiers. It returned 18
unentailed public implication candidates, including two from Wip. The absence of direct
textbook matches says little about lemmas that need bridging, extra parameters or a
different conclusion form. I did not manually audit every proof. The separate catalogue
scan recognised 5,880 existence questions, including 603 recorded refutations. It uses
only definite signed answers. Half awards, equivalences and unclassified literature
resolutions need separate interpretation.

The content scan covered 305 properties, 2,375 spaces (2,252 unconditional), 630,546 signed
values, 30 families, 23 axioms and 88 operators. Of 8,309 theorem records, 4,226 were
implications, 2,926 transfers, 73 characterisations and 1,084 general results. The
operator engine compiles 87 operators with unconditional transfer rules. The operator
search was exploratory and the 54 proposals need not exhaust the consequences. The
checks here address reuse for profiles, not correctness of the original informal claims.

Run from the repository root, with assertions enabled. All generated files go under
`work/`. The compiled counter reads matrices with column count, row count and a flag for
a required final column, followed by strings of `0` (neutral), `1` (changed) and `?`
(unknown). Its recursion branches on output bits, drops incompatible suppliers, factors
disjoint components and caches equivalent remaining obligations. It uses at most 256
columns and checks 64-bit arithmetic for overflow.

```sh
d=work/reuse
mkdir -p "$d"
uv run tools/lean_index.py build
uv run tools/lean_index.py harvest --limit 50000 --format json > "$d/harvest.json"
uv run python notes/scoring/reuse/review.py "$d" --harvest "$d/harvest.json"
g++ -O3 -std=c++20 -Wall -Wextra -pedantic -march=native notes/scoring/reuse/count.cpp -o "$d/count"
uv run python notes/scoring/reuse/check.py "$d/count"
for case in base partial all extended joint hfpp strong stronghfpp
do
  echo "$case"
  "$d/count" < "$d/$case.input"
done
```

The last two cases give the two disjoint counts. The complete-input case agrees with
the repository's existing exact sum count. The counter also passed 1,509 checks against
exhaustive subset enumeration on small instances and explicit large cases.
`audit.json` lists all 90 missing cells, 57 uncovered refutations, the joint clauses,
and study words with their witnesses or exclusions. Word bits follow each study's
property order, least significant first. The operator references in the table use
zero-based line numbers in [operator-inputs.txt](operator-inputs.txt). The CH references
index the two ordered lists of guarded clauses in the script.

For the expensive counts use the snapshot workflow's Python 3.13 environment. The
script shortens the ZFC theory from 25,127 clauses to 3,340 by retaining a clause
unless the preceding retained clauses entail it. This preserves all assignments.
`--price` reproduces [upper.tsv](upper.tsv) and `--global-count` recomputes the
two baseline upper counts. Either flag can be omitted separately.

```sh
PYTHONPATH=src uv run --no-project --python 3.13 \
  --with pyganak --with python-sat --with pyyaml --with jinja2 --with markdown --with latex2mathml \
  python -u notes/scoring/reuse/review.py "$d" --harvest "$d/harvest.json" --price --global-count
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
