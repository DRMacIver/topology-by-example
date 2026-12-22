/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer142

/-!
# `VaughtConjecture.Layer148`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction
section _Consolidated_001

/-! # Closed all-cap lifting induction on the installed padded tower

The actual grade-two base initializes the uniform successor ledger. Every
predecessor lifting input is discharged by induction on integration's unchanged
build. Completeness is restricted to installed heights; the ambient-height
output is bountiful and complete.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

open LowOnlyPaddedIteration TargetGradeLifting AmalgamationPlan CoatomBoundaryExtension
include hcover

/-- Closed induction on integration's actual installed recursion. -/
theorem build_lifting (t : ℕ) (ht : t + 2 ≤ A.card) :
    Through (build I F hroot hA hB hC t ht).rows (t + 2) := by
  induction t with
  | zero => exact LowOnlyPaddedLiftingReady.through_two I F hroot hA hB hC hcover
  | succ t ih =>
    exact LowOnlyPaddedStepLedger.through_successor
      (build I F hroot hA hB hC t (by omega)) (by omega) (by omega)
      (build_plan I F hroot hA hB hC t (by omega)) (ih (by omega)) hcover

/-- All permitted original caps on all pairs whose targets are installed. -/
theorem lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.2 ≤ t + 2) :
    CappedLift (build I F hroot hA hB hC t ht).rows h := by
  apply build_lifting I F hroot hA hB hC hcover t ht _ _ h hv
  · rwa [build_plan]
  · rwa [build_plan]

theorem gradeCut_bountiful (t : ℕ) (ht : t + 2 ≤ A.card) :
    (GradeCutBoundary.rows (build I F hroot hA hB hC t ht).carrier (t + 2)
      (build I F hroot hA hB hC t ht).rows).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful _ (by omega)
    (build_lifting I F hroot hA hB hC hcover t ht)

/-- Grade four is the same proved successor, not a separately designed test. -/
theorem grade_four (ht : 4 ≤ A.card) :
    Through (gradeFour I F hroot hA hB hC ht).rows 4 :=
  build_lifting I F hroot hA hB hC hcover 2 ht

theorem grade_three (ht : 3 ≤ A.card) :
    Through (gradeThree I F hroot hA hB hC ht).rows 3 :=
  build_lifting I F hroot hA hB hC hcover 1 ht

