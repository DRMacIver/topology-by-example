# Diagnosis of the minimal projected gaps

The [explicit constructions](z3-search.md#explicit-constructions) left 17 minimal gaps over the 23
projected coordinates: 230 complete projections are allowed by the sixteen Lean-proved exclusion rules
and 207 are witnessed. `tools/finite_poset_gap_diagnosis.py` diagnoses each gap mechanically, to decide
which search would close it. All witnesses here were computed by the evaluator of
`tools/finite_poset_search.py`. All 230 witnesses have since been certified in Lean (see the status
paragraph of the outcome section). The rules listed at the end are conjectures checked only against the
computed witnesses.

## What the tool computes

For each minimal gap the tool lists its literals and its allowed completions. All of these are
unwitnessed. For each completion it gives the witnessed projections at minimum Hamming distance, with the
literals in which they differ and the smallest witness poset. It then computes the **repair sets**. A
repair set is the set of gap literals violated by a witnessed projection that comes as close as possible
to satisfying the whole gap. Every one of the 17 gaps has repair sets of size one.

Each coordinate is classified by whether it can change when one beat point is added or removed. A
**core-invariant** coordinate depends only on the beat-point core. A repair set is then classed as
*decorate* if all its literals are core-sensitive, *new-core* if all are core-invariant, and *mixed*
otherwise. Decorating means adding beat points to the nearest witness, which keeps every core-invariant
coordinate.

For several core-sensitive coordinates, truth passes from a poset to its core. A decoration of a witness
whose core fails such a property can never have it. The tool computes the core of each nearest witness
and marks a decoration repair as *decorate-blocked* when this happens.

With `--probe-decorations LIMIT` the tool tries every way of adding one beat point to a decoration
witness, then two twin beat points, then three. It stops when it finds a poset satisfying the gap or after
`LIMIT` evaluations. Twin beat points have the same lower and upper sets, so any permutation of them is an
automorphism. Three twins therefore make the homeomorphism group nonabelian.

## Core invariance

A core-invariant coordinate never changes when a beat point is added or removed. A core-sensitive
coordinate can change when this is done to some small poset. For a core-sensitive coordinate, "truth
passes to the core" means that removing a beat point never makes it fail.

| Coordinates | Class | Truth passes to the core | Reason |
|---|---|---|---|
| empty | invariant | — | a beat point needs a point to beat |
| connected, H-space, Euler characteristic zero | invariant | — | removing a beat point is a strong deformation retraction; by Stong's theorem an H-space is a space with a contractible component |
| fixed-point property | invariant | — | retract argument below |
| discrete, indiscrete, size one, uniquely homogeneous | sensitive | yes | such spaces have no beat points |
| normal, covering dimension at most one, ultraconnected | sensitive | yes | removing a beat point never increases the number of minimal points below a point |
| extremally disconnected, hyperconnected | sensitive | yes | the dual statement for maximal points |
| completely normal, hereditarily connected | sensitive | yes | hereditary |
| biconnected, has a dispersion point | sensitive | yes | by the classification of such finite posets used in `finite_poset_frontier.py` (points, stars, the three-point chain) |
| almost discrete, rigid, abelian homeomorphism group, semiregular, homeomorphism fixed-point property | sensitive | no | both values change in small examples |

**Fixed-point property.** Let x be a beat point of P that beats y, and let r : P → P − x send x to y.
This map is a retraction, so the fixed-point property passes from P to P − x. Conversely, suppose that
P − x has the property and f : P → P has no fixed point. Then r ∘ f fixes some z, so f(z) = x and z = y.
Since x and y are comparable, so are f(x) and f(y) = x. The iterates of f starting at x then form a
monotone sequence, which stabilizes at a fixed point, a contradiction.

**Counting minimal points.** Suppose a minimal point x is removed. Being a beat point, x has a least point
u above it, and every point above x also lies above u. If u becomes minimal, it takes the place of x in
each count.

An empirical check (`--beat-check 8`) agrees with the table. It covers every pair (P, x) with x a beat
point of a poset P of at most eight points: 120,450 pairs. The invariant coordinates never changed. The
coordinates marked "yes" were never gained by adding a beat point. Each of the five two-way coordinates
was gained and lost.

## The 17 gaps

Witnesses are named by their source: a construction from the constructions report, a Z3 or targeted
witness of the search reports, or `search-9#i` from the exhaustive catalogue. The repair column lists the
decoration repairs and the core each one keeps. Every gap also has new-core repair sets, which flip the
fixed-point property, the H-space property, connectedness or the Euler characteristic of a witness,
usually a catalogue poset. These are omitted. The probe used `--probe-decorations 1500` on witnesses of at most 40 points.

| # | Gap | Decoration repair (nearest witness, points / core) | Class | Probe result and next move |
|---:|---|---|---|---|
| 1 | dim ≤ 1, FPP, χ = 0 | dim ≤ 1: circle model (14/14), whose core fails it | new-core | blocked; needs a new core with dim ≤ 1, FPP and χ = 0 (conjecture A) |
| 2 | rigid, FPP, χ = 0 | rigid: circle model (14/14) | decorate | **closed**: circle model + 1 beat point (15) |
| 3 | semiregular, FPP, χ = 0 | semiregular: circle model (14/14) | decorate | none among all 1,050 extensions by 1–3 twins; multi-point decoration search, or conjecture B |
| 4 | nonabelian, FPP, χ = 0 | nonabelian: circle model (14/14) | decorate | **closed**: circle model + 3 twin beat points (17) |
| 5 | abelian, SR, dim > 1, FPP, not H | abelian: projective-plane face poset (31/31); SR: search-9#213, circle model; dim > 1: decorated suspension | decorate | **closed**: projective plane + 1 beat point (32) |
| 6 | abelian, not SR, dim ≤ 1, FPP, not H | abelian: z3-trial-dimension-one (33/33); not SR: decorated suspension; the dim ≤ 1 repairs are blocked | decorate | **closed**: z3-trial-dimension-one + 1 (34) |
| 7 | rigid, SR, dim > 1, FPP, not H | rigid: projective plane (31/31); SR: z3-expanded-rigid-torsion-1 (33/31); dim > 1: decorated suspension (54/51) | decorate | **closed** in the second round: projective plane + 2 beat points (33) |
| 8 | rigid, not SR, dim ≤ 1, FPP, not H | rigid: z3-trial-dimension-one (33/33); not SR: decorated suspension; the dim ≤ 1 repair is blocked | decorate | **closed**: z3-trial-dimension-one + 1 (34) |
| 9 | nonabelian, SR, dim ≤ 1, FPP, not H | SR: z3-trial-dimension-one (33/33); nonabelian: decorated suspension (54/51); the dim ≤ 1 repair is blocked | decorate | none in 1,500 tries, nor in 400 on the decorated suspension; multi-point decoration search |
| 10 | not rigid, abelian, dim ≤ 1, FPP, not H | abelian: z3-trial-dimension-one; not rigid: decorated suspension; the dim ≤ 1 repairs are blocked | decorate | **closed** by the same 34-point poset as gap 6 |
| 11 | not rigid, abelian, SR, FPP, not H | abelian: projective plane; SR: search-9#213, circle model; not rigid: decorated suspension | decorate | **closed** by the same 32-point poset as gap 5 |
| 12 | not rigid, SR, dim ≤ 1, FPP, not H | SR: z3-trial-dimension-one; not rigid: decorated suspension (54/51); the dim ≤ 1 repair is blocked | decorate | **closed** in the second round: decorated suspension + 1 beat point (55) |
| 13 | abelian, dim > 1, disconnected, no homeomorphism fixed point, not H, χ ≠ 0 | abelian: search-9#186 (9/9); dim > 1: doubled suspension (108/102); no homeomorphism fixed point: three 10–14-point Z3 witnesses | decorate | none: every 1–3-twin extension tried; disjoint-union search |
| 14 | abelian, not SR, disconnected, no homeomorphism fixed point, not H, χ ≠ 0 | as gap 13, plus not SR: doubled suspension | decorate | none: every extension tried; disjoint-union search |
| 15 | rigid, SR, dim ≤ 1, disconnected, not H, χ = 0 | rigid: four 12–14-point Z3 witnesses; dim ≤ 1, SR: one each | decorate | **closed**: search-before-fixed-point-sweep#242 + 1 beat point (15) |
| 16 | rigid, SR, dim > 1, disconnected, not H, χ ≠ 0 | rigid: Z3 witnesses (14/10, 14/12); SR: a 12-point Z3 witness; dim > 1: distinct suspensions (114/108) | decorate | none: every extension tried; disjoint-union search |
| 17 | rigid, not SR, dim ≤ 1, disconnected, not H, χ ≠ 0 | rigid: search-9#204 (9/9), a 10-point and a 37-point witness; not SR: distinct suspensions; the dim ≤ 1 repair is blocked | decorate | **closed** in the second round: distinct suspensions + 1 beat point (115) |

In the table, SR stands for semiregular, H for the H-space property, and χ for the Euler characteristic.

**Counts.** Without the probe, one gap is *new-core* (gap 1) and 16 are *decorate*: each has a
decoration repair that is not blocked. No gap is *mixed*, since all repair sets have size one. The probe
closes eight gaps: 2, 4, 5, 6, 8, 10, 11 and 15. Six distinct posets do this, since one 32-point poset
settles gaps 5 and 11 and one 34-point poset settles gaps 6 and 10.

An independent checker recomputed all 23 coordinates of each poset and confirmed every claimed gap. It
was written earlier for the constructions and shares no code with the evaluator. Seven of the eight
closures add one beat point; gap 4 adds three twins. All were computed witnesses; the rows they
witness were later certified in Lean (see the status paragraph below).

Adding the six posets gives 213 witnessed projections out of 230. Nine minimal gaps remain: gaps 1, 3, 7,
9, 12, 13, 14, 16 and 17 above. No new minimal gap appeared.

A second round reran the probe with the six posets added. It used 400 tries per witness and allowed
witnesses of up to 120 points, so it reached the decorated suspensions. It closed three more gaps:

* gap 7, by one beat point added to the 32-point poset of the first round;
* gap 12, by one beat point added to the 54-point decorated suspension;
* gap 17, by one beat point added to the 114-point distinct suspensions.

The independent checker again confirmed all three. With these, 216 of the 230 projections are witnessed,
and six minimal gaps remain: gaps 1, 3, 9, 13, 14 and 16 above. Gap 1 needs a new core. Gaps 3 and 9 need
a semiregular decoration with the fixed-point property, and gaps 13, 14 and 16 are disconnected. Every
one-point and twin extension of the small near-miss witnesses for gaps 13, 14 and 16 was tried.

## Outcome: every gap witnessed

Three later passes closed the six remaining gaps: a semiregular decoration for gaps 3 and 9, disjoint
unions for gaps 13, 14 and 16, and a double suspension for gap 1. All the witnesses are now
constructions in `tools/finite_poset_constructions.py`. Each is given by a recipe, a term built from
named bases with a few operators:

* adding twin beat points (`add_beat_points`), the move of the decoration probe;
* adding one new maximal point directly above each of some chosen points (`add_maximal_points`);
* semiregularisation (`semiregularise`), which adds a maximal point above every non-maximal point;
* the non-Hausdorff suspension (`suspension`), which adds two incomparable points below everything;
* disjoint union.

The bases are the circle model, face posets of triangulations of the projective plane and the decorated
suspension of the constructions note. Two bases are search outputs and are stored with their provenance
in `tools/data/finite_poset_bases.json`: the 33-point `z3-trial-dimension-one` and the 14-point
`search-before-fixed-point-sweep#242`, stored as `z3-sweep-242`. Each construction that replaces a
scratch poset reproduces it, with all 23 evaluated coordinates. Those of the semiregular decorations match
after the stable relabelling by lower-set size that their search applied; the rest match exactly. Every
construction is labelled along a linear extension, as the evaluator's order complex requires. `--manifest`
writes each recipe with its 23 values and the gaps it settles, for a later certification pass.

| # | Smallest witness (points) | How it is built | Other witnesses |
|---:|---|---|---|
| 1 | double suspension of the circle model (18) | S(S(C)), C the 14-point circle model | its decorations below |
| 2 | circle model + beat point (15) | one beat point above point 0 | rigid double suspension (20) |
| 3 | semiregular circle model (20) | C + maximal points above 6 chosen points | the semiregularisation of S(S(C)) (32) |
| 4 | circle model + three twins (17) | three twin beat points above point 0 | S(S(C + three twins)) (21) |
| 5 | semiregular circle model (20) | as gap 3 | projective-plane faces + beat point (32) |
| 6 | double suspension of the circle model (18) | as gap 1 | `z3-trial-dimension-one` + beat point (34) |
| 7 | semiregular rigid circle model (21) | the gap 2 witness + maximal points above 6 points | projective-plane faces + 2 beat points (33) |
| 8 | rigid double suspension (20) | S(S(C + beat point)) + a beat point above point 0 | `z3-trial-dimension-one` + another beat point (34) |
| 9 | semiregular dimension-one witness (35) | `z3-trial-dimension-one` + maximal points above points 0 and 1 | semiregularisation of S(S(C + three twins)) (35) |
| 10 | double suspension of the circle model (18) | as gap 1 | decorated suspension + beat point (55) |
| 11 | semiregular circle model (20) | as gap 3 | projective-plane faces + beat point (32) |
| 12 | semiregularisation of S(S(C)) (32) | `semiregularise` | decorated suspension + beat point (55) |
| 13 | two copies of a rigid projective plane (98) | A ⊔ A, A the reverse face poset of the 16-facet rigid triangulation | (A + point) ⊔ (A + point) (100) |
| 14 | two copies of a rigid projective plane, each with a point (100) | a maximal point above point 6 of each copy | two decorated suspensions, each with a point (110) |
| 15 | `search-before-fixed-point-sweep#242` + beat point (15) | one beat point above point 3 | — |
| 16 | two distinct rigid projective planes (104) | A ⊔ A′, from the 16- and 18-facet rigid triangulations | — |
| 17 | distinct suspensions + beat point (115) | one beat point above point 0 | — |

A gap row names one witness; the coverage count below decides whether every allowed completion of the gap
is witnessed. For gaps 3 and 9 the search kept the pruned decoration. The full semiregularisations of the
circle model (24 points) and of `z3-trial-dimension-one` (56 points), and the full one of the gap 4
witness (27 points), also satisfy the gaps. They were dropped as supersets of the pruned ones; the pruned
ones lose the argument that the homeomorphism group embeds, and their values are computed directly.

**Observations used.** These are expected, with paper arguments in the scratch notebooks, and none is
proved in Lean.

* *Semiregularisation.* A finite T₀ space is semiregular exactly when, writing M(x) for the set of
  maximal points above x, M(x) ⊆ M(p) implies p ≤ x. Add a new maximal point m_x directly above each
  non-maximal point x. The result is semiregular, since m_x lies in M(p) only when p ≤ x. Each m_x is a
  beat point, so the core is kept, and with it connectedness, the fixed-point property, the H-space
  property and the Euler characteristic. The minimal points below each point are unchanged, so covering
  dimension at most one is kept. Every homeomorphism extends, so a nonabelian homeomorphism group stays
  nonabelian. Pruning the added points keeps only what is recomputed.
* *Non-Hausdorff suspension.* S(V) adds two incomparable points below all of V. Every point of V then
  lies above exactly two minimal points, so S(V) has covering dimension at most one. Its order complex is
  the suspension of that of V, so χ(S V) = 2 − χ(V). If V is nonempty and has the fixed-point property,
  so does S(V): an order-preserving self-map either fixes a new point or maps V into V. So S(S(C)) has
  dimension at most one, the fixed-point property and χ = 2 − (2 − 0) = 0.
* *Disjoint unions.* A homeomorphism of a disjoint union permutes the components, matching isomorphic
  ones. So a union of rigid, pairwise nonisomorphic components is rigid, and for X connected and rigid
  the homeomorphism group of X ⊔ X has order two and its generator fixes no point. Normality,
  extremal disconnectedness, semiregularity and covering dimension are conditions on principal upper and
  lower sets, so they hold for the union exactly when they hold for each component. Euler characteristics
  add. A finite space is an H-space exactly when some component has a one-point core.

**Combined coverage.** Over the 230 complete projections allowed by the sixteen exclusion rules, the
earlier searches and the first round witness 207. The 23 constructions added since witness 23 more,
one projection each, so all 230 are witnessed and no minimal gap remains. Closing gap 1 exposed three new minimal
gaps, the analogues of gaps 2–4 on the new core: dimension at most one, the fixed-point property and
χ = 0 together with being rigid, semiregular, or having a nonabelian homeomorphism group. Closing those
exposed two more, rigid and semiregular, and nonabelian and semiregular, each with the same three
literals. The same operators applied to S(S(C)) settle all five:

* S(S(C + three twins)), 21 points, nonabelian;
* S(S(C + beat point)) with one more beat point, 20 points, rigid;
* the semiregularisation of S(S(C)), 32 points;
* the semiregularisation of S(S(C + three twins)), 35 points, nonabelian;
* the rigid double suspension with maximal points above ten chosen points, 30 points, rigid and
  semiregular.

The independent checker recomputed all 23 coordinates of all 31 constructions and agrees with the
evaluator on every one, including the fixed-point property by SAT. `tools/finite_poset_gap_diagnosis.py`,
given the constructions report as an extra `--known` input, also finds 230 witnessed and no gap.

**Status.** All 230 projections now have certified witnesses. For each of them a poset code in
`lean/TopologyByExample/Slices/FiniteT0/Witnesses/` (generated by `tools/gen_finite_t0_witnesses.py`) has
all 23 values proved by kernel computation:

* seventeen coordinates by deciders on poset codes;
* the Euler characteristic as an alternating chain count;
* the H-space property from a dismantling onto the core (Stong);
* the fixed-point and automorphism coordinates from map-search certificates or explicit maps.

Fifty-two clauses proved valid for all finite T₀ spaces cut the allowed rows down to these 230
(`Slices/FiniteT0/UpperBound*.lean`). So exactly 230 projections are realised
(`TopologyByExample.FinitePoset.UpperBound.ncard_realisedProjections`).

## Bounds and near misses

The exhaustive catalogue (`search-9.json`) covers every poset with at most nine points. So none of the 17
gaps has a witness with at most nine points. The probe and the Z3 runs bound only specific searches.

The near misses count witnessed projections that satisfy the gap with one literal dropped. In the gaps
with the fixed-point property (1–12), almost every core-sensitive literal has exactly one near miss. The
only witnessed projection with the fixed-point property and Euler characteristic zero comes from the
circle model, so gaps 1–4 rest on a single core. In gaps 5–12, the near misses for the sensitive literals
are mostly the projective-plane face poset, the 33-point dimension-one witness and the decorated
suspension. Dropping the fixed-point property gives 3–30 near misses. In the disconnected gaps 13–17 each
literal has between one and eight.

## Conjectured rules (unverified)

A gap is minimal, so every proper sub-assignment is witnessed. Hence no clause made from part of a gap's
negation holds on all witnesses. A short rule can exclude a gap only if it is the negation of a short gap
whose extensions include all the gap's allowed completions. The tool lists the gaps with at most four
literals as candidate rules (`--max-rule-literals`). It records which other gaps each candidate would
settle, and how many witnessed projections satisfy each premise set. The four candidates are gaps 1–4.
None of them settles any longer gap.

| Candidate | Allowed projections excluded | Witnessed projections satisfying FPP and χ = 0 | Status |
|---|---:|---:|---|
| A. FPP and χ = 0 imply dim > 1 | 6 | 1 (circle model) | **refuted** by the 18-point double suspension S(S(C)) |
| B. FPP and χ = 0 imply not semiregular | 6 | 1 (circle model) | **refuted** by the 20-point semiregular circle model |
| C. FPP and χ = 0 imply not rigid | 4 | 1 | **refuted** by the 15-point decoration |
| D. FPP and χ = 0 imply an abelian homeomorphism group | 4 | 1 | **refuted** by the 17-point decoration |

All four refutations were computed. Each refuting row is among the 230 projections now certified
in Lean, so the refutations are now proved. The rest of this section records the
evidence as it stood before the refutations of A and B. In the other directions the data are less
thin. For candidate A, 30 witnessed projections satisfy dim ≤ 1 and χ = 0 and none has the fixed-point
property. Thirty-two satisfy dim ≤ 1 and the fixed-point property and none has χ = 0.

Candidate A has a reformulation using the table above. The fixed-point property, connectedness and
the Euler characteristic depend only on the core, and covering dimension at most one passes to the core.
Every finite T₀ space with the fixed-point property is connected. So a counterexample exists exactly
when some core is connected, has covering dimension at most one and the fixed-point property, and has
Euler characteristic zero. The search for a counterexample can be restricted to cores.

## Suggested next moves

The suggestions of the first diagnosis (multi-point decoration search, disjoint-union search, a search
for counterexamples to candidates A and B) have all been carried out; see the outcome section. The
certification pass that followed has also been done (see the status paragraph). Over the 23 projected
coordinates nothing remains open. The extension to all 32 coordinates is in
[full-property-extension.md](full-property-extension.md).

## Reproduce

From the repository root, with the scratch inputs of the earlier sections under `work/finite-poset-study/`:

```sh
W=work/finite-poset-study
KNOWN="$W/search-before-fixed-point-sweep.json $W/projected-z3-coverage-after-fixed-point.json \
  $W/projected-z3-coverage-after-symmetry.json $W/known-construction-witnesses.json"
# The 17-gap report (about one second); add --format json for the full data.
uv run tools/finite_poset_gap_diagnosis.py --frontier $W/frontier-lean-exclusions-symmetry-claude.json \
  --catalogue $W/search-9.json --known $KNOWN
# With the decoration probe and the beat-point check (about three minutes).
uv run tools/finite_poset_gap_diagnosis.py --frontier $W/frontier-lean-exclusions-symmetry-claude.json \
  --catalogue $W/search-9.json --known $KNOWN --probe-decorations 1500 --beat-check 8 \
  --format json -o $W/gap-diagnosis-probe.json
```

The combined coverage of the outcome section, with the manifest (about two seconds):

```sh
uv run tools/finite_poset_constructions.py --frontier $W/frontier-lean-exclusions-symmetry-claude.json \
  --known $KNOWN -o $W/promote-coverage.json --manifest $W/witness-manifest.json
uv run tools/finite_poset_gap_diagnosis.py --frontier $W/frontier-lean-exclusions-symmetry-claude.json \
  --catalogue $W/search-9.json --known $KNOWN $W/promote-coverage.json
```

The frontier report is the 16-rule frontier of the [exclusion audit](exclusion-audit.md). Its candidate
enumeration is complete. The decoration posets were collected from the probe report into
`$W/decoration-witnesses.json`, which holds covers and evaluated values. The second round's posets are in
`$W/decoration-witnesses-2.json`. Passing the first file to `--known` reproduces the nine gaps left after
the first round; passing both reproduces the six left after the second.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
