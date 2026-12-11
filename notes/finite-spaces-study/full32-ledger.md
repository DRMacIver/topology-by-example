# The 32-property finite T₀ study: theory ledger and target set

This note says exactly which theory the 2,320 candidate rows of the 32-coordinate finite T₀ study
depend on, how much of it is proved in Lean, and what is still needed. The goal is a Lean certificate
for every candidate row, either a verified witness or a proved exclusion, ending in a theorem that
exactly N rows are realised. For the setting see
[the extension note](full-property-extension.md). Numbers are as of 10 December 2026. The
witnessed-row counts move while the decoration search runs: the scripts recompute them.

**Status, 11 December 2026: every rule is proved, and the target is 2,260 rows.** Hatcher's
Prop. 2.45 and its corollaries (`asphericalTorsionRules`), the Hurewicz-type rule
(`TopologyByExample.hurewiczAcyclic`, `finiteHurewiczAcyclic` and
`FinitePoset.hurewiczRule_sound`, in `Wip/HurewiczAcyclicProof.lean`) and conjecture C1, that a
finite T₀ space of dimension at most one with the fixed-point property is simply connected
(`FinitePoset.dimAtMostOneFixedPointSimplyConnected`, in
`Wip/FiniteT0FullFixedPointSimplyConnected.lean`), are proved in Lean. C1 was not in the theory
below: it excludes 60 of the 2,320 rows, all of them connected and unwitnessed (they are the 60
"FPP, dim ≤ 1, not simply connected" decoration rows), and no witnessed row. All the rules of the
upper bound are now unconditional (`provedRules32` in `Wip/FiniteT0FullUpperBoundRules.lean`,
113 rules), and 83 clauses each containing the clause of one of them cut out exactly the 2,260
remaining rows. So `FullUpperBound.ncard_realisedRows_le : realisedRows.ncard ≤ 2260`
(`Wip/FiniteT0FullUpperBoundFinal.lean`) holds with no hypothesis, checked by `decide +kernel`; it
replaces the earlier bounds 2,320 (given Hurewicz) and 2,344 (unconditional). Of the 2,260 rows
1,857 are witnessed and 403 are not; the frontier has 6 minimal unresolved combinations of width at
most 3 (10 before C1). Sections 1 to 3 describe the theory as it stood before C1, with 2,320 rows.
The allowed rows and the frontier are in `work/finite-poset-study/M1-allowed-rows.json` and
`M1-frontier.json`.

The scratch scripts and their JSON output are under `work/finite-poset-study/full32-ledger/`, which is
not tracked. `theory.py` builds the candidate theory of `tools/finite_poset_frontier.py` clause by
clause, guarding each clause with its own activation literal, so that allowed rows can be counted
under any subset of the theory. It imports the frontier tool and does not change it.

## 1. The theory and its clauses

The SAT theory behind the 2,320 has four layers, 1,162 clauses in all:

| Layer | Clauses | Lean status |
|---|---:|---|
| Canonical content implications and the clauses induced by characterisations (status `lean`) | 896 | proved in Lean over all spaces; using one as a finite-space exclusion needs a wrapper (below) |
| Condition clauses (`implied_by` of side conditions) | 95 | proved (generated check) |
| Python finite rules (`add_finite_rules`) | 102 | **not in Lean** |
| Lean export of `Slices/FiniteT0/Audit.lean` | 69 | proved: 17 typed rules (`provedRules`, now including the Lefschetz rule) and the 52 clauses of the 23-coordinate upper bound (`projectedClauseRules`) |

With every layer the enumeration gives exactly 2,320 rows, as before. The new export (69 rules
instead of 16) removes no further rows: the Lefschetz rule and the 52 projected clauses were already
implied by the Python rules.

**Python rules.** 54 of the 102 Python clauses are entailed by the Lean export together with the
canonical theorems (`python-rules-entailment.json`). A greedy deletion pass, dropping Python clauses
while the count stays at 2,320, leaves 12 that the count needs. They fall into six families. The
table gives, for each family, the number of allowed rows that the clause alone excludes (the rows
added if it alone is dropped from the full theory) and its status.

