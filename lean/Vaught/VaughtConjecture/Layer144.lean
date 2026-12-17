/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer027
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer138
public import VaughtConjecture.Layer140

/-!
# `VaughtConjecture.Layer144`

DAG-level consolidated bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalRecursiveRecurrence
section _Consolidated_001

/-! # Same-contract bountifulness recurrence on the constructed stack

The semantic and selected-section data are the actual recursively constructed
state. Readiness adds consistency of the retained boundary and bountifulness
of the current grade cut. Higher proper owners are retained, not discarded.

Initialization of bountifulness on this exact recursive seed remains explicit.
An unrelated three-grade catalogue equivalence is not used to discharge it.
This is not ordered coatom installation or receiving-family realization.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveRecurrence
open Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

def Ready (m : ℕ) (hm : m + 3 ≤ A.card) : Prop :=
  sem.IsConsistent ∧
    (GradeCutBoundary.rows (CanonicalRecursiveContract.carrier sem m hm) (m + 3)
      (CanonicalRecursiveSemantics.rows sem hp m hm)).IsBountiful

variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)

include hold hL hR hLA hRA hO hcover in
/-- One constructor preserves the identical readiness predicate at the next
grade. All selected-section fields belong to its constructed state. -/
theorem successor (n : ℕ) (hA : n + 4 ≤ A.card)
    (hready : Ready sem hp n (Nat.le_of_succ_le hA))
    (hLc : n + 4 ≤ L.card) (hRc : n + 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → n + 4 ≤ C.card →
      ∃ d : Cell D, D.cell d = (C, n + 4)) :
    Ready sem hp (n + 1) hA :=
  ⟨hready.1, CanonicalRecursiveBountiful.bountiful sem n hA hp hready.2 hold
    hL hR hLA hRA hLc hRc hO hcover hcomplete⟩

include hold hL hR hLA hRA hO hcover in
/-- The grade-four case is the same successor theorem. Arbitrary physical
inputs may have distinct lower values above the owner, invisible values,
and literal top; none is excluded by readiness. -/
theorem grade_four (hA : 4 ≤ A.card)
    (hready : Ready sem hp 0 (Nat.le_of_succ_le hA))
    (hLc : 4 ≤ L.card) (hRc : 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → 4 ≤ C.card →
      ∃ d : Cell D, D.cell d = (C, 4)) :
    Ready sem hp 1 hA :=
  successor sem hp hold hL hR hLA hRA hO hcover 0 hA hready hLc hRc hcomplete

include hold hL hR hLA hRA hO hcover in
/-- Finite grade iteration, conditional on readiness of the actual seed.
The fixed coatom sizes bound this iteration; it is not arbitrary request or
stage iteration and does not manufacture initial bountifulness. -/
theorem iterate (n : ℕ) (hA : n + 3 ≤ A.card)
    (hseed : Ready sem hp 0 (by omega : 3 ≤ A.card))
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i)) :
    Ready sem hp n hA := by
  induction n with
  | zero => exact hseed
  | succ n ih =>
    have ha : n + 3 ≤ A.card := Nat.le_of_succ_le hA
    have hl : n + 3 ≤ L.card := Nat.le_of_succ_le hLc
    have hr : n + 3 ≤ R.card := Nat.le_of_succ_le hRc
    have hs := ih ha hseed hl hr
      (fun C hC hCA i hi hic hin => hcomplete C hC hCA i hi hic (by omega))
    exact successor sem hp hold hL hR hLA hRA hO hcover n hA hs hLc hRc
      (fun C hC hCA hic => hcomplete C hC hCA (n + 4) (by omega) hic le_rfl)

theorem consistent {n : ℕ} {hA : n + 3 ≤ A.card} (h : Ready sem hp n hA) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).IsConsistent :=
  CanonicalRecursiveSemantics.consistent sem hp h.1 n hA

end
end VaughtConjecture.Knight.CanonicalRecursiveRecurrence

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalRecursiveInitialized
section _Consolidated_002

/-! # Initialized bountiful grade recursion on the actual canonical rows

Seed lifting is proved directly on its complete persistent inventory. The
banked lower-pair theorem supplies restoration; no equivalence of catalogues
is used to import three-grade bountifulness. The established successor then
iterates from this constructed base, within the explicit old-coatom bounds.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveInitialized
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveRecurrence
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hs : sem.IsConsistent) (hold : CanonicalCoatomBountiful.OldLifts sem)
variable {L R : Finset ι} (hL : L ∈ D.plan) (hR : R ∈ D.plan)
variable (hLA : L ≠ A) (hRA : R ≠ A) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)

