/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer087
public import VaughtConjecture.Layer119

/-!
# `VaughtConjecture.Layer125`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReceivingCatalogueAvailability
section _Consolidated_001

/-! # Actual mixed-index availability witnesses

The spare terminal rung reaches the reserved ceiling. Parent leaves therefore
dominate every coordinate of a weighted upper row. The witnesses below are
actual occurrences inside the requested lower domain, at either mixed scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueAvailability
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "H" => ReceivingCatalogueSources.ceiling (P := P) (C := C)
local notation "G" => grid (P := P) (C := C)
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

abbrev upperRow (a : Controller L) (node : Bool) : Cell D → ExtOrd :=
  ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H a node

def terminal (a : Controller L) : T :=
  SupportLadderRows.leaf (show 0 < rungs (P := P) (C := C) from Nat.succ_pos _) a

theorem terminal_source (a : Controller L) (b : Bool) :
    source L hC request a (added C.scheme hC (.ladder b (terminal L a))) = H := by
  simp only [source, ReceivingLadderSources.source_ladder, LadderScalarRendering.render,
    SupportLadderRows.image, id_eq, terminal]
  rw [SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]
  apply ite_eq_left
  exact Nat.lt_succ_of_le (LadderScalarRendering.values_card_le (fields L a))

theorem upper_terminal (a : Controller L) (node b : Bool) :
    upperRow L hC request a node (added C.scheme hC (.ladder b (terminal L a))) =
      ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node := by
  change min (source L hC request a _) _ = _
  rw [terminal_source]
  exact min_eq_right (ReceivingLadderUpperRows.weight_le (high (R := R)) (fields L) H
    (fields_bound L) a node)

theorem upper_parent (a : Controller L) (node b : Bool) :
    upperRow L hC request a node (added C.scheme hC (.upper b a false)) =
      ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node :=
  ReceivingLadderUpperRows.parent_read C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H ceiling_mem (fun _ => grid_bound)
    (fields_bound L) a node b

/-- Grade-one mixed availability for a weighted upper row, with the spare
rung as the explicit witness in the actual owner domain. -/
theorem upper_available_one (a : Controller L) (node full b : Bool)
    (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell e.1 = (scope b, 1) ∧
      upperRow L hC request a node d.1 ≤ upperRow L hC request a node e.1 := by
  refine ⟨⟨added C.scheme hC (.ladder b (terminal L a)), ?_⟩, added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, by change 1 ≤ 2; omega⟩
  · rw [upper_terminal]
    exact min_le_right _ _

/-- Grade-two mixed availability, with the same profile's leaf, not an
assumed active controller and not a maximum of numerical readouts. -/
theorem upper_available_two (a : Controller L) (node full b : Bool)
    (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell e.1 = (scope b, 2) ∧
      upperRow L hC request a node d.1 ≤ upperRow L hC request a node e.1 := by
  refine ⟨⟨added C.scheme hC (.upper b a false), ?_⟩, added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, le_rfl⟩
  · rw [upper_parent]
    exact min_le_right _ _

theorem ladder_terminal (v : T) (b : Bool) :
    ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
      (ranks L) v (added C.scheme hC (.ladder b (terminal L (SupportLadderRows.parent v)))) =
      SupportLadderRows.source (SupportLadderRows.ceiling (ranks L) v)
        (rungs (P := P) (C := C)) := by
  rw [ladderRow_ladder]
  simp only [SupportLadderRows.row, terminal]
  rw [SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]

/-- Every lower row has its own parent terminal rung in each permitted
mixed lower domain, including shadows of rank zero. -/
theorem ladder_available (v : T) (full b : Bool) (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.ladder full v)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.ladder full v))),
      (D).cell e.1 = (scope b, 1) ∧
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1 ≤
        ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v e.1 := by
  refine ⟨⟨added C.scheme hC (.ladder b (terminal L (SupportLadderRows.parent v))), ?_⟩,
    added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, le_rfl⟩
  · rw [ladder_terminal]
    apply (SupportLadderRows.source_le_iff _ _ _).mpr
    have ht := SupportLadderRows.ceiling_le (fun a f => (rank_bound L a f).le) v
    rw [min_eq_right ht]
    exact min_le_right _ _

/-- Availability at inherited indices is supplied by the admitted private
section, and the witness remains in the actual upper owner's lower domain. -/
theorem upper_available_old (a : Controller L) (node full : Bool)
    (d e : Cell C.scheme) (hs : C.scheme.scope d ⊆ C.scheme.scope e)
    (hg : C.scheme.grade d = C.scheme.grade e)
    (he : GradedLe ((D).cell (old C.scheme hC e))
      ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ w : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
      upperRow L hC request a node (old C.scheme hC d) ≤
        upperRow L hC request a node w.1 := by
  obtain ⟨c, hc, hle⟩ := (private_lawful L a).availability d e hs hg
  have hi : (D).cell (old C.scheme hC c) = (D).cell (old C.scheme hC e) := by
    simp only [old_index, CellScheme.scope, CellScheme.grade, hc]
  refine ⟨⟨old C.scheme hC c, hi.symm ▸ he⟩, hi, ?_⟩
  simpa only [upperRow, ReceivingLadderUpperRows.row, ReceivingLadderSources.source_old] using
    min_le_min_right (ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node) hle

/-- The same original availability witness survives rank compression, with
no requirement that different original readings be identified. -/
theorem ladder_available_old (v : T) (full : Bool)
    (d e : Cell C.scheme) (hs : C.scheme.scope d ⊆ C.scheme.scope e)
    (hg : C.scheme.grade d = C.scheme.grade e)
    (he : GradedLe ((D).cell (old C.scheme hC e))
      ((D).cell (added C.scheme hC (.ladder full v)))) :
    ∃ w : (D).below ((D).cell (added C.scheme hC (.ladder full v))),
      (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
      ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request)) (ranks L) v
        (old C.scheme hC d) ≤
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v w.1 := by
  obtain ⟨c, hc, hle⟩ := (private_lawful L (SupportLadderRows.parent v)).availability d e hs hg
  have hi : (D).cell (old C.scheme hC c) = (D).cell (old C.scheme hC e) := by
    simp only [old_index, CellScheme.scope, CellScheme.grade, hc]
  refine ⟨⟨old C.scheme hC c, hi.symm ▸ he⟩, hi, ?_⟩
  simp only [ladderRow_old]
  exact (SupportLadderRows.source_mono _)
    (LadderScalarRendering.rank_mono
      (LadderScalarRendering.values (fields L (SupportLadderRows.parent v))) hle)

end
end VaughtConjecture.Knight.ReceivingCatalogueAvailability

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ReceivingCatalogueConsistency
section _Consolidated_002

/-! # Consistency of the catalogue-derived fixed receiving carrier

The rows are unchanged. This closes the incidence and availability ledger;
bountifulness, and hence packaging a legal scheme, remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueConsistency
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources ReceivingCatalogueIncidences ReceivingCatalogueAvailability
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