| Python rule (family) | Rows it alone excludes | Status |
|---|---:|---|
| Aspherical ⇒ torsion-free π₁ (Hatcher, Prop. 2.45, through McCord's finite simplicial model) | 372 | proved (`asphericalTorsionRules`) |
| Finite and torsion-free π₁ ⇒ abelian π₁, trivial H₁ | 120 + 80 | easy: a finite torsion-free group is trivial, then the existing `hurewiczH1` |
| Aspherical ∧ abelian π₁ ⇒ torsion-free homology | 66 | needs 2.45 (π₁ ≅ ℤʳ) and an integral version of the torus comparison: medium once 2.45 is proved |
| Connected ∧ aspherical ∧ abelian ∧ infinite π₁ ⇒ χ = 0 | 32 | medium: from the proved `rationalTorusBettiProfiles_of_aspherical_abelian`, once the torus rank is shown to be positive (it equals the rank of H₁ ⊗ ℚ) |
| Aspherical ∧ finite π₁ ∧ nonempty ⇒ χ ≠ 0 (and, connected: ⇒ acyclic) | 20 | corollary of 2.45, applied componentwise: each component is simply connected and aspherical, hence acyclic by the proved Lean rule |
| Normal (resp. extremally disconnected) ⇒ each component is contractible ⇒ aspherical, finite π₁ | 20 (resp. 10) | easy: least (greatest) element in each component |
| Simply connected ∧ acyclic ⇒ aspherical (Hurewicz–Whitehead type) | 12 | proved (`hurewiczAcyclic`), from the Hurewicz theorem (Hatcher Thm 4.32) |
| Stong: connected H-space ⇒ contractible (through the hidden coordinate *contractible*) | 0 alone | proved in Lean (`contractibleSpace_of_admitsHSpaceStructure`); needs a wrapper |

All other clauses with a nonzero unique release are already proved: the canonical theorems
acyclic ⇒ rationally acyclic (160 rows), rationally acyclic ⇒ χ ≠ 0 (90), acyclic ⇒ torsion-free
homology (24), acyclic ⇒ trivial H₁ (18), and the Lean rules dim ≤ 1 ⇒ torsion-free π₁ (360),
the two first-homology rules (72 each), the aspherical-graph rule (56), the abelian/trivial-H₁ rule
(40), the Euler rules (20, 16), rational acyclicity ⇒ finite abelian π₁ (12) and rational acyclicity in
dimension ≤ 1 ⇒ simply connected (6). Only 22 of the 1,162 clauses exclude any row alone; the rest are
redundant with one another. The full per-clause table is `clause-ledger.json`.

**The target clause set.** The theory mentions about 140 variables, most of them hidden (finite, T₀,
contractible, subsingleton and so on). A Lean upper bound needs clauses over the 32 coordinates only.
`project.py` computes one: it repeatedly takes a row outside the allowed set, shrinks it to a minimal
inconsistent set of literals (a prime implicate), and records the minimal set of theory clauses the
inconsistency uses. Python clauses are dropped first, then canonical ones. After a redundancy pass,
**93 clauses over the 32 coordinates cut out exactly the 2,320 rows**
(`projected-clauses-irredundant.json`):

| Status of the clause's dependencies | Clauses |
|---|---:|
| Lean export only (52 projected 23-coordinate clauses and 17 typed rules, sometimes several together) | 70 |
| Lean export and canonical theorems (wrappers needed) | 10 |
| Easy finite rules (not in Lean) | 7 |
| Torus Euler rule | 1 |
| Prop. 2.45 | 1 |
| Corollaries of 2.45 | 3 |
| Hurewicz-type rule | 1 |

The ten canonical clauses: acyclic ⇒ rationally acyclic, torsion-free homology and trivial H₁;
rationally acyclic ∧ torsion-free homology ⇒ acyclic; rationally acyclic ⇒ χ ≠ 0; simply connected ⇒
connected, finite π₁, torsion-free π₁; connected H-space ⇒ abelian π₁; discrete ∧ simply connected ⇒
acyclic. Their Lean declarations are in `canonical-used.json` (all under
`TopologyByExample.CWComplexes`, plus three point-set facts). `Property.holds` uses the same classes as
the catalogue, so each wrapper is a few lines.

## 2. Allowed-row counts by assumption set

The counts are computed in the full theory, with the clause layers added in turn
(`tier-counts.json`, `hard-stage-counts.json`):

| Assumptions | Allowed rows |
|---|---:|
| Lean export only (the 69 rules) | 19,051 |
| + canonical content theorems (Lean-proved; wrappers needed) | 4,620 |
| + easy finite rules (all Python rules except the six below) | 3,146 |
| + torus Euler rule | 3,082 |
| + Prop. 2.45 alone (from 3,146) | 2,476 |
| + torus Euler + 2.45 | 2,428 |
| + aspherical ∧ abelian ⇒ torsion-free homology | 2,352 |
| + the remaining 2.45 corollaries (Euler characteristic, acyclicity) | 2,332 |
| + Hurewicz-type rule (acyclic ∧ simply connected ⇒ aspherical) | **2,320** |
| Easy rules + Hurewicz, without 2.45 | 3,134 |

So the "Lean-proved" count is 19,051 for the export alone and 4,620 once the canonical theorems are
wrapped. The easy rules cut it to 3,146. Prop. 2.45 and its corollaries account for 750 rows (3,082 →
2,332, with the torus rule in place), and the Hurewicz-type rule for 12. The 12 rows are exactly the
connected, simply connected, acyclic, non-aspherical profiles (six point-set variants, each with and
without dimension ≤ 1). Every witness so far lies inside the 2,320. **Both hard rules are needed for the
final count**: without them the rows they exclude would be neither witnessed nor excluded.

## 3. Hard atoms behind the witnesses

`atoms.py` reads every witness report under `work/finite-poset-study/`, skipping the collected
reports (which repeat other witnesses without their homotopy data). It assigns each witness the facts
its row needs, graded:

* level 0: already in Lean, or a generic computation;
* level 1: easy;
* level 2: medium;
* level 3: hard;
* level 4: a literature claim we have not checked.

Asphericity and the four π₁ coordinates are conjunctions over path components. A true value needs a
fact for every component; a false value needs one failing component, and the cheapest is taken. For
components that are contractible, or graph-like, the tool checks the poset itself: it computes beat
cores, and does a weak-point reduction (a point whose strict lower or upper set has a one-point beat
core is removed). Per row the cheapest witness is chosen. Homology coordinates are always computed by the
evaluator: no witness's homology rests on a transfer rule alone (`derived.py`: only π₁ and
asphericity coordinates are ever derived without computation). So Künneth and the suspension
homology formula are not needed. The wedge, suspension and product transfer rules enter only as
statements about π₁ (van Kampen) and asphericity.