include hs hold hL hR hLA hRA hO hcover in
/-- Initialization on the exact recursive seed, including every actual
controller cap and retained higher proper occurrence. -/
theorem seed_ready (hA : 3 ≤ A.card) (hLc : 3 ≤ L.card) (hRc : 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 3 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp 0 hA := by
  have hb := CanonicalSeedLifting.predecessor_bountiful sem hA hp hold
    hL hR hLA hRA (Nat.le_of_succ_le hLc) (Nat.le_of_succ_le hRc) hO hcover
    (fun C hC hCA i hi hic hi2 => hcomplete C hC hCA i hi hic (by omega))
  exact ⟨hs, CanonicalSeedBountiful.bountiful sem hA hp hb hold
    hL hR hLA hRA hLc hRc hO hcover
    (fun C hC hCA hc => hcomplete C hC hCA 3 (by decide) hc le_rfl)⟩

include hs hold hL hR hLA hRA hO hcover in
/-- Finite grade iteration with no supplied seed-readiness premise. The rows
are those of the one recursive constructor, not independently chosen tables. -/
theorem ready (n : ℕ) (hA : n + 3 ≤ A.card)
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp n hA := by
  have hseed := seed_ready sem hp hs hold hL hR hLA hRA hO hcover
    (by omega : 3 ≤ A.card) (by omega : 3 ≤ L.card) (by omega : 3 ≤ R.card)
    (fun C hC hCA i hi hic hi3 => hcomplete C hC hCA i hi hic (by omega))
  exact CanonicalRecursiveRecurrence.iterate sem hp hold hL hR hLA hRA hO hcover
    n hA hseed hLc hRc hcomplete

include hs hold hL hR hLA hRA hO hcover in
/-- Actual lower-domain lifting at every constructed grade, including equal
indices, arbitrary lawful prescriptions, literal top, and all auxiliary caps.
No serving controller, alignment, completion, or initial bountifulness is supplied. -/
theorem lift (n : ℕ) (hA : n + 3 ≤ A.card)
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i))
    {I J : Finset ι × ℕ} (hI : I ∈ Plan.gradedPlan D.plan)
    (hJ : J ∈ Plan.gradedPlan D.plan) (h : GradedLe I J) (hJk : J.2 ≤ n + 3) :
    CappedLift (CanonicalRecursiveSemantics.rows sem hp n hA) h := by
  apply (GradeCutLifting.lift_iff (CanonicalRecursiveSemantics.rows sem hp n hA)
    (n + 3) h hJk).mp
  apply lift_of_bountiful (ready sem hp hs hold hL hR hLA hRA hO hcover
    n hA hLc hRc hcomplete).2
  · change I ∈ Plan.gradedPlan (CanonicalRecursiveContract.carrier sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hI
  · change J ∈ Plan.gradedPlan (CanonicalRecursiveContract.carrier sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hJ

include hs hold hL hR hLA hRA hO hcover in
/-- Grade four is now initialized, not conditional on an unidentified seed.
The general lift permits lower values above a maximal prescribed grade-four
owner, including upper-invisible values and literal top. -/
theorem grade_four (hA : 4 ≤ A.card) (hLc : 4 ≤ L.card) (hRc : 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 4 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp 1 hA :=
  ready sem hp hs hold hL hR hLA hRA hO hcover 1 hA hLc hRc hcomplete

end
end VaughtConjecture.Knight.CanonicalRecursiveInitialized

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoatomRecursiveInput
section _Consolidated_003

/-! # Initialized grade recursion from actual legal coatom inputs

The input schemes supply every proper-boundary hypothesis. The output is
consistent and bountiful at all nominal grades, and complete through the
coatom height. The missing highest full index and ordered stage-labelled
installation are separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveInput
open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A}

theorem oldLifts {m nL nR : ℕ} (I : Input s m nL nR) :
    CanonicalCoatomBountiful.OldLifts I.rows := by
  intro CI BJ hCI hBJ hB h
  by_cases he : CI = BJ
  · subst BJ
    exact lift_refl
  · exact I.proper_lift hCI hBJ h he hB

variable {m n : ℕ} (I : Input s m (n + 3) (n + 3))

include I in
theorem height_le : n + 3 ≤ A.card := by
  rw [← I.card_left]
  exact Finset.card_le_card (Finset.erase_subset _ _)

abbrev scheme := CanonicalRecursiveContract.carrier I.rows n (height_le I)
abbrev rows := CanonicalRecursiveSemantics.rows I.rows I.proper n (height_le I)

theorem ready : CanonicalRecursiveRecurrence.Ready I.rows I.proper n (height_le I) := by
  apply CanonicalRecursiveInitialized.ready I.rows I.proper I.consistent (oldLifts I)
    I.left_visible I.right_visible
    (fun h => Finset.notMem_erase s.a A (h.symm ▸ s.ha))
    (fun h => Finset.notMem_erase s.b A (h.symm ▸ s.hb))
    I.intersection_visible (fun _ hC hCA => I.proper_scope_cover hC hCA)
    n (height_le I) (by rw [I.card_left]) (by rw [I.card_right])
  intro C hC hCA j hj hjC _
  exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA

theorem consistent : (rows I).IsConsistent :=
  CanonicalRecursiveSemantics.consistent I.rows I.proper I.consistent n (height_le I)

theorem grade_bound (d : Cell (scheme I)) : (scheme I).grade d ≤ n + 3 :=
  CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) (height_le I)
    (fun d => by simpa only [max_self] using I.grade_le d) d

/-- Effective nominal grades are included; no cap is raised. -/
theorem bountiful : (rows I).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade (grade_bound I) (by omega)
  intro C B j hC hB hj hCB
  apply (GradeCutLifting.lift_iff (rows I) (n + 3)
    (I := (C, j)) (J := (B, j)) ⟨hCB, le_rfl⟩ hj).mp
  exact lift_of_bountiful (ready I).2 hC hB ⟨hCB, le_rfl⟩

theorem complete_through (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (scheme I).plan) (hj : J.2 ≤ n + 3) :
    ∃ d, (scheme I).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows (n + 3) (height_le I)
    (fun _ h hA => I.complete_proper h hA) J hJ hj

/-- Arbitrary compatible legal coatom types initialize the entire recursion;
no overlap, old-lifting, completeness, or source-section premise is supplied. -/
theorem of_compatible {α : Ordinal.{0}} (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    (rows I).IsConsistent ∧ (rows I).IsBountiful ∧
      ∀ J ∈ Plan.gradedPlan (scheme I).plan, J.2 ≤ n + 3 →
        ∃ d, (scheme I).cell d = J :=
  ⟨consistent _, bountiful _, complete_through _⟩

end
end VaughtConjecture.Knight.CoatomRecursiveInput

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCoding
section _Consolidated_004

/-! # Coding of every installed recursive source row

Old rows are literal. New rows use the proved orbit support, finite canonical
fields, and coded grids. The statement is uniform in the constructed height.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCoding
open Transform Value ExtOrd CanonicalCodingSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

theorem seed (hA : 3 ≤ A.card) (hc : sem.IsCoded) :
    (CanonicalRecursiveSeedRows.rows sem hA hp).IsCoded := by
  apply layer (CanonicalRecursiveSeedRows.predecessor sem hA) _ 3 (by decide) hA
    (CanonicalRecursiveSeedRows.separation sem hA hp)
    (CanonicalRecursiveSeedRows.predecessorRows sem hA hp) _
    (CanonicalSeedCoding.pair sem _ hp hc)
    (CanonicalRecursiveSeedRows.inherited_row sem hA hp)
  intro q d
  let F := CanonicalRecursiveSeedRows.data sem hA hp
  change IsCodedLabel 3 (F.rows.E (CanonicalRecursiveSeedRows.controller sem hA q).1 d)
  rw [F.row_new (CanonicalRecursiveSeedRows.controller sem hA q) d]
  apply supported (fun _ hh => grid 3 _ hh)
    (field (GradeCutBoundary.rows D 3 sem) 3 (GradeCutBoundary.toCell D 3) q)
  exact CanonicalRecursiveSeedRows.source_supported sem hA hp q d.1

theorem successor (n : ℕ) (hA : n + 4 ≤ A.card)
    (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
    (hc : P.rows.IsCoded) : (CanonicalRecursiveSuccessorRows.rows sem n hA hp P).IsCoded := by
  apply layer (CanonicalRecursiveSuccessorRows.predecessor sem n hA) _
    (n + 4) (Nat.succ_pos (n + 3)) hA (CanonicalRecursiveSuccessorRows.separation sem n hA hp)
    P.rows _ hc (CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp P)
  intro q d
  let F := CanonicalRecursiveSuccessorRows.data sem n hA hp P
  change IsCodedLabel (n + 4)
    (F.rows.E (CanonicalRecursiveSuccessorRows.controller sem n hA q).1 d)
  rw [F.row_new (CanonicalRecursiveSuccessorRows.controller sem n hA q) d]
  apply supported (fun _ hh => grid (n + 4) _ hh)
    (field (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (GradeCutBoundary.toCell D (n + 4)) q)
  exact CanonicalRecursiveSuccessorRows.source_supported sem n hA hp P q d.1

theorem coded (hc : sem.IsCoded) (n : ℕ) (hA : n + 3 ≤ A.card) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).IsCoded := by
  induction n with
  | zero => exact seed sem hp hA hc
  | succ n ih =>
    exact successor sem hp n hA
      (CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA))
      (ih (Nat.le_of_succ_le hA))

/-- The old coding premise comes from the two legal input schemes. -/
theorem coatom {s : AmalgamatedBoundaryPlan.Step A} {m n : ℕ}
    (I : SemSchemeBoundaryInput.Input s m (n + 3) (n + 3)) :
    (CoatomRecursiveInput.rows I).IsCoded :=
  coded I.rows I.proper I.coded n (CoatomRecursiveInput.height_le I)

end
end VaughtConjecture.Knight.CanonicalRecursiveCoding

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CoatomRecursiveDisplay
section _Consolidated_005

/-! # History-free joint displays on the actual recursive coatom output

The given labels are glued on the literal shared inventory, then extended by
the constructed section operator. This does not combine two independent
cap histories. Truncation at a limit stage fixes every given face label.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveDisplay
open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open Transform Value ExtOrd CoatomRecursiveInput
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A}
variable {m n : ℕ} (I : Input s m (n + 3) (n + 3))

abbrev boundary := CanonicalRecursiveContract.boundary I.rows n (height_le I)
abbrev left (d : Cell I.left.scheme) : Cell (scheme I) :=
  boundary I (AmalgamatedBoundary.leftCell s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d)
abbrev right (d : Cell I.right.scheme) : Cell (scheme I) :=
  boundary I (AmalgamatedBoundary.rightCell s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d)

/-- The literal-top section theorem now covers the entire output inventory. -/
theorem extend_boundary {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      ∀ d, r (boundary I d) = p d := by
  have oldGrade (d : Cell I.boundary) : I.boundary.grade d ≤ n + 3 := by
    simpa only [max_self] using I.grade_le d
  let all (d : Cell (scheme I)) : (scheme I).below (A, n + 3) :=
    ⟨d, (scheme I).isPlan.subset_of_mem ((scheme I).scope_mem_plan d), grade_bound I d⟩
  obtain ⟨r, hr, he⟩ := CanonicalRecursiveTopSections.exists_section I.rows I.proper
    n (height_le I) (hp.toBelow (A, n + 3))
  refine ⟨fun d => r (all d), hr.toRespects (fun d => (all d).2), ?_⟩
  intro d
  exact he ⟨d, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), oldGrade d⟩

theorem joint_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r (left I d) = p d) ∧ ∀ d, r (right I d) = q d := by
  have hl := (PointImageSemantics.respects_iff I.left.scheme I.placeLeft I.imageLeft
    I.left.rows p).mpr hp
  have hr := (PointImageSemantics.respects_iff I.right.scheme I.placeRight I.imageRight
    I.right.rows q).mpr hq
  obtain ⟨u, hu, hul, hur⟩ :=
    (AmalgamatedBoundarySemantics.section_iff s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight I.leftRows I.rightRows I.compatible hl hr).mpr ha
  obtain ⟨r, hrr, he⟩ := extend_boundary I hu
  exact ⟨r, hrr, fun d => (he _).trans (hul d), fun d => (he _).trans (hur d)⟩