@[simp] theorem row_old (a : Cell C.scheme)
    (d : (D).below ((D).cell (old C.scheme hC a))) :
    (E).E (old C.scheme hC a) d = C.rows.E a (oldArg C.scheme hC a d) :=
  ReceivingLadderSemantics.inherited _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

@[simp] theorem row_request
    (d : (D).below ((D).cell (added C.scheme hC .request))) :
    (E).E (added C.scheme hC .request) d = SupportLadderRows.source 1 1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

@[simp] theorem row_ladder (b : Bool) (v : T)
    (d : (D).below ((D).cell (added C.scheme hC (.ladder b v)))) :
    (E).E (added C.scheme hC (.ladder b v)) d =
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

@[simp] theorem row_upper (b : Bool) (a : Controller L) (node : Bool)
    (d : (D).below ((D).cell (added C.scheme hC (.upper b a node)))) :
    (E).E (added C.scheme hC (.upper b a node)) d =
      upperRow L hC request a node d.1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added, upperRow]

@[simp] theorem row_apex (d : (D).below ((D).cell (added C.scheme hC .apex))) :
    (E).E (added C.scheme hC .apex) d = ⊥ := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

/-- The fresh singleton has exactly one actual occurrence in its lower domain. -/
theorem below_request (d : (D).below ((D).cell (added C.scheme hC .request))) :
    d.1 = added C.scheme hC .request := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC d.1 with ⟨a, ha⟩ | ⟨z, hz⟩
  · have hs := d.2.1
    rw [ha, old_index, added_index] at hs
    have hempty : C.scheme.scope a = ∅ := by
      apply Finset.eq_empty_of_forall_notMem
      intro i hi
      have hi' := hs (Finset.mem_image.mpr ⟨i, hi, rfl⟩)
      have he : (Fin.castSuccEmb i : Fin 3) = 2 := Finset.mem_singleton.mp hi'
      have hv := congrArg Fin.val he
      have hil := i.isLt
      change i.val = 2 at hv
      omega
    have hpos := C.scheme.grade_pos a
    have hcard := C.scheme.grade_le_card_scope a
    rw [hempty, Finset.card_empty] at hcard
    omega
  · cases z with
    | request => exact hz
    | ladder b v =>
        have hs := d.2.1
        rw [hz, added_index, added_index] at hs
        have hh := hs (show (0 : Fin 3) ∈ scope b by cases b <;> decide)
        simp [ReceivingLadderCarrier.newIndex] at hh
    | upper b a node =>
        have hs := d.2.1
        rw [hz, added_index, added_index] at hs
        have hh := hs (show (0 : Fin 3) ∈ scope b by cases b <;> decide)
        simp [ReceivingLadderCarrier.newIndex] at hh
    | apex =>
        have hh := d.2.2
        rw [hz, added_index, added_index] at hh
        change 3 ≤ 1 at hh
        omega

/-- Every orderly reading at the singleton admits its faithful local witness. -/
theorem request_incidence (x : ExtOrd) (hx : SelfVis 1 x) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC .request)) => (D).grade d.1)
      ((E).E (added C.scheme hC .request)) (fun _ => x) := by
  rw [show (E).E (added C.scheme hC .request) =
    (fun _ => SupportLadderRows.source 1 1) from funext (row_request L hC request)]
  apply transformsTo_const_const
  · intro d
    simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using d.2.2
  · intro h
    have hh := (SupportLadderRows.source_bot_iff 1 1).mp h
    omega
  · exact hx

theorem request_consistent : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC .request)) ((E).E (added C.scheme hC .request)) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · intro s
    have hs := below_request L hC s
    rcases s with ⟨s, hs'⟩
    dsimp only at hs
    subst s
    simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added, min_self] using request_incidence L hC request
      (SupportLadderRows.source 1 1) (SupportLadderRows.source_visible 1 1)
  · intro s t _ _
    exact ⟨t, rfl, by simp only [row_request, le_refl]⟩

theorem apex_consistent : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC .apex)) ((E).E (added C.scheme hC .apex)) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · intro s
    simpa only [row_apex, min_self] using TransformsTo.to_bot ((E).E s.1)
  · intro s t _ _
    exact ⟨t, rfl, by simp only [row_apex, le_refl]⟩

/-- Inherited consistency uses the actual lower-domain bijection, including
all original occurrences at repeated indices and long inherited rows. -/
theorem old_consistent (c : Cell C.scheme) : RespectsSemanticsBelow E
    ((D).cell (old C.scheme hC c)) ((E).E (old C.scheme hC c)) := by
  let e : (D).below ((D).cell (old C.scheme hC c)) ≃ C.scheme.below (C.scheme.cell c) :=
    ⟨oldArg C.scheme hC c, ReceivingLadderCarrier.oldBelow C.scheme hC c,
      oldArg_spec C.scheme hC c, ReceivingLadderCarrier.oldArg_oldBelow C.scheme hC c⟩
  have hg : ∀ a, (D).grade a.1 = C.scheme.grade (e a).1 :=
    fun a => (oldArg_grade C.scheme hC c a).symm
  have hs : ∀ a b, (D).scope a.1 ⊆ (D).scope b.1 ↔
      C.scheme.scope (e a).1 ⊆ C.scheme.scope (e b).1 := by
    intro a b
    obtain ⟨a, rfl⟩ := below_old C.scheme hC c a
    obtain ⟨b, rfl⟩ := below_old C.scheme hC c b
    change (D).scope (old C.scheme hC a.1) ⊆ (D).scope (old C.scheme hC b.1) ↔
      C.scheme.scope (oldArg C.scheme hC c (ReceivingLadderCarrier.oldBelow C.scheme hC c a)).1 ⊆
      C.scheme.scope (oldArg C.scheme hC c (ReceivingLadderCarrier.oldBelow C.scheme hC c b)).1
    rw [ReceivingLadderCarrier.oldArg_oldBelow, ReceivingLadderCarrier.oldArg_oldBelow]
    simpa only [CellScheme.scope, old_index] using
      (Finset.image_subset_image_iff Fin.castSuccEmb.injective
        (s := C.scheme.scope a.1) (t := C.scheme.scope b.1))
  have hr : ∀ (s : (D).below ((D).cell (old C.scheme hC c)))
      (d : (D).below ((D).cell s.1))
      (hd : GradedLe (C.scheme.cell (e ⟨d.1, d.2.trans s.2⟩).1)
        (C.scheme.cell (e s).1)),
      (E).E s.1 d = C.rows.E (e s).1 ⟨(e ⟨d.1, d.2.trans s.2⟩).1, hd⟩ := by
    intro s d hd
    obtain ⟨s, rfl⟩ := below_old C.scheme hC c s
    obtain ⟨d, rfl⟩ := below_old C.scheme hC s.1 d
    have hes : e (ReceivingLadderCarrier.oldBelow C.scheme hC c s) = s := e.apply_symm_apply s
    have hed : (e ⟨old C.scheme hC d.1, d.2.trans s.2 |> fun h =>
        by rw [old_index, old_index]; exact ⟨Finset.image_subset_image h.1, h.2⟩⟩).1 = d.1 := by
      exact congrArg Subtype.val (e.apply_symm_apply ⟨d.1, d.2.trans s.2⟩)
    change (E).E (old C.scheme hC s.1) (ReceivingLadderCarrier.oldBelow C.scheme hC s.1 d) = _
    rw [row_old, ReceivingLadderCarrier.oldArg_oldBelow]
    revert hd
    rw [hes]
    intro hd
    apply congrArg (C.rows.E s.1)
    exact Subtype.ext hed.symm
  have hh := RespectsSemanticsBelow.of_equiv e hg hs hr (C.consistent c)
  simpa only [e, Equiv.coe_fn_mk, ← row_old L hC request c] using hh