At the last run 1,468 rows were witnessed (all inside the 2,320). By the hardest atom of the cheapest
witness: 511 rows at level 0, 440 at level 1, 313 at level 2, 174 at level 3 and 30 at level 4.

| Atom | Level | Rows whose cheapest witness uses it | Rows where every witness uses it |
|---|---:|---:|---:|
| Finite nontrivial π₁ ⇒ not aspherical (finite universal cover and Euler characteristic; or 2.45) | 2 | 225 | 225 |
| Binary icosahedral group: order 120 (coset-enumeration certificate) | 2 | 149 | 149 |
| Binary icosahedral group: nontrivial, nonabelian, with torsion (a representation) | 1 | 163 | 163 |
| Higman's group infinite (hence nontrivial and nonabelian; it has no nontrivial finite quotient) | 3 | 131 | 131 |
| Higman's group torsion-free | 3 | 108 | 108 |
| Fixed-point property by exhaustive map search on more than 60 points (kernel cost) | 2 | 76 | 76 |
| Klein bottle group torsion-free (ℤ ⋊ ℤ normal form) | 2 | 48 | 48 |
| Hurewicz: a weakly contractible, non-contractible component (simply connected and acyclic) | 3 | 47 | 45 |
| Free product of torsion-free groups is torsion-free (normal form) | 2 | 37 | 37 |
| Klein bottle model aspherical (double cover by a torus model) | 2 | 32 | 32 |
| Higman presentation complex aspherical (Baumslag, Dyer and Heller; not checked against the source) | 4 | 30 | 30 |
| Wedge of aspherical spaces is aspherical, K(G,1) ∨ K(H,1) | 3 | 24 | 24 |
| Free product of nontrivial groups is infinite (normal form) | 2 | 15 | 15 |
| Weak-point reduction (Barmak; not checked against the source) | 2 | 11 | 9 |
| Free π₁ component aspherical without a graph core after weak-point reduction | 3 | 8 | 8 |
| Genus-two surface group torsion-free | 3 | 3 | 1 |
| Graph-like component aspherical (McCord with the Lean theorem on 1-dimensional CW complexes) | 1 | 201 | 198 |
| Non-aspherical wedge summand or product factor is a retract (πₙ injects) | 1 | 173 | — |
| S₃ presentation: finite and nonabelian | 1 | 33 | — |