/-- Completeness is asserted only at filled grades. Proper original owners
above this height are retained but no missing full owners are postulated. -/
theorem complete_through (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = J := by
  let L := build I F hroot hA hB hC t ht
  rcases J with ⟨T, j⟩
  by_cases he : T = A
  · subst T
    obtain ⟨a, _⟩ := F.exists_rank_anchor (by omega : 1 ≤ t + 2)
      (F.zero_admissible (t + 2))
    obtain ⟨c, hc, _⟩ := L.ceiling_at le_rfl (state F a)
      (state_admissible F a) (state_proper F a)
      (G := PairedSlotComparison.sourceGrid (t + 2) (Fintype.card (Field I.left I.right)))
      (H := CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
      (PairedSlotComparison.sourceGrid_visible
        (PairedSlotComparison.sourceGrid_endpoint le_rfl))
      (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F a f)
      j (Plan.mem_gradedPlan.mp hJ).2.1 hj
    exact ⟨c, hc⟩
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 he)
    refine ⟨L.baseMap (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact (L.base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the ambient height every permitted graded pair is covered. -/
theorem full_bountiful :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).rows.IsBountiful := by
  intro U V hU hV h _
  have hv : V.2 ≤ A.card - 2 + 2 := by
    have hV' := Plan.mem_gradedPlan.mp hV
    have hscope :=
      (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.isPlan.subset_of_mem hV'.1
    have hb := hV'.2.2.trans (Finset.card_le_card hscope)
    omega
  exact build_lifting I F hroot hA hB hC hcover (A.card - 2) (by omega) hU hV h hv

theorem full_complete :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hJ' := Plan.mem_gradedPlan.mp hJ
  have hscope :=
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.isPlan.subset_of_mem hJ'.1
  have hb := hJ'.2.2.trans (Finset.card_le_card hscope)
  apply complete_through I F hroot hA hB hC hcover (A.card - 2) (by omega) _ (by omega)
  rwa [build_plan] at hJ

omit hcover in
/-- The intended two-coface plan discharges coverage, rather than assuming
that every proper mixed scope is an original face. -/
theorem build_lifting_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    Through (build I F hroot hA hB hC t ht).rows (t + 2) :=
  build_lifting I F hroot hA hB hC
    (LowOnlyPaddedPairLift.cover_two_cofaces s hR hleft hright) t ht

end
end VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLegal
section _Consolidated_002

/-! # The legal full-height padded LOW scheme

Integration's unchanged coding, ordered faces and whole displays compose with
the closed all-cap induction. Both inputs are literal semantic restrictions,
with their actual occurrence order and every row retained. Scope coverage is
derived for the intended two-coface plan, not asserted for extra mixed scopes.

This packages finite legality and admitted selected sections. It does not
assert stage bounds, separator realization or an exact receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLegal
open Transform Value ExtOrd AmalgamationPlan LowOnly
open LowOnlyPaddedIteration LowOnlyPaddedInstallation
noncomputable section

/-- An ordered exact face of a legal output is the literal semantic restriction. -/
theorem restrict_eq_of_face {a b : ℕ} (D : SemScheme a) (E : SemScheme b)
    (f : Fin a ↪ Fin b) {T : Finset (Fin b)} (hf : Finset.univ.image f = T)
    (G : ExactSemanticFace (PointImageSemantics.rows D.scheme f hf D.rows) E.rows)
    (hm : StrictMono G.map)
    (hp : Plan.restrictPlan E.scheme.plan T = D.scheme.plan.image (Finset.image f)) :
    E.restrictFace f (OrderedFaceRestriction.visible D E.scheme f hf hp) = D := by
  have he := OrderedFaceRestriction.scheme_eq D E.scheme E.rows f hf G hm hp
  refine SemScheme.ext_of_components (congrArg CellScheme.plan he)
    (congrArg CellScheme.card he) (CellScheme.cell_cast_of_eq he) ?_
  exact OrderedFaceRestriction.row_eq D E.scheme E.rows f hf G hm hp

variable {l m n K : ℕ} {B C : Finset (Fin l)}
  {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

/-- The actual completed carrier, with no supplied output lifting premise. -/
def semScheme : SemScheme l where
  scheme := (build I F hroot hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)).carrier
  rows := (build I F hroot hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)).rows
  rows_coded := build_coded I F hroot hA hB hC _ _
  consistent := build_consistent I F hroot hA hB hC _ _
  bountiful := LowOnlyPaddedLiftingInduction.full_bountiful I F hroot hA hB hC hcover
  complete := LowOnlyPaddedLiftingInduction.full_complete I F hroot hA hB hC hcover

local notation "E" => semScheme I F hroot hA hB hC hcover

theorem plan : (E).scheme.plan = R := build_plan I F hroot hA hB hC _ _

def donor : ExactSemanticFace I.leftRows (E).rows :=
  donorFace I F hroot hA hB hC _ _

def privateFace : ExactSemanticFace I.rightRows (E).rows :=
  LowOnlyPaddedInstallation.privateFace I F hroot hA hB hC _ _

theorem donor_plan : Plan.restrictPlan (E).scheme.plan B =
    I.left.scheme.plan.image (Finset.image I.placeLeft) := by
  rw [plan]; exact I.planLeft

theorem private_plan : Plan.restrictPlan (E).scheme.plan C =
    I.right.scheme.plan.image (Finset.image I.placeRight) := by
  rw [plan]; exact I.planRight

theorem donor_visible : Finset.univ.image I.placeLeft ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.left (E).scheme I.placeLeft I.imageLeft
    (donor_plan I F hroot hA hB hC hcover)

theorem private_visible : Finset.univ.image I.placeRight ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.right (E).scheme I.placeRight I.imageRight
    (private_plan I F hroot hA hB hC hcover)

/-- Literal equality includes row data, not just a lower-domain equivalence. -/
theorem restrict_donor :
    (E).restrictFace I.placeLeft (donor_visible I F hroot hA hB hC hcover) = I.left :=
  restrict_eq_of_face I.left (E) I.placeLeft I.imageLeft
    (donor I F hroot hA hB hC hcover) (donor_order I F hroot hA hB hC _ _)
    (donor_plan I F hroot hA hB hC hcover)

theorem restrict_private :
    (E).restrictFace I.placeRight (private_visible I F hroot hA hB hC hcover) = I.right :=
  restrict_eq_of_face I.right (E) I.placeRight I.imageRight
    (privateFace I F hroot hA hB hC hcover) (private_order I F hroot hA hB hC _ _)
    (private_plan I F hroot hA hB hC hcover)

/-- The restriction's canonical enumeration is the installed donor map. -/
theorem donor_occurrence (d : Cell I.left.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeLeft
      (donor_visible I F hroot hA hB hC hcover)
      (Fin.cast (congrArg (fun D : SemScheme n => D.scheme.card)
        (restrict_donor I F hroot hA hB hC hcover)).symm d) =
      (donor I F hroot hA hB hC hcover).map d :=
  OrderedFaceRestriction.toCell_eq I.left (E).scheme (E).rows I.placeLeft I.imageLeft
    (donor I F hroot hA hB hC hcover) (donor_order I F hroot hA hB hC _ _)
    (donor_plan I F hroot hA hB hC hcover) d

theorem private_occurrence (d : Cell I.right.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeRight
      (private_visible I F hroot hA hB hC hcover)
      (Fin.cast (congrArg (fun D : SemScheme n => D.scheme.card)
        (restrict_private I F hroot hA hB hC hcover)).symm d) =
      (privateFace I F hroot hA hB hC hcover).map d :=
  OrderedFaceRestriction.toCell_eq I.right (E).scheme (E).rows I.placeRight I.imageRight
    (privateFace I F hroot hA hB hC hcover) (private_order I F hroot hA hB hC _ _)
    (private_plan I F hroot hA hB hC hcover) d

/-- Admitted native states, including literal top, have actual lawful displays
on the packaged legal scheme. This is not a stage-bound statement. -/
theorem exists_display {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S) :
    ∃ w : Cell (E).scheme → ExtOrd, RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor I F hroot hA hB hC hcover).map d) = S.u d) ∧
      ∀ d, w ((privateFace I F hroot hA hB hC hcover).map d) = S.v d :=
  LowOnlyPaddedEndpoints.exists_whole_faces I F hroot hA hB hC hS

/-- Coverage is derived from the actual two-coface plan. Extra mixed scopes
cannot be inserted under this specialization without a new lifting argument. -/
def twoCofaces (s : AmalgamatedBoundaryPlan.Step (Finset.univ : Finset (Fin l)))
    (hR : R = s.plan) (hleft : B = Finset.univ.erase s.a)
    (hright : C = Finset.univ.erase s.b) : SemScheme l :=
  semScheme I F hroot hA hB hC
    (LowOnlyPaddedPairLift.cover_two_cofaces s hR hleft hright)

end
end VaughtConjecture.Knight.LowOnlyPaddedLegal

end

end _Consolidated_002