/-- Exhaustive availability reduction below a grade-at-most-two owner. The
request is a singleton, original targets use original availability, and each
mixed target uses its own actual-index witness. -/
theorem availability_cases (c : Cell D) (hc : (D).grade c ≤ 2) (r : Cell D → ExtOrd)
    (hold : ∀ (d e : Cell C.scheme), C.scheme.scope d ⊆ C.scheme.scope e →
      C.scheme.grade d = C.scheme.grade e →
      GradedLe ((D).cell (old C.scheme hC e)) ((D).cell c) →
      ∃ w : (D).below ((D).cell c), (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
        r (old C.scheme hC d) ≤ r w.1)
    (hone : ∀ b, GradedLe (scope b, 1) ((D).cell c) →
      ∀ d : (D).below ((D).cell c), ∃ w : (D).below ((D).cell c),
        (D).cell w.1 = (scope b, 1) ∧ r d.1 ≤ r w.1)
    (htwo : ∀ b, GradedLe (scope b, 2) ((D).cell c) →
      ∀ d : (D).below ((D).cell c), ∃ w : (D).below ((D).cell c),
        (D).cell w.1 = (scope b, 2) ∧ r d.1 ≤ r w.1)
    (s t : (D).below ((D).cell c))
    (hs : (D).scope s.1 ⊆ (D).scope t.1) (hg : (D).grade s.1 = (D).grade t.1) :
    ∃ w : (D).below ((D).cell c), (D).cell w.1 = (D).cell t.1 ∧ r s.1 ≤ r w.1 := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC t.1 with ⟨e, he⟩ | ⟨z, hz⟩
  · have hst : GradedLe ((D).cell s.1) ((D).cell (old C.scheme hC e)) :=
      he ▸ ⟨hs, hg.le⟩
    obtain ⟨d, hd⟩ := below_old C.scheme hC e ⟨s.1, hst⟩
    have hsd : s.1 = old C.scheme hC d.1 := (congrArg Subtype.val hd).symm
    have hge : C.scheme.grade d.1 = C.scheme.grade e := by
      simpa only [hsd, he, CellScheme.grade, old_index] using hg
    obtain ⟨w, hw, hle⟩ := hold d.1 e d.2.1 hge (he ▸ t.2)
    exact ⟨w, he ▸ hw, hsd ▸ hle⟩
  · cases z with
    | request =>
        have hst : GradedLe ((D).cell s.1) ((D).cell (added C.scheme hC .request)) :=
          hz ▸ ⟨hs, hg.le⟩
        have hsr := below_request L hC ⟨s.1, hst⟩
        exact ⟨t, rfl, le_of_eq (congrArg r (hsr.trans hz.symm))⟩
    | ladder b v =>
        have ht : GradedLe (scope b, 1) ((D).cell c) := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using t.2
        obtain ⟨w, hw, hle⟩ := hone b ht s
        exact ⟨w, by simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using hw, hle⟩
    | upper b a node =>
        have ht : GradedLe (scope b, 2) ((D).cell c) := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using t.2
        obtain ⟨w, hw, hle⟩ := htwo b ht s
        exact ⟨w, by simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using hw, hle⟩
    | apex =>
        have ht : 3 ≤ (D).grade c := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex, CellScheme.grade]
            using t.2.2
        omega

/-- Locality at the request inside any orderly row on an enclosing lower domain. -/
theorem request_locality (c : Cell D)
    (r : (D).below ((D).cell c) → ExtOrd) (hr : IsOrderly (fun d => (D).grade d.1) r)
    (hs : GradedLe ((D).cell (added C.scheme hC .request)) ((D).cell c)) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC .request)) => (D).grade d.1)
      ((E).E (added C.scheme hC .request))
      (fun d => min (r ⟨d.1, d.2.trans hs⟩) (r ⟨added C.scheme hC .request, hs⟩)) := by
  have hv : SelfVis 1 (r ⟨added C.scheme hC .request, hs⟩) := by
    simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using
      (hr ⟨added C.scheme hC .request, hs⟩).symm
  have he : (fun d : (D).below ((D).cell (added C.scheme hC .request)) =>
      min (r ⟨d.1, d.2.trans hs⟩) (r ⟨added C.scheme hC .request, hs⟩)) =
      fun _ => r ⟨added C.scheme hC .request, hs⟩ := by
    funext d
    have hd := below_request L hC d
    have he : (⟨d.1, d.2.trans hs⟩ : (D).below ((D).cell c)) =
        ⟨added C.scheme hC .request, hs⟩ := Subtype.ext hd
    rw [he, min_self]
  rw [he]
  exact request_incidence L hC request _ hv

theorem ladder_consistent (full : Bool) (v : T) : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC (.ladder full v)))
    ((E).E (added C.scheme hC (.ladder full v))) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · rintro ⟨s, hs⟩
    rcases ReceivingLadderCarrier.cell_cases C.scheme hC s with ⟨c, rfl⟩ | ⟨z, rfl⟩
    · have hg : C.scheme.grade c = 1 := by
        simpa only [CellScheme.grade, old_index] using
          below_ladder_grade C.scheme hC full v ⟨old C.scheme hC c, hs⟩
      simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
        view_added, CellScheme.below.incl] using
        ladder_private_incidence L hC request v c hg
    · cases z with
      | request => exact request_locality L hC request _ _ ((E).orderly _) hs
      | ladder b w =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            ladder_ladder_incidence L hC request v w b
      | upper b a node =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 2 ≤ 1 at hh
          omega
      | apex =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 3 ≤ 1 at hh
          omega
  · intro s t hs hg
    simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added]
    apply availability_cases L hC _ (by rw [ladder_grade]; omega)
      (ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v)
      (ladder_available_old L hC request v full) ?_ ?_ s t hs hg
    · intro b hb d
      exact ladder_available L hC request v full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d
    · intro b hb
      have hh := hb.2
      rw [added_index] at hh
      change 2 ≤ 1 at hh
      omega