Other observations:

* **Prop. 2.45 is not needed by any witness.** Every row whose witness has a non-aspherical component
  with torsion in π₁ can use the finite-cover argument instead. The component, or a retract of it,
  has finite nontrivial π₁, and its universal cover is a finite simply connected space; if the base
  were aspherical the cover would be aspherical (Lean has the covering lemma), hence acyclic (proved
  Lean rule), hence of Euler characteristic 1, but χ is multiplied by the order of the group. For
  S¹ × RP² a double cover suffices. 2.45 is needed only as an exclusion.
* **The Hurewicz theorem appears on both sides.** Besides excluding 12 rows, it is used by 47 witnessed
  rows (45 without an alternative), all through the suspension of the binary icosahedral complex, used
  as a weakly contractible component that is not contractible. Replacing that component by a finite
  space that reduces to a point by weak points (Barmak's wallet is the standard example; not checked
  against the source) would move these rows to level 2. This is the clearest replacement target for
  parcel M.
* **Higman's group** carries 131 rows: every row with a perfect, infinite, torsion-free or nonabelian
  component of this kind. Its asphericity (level 4) is used by 30. Any replacement needs another
  finitely presented, infinite, perfect, torsion-free group, which needs comparable group theory.
* **Genus two** is used by three cheapest witnesses. Two of those rows have other witnesses without it, at
  higher cost elsewhere. The Klein bottle and binary icosahedral atoms have no alternative in any row
  that uses them.
* **Transfer rules.** Wedge and suspension enter as van Kampen (π₁ of a wedge at a point is the free
  product; π₁ of a suspension is free) and as the wedge rule for asphericity (24 rows). Products enter
  as π₁ of a product and the product rule for asphericity (1 row). The dual operator needs nothing:
  see the next section.

Per-row detail, including the cheapest witness and up to three alternatives with different atom sets,
is in `atoms-by-row.json`. The witnessed rows are still growing while the decoration search runs;
rerun `atoms.py` for current numbers.

## 4. The opposite order and the fixed-point property

The [extension note](full-property-extension.md) says the fixed-point property "can change" under
the dual operator. **That is wrong.** A finite T₀ space and its opposite have the same underlying set,
and a function is order-preserving for ≤ exactly when it is order-preserving for ≥. So the two spaces
have the same continuous self-maps and the same homeomorphisms. The fixed-point property, the
homeomorphism fixed-point property, rigidity and the abelian homeomorphism group are all unchanged.
The H-space property is unchanged too: (X × X)ᵒᵖ = Xᵒᵖ × Xᵒᵖ, and two maps are homotopic exactly
when they are joined by a fence of comparable maps, and comparability is symmetric. The order complex
is unchanged, so connectedness and all nine homotopy coordinates are as well. Only order-sensitive
point-set coordinates can change.

Checks: every poset with at most 7 points (2,451) and its dual differ only in normal, completely
normal, semiregular, extremally disconnected, hyperconnected, ultraconnected, almost discrete and
dimension ≤ 1. The fixed-point property agreed in all 2,451 (`dual-check-7.json`). Among the 321
stored pairs of a witness and its dual, only semiregular, dim ≤ 1, normal, extremally disconnected,
hyperconnected and ultraconnected ever differ (`dual-witness-check.json`).

Nothing counted depends on the claim, because the fixed-point property is always recomputed. One tool
spends effort on it: `dual_base` in `tools/finite_poset_decorate.py` reruns a SAT fixed-point search on
every dual base, with a 10-second budget, drops the base on timeout, and drops it if the value differs.
The value never differs. So the search costs time and can only lose bases. Copying the base's value
would be exact. The docstrings ("only the fixed-point property may change") should be corrected by the
tool's owner. For Lean: the same equality gives the fixed-point property, the symmetry coordinates and
every homotopy coordinate of a dual witness from its base's certificates.

## 5. Required lemmas

**Exclusions** (the 23 target clauses outside the Lean export; in brackets, the rows released when
the clause alone is dropped from the 93-clause set):

