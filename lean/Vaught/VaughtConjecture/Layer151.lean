/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer143
public import VaughtConjecture.Layer146
public import VaughtConjecture.Layer148

/-!
# `VaughtConjecture.Layer151`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthHigherMixedExtension
section _Consolidated_001

/-! # Constructed mixed extension at every installed cutoff

All native owners and availability obligations are checked before duplication.
Literal extension and the independently proved restriction injectivity give
all-cap same-grade mixed lifting on one fixed final carrier. No bountifulness
of the completed carrier or supplied extension is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem native_orderly (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (d : (P).carrier.below (A, j)) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1 =
      extVisibilityReplace (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1)
        ((P).carrier.grade d.1) ((P).carrier.grade d.1) := by
  rcases original_or_full I X T hA hB hC t ht d.1 with ⟨e, he⟩ | hd
  · have hh : GradedLe (I.boundary.cell e) (A, j) :=
      (original_index I X T hA hB hC t ht e) ▸ (he ▸ d.2)
    have hv := (boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt).orderly ⟨e, hh⟩
    simpa only [he, native_original, boundaryValue, CellScheme.grade, original_index] using hv
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d.1 hd d.2.2]
    have hv := hp.orderly (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2)
    have hi := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2)
    change (D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1 =
      (P).carrier.grade d.1 at hi
    change _ = extVisibilityReplace _
      ((D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1)
      ((D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1) at hv
    rw [hi] at hv
    exact hv

theorem native_le_gradeMax (p : (D).below (U, j) → ExtOrd)
    (d : Cell (P).carrier) (hd : (P).carrier.grade d ≤ j) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d ≤
      gradeMax I X T hA hB hC t ht U j p ((P).carrier.grade d) := by
  rcases original_or_full I X T hA hB hC t ht d with ⟨e, rfl⟩ | hf
  · have he : (P).carrier.grade (original I X T hA hB hC t ht e) = I.boundary.grade e :=
      congrArg Prod.snd (original_index I X T hA hB hC t ht e)
    rw [he] at hd ⊢
    rw [native_original, boundaryValue, height]
    split_ifs with he1
    · rw [min_top_right]
      have heq : I.boundary.grade e = 1 := le_antisymm he1 (I.boundary.grade_pos e)
      rw [heq]
      apply Finset.sup_le
      intro a _
      exact le_gradeMax I X T hA hB hC t ht U j p 1 _
        (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 _))
    · exact min_le_right _ _
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d hf hd]
    have hi := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d hf hd)
    exact le_gradeMax I X T hA hB hC t ht U j p _ _ hi

theorem native_availability (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c v : (P).carrier.below (A, j))
    (hs : (P).carrier.scope c.1 ⊆ (P).carrier.scope v.1)
    (hg : (P).carrier.grade c.1 = (P).carrier.grade v.1) :
    ∃ w : (P).carrier.below (A, j), (P).carrier.cell w.1 = (P).carrier.cell v.1 ∧
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c.1 ≤
        nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p w.1 := by
  rcases original_or_full I X T hA hB hC t ht v.1 with ⟨e, he⟩ | hv
  · have hev : (P).carrier.cell v.1 = I.boundary.cell e :=
      he ▸ original_index I X T hA hB hC t ht e
    have hem : GradedLe (I.boundary.cell e) (A, j) := hev ▸ v.2
    rcases original_or_full I X T hA hB hC t ht c.1 with ⟨d, hd⟩ | hc
    · have hdc : (P).carrier.cell c.1 = I.boundary.cell d :=
        hd ▸ original_index I X T hA hB hC t ht d
      have hdm : GradedLe (I.boundary.cell d) (A, j) := hdc ▸ c.2
      have hb := boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
      obtain ⟨w, hw, hle⟩ := hb.availability
        ⟨d, hdm⟩ ⟨e, hem⟩
        ((congrArg Prod.fst hdc).symm.le.trans (hs.trans (congrArg Prod.fst hev).le))
        ((congrArg Prod.snd hdc).symm.trans (hg.trans (congrArg Prod.snd hev)))
      refine ⟨⟨original I X T hA hB hC t ht w.1,
        (original_index I X T hA hB hC t ht w.1) ▸ w.2⟩,
        (original_index I X T hA hB hC t ht w.1).trans (hw.trans hev.symm), ?_⟩
      simpa only [hd, native_original, boundaryValue] using hle
    · exact (GrowthOrderedBase.proper I hB hC e (le_antisymm
        (I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan e))
        (hc.symm.le.trans (hs.trans (congrArg Prod.fst hev).le)))).elim
  · obtain ⟨w, hw, hwg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj
      hp ((P).carrier.grade v.1) ((P).carrier.grade_pos v.1) v.2.2 (v.2.2.trans hjt)
    refine ⟨⟨w, hw.le, hwg.le.trans v.2.2⟩, Prod.ext (hw.trans hv.symm) hwg, ?_⟩
    rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p w hw (hwg.le.trans v.2.2),
      hmax, ← hg]
    exact native_le_gradeMax I X T hA hB hC t ht U hU hm j hj hj0 p c.1 c.2.2