theorem upper_consistent (full : Bool) (a : Controller L) (node : Bool) : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC (.upper full a node)))
    ((E).E (added C.scheme hC (.upper full a node))) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · rintro ⟨s, hs⟩
    rcases ReceivingLadderCarrier.cell_cases C.scheme hC s with ⟨c, rfl⟩ | ⟨z, rfl⟩
    · simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
        view_added, CellScheme.below.incl] using private_incidence L hC request a node c
    · cases z with
      | request => exact request_locality L hC request _ _ ((E).orderly _) hs
      | ladder b v =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            upper_ladder_incidence L hC request a node b v
      | upper b c other =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            upper_upper_incidence L hC request a c node b other
      | apex =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 3 ≤ 2 at hh
          omega
  · intro s t hs hg
    simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added]
    apply availability_cases L hC _ (by rw [upper_grade]) (upperRow L hC request a node)
      (upper_available_old L hC request a node full) ?_ ?_ s t hs hg
    · intro b hb d
      exact upper_available_one L hC request a node full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d
    · intro b hb d
      exact upper_available_two L hC request a node full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d

/-- Exhaustive fixed-carrier consistency, with catalogue admission supplying
the original-private incidences and availability. No lifting is assumed. -/
theorem consistent : (E).IsConsistent := by
  intro c
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC c with ⟨a, rfl⟩ | ⟨z, rfl⟩
  · exact old_consistent L hC request a
  · cases z with
    | request => exact request_consistent L hC request
    | ladder b v => exact ladder_consistent L hC request b v
    | upper b a node => exact upper_consistent L hC request b a node
    | apex => exact apex_consistent L hC request

/-- The checked endpoint deliberately stops short of a legal `SemScheme`:
bountifulness is not a consequence of these three fields. -/
theorem coded_complete_consistent :
    (E).IsCoded ∧ (D).IsComplete ∧ (E).IsConsistent :=
  ⟨coded L hC request, complete L hC, consistent L hC request⟩

end
end VaughtConjecture.Knight.ReceivingCatalogueConsistency

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart
section _Consolidated_003

/-! # Constructed grade-one charts and low cuts on the receiving catalogue

All source, row and rank hypotheses of the long-ladder cut theorem are
discharged here on the unchanged catalogue-derived carrier. Arbitrary lawful
lower ambients are allowed. Replacement-anchor construction, and consequently
the grade-one scope-raising lift, are not conclusions of this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "ℓ" => rungs (P := P) (C := C)

def privateAt (d : C.scheme.below (effC 2 1)) : (D).below (Finset.univ, 1) :=
  ⟨old C.scheme hC d.1, by
    rw [old_index]
    exact ⟨Finset.subset_univ _, d.2.2⟩⟩

def lowerSource (a : Controller L) (d : Cell D) : ExtOrd :=
  SupportLadderRows.source ℓ
    (lowerIndex C.scheme hC privateField (.field (.req request)) (ranks L) a d)

theorem lowerSource_private (a : Controller L) (d : C.scheme.below (effC 2 1)) :
    lowerSource L hC request a (privateAt L hC d).1 =
      SupportLadderRows.source ℓ (ranks L a (privateField d.1)) := by
  simp only [lowerSource, privateAt, lowerIndex, view_old]

/-- These are actual lawful leaf rows, not supplied whole completions. -/
theorem source_lawful (a : Controller L) :
    RespectsSemanticsBelow E (Finset.univ, 1) (fun d => lowerSource L hC request a d.1) := by
  have hpos : 0 < ℓ := Nat.succ_pos _
  let v := SupportLadderRows.leaf (X := TField P C) hpos a
  have hc := ReceivingCatalogueConsistency.consistent L hC request
    (added C.scheme hC (.ladder true v))
  have hi : (D).cell (added C.scheme hC (.ladder true v)) = (Finset.univ, 1) :=
    added_index C.scheme hC _
  have hh := hc.mono (show GradedLe (Finset.univ, 1)
      ((D).cell (added C.scheme hC (.ladder true v))) from hi ▸ GradedLe.refl _)
  convert hh using 1
  funext d
  rw [ReceivingCatalogueConsistency.row_ladder]
  change lowerSource L hC request a d.1 =
    ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1
  simp only [lowerSource, ladderRow, v, SupportLadderRows.ceiling_leaf]
  rfl

/-- From an actual active private occurrence, construct a faithful exact
lower chart and its first reaching rank. Every physical source reading below
that cut is short; every ambient reading below the cap lies below the cut.
The cut is strictly before the spare long tip, even for literal-top ambients. -/
theorem exists_active_private_cut
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (c : C.scheme.below (effC 2 1)) {γ : ExtOrd}
    (hpos : ⊥ < γ) (hactive : γ ≤ q (privateAt L hC c)) :
    ∃ a : Controller L, ∃ σ k, Witness (gTop 1) σ ∧
      (∀ d, σ (lowerSource L hC request a d.1) = q d) ∧
      0 < k ∧ k ≤ ranks L a (privateField c.1) ∧ k < ℓ ∧
      γ ≤ σ (SupportLadderRows.source ℓ k) ∧
      (∀ i, i < k → σ (SupportLadderRows.source ℓ i) < γ) ∧
      (∀ d : Cell D, lowerSource L hC request a d < SupportLadderRows.source ℓ k →
        Short 1 (lowerSource L hC request a d)) ∧
      ∀ d, q d < γ → lowerSource L hC request a d.1 < SupportLadderRows.source ℓ k := by
  obtain ⟨a, σ, hσ, _, hread⟩ := ReceivingLadderBaseCut.exists_chart
    C.scheme hC privateField (.field (.req request)) (ranks L) (Nat.succ_pos _)
    (fun a f => (rank_bound L a f).le) true E
    (ReceivingLadderSemantics.hasLadderRows _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _) hq
  have hact : γ ≤ σ (SupportLadderRows.source ℓ (ranks L a (privateField c.1))) := by
    have he : σ (lowerSource L hC request a (privateAt L hC c).1) = q (privateAt L hC c) :=
      hread (privateAt L hC c)
    rw [lowerSource_private] at he
    exact hactive.trans_eq he.symm
  obtain ⟨k, hkpos, hkc, hk, hminimal, hshort, hlow⟩ :=
    ReceivingLadderBaseCut.exists_first_cut hσ hpos (rank_bound L a (privateField c.1)) hact
  refine ⟨a, σ, k, hσ, hread, hkpos, hkc,
    hkc.trans_lt (rank_bound L a (privateField c.1)), hk, hminimal, ?_, ?_⟩
  · intro d hd
    exact hshort _ hd
  · intro d hd
    apply hlow
    exact (hread d).trans_lt hd