*Easy, wrappers of proved results*
1. Wrappers of the ten canonical clauses listed in section 1.
2. Connected ∧ H-space ⇒ abelian π₁ [24], from the canonical theorem and finite ⇒ locally path connected.

*Easy, new*

3. ¬normal ∨ aspherical [84]; ¬normal ∨ finite π₁ [62]; ¬extremally disconnected ∨ aspherical [80];
   ¬extremally disconnected ∨ finite π₁ [60]. Each component has a least (greatest) element, so is
   contractible; asphericity and finiteness are componentwise.
4. Finite ∧ torsion-free π₁ ⇒ abelian [442]; ⇒ trivial H₁ [156]; connected, nonempty, finite and
   torsion-free π₁ ⇒ simply connected [162]. A finite torsion-free group is trivial. (In the clauses
   the literal "completely normal" stands for "nonempty": the empty space is completely normal.)

*Medium*

5. Connected ∧ aspherical ∧ abelian ∧ infinite π₁ ⇒ χ = 0 [32]. The proved rational torus comparison,
   with the torus rank shown to be positive.

*Hard*

6. **Prop. 2.45** (proved, `asphericalTorsionRules`): aspherical ⇒ torsion-free π₁ [387] (for
   finite T₀ spaces, through the order complex).
7. Corollaries of 2.45 (proved, `asphericalTorsionRules`):
   * aspherical ∧ abelian ⇒ torsion-free homology [71] (with π₁ ≅ ℤʳ, an integral torus comparison);
   * aspherical ∧ finite π₁ ∧ nonempty ⇒ χ ≠ 0 [20];
   * connected ∧ aspherical ∧ finite π₁ ⇒ acyclic [33] (both componentwise, from the proved rule that
     simply connected aspherical spaces are acyclic).
8. **Hurewicz type** (proved, `hurewiczAcyclic`): simply connected ∧ acyclic ⇒ aspherical [24 in the
   93-clause set; 12 in the full theory].
9. **C1** (proved, `dimAtMostOneFixedPointSimplyConnected`; not in the theory of sections 1 and 2):
   dimension ≤ 1 ∧ fixed-point property ⇒ simply connected [60 rows of the 2,320].

**Witness atoms** (section 3), by level:

* *Level 1*:
  * graph-like components are aspherical;
  * a retract injects on πₙ;
  * the binary icosahedral group and S₃ are nontrivial and nonabelian, with torsion;
  * free products of nontrivial groups are nonabelian;
  * free groups are torsion-free and nonabelian;
  * fixed-point searches on at most 60 points.
* *Level 2*:
  * the finite-cover argument for non-asphericity;
  * the coset enumeration for the binary icosahedral group, of order 120;
  * the Klein bottle group is torsion-free, and the Klein bottle model is aspherical;
  * free products of torsion-free groups are torsion-free, and free products of nontrivial groups are infinite;
  * weak-point reduction;
  * fixed-point searches on more than 60 points.
* *Level 3*:
  * Higman's group is infinite and torsion-free;
  * the wedge of aspherical spaces is aspherical;
  * the Hurewicz theorem for weakly contractible components (avoidable with weak-point models);
  * eight free-π₁ components without a graph core.
* *Level 4*: the asphericity of Higman's presentation complex.

Parcels B, C, D and K supply the generic parts:
* homology and its comparison;
* edge-path presentations of π₁;
* group certificates.

## Reproduce

From `work/finite-poset-study/full32-ledger/` (with `W = work/finite-poset-study`):

```sh
(cd lean && lake env lean --run ../tools/export_finite_t0_exclusions.lean) > lean-export.json
uv run python py_rules.py        # Python-rule entailment by Lean export + canonical
uv run python minimal.py         # greedy minimal Python rule set, critical clauses
uv run python tiers.py           # counts by assumption set; allowed-rows-2320.json
uv run python hardent.py         # staged counts for the hard rules
uv run python ledger.py          # clause-ledger.json
uv run python project.py && uv run python classify.py && uv run python release.py   # the 93 target clauses
uv run python canon_lean.py      # Lean declarations of the canonical clauses used
uv run python atoms.py           # atoms-by-row.json
uv run python derived.py         # which coordinates are derived without computation
uv run python dual_check.py 7 && uv run python dual_witness_check.py
```

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