/-- Every locality and availability obligation of the constructed native
section is proved on its actual lower domain. -/
theorem native_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    RespectsSemanticsBelow (P).rows (A, j)
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) where
  orderly := native_orderly I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
  locality c := by
    by_cases hc1 : (P).carrier.grade c.1 ≤ 1
    · exact (native_one_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp).locality
        ⟨c.1, c.2.1, hc1⟩
    rcases c with ⟨c, hcut⟩
    change ¬ (P).carrier.grade c ≤ 1 at hc1
    rcases original_or_full I X T hA hB hC t ht c with ⟨d, hd⟩ | hc
    · have hgd : I.boundary.grade d ≤ j :=
        (congrArg Prod.snd (original_index I X T hA hB hC t ht d)).symm.le.trans
          ((congrArg (P).carrier.grade hd).symm.le.trans hcut.2)
      subst c
      exact (original_respects I X T hA hB hC t ht U hU hm j hj hj0 hp hjt d hgd).locality
        ⟨original I X T hA hB hC t ht d, GradedLe.refl _⟩
    · exact higher_locality I X T hA hB hC t ht U hU hm j hj hj0 hp hjt c hc hcut.2 (by omega)
  availability := native_availability I X T hA hB hC t ht U hU hm j hj hj0 hp hjt

theorem lawful (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) (V : Finset ι) :
    RespectsSemanticsBelow Rows (V, j) (value I X T hA hB hC t ht U hU hm j hj hj0 p) :=
  ScopeReplicationSemantics.duplicateBelow_respects (P).carrier B C
    (GrowthReplicatedRows.proper_covered P) (P).rows (J := (V, j)) (K := (A, j))
    (fun d => ⟨(P).carrier.isPlan.subset_of_mem ((P).carrier.scope_mem_plan _),
      (ScopeReplicationCarrier.erase_grade (P).carrier B C d.1).le.trans d.2.2⟩)
    (native_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp hjt)

include hU hm hj hj0 in
theorem lawfulExtension (hjt : j ≤ t + 2) (V : Finset ι) (hUV : U ⊆ V) :
    ExtensionInjectivity.LawfulExtension Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) := by
  intro p hp
  exact ⟨value I X T hA hB hC t ht U hU hm j hj hj0 p,
    lawful I X T hA hB hC t ht U hU hm j hj hj0 hp hjt V,
    literal I X T hA hB hC t ht U hU hm j hj hj0 p hp hjt hUV⟩

include hU hm hj hj0 in
/-- At every installed cutoff on one fixed carrier, choose an extension before any cap or
ambient. Every individual auxiliary occurrence is included in the simultaneous receipts. -/
theorem allCapsExtension (hjt : j ≤ t + 2) (V : Finset ι) (hV : V ∈ R)
    (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V) (hjV : j ≤ V.card) (hUV : U ⊆ V) :
    ExtensionInjectivity.AllCapsExtension Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) := by
  apply ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension I X T hA hB hC t ht U hU hm j hj hj0 hjt V hUV)
  intro r s hr hs hag z
  exact congrFun (eq_of_restriction I X T hA hB hC t ht U V hU hV hm hmV j hj hjV hj0 hjt hUV
    hr hs hag) z

include hU hm hj hj0 in
/-- All-cap mixed lifting on one fixed final carrier, at any installed
positive cutoff. Every target occurrence retains its own cap. -/
theorem cappedLift (hjt : j ≤ t + 2) (V : Finset ι) (hV : V ∈ R)
    (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V) (hjV : j ≤ V.card) (hUV : U ⊆ V) :
    CoatomBoundaryExtension.CappedLift Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) :=
  (allCapsExtension I X T hA hB hC t ht U hU hm j hj hj0 hjt V hV hmV hjV hUV).cappedLift

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthReplicatedBountiful
section _Consolidated_002

/-! # Bountifulness of the fixed full-height replicated growth carrier

The ledger uses the constructed mixed extension, restriction injectivity,
KVC's fixed-carrier original-face lifts, and the literal inherited faces.
Every target ambient is arbitrary and every actual auxiliary keeps its own cap.
Same-grade pairs exhaust the plan; the existing grade-change reduction supplies
all graded pairs. No bountifulness of an unfinished carrier is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedBountiful
open AmalgamationPlan Transform Value ExtOrd Growth CoatomBoundaryExtension
open GrowthHigherMixed
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