/-- The inactive grade-one branch requires no predecessor theorem or new
source: capping the actual ambient restores the entire private prescription.
This includes bottom cap with a bottom prescription. -/
theorem exists_inactive_lift
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (privateAt L hC d)) γ = min (p d) γ)
    (hbound : ∀ d, p d ≤ γ) :
    ∃ w : (D).below (Finset.univ, 1) → ExtOrd,
      RespectsSemanticsBelow E (Finset.univ, 1) w ∧
      (∀ d, w (privateAt L hC d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  refine ⟨fun d => min (q d) γ, hq.cap hγ, ?_, ?_⟩
  · intro d
    exact (hag d).trans (min_eq_left (hbound d))
  · intro d
    exact min_assoc _ _ _ |>.trans (congrArg (min (q d)) (min_self γ))

/-- Top-cap agreement is literal and is discharged on the same carrier.
No properness restriction is imposed on any prescribed lower value. -/
theorem exists_top_cap_lift
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (hag : ∀ d, min (q (privateAt L hC d)) ⊤ = min (p d) ⊤) :
    ∃ w : (D).below (Finset.univ, 1) → ExtOrd,
      RespectsSemanticsBelow E (Finset.univ, 1) w ∧
      (∀ d, w (privateAt L hC d) = p d) ∧
      ∀ d, min (w d) ⊤ = min (q d) ⊤ :=
  exists_inactive_lift L hC request hq (by simp only [SelfVis, extVisibilityReplace_top])
    hag (fun _ => le_top)

end
end VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion
section _Consolidated_004

/-! # Lower private prescriptions inserted into the installed catalogue

At a grade-two-visible source-grid cut, a lawful private grade-one prescription
has a constructed grade-two old extension. The grade-two fibre and supported
insertion then produce an actual installed controller, exact lower field
readback, and the entire physical rank prefix. This is not upward admission of
an arbitrary grade-one state: every other field may be repaired above the cut.

The source-grid cap concerns the underlying grade-two field profile, not the
physical rank-coded row or its external agreement cap. Deriving this input from
an arbitrary active physical lifting query remains a separate obligation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources CanonicalPairedInverse ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

/-- The same literal private occurrence at the two effective cutoffs. -/
def privateUp (d : C.scheme.below (effC 2 1)) : C.scheme.below (effC 2 2) :=
  ⟨d.1, d.2.1, d.2.2.trans (by decide : min 1 2 ≤ min 2 2)⟩

/-- Construct the higher old section before calling the higher fibre. No
whole completion, higher admission, or new-carrier lifting is an input. -/
theorem exists_repair (a : Controller L) (B : ℕ)
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hag : ∀ d, min (p d) (CanonicalPairedInverse.grid 2 B) =
      min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B)) :
    ∃ T : R.TState 2, L.TAdmissible T ∧ Synchronized T.st ∧
      (∀ d, T.st.v (privateUp d) = p d) ∧
      (∀ f, min (T.profile f) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      Nonempty (Repair L (fields L a) T B) := by
  let h : GradedLe (effC 2 1) (effC 2 2) := ⟨Finset.Subset.refl _, by decide⟩
  have hread (d : C.scheme.below (effC 2 1)) :
      (state L a).st.v (CellScheme.below.mono h d) = fields L a (privateField d.1) := by
    rw [← state_profile]
    exact (PrivateCatalogueRepair.profile_private (state L a) (privateUp d)).symm
  obtain ⟨v, hv, hv_cap, hv_low⟩ := bountiful_same_scope C.rows h p (state L a).st.v
    (CanonicalPairedInverse.grid 2 B) hp (state_admitted L a).adm.v_respects
    (CanonicalPairedInverse.grid_visible 2 B) (fun d =>
      (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B)) (hread d)).trans (hag d).symm)
  obtain ⟨T, hT, hsT, hTv, hcap, hr⟩ := ReceivingCatalogueFibres.exists_private_repair
    (L := L) (by decide : 1 ≤ 2) (state_admitted L a) (state_synchronized L a)
    (by rw [state_profile]; exact a.property.1) hv hv_cap
  refine ⟨T, hT, hsT, ?_, ?_, ?_⟩
  · intro d
    rw [hTv]
    exact hv_low d
  · intro f
    exact (hcap f).trans (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B))
      (congrFun (state_profile L a) f))
  · simpa only [state_profile] using hr

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)
local notation "D" => carrier L hC
local notation "ℓ" => rungs (P := P) (C := C)

/-- An actual leaf index and its outgoing field decoder are constructed in
the frozen grade-two catalogue. All unused rungs and both scope copies retain
their rank-coded source prefix. Field readback is not identified with decoding
the rank-coded row by the same map. -/
theorem exists_anchor (a : Controller L) (B : ℕ)
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hag : ∀ d, min (p d) (CanonicalPairedInverse.grid 2 B) =
      min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B)) :
    ∃ b : Controller L, ∃ κ k, Witness (gTop 2) κ ∧
      (∀ d, κ (fields L b (privateField d.1)) = p d) ∧
      (∀ f, min (fields L b f) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      (∀ f, min (κ (fields L b f)) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      0 < k ∧ k ≤ ℓ ∧ FiniteProfileControllers.Agree (ranks L a) (ranks L b) k ∧
      ∀ d : Cell D,
        min (ReceivingGradeOnePhysicalChart.lowerSource L hC request b d)
            (SupportLadderRows.source ℓ k) =
          min (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d)
            (SupportLadderRows.source ℓ k) := by
  obtain ⟨T, _, _, hlow, hcap, ⟨r⟩⟩ := exists_repair L a B hp hag
  let b : Controller L := ⟨r.encoded.profile, r.catalogue⟩
  let k := LadderScalarRendering.next (LadderScalarRendering.values (fields L a))
    (CanonicalPairedInverse.grid 2 B)
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ ℓ := (LadderScalarRendering.next_le _ _).trans
    (Nat.add_le_add_right (LadderScalarRendering.values_card_le _) 1)
  have hfields (f) : min (fields L a f) (CanonicalPairedInverse.grid 2 B) =
      min (fields L b f) (CanonicalPairedInverse.grid 2 B) := (r.prefix_eq f).symm
  have hδ : ⊥ < CanonicalPairedInverse.grid 2 B :=
    bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  have hranks : FiniteProfileControllers.Agree (ranks L a) (ranks L b) k :=
    LadderScalarRendering.fieldRank_agreement hδ hfields
  have hcut := FiniteProfileControllers.le_cut hkbound hranks
  refine ⟨b, r.decoder, k, r.witness, ?_, fun f => (hfields f).symm,
    ?_, hkpos, hkbound, hranks, ?_⟩
  · intro d
    exact (r.readback (privateField d.1)).trans
      ((PrivateCatalogueRepair.profile_private T (privateUp d)).trans (hlow d))
  · intro f
    exact (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B))
      (r.readback f)).trans (hcap f)
  · intro d
    have he := congrArg (fun n => min n k)
      (lowerIndex_agreement C.scheme hC privateField (.field (.req request)) (ranks L) a b d)
    simp only [min_assoc, min_eq_right hcut] at he
    change min (SupportLadderRows.source ℓ _) (SupportLadderRows.source ℓ k) =
      min (SupportLadderRows.source ℓ _) (SupportLadderRows.source ℓ k)
    rw [← (SupportLadderRows.source_mono ℓ).map_min,
      ← (SupportLadderRows.source_mono ℓ).map_min, he]

end
end VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ReceivingGradeOneSourceCut
section _Consolidated_005

