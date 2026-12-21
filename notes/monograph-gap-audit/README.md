# Monographs with less than one effective bit remaining

The 21 December 2026 [bounds snapshots](../../data/bounds-history/snapshots.yaml)
at `dbfad2f41` and `e0594b83c` select the same seven other monographs with
a positive gap below one bit. Compact Hausdorff Spaces had a separate
[audit](https://github.com/DRMacIver/topology-by-example/pull/1448).
The counts here refer to the monographs’ explicit examples and exclusions.
The bounds calculation can already use some of the same mathematics through
other projections. A change in these counts does not measure a gain in bits.

| Monograph | Starting bits | Initially unfinished | New ZFC examples | New ZFC exclusions | Newly decided both ways under different assumptions | Still unfinished | Assigned questions |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Separation, Connectedness, and Covering | 0.0034 | 11 | 0 | 0 | 0 | 11 | 2 |
| Non-Hausdorff Topology and Domain Theory | 0.0115 | 12 | 0 | 0 | 0 | 12 | 6 |
| Weak Separation and Compact Subsets | 0.0775 | 21 | 0 | 0 | 0 | 21 | 2 |
| Other Properties | 0.2013 | 1,723 | 0 | 0 | 44 | 1,679 | 94 |
| Homeomorphism Groups | 0.4812 | 882 | 10 | 2 | 0 | 870 | 70 |
| Compact Connected CW-Complexes | 0.4920 | 128 | 5 | 0 | 0 | 123 | 12 |
| Polish Spaces | 0.9484 | 1,210 | 29 | 0 | 0 | 1,181 | 60 |
| **Total** | | **3,987** | **44** | **2** | **44** | **3,897** | **245 distinct** |

An unfinished profile lacks a ZFC decision and lacks evidence on at least one
consistency side. Ten previously two-sided profiles in Weak Separation were
already complete by this criterion. One question, TBE-OP-5010, is used in
two books. The remaining 3,897 profiles comprise 229 with only a conditional
example, 37 with only a conditional exclusion and 3,631 with neither.

## What changed

* **Polish Spaces.** Eight solutions from the oscillating fan family and two
  products involving the sphere and the countable power of the real line give
  ten profiles. Countable dense homogeneity of the plane with rational pairs
  deleted and of the sum of Euclidean spaces gives nineteen more, including
  sums and products. The dispersion point question now asks about weak infinite
  dimension outside countable dimension.
* **Homeomorphism Groups.** Six examples use the finite-history ray. Four reuse
  TBE-OP-6272, 6281, 6381 and 6417. The projective blocks also settle
  [TBE-OP-11548](../../data/open-problems/solutions/TBE-OP-11548.yaml).
  For the two exclusions, a connected compact Hausdorff space with an abelian
  periodic homeomorphism group and finitely many orbits would have all orbits
  dense if infinite. A homeomorphism fixing a point fixes its whole orbit.
  If every homeomorphism has a fixed point this forces the action to be trivial.
* **Compact Connected CW-Complexes.** The five-summand four-square wedge has
  Euler characteristic zero and the fixed-point property. Attaching a suspended
  real projective plane adds torsion. Attaching two real projective planes
  instead gives an infinite fundamental group by retraction onto their wedge.
  An oscillating cylinder at the vertex gives infinitely many orbits in all
  three cases. These constructions complete five further profiles.
* **Other Properties.** Conditional examples rise from 49 to 241. Two
  [implication chains](../../content/slices/other-properties.md) under Martin’s
  axiom at aleph one exclude 81 profiles. Of these, 25 had a conditional
  example before this audit and 19 acquire one here. This leaves 197 with the
  example alone and 37 with the exclusion alone.
* **Volume 1.** TBE-OP-5010 covers nine profiles and TBE-OP-5013 covers two.
  Both need the exclusion side. Each has 210 points left after earlier awards.
* **Domain theory.** Each of the twelve profiles has its own question. Six
  equivalences leave six active targets, TBE-OP-6118–6121 and 6166–6167.
* **Weak Separation.** Fifteen require an exclusion for TBE-OP-7304, with
  165 points left. For the other six, TBE-OP-11658 asks for a model in which
  locally compact spaces of countable tightness with unique sequential limits
  have all compact subsets closed. The examples under diamond already give
  the other direction.

## Choice of questions and points

The [catalogue](../open-problems-survey/catalogue.json) adds 149 questions
and increases 25 existing bounties. The new [Lean statements](../../lean/TopologyByExample/OpenProblems/FrontierMined/MonographQuestions.lean)
are existential. Eight explicitly request consistency of nonexistence and
two request consistency of existence. Awards already paid are unchanged.

| Subject | New questions | New points | Range per new question |
| --- | ---: | ---: | ---: |
| Polish Spaces | 47 | 10,740 | 120–600 |
| Compact Connected CW-Complexes | 11 | 2,220 | 60–360 |
| Homeomorphism Groups | 12 | 1,020 | 60–180 |
| Weak Separation | 1 | 150 | 150 |
| Other Properties | 78 | 1,710 | 10–60 |

The highest priority is the compact metric question about homogeneity and
strong infinite dimension, TBE-OP-0331 (720 points). The Polish extension
TBE-OP-11591 (600) admits a noncompact example. Such an example could leave
the compact question unanswered. TBE-OP-11622 (600) asks for a fixed-point-free
map on a contractible compact metric space of dimension at most one. Its four
assigned profiles warrant a large incentive because the dimension restriction
matters for the fixed-point problem. TBE-OP-2637 and 4903 (540 each) concern
local connectedness and bihomogeneity, respectively. For the CW questions,
homogeneity with the homeomorphism fixed-point property at Euler characteristic
zero merits 360 points, while two concrete wedge problems have 60 each.
Of the 78 new combinations in Other Properties, 74 pay 10 to 30 points.
Broader questions shared with other studies retain their own rates.

## Reproduce the profile index

From the repository root, run

```sh
mkdir -p work
uv run python notes/monograph-gap-audit/audit.py > work/unpaid-profiles.csv
```

Read the pattern from left to right in the order of the study properties,
with the first property at the low bit of the integer. A one means true.
The program matches necessary signed conditions, using the ZFC theory for
auxiliary properties. It follows credited equivalences, accounts for a reversal
of sign, checks the outstanding balance and rejects an assignment if the
needed side is already paid or ineligible. It fails if a profile is left out.
The first applicable question gives one assignment even when several fit.

The consistency signs refer to the **target Lean proposition**. For a
universal implication, constructing a counterexample gives `consistent_not`.
The unpaid points are the balance on the whole question. They cannot be added
over profiles or assumed to be the award for a single consistency direction.
Ruling out a necessary combination rules out every extension. An example for
that combination may leave individual extensions undecided.

Two reductions use an explicit translation. For TBE-OP-0331, a finite open
refinement can be grouped by the original sets it refines, preserving the
order bound (see `TbeOp1242.coveringDimLe_shrink_of_coveringDimLe`). The
partitions of weak infinite dimension supply the required separating pairs of
open sets. For TBE-OP-5793 the [component argument in chapter 6](../../monographs/wip/homeomorphism-groups/chapters/06_frontier.tex)
reduces the compact metric case to a continuum. The credited equivalence
then points to TBE-OP-1777.

## Search and checks

The search used 10,078 study recipes, bounded single-step construction searches
(up to 45,000 evaluations per study), the solutions catalogue and signed
consequences of known partial examples. The last pass checked 20,745 expressions
including the orbit constructions merged in `520802e32`. The separate search
over every pair of inputs was stopped after 47 minutes. No claim of exhaustive
construction search or literature novelty is intended.

The same bounded replay for Lipham Spaces recovered 75 ZFC profiles among
668 candidates and yielded no additional complete profile. The starting gap
was 2.3088 bits. No Lipham bounties were added.

The integrated mathematical inputs at `9a3f23002` passed the targeted Lean
build with warnings as errors, independent checks on the space descriptions,
the 149-statement catalogue replay, the award comparison against `520802e32`,
and the local test suite (2,510 passed, one optional sampling test skipped
without pycmsgen). All four revised PDFs built locally. The
[full branch workflow](https://github.com/DRMacIver/topology-by-example/actions/runs/50797236928)
passed the build, lint, catalogue, award, test and monograph checks.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