/-- Stage bounding changes only newly supplied labels. Both complete input
faces, including literal tops, remain unchanged. -/
theorem joint_bounded {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ d, r (left I d) = p d) ∧ ∀ d, r (right I d) = q d := by
  obtain ⟨r, hr, hl, hright⟩ := joint_section I hp hq ha
  refine ⟨fun d => truncExt α (r d), hr.truncate hα, fun d => truncExt_bound α _, ?_, ?_⟩
  · intro d
    change truncExt α (r (left I d)) = p d
    rw [hl]
    exact truncExt_id_of_bound (hpb d)
  · intro d
    change truncExt α (r (right I d)) = q d
    rw [hright]
    exact truncExt_id_of_bound (hqb d)

private theorem faceMap_label {α : Ordinal.{0}} {a b : ℕ}
    (p : S α b) (r : S α a) (f : Fin a ↪ Fin b)
    (hv : Finset.univ.image f ∈ p.scheme.scheme.plan)
    (hs : p.scheme.restrictFace f hv = r.scheme) (h : typeMap f p = some r)
    (d : Cell r.scheme.scheme) :
    p.label (SemSchemeBoundaryInput.faceMap p.scheme r.scheme f hv hs d) = r.label d := by
  have he : p.restrictFace f hv = r := Option.some.inj ((typeMap_eq_some f p hv).symm.trans h)
  subst r
  rfl