/-! # Visible cuts before invisible canonical fields

An invisible grade-two field starts an orbit slot. The preceding odd slot is
unused, and its endpoint separates exactly the same represented fields. Thus
the source cut need not be obtained by rounding the invisible field upward.
No claim of minimality at unused ordinal points is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingGradeOneSourceCut
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

/-- The unused point slot before an invisible orbit gives a visible separator.
The positivity hypothesis excludes an offset-zero field earlier in that orbit. -/
theorem encode_separator {S : Finset Ordinal.{0}} {x : Ordinal.{0}}
    (hx : x ∈ S) (hvis : ∀ y ∈ S, 1 ≤ finitePart y) :
    ∃ B : ℕ, CanonicalPairedInverse.grid 2 B ≤ encode 2 S x ∧
      ∀ y ∈ S, encode 2 S y < CanonicalPairedInverse.grid 2 B ↔
        encode 2 S y < encode 2 S x := by
  by_cases hoff : offset 2 S x = 2
  · refine ⟨block 2 S x, ?_, ?_⟩
    · simp only [encode, hoff, CanonicalPairedInverse.grid, le_refl]
    · intro y _
      simp only [encode, hoff, CanonicalPairedInverse.grid]
  have ho : Orbit 2 S x := by
    by_contra hn
    exact hoff (by simp only [offset, ite_eq_right hn])
  have hfx : finitePart x = 1 := by
    have h1 := hvis x hx
    have h2 := ho.1
    have hn : finitePart x ≠ 2 := by
      simpa only [offset, ite_eq_left ho] using hoff
    omega
  let B := 2 * rank 2 S x + 1
  have hcut : CanonicalPairedInverse.grid 2 B ≤ encode 2 S x := by
    apply le_of_lt
    apply ofOrd_lt_ofOrd.mpr
    exact (code_add_lt_mul (Nat.cast_lt.mpr
      (show B < block 2 S x by simp only [B, block, ite_eq_left ho]; omega)) 2).trans_le
      le_self_add
  refine ⟨B, hcut, fun y hy => ⟨fun h => h.trans_le hcut, ?_⟩⟩
  intro hlt
  have hyx : y < x := by
    by_contra hn
    exact hlt.not_ge ((encode_strictMonoOn 2 S).monotoneOn hx hy (not_lt.mp hn))
  have hk : key 2 S y < key 2 S x := by
    apply lt_of_le_of_ne (key_mono 2 S hyx.le)
    intro he
    have hoy := (orbit_iff_of_key_eq hy hx he).mpr ho
    have hl : limitPart y = limitPart x := by
      simpa only [key, ite_eq_left hoy, ite_eq_left ho] using he
    have hf := hvis y hy
    exact hyx.not_ge (le_of_finitePart_le hl.symm (by omega))
  have hr := rank_lt_of_key_lt hy hk
  have hb : block 2 S y < B := by
    unfold block
    split_ifs <;> dsimp only [B] <;> omega
  exact ofOrd_lt_ofOrd.mpr
    ((code_add_lt_mul (Nat.cast_lt.mpr hb) _).trans_le le_self_add)

/-- Every positive canonical field admits a grade-two grid separator with
exactly the same strict lower field set, including when that field is invisible. -/
theorem canonical_separator {X : Type*} [Fintype X] {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X 2)
    (hvis : ∀ f, SelfVis 1 (a f)) (c : X) (hc : a c ≠ ⊥) :
    ∃ B : ℕ, CanonicalPairedInverse.grid 2 B ≤ a c ∧
      ∀ f, a f < CanonicalPairedInverse.grid 2 B ↔ a f < a c := by
  rcases ExtOrd.cases (a c) with hb | ht | ⟨x, hx⟩
  · exact (hc hb).elim
  · exact (ha.2 c ht).elim
  have hmem : x ∈ values a := mem_values.mpr ⟨c, hx⟩
  have hv : ∀ y ∈ values a, 1 ≤ finitePart y := by
    intro y hy
    obtain ⟨d, hd⟩ := mem_values.mp hy
    exact selfVis_ofOrd_iff.mp (hd ▸ hvis d)
  have he (d : X) : normalize 2 a d = a d := congrFun ha.1 d
  have hec : encode 2 (values a) x = a c := (normalize_ofOrd hx).symm.trans (he c)
  obtain ⟨B, hB, hsep⟩ := encode_separator hmem hv
  refine ⟨B, hB.trans_eq hec, ?_⟩
  intro d
  rcases ExtOrd.cases (a d) with hb | ht | ⟨y, hy⟩
  · rw [hb]
    exact iff_of_true (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) (bot_lt_iff_ne_bot.mpr hc)
  · exact (ha.2 d ht).elim
  · have hed : encode 2 (values a) y = a d := (normalize_ofOrd hy).symm.trans (he d)
    simpa only [hed, hec] using hsep y (mem_values.mpr ⟨d, hy⟩)

open CappedDonor CappedDonor.Ref ReceivingLadderCarrier ReceivingCatalogueSources

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "ℓ" => rungs (P := P) (C := C)

local instance : Fintype (C.scheme.below (effC 2 1)) := Fintype.ofFinite _

/-- The actual ambient constructs a visible source cut. The cut's low field
set is exactly the low physical-reading set; no alignment is an input. -/
theorem exists_source_cut
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (c : C.scheme.below (effC 2 1)) {γ : ExtOrd}
    (hpos : ⊥ < γ) (hactive : γ ≤ q (ReceivingGradeOnePhysicalChart.privateAt L hC c)) :
    ∃ a : Controller L, ∃ σ B, Witness (gTop 1) σ ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      ∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ := by
  classical
  obtain ⟨a, σ, k, hσ, hread, _, hkc, _, hreach, _, _, _⟩ :=
    ReceivingGradeOnePhysicalChart.exists_active_private_cut L hC request hq c hpos hactive
  let v : TField P C → ExtOrd := fun f => σ (SupportLadderRows.source ℓ (ranks L a f))
  let S : Finset (TField P C) := Finset.univ.filter (fun f => γ ≤ v f)
  have hmem : privateField c.1 ∈ S := by
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      hreach.trans (hσ.mono (SupportLadderRows.source_mono ℓ hkc))⟩
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image S (fields L a) ⟨_, hmem⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hfb : fields L a f ≠ ⊥ := by
    intro hz
    have hr : ranks L a f = 0 := by
      change LadderScalarRendering.rank (LadderScalarRendering.values (fields L a)) _ = 0
      rw [hz]
      exact LadderScalarRendering.rank_bot (Finset.notMem_erase _ _)
    have hzv : v f = ⊥ := by simp only [v, hr, SupportLadderRows.source_zero, hσ.bot]
    exact hpos.not_ge (hfg.trans_eq hzv)
  obtain ⟨B, _, hsep⟩ := canonical_separator a.property.1 (fields_visible L a) f hfb
  refine ⟨a, σ, B, hσ, hread, fun d => (hsep d).trans ?_⟩
  constructor
  · intro hd
    by_contra hn
    exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
  · intro hd
    by_contra hn
    have hr : ranks L a f ≤ ranks L a d := by
      exact LadderScalarRendering.rank_mono
        (LadderScalarRendering.values (fields L a)) (not_lt.mp hn)
    exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono ℓ hr)))