section Cutoff
variable (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "Rows" => rows I X T hA hB hC t ht

/-- Extend the actual mixed-target ambient, use the constructed original-face
lift at full scope, and restrict back. This includes source grade changes. -/
theorem original_to_mixed (hsmall : n + 1 < X.req.N)
    {S V : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hV : V ∈ R) (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
    (hv : j ≤ V.card) (hjt : j ≤ t + 2)
    (h : GradedLe (S, i) (V, j)) (hs : S ⊆ B ∨ S ⊆ C) :
    CappedLift Rows h := by
  have hVA : V ⊆ A := I.isPlan.subset_of_mem hV
  have hj0 : 1 ≤ j := (Plan.mem_gradedPlan.mp hS).2.1.trans_le h.2
  have hfull : CappedLift Rows
      (show GradedLe (S, i) (A, j) from ⟨h.1.trans hVA, h.2⟩) := by
    rcases hs with hb | hc
    · exact GrowthReplicatedAllCutoff.donor_subface I X T hA hB hC t ht
        hsmall hS hb h.2 hjt
    · exact GrowthReplicatedAllCutoff.private_subface I X T hA hB hC t ht
        hS hc h.2 hjt
  intro p q γ hp hq hγ hag
  let hvA : GradedLe (V, j) (A, j) := ⟨hVA, le_rfl⟩
  obtain ⟨q', hq', hqeq⟩ := lawfulExtension I X T hA hB hC t ht
    V hV hmV j hv hj0 hjt A hVA q hq
  obtain ⟨r, hr, hcap, hread⟩ := hfull p q' γ hp hq' hγ (fun d =>
    (congrArg (fun z => min z γ) (hqeq (CellScheme.below.mono h d))).trans (hag d))
  refine ⟨fun d => r (CellScheme.below.mono hvA d), hr.mono hvA, ?_, fun d => hread d⟩
  intro d
  exact (hcap (CellScheme.below.mono hvA d)).trans (congrArg (fun z => min z γ) (hqeq d))

/-- Every same-grade pair at an installed cutoff on one fixed carrier.
The strict arity hypothesis is used only for the donor-original direction. -/
theorem same_grade (hsmall : n + 1 < X.req.N) (S V : Finset ι) (j : ℕ)
    (hS : (S, j) ∈ Plan.gradedPlan R) (hV : (V, j) ∈ Plan.gradedPlan R)
    (hjt : j ≤ t + 2) (hSV : S ⊆ V) :
    CappedLift Rows (show GradedLe (S, j) (V, j) from ⟨hSV, le_rfl⟩) := by
  by_cases htarget : V ⊆ B ∨ V ⊆ C
  · exact GrowthReplicatedRows.inherited_lift t ht hS hV _ htarget
  have hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V := Or.inr
    ⟨fun hb => htarget (Or.inl hb), fun hc => htarget (Or.inr hc)⟩
  by_cases hs : S ⊆ B ∨ S ⊆ C
  · exact original_to_mixed I X T hA hB hC t ht hsmall hS
      (Plan.mem_gradedPlan.mp hV).1 hmV (Plan.mem_gradedPlan.mp hV).2.2 hjt ⟨hSV, le_rfl⟩ hs
  · exact cappedLift I X T hA hB hC t ht S (Plan.mem_gradedPlan.mp hS).1
      (Or.inr ⟨fun hb => hs (Or.inl hb), fun hc => hs (Or.inr hc)⟩)
      j (Plan.mem_gradedPlan.mp hS).2.2 (Plan.mem_gradedPlan.mp hS).2.1 hjt
      V (Plan.mem_gradedPlan.mp hV).1 hmV (Plan.mem_gradedPlan.mp hV).2.2 hSV

end Cutoff

/-- The unchanged replicated growth rows are bountiful at full height.
Literal top, bottom caps, arbitrary lawful local ambients and all individual
auxiliary caps are included in the repository's `IsBountiful` conclusion. -/
theorem bountiful (hsmall : n + 1 < X.req.N) :
    (rows I X T hA hB hC (A.card - 2) (by omega)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_same_grade
  intro S V j hS hV hSV
  have hp : (carrier I X T hA hB hC (A.card - 2) (by omega)).plan = R :=
    GrowthPaddedIteration.build_plan I X T hA hB hC (A.card - 2) (by omega)
  have hS' : (S, j) ∈ Plan.gradedPlan R := by rwa [hp] at hS
  have hV' : (V, j) ∈ Plan.gradedPlan R := by rwa [hp] at hV
  have hj := (Plan.mem_gradedPlan.mp hV').2.2
  have hc := Finset.card_le_card (I.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hV').1)
  exact same_grade I X T hA hB hC (A.card - 2) (by omega) hsmall
    S V j hS' hV' (by omega) hSV

end
end VaughtConjecture.Knight.GrowthReplicatedBountiful

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthReplicatedLegal
section _Consolidated_003

/-! # The legal full-height replicated growth scheme

Coding, consistency and completeness of the installed rows compose with the
constructed all-grade bountifulness theorem. Both original inputs are literal
ordered semantic restrictions, including their rows and occurrence maps.
The generic ordered-face equality lemma is reused from `LowOnlyPaddedLegal`;
no LOW carrier or lifting theorem is used to supply growth bountifulness.

Stage-bounded selected displays and model receiving remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedLegal
open Transform Value ExtOrd AmalgamationPlan Growth
noncomputable section
variable {l m n J : ℕ} {B C : Finset (Fin l)}
  {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hsmall : n + 1 < X.req.N)

/-- The actual full-height replicated carrier, with no assumed output lift. -/
def semScheme : SemScheme l where
  scheme := GrowthHigherMixed.carrier I X T hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
  rows := GrowthHigherMixed.rows I X T hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
  rows_coded := GrowthReplicatedRows.build_coded I X T hA hB hC _ _
  consistent := GrowthReplicatedRows.build_consistent I X T hA hB hC _ _
  bountiful := GrowthReplicatedBountiful.bountiful I X T hA hB hC hsmall
  complete := GrowthReplicatedRows.complete

local notation "E" => semScheme I X T hA hB hC hsmall

theorem plan : (E).scheme.plan = R :=
  GrowthPaddedIteration.build_plan I X T hA hB hC _ _

def donor : ExactSemanticFace I.leftRows (E).rows :=
  GrowthReplicatedRows.donorFace I X T hA hB hC _ _

def privateFace : ExactSemanticFace I.rightRows (E).rows :=
  GrowthReplicatedRows.privateFace I X T hA hB hC _ _

theorem donor_plan : Plan.restrictPlan (E).scheme.plan B =
    I.left.scheme.plan.image (Finset.image I.placeLeft) := by
  rw [plan]; exact I.planLeft

theorem private_plan : Plan.restrictPlan (E).scheme.plan C =
    I.right.scheme.plan.image (Finset.image I.placeRight) := by
  rw [plan]; exact I.planRight

theorem donor_visible : Finset.univ.image I.placeLeft ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.left (E).scheme I.placeLeft I.imageLeft
    (donor_plan I X T hA hB hC hsmall)

theorem private_visible : Finset.univ.image I.placeRight ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.right (E).scheme I.placeRight I.imageRight
    (private_plan I X T hA hB hC hsmall)

/-- Literal donor equality, including its semantic rows and occurrence order. -/
theorem restrict_donor :
    (E).restrictFace I.placeLeft (donor_visible I X T hA hB hC hsmall) = I.left :=
  LowOnlyPaddedLegal.restrict_eq_of_face I.left (E) I.placeLeft I.imageLeft
    (donor I X T hA hB hC hsmall) (GrowthReplicatedRows.donor_order I X T hA hB hC _ _)
    (donor_plan I X T hA hB hC hsmall)

/-- Literal private equality; no merely semantic-equivalence substitute. -/
theorem restrict_private :
    (E).restrictFace I.placeRight (private_visible I X T hA hB hC hsmall) = I.right :=
  LowOnlyPaddedLegal.restrict_eq_of_face I.right (E) I.placeRight I.imageRight
    (privateFace I X T hA hB hC hsmall) (GrowthReplicatedRows.private_order I X T hA hB hC _ _)
    (private_plan I X T hA hB hC hsmall)

theorem donor_occurrence (d : Cell I.left.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeLeft
      (donor_visible I X T hA hB hC hsmall)
      (Fin.cast (congrArg (fun D : SemScheme (n + 1) => D.scheme.card)
        (restrict_donor I X T hA hB hC hsmall)).symm d) =
      (donor I X T hA hB hC hsmall).map d :=
  OrderedFaceRestriction.toCell_eq I.left (E).scheme (E).rows I.placeLeft I.imageLeft
    (donor I X T hA hB hC hsmall) (GrowthReplicatedRows.donor_order I X T hA hB hC _ _)
    (donor_plan I X T hA hB hC hsmall) d

theorem private_occurrence (d : Cell I.right.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeRight
      (private_visible I X T hA hB hC hsmall)
      (Fin.cast (congrArg (fun D : SemScheme J => D.scheme.card)
        (restrict_private I X T hA hB hC hsmall)).symm d) =
      (privateFace I X T hA hB hC hsmall).map d :=
  OrderedFaceRestriction.toCell_eq I.right (E).scheme (E).rows I.placeRight I.imageRight
    (privateFace I X T hA hB hC hsmall) (GrowthReplicatedRows.private_order I X T hA hB hC _ _)
    (private_plan I X T hA hB hC hsmall) d

end
end VaughtConjecture.Knight.GrowthReplicatedLegal

end

end _Consolidated_003