/-- Compatibility of stage types supplies literal label agreement as well
as the shared scheme. No extra overlap-label equation is requested. -/
theorem compatible_labels {α : Ordinal.{0}} (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∀ i, pa.label (I.shared.f i) = pb.label (I.shared.g i) := by
  dsimp only
  intro i
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  exact (faceMap_label pa r C.g₁ _ _ hl i).trans (faceMap_label pb r C.g₂ _ _ hr i).symm

/-- The public joint-display theorem starts with the actual compatible
stage types. It is not yet an ordered amalgam or a maximal-apex supplier. -/
theorem of_compatible {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (C : CoatomPair (n + 2)) {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ d, r (left I d) = pa.label d) ∧ ∀ d, r (right I d) = pb.label d :=
  joint_bounded _ hα pa.respects pb.respects pa.label_bound pb.label_bound
    (compatible_labels C h)

end
end VaughtConjecture.Knight.CoatomRecursiveDisplay

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CoatomRecursiveApex
section _Consolidated_006

/-! # Complete coded coatom output with an active maximal apex

For input arities at least three, the recursive output supplies every index
below the final grade. The added final cell is activated at literal top.
Both given displays and the stage bound are retained. Ordered restriction
equations and the two small arities are not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveApex
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveInput
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A} {m n : ℕ}
variable (I : Input s m (n + 3) (n + 3))

include I in
theorem card_eq : A.card = n + 4 := by
  have hh := I.card_left
  rw [Finset.card_erase_of_mem s.ha] at hh
  have := height_le I
  omega

abbrev finalHeight : n + 4 ≤ A.card := (card_eq I).ge
abbrev scheme := MaximalFullLayer.scheme (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev old := MaximalFullLayer.old (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev apex := MaximalFullLayer.apex (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (grade_bound I) (by omega) (finalHeight I)
abbrev left (d : Cell I.left.scheme) := old I (CoatomRecursiveDisplay.left I d)
abbrev right (d : Cell I.right.scheme) := old I (CoatomRecursiveDisplay.right I d)

theorem complete : (scheme I).IsComplete := by
  apply MaximalFullLayer.complete (CoatomRecursiveInput.scheme I)
    (n + 3) (n + 4) (by omega) (finalHeight I)
  intro J hJ hne
  apply complete_through I J hJ
  have hgrade := (Plan.mem_gradedPlan.mp hJ).2.2
  have hscope := (CoatomRecursiveInput.scheme I).isPlan.subset_of_mem
    (Plan.mem_gradedPlan.mp hJ).1
  have hc := Finset.card_le_card hscope
  by_contra hh
  have hsize : J.1.card = A.card := by rw [card_eq I] at hc ⊢; omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hscope hsize.ge
  apply hne
  apply Prod.ext he
  rw [card_eq I] at hc
  omega

theorem exists_display {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ (out : Semantics (scheme I)) (r : Cell (scheme I) → ExtOrd),
      out.IsConsistent ∧ out.IsBountiful ∧ out.IsCoded ∧ RespectsSemantics out r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ c d, out.E (old I c) (ownerEquiv I c d) = (rows I).E c d) ∧
      (∀ d, r (left I d) = p d) ∧ (∀ d, r (right I d) = q d) ∧ r (apex I) = ⊤ := by
  obtain ⟨u, hu, hub, hul, hur⟩ := CoatomRecursiveDisplay.joint_bounded I hα hp hq hpb hqb ha
  obtain ⟨out, r, hc, hb, hcode, hr, he, hread, htop⟩ :=
    MaximalFullLayer.exists_active (CoatomRecursiveInput.scheme I) (rows I)
      (n + 3) (n + 4) (grade_bound I) (by omega) (finalHeight I) (by omega)
      (consistent I) (bountiful I) (CanonicalRecursiveCoding.coatom I) hu
  refine ⟨out, fun d => truncExt α (r d), hc, hb, hcode, hr.truncate hα,
    fun _ => truncExt_bound _ _, he, ?_, ?_, ?_⟩
  · intro d
    change truncExt α (r (old I (CoatomRecursiveDisplay.left I d))) = p d
    rw [hread, hul]
    exact truncExt_id_of_bound (hpb d)
  · intro d
    change truncExt α (r (old I (CoatomRecursiveDisplay.right I d))) = q d
    rw [hread, hur]
    exact truncExt_id_of_bound (hqb d)
  · change truncExt α (r (apex I)) = ⊤
    rw [htop]
    exact truncExt_id_of_bound (Or.inr rfl)

/-- Constructed output data; none of these fields is a hypothesis of the constructor. -/
structure Display (α : Ordinal.{0}) (p : Cell I.left.scheme → ExtOrd)
    (q : Cell I.right.scheme → ExtOrd) where
  rows : Semantics (scheme I)
  label : Cell (scheme I) → ExtOrd
  consistent : rows.IsConsistent
  bountiful : rows.IsBountiful
  coded : rows.IsCoded
  lawful : RespectsSemantics rows label
  bounded : ∀ d, label d < ofOrd α ∨ label d = ⊤
  old_row : ∀ c d, rows.E (old I c) (ownerEquiv I c d) = (CoatomRecursiveInput.rows I).E c d
  left_read : ∀ d, label (left I d) = p d
  right_read : ∀ d, label (right I d) = q d
  top_read : label (apex I) = ⊤

def display {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) : Display I α p q := by
  let result := exists_display I hα hp hq hpb hqb ha
  let out := Classical.choose result
  let r := Classical.choose (Classical.choose_spec result)
  have hs := Classical.choose_spec (Classical.choose_spec result)
  exact ⟨out, r, hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2.1,
    hs.2.2.2.2.2.1, hs.2.2.2.2.2.2.1, hs.2.2.2.2.2.2.2.1, hs.2.2.2.2.2.2.2.2⟩

variable {α : Ordinal.{0}} {s' : Step (Finset.univ : Finset (Fin (n + 4)))}
  {I' : Input s' m (n + 3) (n + 3)} {p : Cell I'.left.scheme → ExtOrd}
  {q : Cell I'.right.scheme → ExtOrd}

/-- An actual legal stage type, including coding and completeness. -/
def Display.toType (O : Display I' α p q) : S α (n + 4) where
  scheme := ⟨scheme I', O.rows, O.coded, O.consistent, O.bountiful, complete I'⟩
  label := O.label
  label_bound := O.bounded
  respects := O.lawful

theorem Display.maximal (O : Display I' α p q) : O.toType.HasMaximalFullCell := by
  refine ⟨apex I', ?_, ?_⟩
  · exact congrArg Prod.snd (MaximalFullLayer.apex_index
      (CoatomRecursiveInput.scheme I') (n + 3) (n + 4) (by omega) (finalHeight I'))
  · intro d
    change O.label d ≤ O.label (apex I')
    rw [O.top_read]
    exact le_top

/-- Arbitrary compatible input types produce a complete coded stage type
with both literal displays and a maximal full-grade top. The two ordered
`typeMap` identities are still a separate theorem. -/
def ofCompatible (hα : Order.IsSuccLimit α) (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    Display (CoatomBoundaryPresentation.of_compatible C h).input α pa.label pb.label :=
  display _ hα pa.respects pb.respects pa.label_bound pb.label_bound
    (CoatomRecursiveDisplay.compatible_labels C h)

end
end VaughtConjecture.Knight.CoatomRecursiveApex

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CoatomRecursiveOrdered
section _Consolidated_007

/-! # Ordered original faces of the activated recursive coatom output

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveOrdered
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveApex
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι} {s : Step A} {m n : ℕ}
variable (I : Input s m (n + 3) (n + 3)) {α : Ordinal.{0}}
  {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
  (O : Display I α p q)

abbrev boundary (d : Cell I.boundary) := old I (CoatomRecursiveDisplay.boundary I d)

theorem boundary_index (d : Cell I.boundary) : (scheme I).cell (boundary I d) =
    I.boundary.cell d :=
  (MaximalFullLayer.old_index _ _ _ _ _ _).trans
    (CanonicalRecursiveInventory.boundary_cell _ _ _ d)

theorem boundary_order : StrictMono (boundary I) :=
  (SourceLayerCarrier.old_order _ _ _ _ _).comp
    (CoatomRecursiveDisplay.boundary I).strictMono

theorem boundary_exhaustive (hB : ¬ A ⊆ B) (z : Cell (scheme I))
    (hz : (scheme I).scope z ⊆ B) :
    ∃ d, boundary I d = z := by
  have hn : (scheme I).cell z ≠ (A, n + 4) := fun h => hB (by
    change ((scheme I).cell z).1 ⊆ B at hz
    simpa only [h] using hz)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (CoatomRecursiveInput.scheme I)
    Unit (n + 4) (by omega) (finalHeight I) z hn
  have hx : (CoatomRecursiveInput.scheme I).scope x ⊆ B := by
    change ((scheme I).cell (old I x)).1 ⊆ B at hz
    rwa [MaximalFullLayer.old_index] at hz
  rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      (n + 3) (CoatomRecursiveInput.height_le I) x with ⟨d, hd⟩ | ⟨j, _, _, he⟩
  · exact ⟨d, congrArg (old I) hd⟩
  · apply False.elim
    apply hB
    change ((CoatomRecursiveInput.scheme I).cell x).1 ⊆ B at hx
    simpa only [he] using hx

theorem boundary_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    O.rows.E (boundary I c) ⟨boundary I d.1, by rw [boundary_index, boundary_index]; exact d.2⟩ =
      I.rows.E c d := by
  let cb := CoatomRecursiveDisplay.boundary I c
  let db : (CoatomRecursiveInput.scheme I).below ((CoatomRecursiveInput.scheme I).cell cb) :=
    ⟨CoatomRecursiveDisplay.boundary I d.1, by
      rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
      exact d.2⟩
  exact (O.old_row cb db).trans
    (CanonicalRecursiveLiteralRows.row I.rows I.proper n (CoatomRecursiveInput.height_le I) c d)

def face {D : CellScheme B} {sem : Semantics D} (F : ExactSemanticFace sem I.rows)
    (hB : ¬ A ⊆ B) : ExactSemanticFace sem O.rows where
  map := ⟨fun d => boundary I (F.map d), (boundary_order I).injective.comp F.map.injective⟩
  index d := (boundary_index I _).trans (F.index d)
  exhaustive z hz := by
    obtain ⟨d, rfl⟩ := boundary_exhaustive I hB z hz
    have hd : I.boundary.scope d ⊆ B := by
      change ((scheme I).cell (boundary I d)).1 ⊆ B at hz
      rwa [boundary_index] at hz
    obtain ⟨x, rfl⟩ := F.exhaustive d hd
    exact ⟨x, rfl⟩
  row c d := (boundary_row I O (F.map c) (F.belowMap c d)).trans (F.row c d)

end
end VaughtConjecture.Knight.CoatomRecursiveOrdered

namespace VaughtConjecture.Knight
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

/-- Exact physical rows, exhaustive occurrence order, plan, and labels suffice
for literal ordered restriction; no relabelling or equivalence of types. -/
theorem typeMap_of_pointImage_face {α : Ordinal.{0}} {m n : ℕ}
    (t : S α n) (p : S α m) (f : Fin m ↪ Fin n) {B : Finset (Fin n)}
    (hB : Finset.univ.image f = B)
    (F : ExactSemanticFace (PointImageSemantics.rows p.scheme.scheme f hB p.scheme.rows)
      t.scheme.rows) (hmono : StrictMono F.map)
    (hplan : Plan.restrictPlan t.scheme.scheme.plan B = p.scheme.scheme.plan.image (Finset.image f))
    (hlabel : ∀ d, t.label (F.map d) = p.label d) : typeMap f t = some p := by
  have hv : Finset.univ.image f ∈ t.scheme.scheme.plan := by
    have hh : B ∈ Plan.restrictPlan t.scheme.scheme.plan B := by
      rw [hplan, ← hB]
      exact Finset.mem_image.mpr ⟨_, p.scheme.scheme.isPlan.domain_mem, rfl⟩
    exact hB ▸ (Finset.mem_inter.mp hh).1
  have hvis (c : Cell p.scheme.scheme) : t.scheme.scheme.scope (F.map c) ⊆ Finset.univ.image f := by
    change (t.scheme.scheme.cell (F.map c)).1 ⊆ _
    rw [F.index c]
    exact Finset.image_subset_image (Finset.subset_univ _)
  apply typeMap_eq_some_of_emb f t p hv F.map hmono hvis
    (fun d hd => F.exhaustive d (hB ▸ hd))
  · apply Finset.image_injective (Finset.image_injective f.injective)
    rw [image_restrictFace_plan, hB, hplan]
  · intro c
    apply Prod.ext
    · apply Finset.image_injective f.injective
      rw [CellScheme.image_pullCell_fst _ _ (hvis c)]
      exact congrArg Prod.fst (F.index c)
    · exact show t.scheme.scheme.grade (F.map c) = p.scheme.scheme.grade c from
        congrArg Prod.snd (F.index c)
  · exact hlabel
  · intro c d d' hd
    have hh := F.row c (PointImageSemantics.belowEquiv p.scheme.scheme f hB c d)
    exact (congrArg (t.scheme.rows.E (F.map c)) (Subtype.ext hd)).trans hh

end
end VaughtConjecture.Knight

namespace VaughtConjecture.Knight.CoatomRecursiveOrdered
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveApex
noncomputable section
variable {n m : ℕ} {α : Ordinal.{0}}
  {s : Step (Finset.univ : Finset (Fin (n + 4)))}
  (I : Input s m (n + 3) (n + 3))
  {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
  (O : Display I α p q)

theorem left_typeMap (hp : RespectsSemantics I.left.rows p)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) :
    typeMap I.placeLeft O.toType = some (⟨I.left, p, hpb, hp⟩ : S α (n + 3)) := by
  have hn : ¬ (Finset.univ : Finset (Fin (n + 4))) ⊆ Finset.univ.erase s.a :=
    fun h => Finset.notMem_erase s.a Finset.univ (h s.ha)
  apply typeMap_of_pointImage_face O.toType ⟨I.left, p, hpb, hp⟩ I.placeLeft I.imageLeft
    (face I O I.leftFace hn)
  · exact (boundary_order I).comp
      (AmalgamatedBoundary.left_order s I.leftScheme I.rightScheme I.shared I.planLeft I.planRight)
  · have he : (scheme I).plan = s.plan :=
      CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) (CoatomRecursiveInput.height_le I)
    change Plan.restrictPlan (scheme I).plan (Finset.univ.erase s.a) = _
    rw [he, restrict_left, ← I.planLeft]
  · exact O.left_read

theorem right_typeMap (hq : RespectsSemantics I.right.rows q)
    (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤) :
    typeMap I.placeRight O.toType = some (⟨I.right, q, hqb, hq⟩ : S α (n + 3)) := by
  have hn : ¬ (Finset.univ : Finset (Fin (n + 4))) ⊆ Finset.univ.erase s.b :=
    fun h => Finset.notMem_erase s.b Finset.univ (h s.hb)
  apply typeMap_of_pointImage_face O.toType ⟨I.right, q, hqb, hq⟩ I.placeRight I.imageRight
    (face I O I.rightFace hn)
  · exact (boundary_order I).comp
      (AmalgamatedBoundary.right_order s I.leftScheme I.rightScheme I.shared I.planLeft I.planRight)
  · have he : (scheme I).plan = s.plan :=
      CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) (CoatomRecursiveInput.height_le I)
    change Plan.restrictPlan (scheme I).plan (Finset.univ.erase s.b) = _
    rw [he, restrict_right, ← I.planRight]
  · exact O.right_read

/-- The complete supplier for coatom input arities at least three. -/
theorem exists_amalgam (hα : Order.IsSuccLimit α) (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    ∃ t : S α (n + 4), C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  let O := ofCompatible hα C h
  exact ⟨O.toType,
    ⟨left_typeMap I O pa.respects pa.label_bound,
      right_typeMap I O pb.respects pb.label_bound⟩, O.maximal⟩

end
end VaughtConjecture.Knight.CoatomRecursiveOrdered

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.WholeDonorOrdinaryLift
section _Consolidated_008

/-! # Ordinary scope lifting from the actual legal input faces

Derive the semantic inputs to the grade recurrence from two compatible legal
schemes, on the same rows used by `WholeDonorOrdinarySections`. In the two-facet
case this gives unrestricted lifting through the constructed height, not an
existential replacement carrier. It does not yet iterate over missing scopes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorOrdinaryLift
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open WholeDonorOrdinarySections
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (hBA : B ≠ A) (hCA : C ≠ A)

theorem left_mem : B ∈ I.boundary.plan :=
  I.leftPlan_le I.leftScheme.isPlan.domain_mem

theorem right_mem : C ∈ I.boundary.plan :=
  I.rightPlan_le I.rightScheme.isPlan.domain_mem

theorem overlap_mem : B ∩ C ∈ I.boundary.plan := by
  apply I.leftPlan_le
  exact Finset.mem_image.mpr ⟨_, I.visibleLeft, I.intersection⟩

variable (n : ℕ) (hA : n + 3 ≤ A.card)

def leftFace : ExactSemanticFace I.leftRows (rows I hBA hCA n hA) :=
  CanonicalRecursiveFace.face I.leftFace
    (fun h => hBA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (left_mem I)) h))
    (proper_boundary I hBA hCA) n hA

def rightFace : ExactSemanticFace I.rightRows (rows I hBA hCA n hA) :=
  CanonicalRecursiveFace.face I.rightFace
    (fun h => hCA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (right_mem I)) h))
    (proper_boundary I hBA hCA) n hA

theorem left_order : StrictMono (leftFace I hBA hCA n hA).map :=
  CanonicalRecursiveFace.map_order I.leftFace _ _ n hA I.left_order

theorem right_order : StrictMono (rightFace I hBA hCA n hA).map :=
  CanonicalRecursiveFace.map_order I.rightFace _ _ n hA I.right_order

theorem coded : (rows I hBA hCA n hA).IsCoded :=
  CanonicalRecursiveCoding.coded I.rows (proper_boundary I hBA hCA) I.coded n hA

/-- The final-grade geometry on the actual inventory: when the private scope
has size N and the donor is smaller, all grade-N owners are literal private
full-scope owners. No row of an absent private owner is used in this argument. -/
theorem final_grade_private {N : ℕ} (hN : n + 3 < N) (hB : B.card = N) (hC : C.card < N)
    (d : Cell (carrier I n hA)) (hd : (carrier I n hA).grade d = N) :
    (carrier I n hA).cell d = (B, N) := by
  rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
    (n + 3) hA d with ⟨d, rfl⟩ | ⟨j, _, hj, he⟩
  · have hg : I.boundary.grade d = N := by
      change ((carrier I n hA).cell (original I n hA d)).2 = N at hd
      rw [CanonicalRecursiveInventory.boundary_cell] at hd
      exact hd
    rw [CanonicalRecursiveInventory.boundary_cell]
    rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · have hs : I.leftScheme.scope c ⊆ B :=
        I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan c)
      have hc : N ≤ (I.leftScheme.scope c).card := by
        have he : I.leftScheme.grade c = N :=
          (congrArg Prod.snd (I.leftFace.index c)).symm.trans hg
        exact he ▸ I.leftScheme.grade_le_card_scope c
      have he := Finset.eq_of_subset_of_card_le hs (hB.trans_le hc)
      exact (I.leftFace.index c).trans (Prod.ext he
        ((congrArg Prod.snd (I.leftFace.index c)).symm.trans hg))
    · have he : I.rightScheme.grade c = N :=
        (congrArg Prod.snd (I.rightFace.index c)).symm.trans hg
      have hc := (I.rightScheme.grade_le_card_scope c).trans (Finset.card_le_card
        (I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan c)))
      exact (Nat.not_le_of_gt hC (he ▸ hc)).elim
  · have he' : j = N := (congrArg Prod.snd he).symm.trans hd
    exact (Nat.not_le_of_gt hN (he' ▸ hj)).elim

variable {CI BJ : Finset ι × ℕ}

/-- Every target contained in either input retains that input's original-cap
lifting, including equality of indices and arbitrary lawful local ambients. -/
theorem inherited_lift (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hscope : BJ.1 ⊆ B ∨ BJ.1 ⊆ C) :
    CappedLift (rows I hBA hCA n hA) h := by
  have hn : ¬ A ⊆ BJ.1 := by
    intro ha
    rcases hscope with hb | hc
    · exact hBA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (left_mem I)) (ha.trans hb))
    · exact hCA (Finset.Subset.antisymm (I.isPlan.subset_of_mem (right_mem I)) (ha.trans hc))
  apply CanonicalRecursiveBoundaryTransport.proper_lift I.rows
    (proper_boundary I hBA hCA) n hA h hn
  by_cases he : CI = BJ
  · subst BJ; exact lift_refl
  · exact I.inherited_lift hCI hBJ h he hscope

variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover in
theorem old_lifts : CanonicalCoatomBountiful.OldLifts I.rows := by
  intro CI BJ hCI hBJ hBJne h
  by_cases he : CI = BJ
  · subst BJ; exact lift_refl
  · exact I.inherited_lift hCI hBJ h he (hcover BJ.1 (Plan.mem_gradedPlan.mp hBJ).1 hBJne)

include hcover in
/-- Proper owner existence is supplied by input completeness, not a new
completeness assumption about the prospective ordinary output. -/
theorem proper_complete {S : Finset ι} (hS : S ∈ I.boundary.plan) (hSA : S ≠ A)
    {j : ℕ} (hj : 0 < j) (hjS : j ≤ S.card) : ∃ d, I.boundary.cell d = (S, j) := by
  change S ∈ R at hS
  exact (I.occupied_iff (J := (S, j)) (Plan.mem_gradedPlan.mpr ⟨hS, hj, hjS⟩)).mpr
    (hcover S hS hSA)

include hcover in
theorem complete_through (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (carrier I n hA).plan) (hj : J.2 ≤ n + 3) :
    ∃ d, (carrier I n hA).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows (n + 3) hA
    (fun _ hJ hJA => proper_complete I hcover (Plan.mem_gradedPlan.mp hJ).1 hJA
      (Plan.mem_gradedPlan.mp hJ).2.1 (Plan.mem_gradedPlan.mp hJ).2.2) J hJ hj

include hcover in
/-- Constructed initialization and recurrence on these exact rows. Both input
facets must reach the constructed height; no same-grade owner is fabricated. -/
theorem ready (hBcard : n + 3 ≤ B.card) (hCcard : n + 3 ≤ C.card) :
    CanonicalRecursiveRecurrence.Ready I.rows (proper_boundary I hBA hCA) n hA :=
  CanonicalRecursiveInitialized.ready I.rows (proper_boundary I hBA hCA) I.consistent
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA (overlap_mem I) hcover n hA
    hBcard hCcard (fun _ hS hSA _ hj hjS _ => proper_complete I hcover hS hSA hj hjS)

include hcover in
/-- No serving controller, prescribed-owner alignment, selected-ambient
assumption or output-lawfulness hypothesis remains in this actual scope lift. -/
theorem lift (hBcard : n + 3 ≤ B.card) (hCcard : n + 3 ≤ C.card)
    (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hgrade : BJ.2 ≤ n + 3) :
    CappedLift (rows I hBA hCA n hA) h :=
  CanonicalRecursiveInitialized.lift I.rows (proper_boundary I hBA hCA) I.consistent
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA (overlap_mem I) hcover n hA
    hBcard hCcard (fun _ hS hSA _ hj hjS _ => proper_complete I hcover hS hSA hj hjS)
    hCI hBJ h hgrade

end
end VaughtConjecture.Knight.WholeDonorOrdinaryLift

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.WholeDonorSmallScopes
section _Consolidated_009

/-! # The actual height-one and height-two ordinary scope steps

Generalize the small seeds to placed legal input faces. Each lifting premise is
derived from those inputs. The selected operators use the existing rows and a
fixed external grid and ceiling; neither auxiliary values nor a chosen ambient
are substituted for arbitrary lawful lifting inputs.

These are local scope operations. Relocation into a larger ambient inventory and
iteration over an attached plan remain separate from these theorems.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorSmallScopes
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
open WholeDonorOrdinarySections WholeDonorOrdinaryLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
/-- Proper boundary geometry supplies the predecessor height in completed scopes. -/
theorem boundary_grade {k : ℕ} (hA : A.card ≤ k + 1) (d : Cell I.boundary) :
    I.boundary.grade d ≤ k := by
  have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
  have hc := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
    ⟨hs, proper_boundary I hBA hCA d⟩)
  have hg := I.boundary.grade_le_card_scope d
  omega

-- The same bottom catalogue member used by SmallCoatomSeeds, with arbitrary
-- placed point and field inventories rather than fixed Fin 2 geometry.
private def bottomProfile {X : Type*} [Fintype X] (j : ℕ) (occ : Cell I.boundary → X) :
    CanonicalFieldLayer.Profile I.rows j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (I.rows.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

section One
variable (hA : 1 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 1)

abbrev oneCarrier := CanonicalOneCoatom.scheme I.rows hA
abbrev oneRows := CanonicalOneCoatom.rows I.rows hA (proper_boundary I hBA hCA) hg
abbrev oneOld := CanonicalOneCoatom.old I.rows hA

theorem one_consistent : (oneRows I hBA hCA hA hg).IsConsistent :=
  CanonicalFieldLayer.consistent I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg I.consistent

theorem one_coded : (oneRows I hBA hCA hA hg).IsCoded :=
  CanonicalSeedCoding.fieldLayer I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg I.coded

include hBA hCA hg in
theorem one_grade (d : Cell (oneCarrier I hA)) : (oneCarrier I hA).grade d ≤ 1 :=
  (CanonicalFieldLayer.data I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg).max_grade d

theorem one_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (oneRows I hBA hCA hA hg).E (oneOld I hA c)
      (CanonicalFieldLayer.ownerEquiv I.rows 1 (Cell I.boundary) id (by decide) hA
        (proper_boundary I hBA hCA) c d) = I.rows.E c d :=
  CanonicalFieldLayer.inherited_row I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg c d

theorem one_short (c : Cell (oneCarrier I hA)) (hc : (oneCarrier I hA).scope c = A)
    (d : (oneCarrier I hA).below ((oneCarrier I hA).cell c)) :
    SharpWitnessComposition.Short ((oneCarrier I hA).grade c)
      ((oneRows I hBA hCA hA hg).E c d) :=
  CanonicalFieldLayer.full_source_short I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg c hc d

theorem one_bountiful (hB : 1 ≤ B.card) (hC : 1 ≤ C.card)
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (oneRows I hBA hCA hA hg).IsBountiful :=
  CanonicalOneCoatom.bountiful I.rows hA (proper_boundary I hBA hCA) hg
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA hB hC (overlap_mem I)
    hcover (fun _ hS hSA hSc => proper_complete I hcover hS hSA (by decide) hSc)

theorem one_complete_through
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (oneCarrier I hA).plan) (hj : J.2 ≤ 1) :
    ∃ d, (oneCarrier I hA).cell d = J := by
  have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
  by_cases hs : J.1 = A
  · let q := bottomProfile I 1 id
    exact ⟨(CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
      (by decide) hA q).1,
      (CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
        (by decide) hA q).2.trans (Prod.ext hs.symm hj1.symm)⟩
  · have hm := Plan.mem_gradedPlan.mp hJ
    obtain ⟨d, hd⟩ := proper_complete I hcover hm.1 hs hm.2.1 hm.2.2
    exact ⟨oneOld I hA d, (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩

/-- Independent section supply includes literal top, unlike the proper-profile
selected renderer below. -/
theorem one_exists_whole {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r, RespectsSemantics (oneRows I hBA hCA hA hg) r ∧ ∀ d, r (oneOld I hA d) = p d :=
  CanonicalOneCoatom.exists_whole I.rows hA (proper_boundary I hBA hCA) hg hp

variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (ht : ∀ d, p d ≠ ⊤)

def oneSection (G : Finset ExtOrd) (θ : ExtOrd) : Cell (oneCarrier I hA) → ExtOrd :=
  CanonicalFieldLayer.sectionOf I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem one_readback (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ) (d : Cell I.boundary) :
    oneSection I hBA hCA hA hg hp ht G θ (oneOld I hA d) = p d :=
  CanonicalFieldLayer.section_old I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hG hθ d

theorem one_lawful (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ) :
    RespectsSemantics (oneRows I hBA hCA hA hg) (oneSection I hBA hCA hA hg hp ht G θ) :=
  CanonicalFieldLayer.section_lawful I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hG hθ

theorem one_bound (hθ : SelfVis 1 θ) (hb : ∀ d, p d ≤ θ) (d : Cell (oneCarrier I hA)) :
    oneSection I hBA hCA hA hg hp ht G θ d ≤ θ :=
  CanonicalFieldLayer.section_bound I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hθ hb d

theorem one_supported {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : 1 ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hs : ∀ d, Supported K (G : Set ExtOrd) v (p d)) (d : Cell (oneCarrier I hA)) :
    Supported K (G : Set ExtOrd) v (oneSection I hBA hCA hA hg hp ht G θ d) :=
  (CanonicalFieldLayer.section_supported I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hK hθ d).substitute hG hs

theorem one_agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (htq : ∀ d, q d ≠ ⊤) {γ : ExtOrd} (hG : ∀ z ∈ G, SelfVis 1 z) (hθ : SelfVis 1 θ)
    (hγ : γ ∈ G) (hγθ : γ ≤ θ) (hag : Agree p q γ) :
    Agree (oneSection I hBA hCA hA hg hp ht G θ) (oneSection I hBA hCA hA hg hq htq G θ) γ :=
  CanonicalFieldLayer.section_agreement I.rows 1 (Cell I.boundary) id (by decide) hA
    (proper_boundary I hBA hCA) hg hp ht hq htq hG hθ hγ hγθ hag

end One

section Two
variable (hA : 2 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 2)

abbrev twoCarrier := CanonicalPairLocalSections.carrier I.rows hA
abbrev twoRows := CanonicalPairLocalSections.semantics I.rows hA (proper_boundary I hBA hCA)
abbrev twoOld := CanonicalPairLocalSections.original I.rows hA

theorem two_consistent : (twoRows I hBA hCA hA).IsConsistent :=
  CanonicalPairBoundary.consistent I.rows 1 2 (by decide) (by omega) (by decide) hA
    (proper_boundary I hBA hCA) (by decide) I.consistent

theorem two_coded : (twoRows I hBA hCA hA).IsCoded :=
  CanonicalSeedCoding.pair I.rows hA (proper_boundary I hBA hCA) I.coded

include hg in
theorem two_grade (d : Cell (twoCarrier I hA)) : (twoCarrier I hA).grade d ≤ 2 :=
  CanonicalRecursiveCoverage.grade_bound I.rows 2 hA hg d

theorem two_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (twoRows I hBA hCA hA).E (twoOld I hA c)
      ⟨twoOld I hA d.1, by
        simpa only [twoOld, CanonicalPairLocalSections.original, CanonicalPairBoundary.old,
          GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
          GradeCutPairCarrier.idx] using d.2⟩ =
      I.rows.E c d :=
  GradeCutPairRows.old_row I.boundary _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le hA) (by decide) hA (proper_boundary I hBA hCA)
    (by decide) I.rows
    (CanonicalPairLocalSections.smallRows I.rows hA (proper_boundary I hBA hCA)) c d

/-- No inherited row is required to be short. The three-point completion is
the height-two case of the same checked seed-row calculation. -/
theorem two_short (h3A : 3 ≤ A.card) (c : Cell (twoCarrier I hA))
    (hc : (twoCarrier I hA).scope c = A)
    (d : (twoCarrier I hA).below ((twoCarrier I hA).cell c)) :
    SharpWitnessComposition.Short ((twoCarrier I hA).grade c)
      ((twoRows I hBA hCA hA).E c d) :=
  CanonicalProperOwnerSections.lower_full_short I.rows 3 (by decide) h3A
    (proper_boundary I hBA hCA) c hc d

include hg in
theorem two_bountiful (hB : 2 ≤ B.card) (hC : 2 ≤ C.card)
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (twoRows I hBA hCA hA).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (two_grade I hA hg) (by decide : 0 < 2)
  intro S T j hS hT hj hST
  exact CanonicalPairLowerLifting.lower_lift I.rows (proper_boundary I hBA hCA) hA
    (old_lifts I hcover) (left_mem I) (right_mem I) hBA hCA hB hC (overlap_mem I) hcover
    (fun _ hS hSA _ hi hiS _ => proper_complete I hcover hS hSA hi hiS)
    hS hT ⟨hST, le_rfl⟩ hj

theorem two_complete_through
    (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (twoCarrier I hA).plan) (hj : J.2 ≤ 2) :
    ∃ d, (twoCarrier I hA).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows 2 hA
    (fun _ hJ hJA => proper_complete I hcover (Plan.mem_gradedPlan.mp hJ).1 hJA
      (Plan.mem_gradedPlan.mp hJ).2.1 (Plan.mem_gradedPlan.mp hJ).2.2) J hJ hj

theorem two_exists_whole {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r, RespectsSemantics (twoRows I hBA hCA hA) r ∧ ∀ d, r (twoOld I hA d) = p d :=
  CanonicalPairBoundary.exists_whole I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le hA) (by decide) hA (proper_boundary I hBA hCA)
    (by decide) hp

variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (ht : ∀ d, p d ≠ ⊤)

def twoSection (G : Finset ExtOrd) (θ : ExtOrd) : Cell (twoCarrier I hA) → ExtOrd :=
  CanonicalPairLocalSections.sectionOf I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem two_readback (d : Cell I.boundary) :
    twoSection I hBA hCA hA hp ht G θ (twoOld I hA d) = p d :=
  CanonicalPairLocalSections.section_old I.rows hA (proper_boundary I hBA hCA) hA _ ht d

theorem two_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hθ : SelfVis 2 θ) :
    RespectsSemantics (twoRows I hBA hCA hA) (twoSection I hBA hCA hA hp ht G θ) := by
  apply (CanonicalPairLocalSections.section_lawful I.rows hA (proper_boundary I hBA hCA)
    hA (hp.toBelow (A, A.card)) ht hG hθ).toRespects
  intro d
  exact ⟨(twoCarrier I hA).isPlan.subset_of_mem ((twoCarrier I hA).scope_mem_plan d),
    ((twoCarrier I hA).grade_le_card_scope d).trans
      (Finset.card_le_card
        ((twoCarrier I hA).isPlan.subset_of_mem ((twoCarrier I hA).scope_mem_plan d)))⟩

theorem two_bound (hθ : SelfVis 2 θ) (hb : ∀ d, p d ≤ θ) (d : Cell (twoCarrier I hA)) :
    twoSection I hBA hCA hA hp ht G θ d ≤ θ :=
  CanonicalPairLocalSections.section_bound I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht hθ hb d

theorem two_supported {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : 2 ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hs : ∀ d, Supported K (G : Set ExtOrd) v (p d)) (d : Cell (twoCarrier I hA)) :
    Supported K (G : Set ExtOrd) v (twoSection I hBA hCA hA hp ht G θ d) :=
  (CanonicalPairLocalSections.section_supported I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht hK hθ d).substitute hG hs

theorem two_agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (htq : ∀ d, q d ≠ ⊤) {γ : ExtOrd} (hG : ∀ z ∈ G, SelfVis 2 z) (hθ : SelfVis 2 θ)
    (hγ : γ ∈ G) (hγθ : γ ≤ θ) (hag : Agree p q γ) :
    Agree (twoSection I hBA hCA hA hp ht G θ) (twoSection I hBA hCA hA hq htq G θ) γ :=
  CanonicalPairLocalSections.section_agreement I.rows hA (proper_boundary I hBA hCA) hA
    (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq hG hθ hγ hγθ hag

end Two
end
end VaughtConjecture.Knight.WholeDonorSmallScopes

end

end _Consolidated_009