/-- Encode an arbitrary lawful physical private prescription into a lawful
lower source prescription compatible with an actual installed profile at a
constructed grade-two grid cut. Literal-top prescriptions are permitted. -/
theorem exists_encoded_prescription
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (ReceivingGradeOnePhysicalChart.privateAt L hC d)) γ = min (p d) γ)
    (c : C.scheme.below (effC 2 1)) (hactive : γ < p c) :
    ∃ a : Controller L, ∃ σ, ∃ B b : ℕ, Witness (gTop 1) σ ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      (∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ) ∧
      CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * b) ∧
      RespectsSemanticsBelow C.rows (effC 2 1)
        (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1)) p 1 b
          (CanonicalPairedInverse.grid 2 B) γ) ∧
      ∀ d, min (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1))
          p 1 b (CanonicalPairedInverse.grid 2 B) γ d) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B) := by
  have hact : γ ≤ q (ReceivingGradeOnePhysicalChart.privateAt L hC c) := by
    apply min_eq_right_iff.mp
    exact (hag c).trans (min_eq_right hactive.le)
  obtain ⟨a, σ, B, hσ, hread, hsep⟩ := exists_source_cut L hC request hq c hpos hact
  have halign (d) (hd : γ < p d) :
      CanonicalPairedInverse.grid 2 B ≤ fields L a (privateField d.1) := by
    apply not_lt.mp
    intro hl
    have hlow := (hsep (privateField d.1)).mp hl
    have he := hread (ReceivingGradeOnePhysicalChart.privateAt L hC d)
    rw [ReceivingGradeOnePhysicalChart.lowerSource_private] at he
    rw [he] at hlow
    have hh := hag d
    rw [min_eq_left hlow.le, min_eq_right hd.le] at hh
    exact hlow.ne hh
  have hroom : CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 2)
  have hs : RespectsSemanticsBelow C.rows (effC 2 1)
      (fun d => fields L a (privateField d.1)) := (private_lawful L a).toBelow _
  refine ⟨a, σ, B, B + 1, hσ, hread, hsep, hroom, ?_, ?_⟩
  · exact AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (selfVis_mono (CanonicalPairedInverse.grid_visible 2 B) (by decide))
      (ofOrd_ne_bot _) hγ hroom halign
  · exact AlignedCutEncoding.encode_cap _ _ hroom halign

end
end VaughtConjecture.Knight.ReceivingGradeOneSourceCut

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ReceivingCutDecoder
section _Consolidated_006

/-! # Outgoing decoding at the constructed lower source cut

Interpolate only the tracked fields and the cut. This produces a bounded
replacement-commuting map, not an unjustified globally faithful composition.
The tail decoder then restores the entire private prescription literally.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCutDecoder
open Transform Value ExtOrd SharpWitnessComposition FullRowLifting
noncomputable section

/-- A finite visible ordered table plus its actual separating cut constructs
the clipped chart. No prescribed values are required at unused source points. -/
theorem exists_chart {X : Type*} [Finite X] {s v : X → ExtOrd} {δ γ : ExtOrd}
    (hs : ∀ f, SelfVis 1 (s f)) (hv : ∀ f, SelfVis 1 (v f))
    (hδ : SelfVis 1 δ) (hδb : δ ≠ ⊥) (hγ : SelfVis 1 γ)
    (hord : ∀ f g, s f ≤ s g → v f ≤ v g)
    (hbot : ∀ f, s f = ⊥ → v f = ⊥)
    (hcut : ∀ f, s f < δ ↔ v f < γ) :
    ∃ τ, BoundedMap 1 τ ∧ τ δ = γ ∧ ∀ f, τ (s f) = min (v f) γ := by
  let : Fintype X := Fintype.ofFinite X
  let E : Option X → ExtOrd := fun d => d.elim δ s
  let t : Option X → ExtOrd := fun d => d.elim γ (fun f => min (v f) γ)
  have hE : ∀ d, SelfVis 1 (E d) := by
    intro d
    cases d with
    | none => exact hδ
    | some f => exact hs f
  have ht : ∀ d, SelfVis 1 (t d) := by
    intro d
    cases d with
    | none => exact hγ
    | some f => exact selfVis_min (hv f) hγ
  have horder : ∀ d e, E d ≤ E e → t d ≤ t e := by
    intro d e h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some f =>
        have hhi : γ ≤ v f := not_lt.mp (fun hf => ((hcut f).mpr hf).not_ge h)
        exact le_min hhi le_rfl
    | some f =>
      cases e with
      | none => exact min_le_right _ _
      | some g => exact min_le_min_right _ (hord f g h)
  have hzero : ∀ d, E d = ⊥ → t d = ⊥ := by
    intro d hd
    cases d with
    | none => exact (hδb hd).elim
    | some f => exact (congrArg (fun x => min x γ) (hbot f hd)).trans (min_bot_left _)
  refine ⟨orderInterpolate E t, orderInterpolate_bounded hE ht,
    orderInterpolate_read horder hzero none, fun f => orderInterpolate_read horder hzero (some f)⟩

/-- Extending the clipped chart only needs bounded commutation. This does
not claim the literal function composite is a faithful witness. -/
theorem extend_bounded (S : Finset Ordinal.{0}) {b : ℕ} {τ : ExtOrd → ExtOrd}
    {γ : ExtOrd} (hτ : BoundedMap 1 τ) (hγ : SelfVis 1 γ) :
    BoundedMap 1 (PaddedSourceDecoder.extend S 1 b τ γ) := by
  apply PairedSlotIncoming.bounded_max
  · refine ⟨by rw [hτ.bot, min_bot_left], fun _ _ h => min_le_min_right _ (hτ.mono h), ?_⟩
    intro x k i hk hi
    rw [hτ.comm x k i hk hi, evr_min_of_selfVis hγ hk hi]
  · exact boundedMap_of_witness (PaddedSourceDecoder.witness_release
      (isStepShifter_canonicalDecoder (S := S) (K := 1)).normalizedWitness b)

open CappedDonor CappedDonor.Ref ReceivingLadderCarrier ReceivingCatalogueSources
variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

local instance : Fintype (C.scheme.below (effC 2 1)) := Fintype.ofFinite _
local notation "ℓ" => rungs (P := P) (C := C)

/-- Construct outgoing readback from the derived source-cut classification.
This helper exposes that classification; the physical producer supplies it. -/
theorem exists_decoder (a : Controller L) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ) {B b : ℕ} {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hcut : ∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
      σ (SupportLadderRows.source ℓ (ranks L a f)) < γ)
    (hroom : CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * b))
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hread : ∀ d, min (σ (SupportLadderRows.source ℓ (ranks L a (privateField d.1)))) γ =
      min (p d) γ) :
    ∃ μ, BoundedMap 1 μ ∧ μ (CanonicalPairedInverse.grid 2 B) = γ ∧
      (∀ f, min (μ (fields L a f)) γ =
        min (σ (SupportLadderRows.source ℓ (ranks L a f))) γ) ∧
      ∀ d, μ (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1)) p 1 b
        (CanonicalPairedInverse.grid 2 B) γ d) = p d := by
  let v := fun f => σ (SupportLadderRows.source ℓ (ranks L a f))
  have hv : ∀ f, SelfVis 1 (v f) := by
    intro f
    exact CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have ho : ∀ f g, fields L a f ≤ fields L a g → v f ≤ v g := by
    intro f g h
    exact hσ.mono (SupportLadderRows.source_mono ℓ
      (LadderScalarRendering.rank_mono (LadderScalarRendering.values (fields L a)) h))
  have hz : ∀ f, fields L a f = ⊥ → v f = ⊥ := by
    intro f hf
    have hr : ranks L a f = 0 := by
      change LadderScalarRendering.rank (LadderScalarRendering.values (fields L a)) _ = 0
      rw [hf]
      exact LadderScalarRendering.rank_bot (Finset.notMem_erase _ _)
    simp only [v, hr, SupportLadderRows.source_zero, hσ.bot]
  obtain ⟨τ, hτ, hτcut, hτread⟩ := exists_chart (fields_visible L a) hv
    (selfVis_mono (CanonicalPairedInverse.grid_visible 2 B) (by decide))
    (ofOrd_ne_bot _) hγ ho hz hcut
  let S := RelativePrefixEncoding.inventory p γ
  let μ := PaddedSourceDecoder.extend S 1 b τ γ
  have hμ := extend_bounded (b := b) S hτ hγ
  have hμcut : μ (CanonicalPairedInverse.grid 2 B) = γ := by
    dsimp only [μ]
    rw [PaddedSourceDecoder.extend_before S hroom, hτcut, min_self]
  refine ⟨μ, hμ, hμcut, ?_, ?_⟩
  · intro f
    by_cases hf : fields L a f < CanonicalPairedInverse.grid 2 B
    · dsimp only [μ]
      rw [PaddedSourceDecoder.extend_before S (hf.trans hroom), hτread, min_assoc, min_self]
      exact min_assoc _ _ _ |>.trans (congrArg (min (v f)) (min_self γ))
    · have hg : γ ≤ v f := not_lt.mp (fun h => hf ((hcut f).mpr h))
      rw [min_eq_right (hμcut.ge.trans (hμ.mono (not_lt.mp hf))), min_eq_right hg]
  · intro d
    apply AlignedCutEncoding.decode_encode _ _ hτ.mono hroom hτcut.ge _ d
    intro e
    rw [hτread, min_assoc, min_self]
    exact hread e

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)
local notation "D" => carrier L hC
local notation "E" => semantics L hC request

/-- Physical inputs produce an installed replacement and ordered literal
private readback. Admission, source-cut compatibility and decoding are outputs.
The final rank-table rendering remains distinct from this raw-field decoder. -/
theorem exists_installed_repair
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (ReceivingGradeOnePhysicalChart.privateAt L hC d)) γ = min (p d) γ)
    (c : C.scheme.below (effC 2 1)) (hactive : γ < p c) :
    ∃ a b : Controller L, ∃ σ ν B k, Witness (gTop 1) σ ∧ BoundedMap 1 ν ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      (∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ) ∧
      (∀ d, ν (fields L b (privateField d.1)) = p d) ∧
      (∀ f, min (ν (fields L b f)) γ =
        min (σ (SupportLadderRows.source ℓ (ranks L a f))) γ) ∧
      k = LadderScalarRendering.next (LadderScalarRendering.values (fields L a))
        (CanonicalPairedInverse.grid 2 B) ∧
      0 < k ∧ k ≤ ℓ ∧ FiniteProfileControllers.Agree (ranks L a) (ranks L b) k := by
  obtain ⟨a, σ, B, t, hσ, hread, hcut, hroom, hv, hv_cap⟩ :=
    ReceivingGradeOneSourceCut.exists_encoded_prescription L hC request hp hq hγ hpos hag c hactive
  obtain ⟨μ, hμ, hμcut, hμcap, hμread⟩ := exists_decoder L a (p := p) hσ hγ hcut hroom (by
    intro d
    have hh := hread (ReceivingGradeOnePhysicalChart.privateAt L hC d)
    rw [ReceivingGradeOnePhysicalChart.lowerSource_private] at hh
    exact (congrArg (fun x => min x γ) hh).trans (hag d))
  obtain ⟨T, _, _, hlow, _, ⟨r⟩⟩ :=
    ReceivingLowerCatalogueInsertion.exists_repair L a B hv hv_cap
  let b : Controller L := ⟨r.encoded.profile, r.catalogue⟩
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x j i hj hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x j (by rw [gTop_of_le (hj.trans (by decide : 1 ≤ 2))]; exact le_top)
      i hi, hμ.comm _ j i hj hi]
  let δ := CanonicalPairedInverse.grid 2 B
  let k := LadderScalarRendering.next (LadderScalarRendering.values (fields L a)) δ
  have hδ : ⊥ < δ := bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  have hpref (f) : min (fields L a f) δ = min (fields L b f) δ := (r.prefix_eq f).symm
  refine ⟨a, b, σ, ν, B, k, hσ, hν, hread, hcut, ?_, ?_, rfl, Nat.succ_pos _,
    (LadderScalarRendering.next_le _ _).trans
      (Nat.add_le_add_right (LadderScalarRendering.values_card_le _) 1),
    LadderScalarRendering.fieldRank_agreement hδ hpref⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (privateField d.1))) = p d
    exact (congrArg μ ((r.readback (privateField d.1)).trans
      ((PrivateCatalogueRepair.profile_private T
        (ReceivingLowerCatalogueInsertion.privateUp d)).trans (hlow d)))).trans (hμread d)
  · intro f
    by_cases hf : fields L a f < δ
    · have he : fields L b f = fields L a f :=
        (PairedSlotEncoding.eq_of_cap_eq_lt (hpref f) hf).symm
      change min (μ (r.decoder (fields L b f))) γ = _
      rw [he, r.boundary_fixed f hf]
      exact hμcap f
    · have hb : δ ≤ fields L b f := by
        apply min_eq_right_iff.mp
        exact (hpref f).symm.trans (min_eq_right (not_lt.mp hf))
      have hreach : γ ≤ μ (r.decoder (fields L b f)) :=
        hμcut.ge.trans (hμ.mono (r.reaches.trans (r.witness.mono hb)))
      have hhigh : γ ≤ σ (SupportLadderRows.source ℓ (ranks L a f)) :=
        not_lt.mp (fun h => hf ((hcut f).mpr h))
      exact (min_eq_right hreach).trans (min_eq_right hhigh).symm

end
end VaughtConjecture.Knight.ReceivingCutDecoder

end

end _Consolidated_006
