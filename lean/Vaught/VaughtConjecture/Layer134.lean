/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer129
public import VaughtConjecture.Layer131

/-!
# `VaughtConjecture.Layer134`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthPaddedStepRendering
section _Consolidated_001

/-! # Returning the padded growth rendering invariant after a higher step

The long padded base uses exact table decoding. Higher full-scope owners use
their proved native short rows. The successor recovers the same incoming
renderer contract on its actual installed output, without lifting premises.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepRendering
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison GrowthPaddedStepRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X attach hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

abbrev baseMap (d : Cell (base I X attach hA hB hC)) := old P hnext (P.baseMap d)

theorem base_index (d : Cell (base I X attach hA hB hC)) :
    (carrier P hnext).cell (baseMap P hnext d) = (base I X attach hA hB hC).cell d :=
  (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (P.base_index d)

theorem base_row (c : Cell (base I X attach hA hB hC))
    (d : (base I X attach hA hB hC).below ((base I X attach hA hB hC).cell c)) :
    (rows P hk hnext).E (baseMap P hnext c)
      ⟨baseMap P hnext d.1, by simpa only [base_index] using d.2⟩ =
        (baseRows I X attach hA hB hC).E c d :=
  (inherited_row P hk hnext (P.baseMap c)
    ⟨P.baseMap d.1, by simpa only [P.base_index] using d.2⟩).trans (P.base_row c d)

theorem base_respects (c : Cell (base I X attach hA hB hC))
    (p : Cell (carrier P hnext) → ExtOrd) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (baseMap P hnext c))
      (fun d => p d.1) ↔
      RespectsSemanticsBelow (baseRows I X attach hA hB hC)
        ((base I X attach hA hB hC).cell c) (fun d => p (baseMap P hnext d.1)) :=
  (old_respects P hk hnext (P.baseMap c) p).trans
    (P.base_respects c (fun d => p (old P hnext d)))

include hk in
theorem cell_cases (d : Cell (carrier P hnext)) :
    (∃ c, d = baseMap P hnext c) ∨
      (carrier P hnext).scope d = A ∧ 2 ≤ (carrier P hnext).grade d ∧
        (carrier P hnext).grade d ≤ k + 1 := by
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext).surjective d
  rcases x with x | a
  · rcases P.cases x with ⟨c, rfl⟩ | ⟨hs, hl, hu⟩
    · exact Or.inl ⟨c, rfl⟩
    · have he := SourceLayerCarrier.cell_toCell P.carrier (Catalogue X (k + 1))
        (k + 1) (Nat.succ_pos k) hnext (.inl x)
      exact Or.inr ⟨(congrArg Prod.fst he).trans hs,
        hl.trans_eq (congrArg Prod.snd he).symm,
        (congrArg Prod.snd he).le.trans (hu.trans (Nat.le_succ k))⟩
  · have he := SourceLayerCarrier.cell_toCell P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (.inr a)
    exact Or.inr ⟨congrArg Prod.fst he,
      (show 2 ≤ k + 1 by omega).trans_eq (congrArg Prod.snd he).symm,
      (congrArg Prod.snd he).le⟩

theorem higher_short (c : Cell (carrier P hnext)) (hc : (carrier P hnext).scope c = A)
    (hg : 2 ≤ (carrier P hnext).grade c)
    (d : (carrier P hnext).below ((carrier P hnext).cell c)) :
    Short ((carrier P hnext).grade c) ((rows P hk hnext).E c d) := by
  by_cases he : (carrier P hnext).cell c = (A, k + 1)
  · let a := member P hk hnext ⟨c, he⟩
    have ha : controller P hnext a = ⟨c, he⟩ :=
      (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
        (k + 1) (Nat.succ_pos k) hnext
        (P.separated I X attach hA hB hC (by omega))).apply_symm_apply _
    have hr := (data P hk hnext).row_new ⟨c, he⟩ d
    rw [hr, show (carrier P hnext).grade c = k + 1 from congrArg Prod.snd he]
    simpa only [GrowthPaddedStepRows.source, ha] using source_short P hk hnext a d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext c he
    obtain ⟨e, rfl⟩ := (ownerEquiv P hk hnext x).surjective d
    rw [GrowthPaddedStepRows.inherited_row]
    have hi := SourceLayerCarrier.cell_toCell P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (.inl x)
    change Short ((carrier P hnext).grade (old P hnext x)) _
    rw [show (carrier P hnext).grade (old P hnext x) = P.carrier.grade x from
      congrArg Prod.snd hi]
    exact P.higher_short x ((congrArg Prod.fst hi).symm.trans hc)
      (hg.trans_eq (congrArg Prod.snd hi)) e

variable {j : ℕ} (hj : k + 1 ≤ j) (S : State I.right.scheme I.left.scheme)
  (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤)

def normalized : Catalogue X (k + 1) :=
  GrowthHigherSources.normalized X (Nat.succ_pos k) hj S hS hp

theorem normalized_fields : fields X (k + 1) (normalized hj S hS hp) =
    PairedSlotEncoding.normalize (k + 1) S.profile :=
  GrowthHigherSources.normalized_fields X (Nat.succ_pos k) hj S hS hp

def birth : Catalogue X 1 := P.birth (Nat.le_succ k) (state X (normalized hj S hS hp))
  (state_admitted X _) (state_proper X _)

theorem birth_ranks (d : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (birth P hj S hS hp) d =
      LadderScalarRendering.fieldRank S.profile d := by
  rw [birth, P.birth_ranks, state_profile, normalized_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize (k + 1) S.profile hp d

def render (G : Finset ExtOrd) (H : ExtOrd) (d : Cell (carrier P hnext)) : ExtOrd :=
  PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
    (source P hk hnext (normalized hj S hS hp) d)

variable {G : Finset ExtOrd} {H : ExtOrd}

theorem render_base (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (d : Cell (base I X attach hA hB hC)) :
    render P hk hnext hj S hS hp G H (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (birth P hj S hS hp) S.profile H d := by
  unfold render baseMap
  rw [source_old]
  unfold selected
  have he := P.render_base (Nat.le_succ k) (state X (normalized hj S hS hp))
    (state_admitted X _) (state_proper X _) (G := grid P) (H := ceiling P)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact GrowthHigherSources.anchor_bound X _ f) d
  refine (congrArg (PairedSlotDecoder.decode (k + 1)
    (PairedSlotEncoding.values S.profile) G H) he).trans ?_
  change PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
    (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (fields X 1)
      (birth P hj S hS hp) (state X (normalized hj S hS hp)).profile (ceiling P) d) = _
  rw [state_profile, normalized_fields]
  exact RelativeLadderLayer.renderWith_decode_normalized I.boundary (by omega)
    (field I) (fields X 1) (k + 1) _ S.profile hp hG hH (decode_reserved_ceiling hH hb) d

theorem render_base_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (c : Cell (base I X attach hA hB hC))
    (hc : (base I X attach hA hB hC).grade c ≤ j) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (baseMap P hnext c))
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  apply (base_respects P hk hnext c _).mpr
  simp only [render_base P hk hnext hj S hS hp hG hH hb]
  have ht := RelativeLadderLayer.renderWith_respects I.boundary I.rows (by omega : 0 < A.card)
    (field I) (fields X 1) (proper I hB hC) (birth P hj S hS hp) S.profile
    (birth_ranks P hj S hS hp) hb (hS.visible)
    (hH.mono (Nat.succ_pos k)) (boundary_lawful_at I X attach hS)
  exact ht.mono ⟨(base I X attach hA hB hC).isPlan.subset_of_mem
    ((base I X attach hA hB hC).scope_mem_plan c), hc⟩

theorem render_native_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  have hr := source_lawful P hk hnext (normalized hj S hS hp)
  have hν := PairedSlotDecoder.decode_witness (S := PairedSlotEncoding.values S.profile) hG hH
  apply map_respects_of_short_or_local hr (fun d => d.2.2) hν
  intro c
  rcases cell_cases P hk hnext c.1 with ⟨b, he⟩ | ⟨hs, hl, _⟩
  · right
    have hb' : (base I X attach hA hB hC).grade b ≤ j := by
      have hc : (carrier P hnext).grade c.1 ≤ j := c.2.2.trans hj
      simpa only [he, CellScheme.grade, base_index] using hc
    have hrb := render_base_lawful P hk hnext hj S hS hp hG hH hb b hb'
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hrb.locality ⟨baseMap P hnext b, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hs hl)

theorem render_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows P hk hnext) (A, j)
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  rcases cell_cases P hk hnext c.1 with ⟨b, he⟩ | ⟨_, _, hu⟩
  · have hb' : (base I X attach hA hB hC).grade b ≤ j := by
      simpa only [he, CellScheme.grade, base_index] using c.2.2
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact render_base_lawful P hk hnext hj S hS hp hG hH hb b hb'
  · exact (render_native_lawful P hk hnext hj S hS hp hG hH hb).mono
      ⟨(carrier P hnext).isPlan.subset_of_mem ((carrier P hnext).scope_mem_plan c.1), hu⟩

theorem render_bound (hH : SelfVis (k + 1) H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell (carrier P hnext)) : render P hk hnext hj S hS hp G H d ≤ H := by
  apply PairedSlotDecoder.decode_le hH
  intro a ha
  obtain ⟨f, hf⟩ := PairedSlotEncoding.mem_values.mp ha
  simpa only [hf] using hb f

theorem render_supported {l : ℕ} (hl : k + 1 ≤ l) (hH : H ∈ G)
    (d : Cell (carrier P hnext)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile
      (render P hk hnext hj S hS hp G H d) := PairedSlotDecoder.decode_supported hl hH _

theorem render_agreement {T : State I.right.scheme I.left.scheme} (hT : Admitted X j T)
    (ht : ∀ d, T.profile d ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hh : h ∈ G) (hhH : h ≤ H) (hab : Agree S.profile T.profile h) :
    Agree (render P hk hnext hj S hS hp G H) (render P hk hnext hj T hT ht G H) h := by
  obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ := exists_common_cut hG hH hH hh hhH hhH hp ht hab
  have he' : Agree (fields X (k + 1) (normalized hj S hS hp))
      (fields X (k + 1) (normalized hj T hT ht)) e := by
    rw [normalized_fields, normalized_fields]
    exact he
  exact Agree.decode (source_agreement P hk hnext _ _ heG he')
    (PairedSlotDecoder.decode_witness hG hH).mono (PairedSlotDecoder.decode_witness hG hH).mono
    hpe hqe (fun _ _ => hcompare _)

theorem render_ceiling (hH : SelfVis (k + 1) H) (hb : ∀ d, S.profile d ≤ H) :
    render P hk hnext hj S hS hp G H (controller P hnext (normalized hj S hS hp)).1 = H := by
  unfold render GrowthPaddedStepRows.source
  rw [ScopedSourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hH hb

theorem render_ceiling_at (_hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (i : ℕ) (hi : 1 ≤ i) (hik : i ≤ k + 1) :
    ∃ c : Cell (carrier P hnext), (carrier P hnext).cell c = (A, i) ∧
      render P hk hnext hj S hS hp G H c = H := by
  by_cases he : i = k + 1
  · subst i
    exact ⟨_, (controller P hnext (normalized hj S hS hp)).2,
      render_ceiling P hk hnext hj S hS hp hH hb⟩
  · have hil : i ≤ k := by omega
    obtain ⟨c, hc, hv⟩ := P.ceiling_at (Nat.le_succ k) (state X (normalized hj S hS hp))
      (state_admitted X _) (state_proper X _)
      (fun z (hz : z ∈ grid P) => (sourceGrid_visible hz).mono (Nat.le_succ k))
      ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
      (fun d => by rw [state_profile]; exact GrowthHigherSources.anchor_bound X _ d) i hi hil
    refine ⟨old P hnext c, (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans hc, ?_⟩
    unfold render
    rw [source_old]
    change PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
      (P.render _ _ _ _ _ _ c) = H
    exact (congrArg (PairedSlotDecoder.decode (k + 1)
      (PairedSlotEncoding.values S.profile) G H) hv).trans (decode_reserved_ceiling hH hb)

end
end VaughtConjecture.Knight.GrowthPaddedStepRendering

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedIteration
section _Consolidated_002

/-! # Iterated actual padded growth rows and incoming renderings

Each successor returns the invariant it consumes. Starting at the unchanged
checked grade-two carrier therefore constructs the actual one-scope rows and
renderings through every available finite height. This is not a bountifulness
or model-receiving theorem. The recursion is specialized from the checked LOW
construction, with separate donor/private arities and growth admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedIteration
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}

def successor (P : Layer I X attach hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card) :
    Layer I X attach hA hB hC (k + 1) where
  carrier := GrowthPaddedStepRows.carrier P hnext
  rows := GrowthPaddedStepRows.rows P hk hnext
  consistent := GrowthPaddedStepRows.consistent P hk hnext
  baseMap := GrowthPaddedStepRendering.baseMap P hnext
  base_mono := (SourceLayerCarrier.old_order _ _ _ _ _).comp P.base_mono
  base_index := GrowthPaddedStepRendering.base_index P hnext
  base_row := GrowthPaddedStepRendering.base_row P hk hnext
  base_respects := GrowthPaddedStepRendering.base_respects P hk hnext
  cases := GrowthPaddedStepRendering.cell_cases P hk hnext
  higher_short := GrowthPaddedStepRendering.higher_short P hk hnext
  render := GrowthPaddedStepRendering.render P hk hnext
  birth := GrowthPaddedStepRendering.birth P
  birth_ranks := GrowthPaddedStepRendering.birth_ranks P
  render_base := GrowthPaddedStepRendering.render_base P hk hnext
  lawful := GrowthPaddedStepRendering.render_lawful P hk hnext
  bound := GrowthPaddedStepRendering.render_bound P hk hnext
  supported := GrowthPaddedStepRendering.render_supported P hk hnext
  agreement {_j} hj S _T hS hT hp ht :=
    GrowthPaddedStepRendering.render_agreement P hk hnext hj S hS hp hT ht
  ceiling_at := GrowthPaddedStepRendering.render_ceiling_at P hk hnext

variable (I X attach hA hB hC)

/-- Closed finite recursion: no layer-readiness or source-lawfulness premise. -/
def build : (t : ℕ) → t + 2 ≤ A.card → Layer I X attach hA hB hC (t + 2)
  | 0, _ => initial I X attach hA hB hC
  | t + 1, ht => successor (build t (by omega)) (by omega) (by omega)

theorem build_zero (ht : 0 + 2 ≤ A.card) :
    build I X attach hA hB hC 0 ht = initial I X attach hA hB hC := rfl

theorem build_plan (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I X attach hA hB hC t ht).carrier.plan = I.boundary.plan := by
  induction t with
  | zero => rfl
  | succ t ih => exact ih (by omega)

theorem build_consistent (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I X attach hA hB hC t ht).rows.IsConsistent :=
  (build I X attach hA hB hC t ht).consistent

/-- A later step keeps every row of the preceding actual output, not only
the original boundary or its selected displays. -/
theorem build_inherited_row (t : ℕ) (ht : (t + 1) + 2 ≤ A.card)
    (c : Cell (build I X attach hA hB hC t (by omega)).carrier)
    (d : (build I X attach hA hB hC t (by omega)).carrier.below
      ((build I X attach hA hB hC t (by omega)).carrier.cell c)) :
    (build I X attach hA hB hC (t + 1) ht).rows.E
      (GrowthPaddedStepRows.old (build I X attach hA hB hC t (by omega)) (by omega) c)
      (GrowthPaddedStepRows.ownerEquiv (build I X attach hA hB hC t (by omega))
        (by omega) (by omega) c d) =
      (build I X attach hA hB hC t (by omega)).rows.E c d :=
  GrowthPaddedStepRows.inherited_row _ _ _ c d

theorem build_render_lawful (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.right.scheme I.left.scheme) (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (build I X attach hA hB hC t ht).rows (A, j)
      (fun d => (build I X attach hA hB hC t ht).render hj S hS hp G H d.1) :=
  (build I X attach hA hB hC t ht).lawful hj S hS hp hG hH hb

theorem build_original_readback (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.right.scheme I.left.scheme) (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ d, S.profile d ≤ H) (d : Cell I.boundary) :
    (build I X attach hA hB hC t ht).render hj S hS hp G H
      ((build I X attach hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) d)) = S.profile (field I d) :=
  Layer.original_readback I X attach hA hB hC _ hj S hS hp hG hH hb d

/-- Grade three and grade four use the same successor, without a separate
carrier or a supplied section contract. -/
def gradeThree (ht : 3 ≤ A.card) : Layer I X attach hA hB hC 3 :=
  build I X attach hA hB hC 1 ht

def gradeFour (ht : 4 ≤ A.card) : Layer I X attach hA hB hC 4 :=
  build I X attach hA hB hC 2 ht

end
end VaughtConjecture.Knight.GrowthPaddedIteration

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDecode
section _Consolidated_003

/-! # Protected repair on every constructed padded growth successor

The scalar repair's fixed grid and orbit receipts imply cap agreement at
every actual installed coordinate. Both source sections are lawful by the
constructed recursion, so positive-cut transport gives lawful decoding even
at long inherited rows. The input is a lawful prescription at the native
source cut, not an arbitrary external ambient.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from the corresponding LOW physical endgame; scalar admission
and source sections here are exclusively the growth producers. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepDecode
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase
open GrowthPaddedContract GrowthPaddedStepRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def original (d : Cell I.boundary) : Cell (carrier P hnext) :=
  old P hnext (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d))

theorem original_index (d : Cell I.boundary) :
    (carrier P hnext).cell (original P hnext d) = I.boundary.cell d := by
  rw [original, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index,
    P.base_index, RelativeLadderLayer.old_index]

theorem source_original (a : Catalogue X (k + 1)) (d : Cell I.boundary) :
    source P hk hnext a (original P hnext d) =
      GrowthHigherSources.fields X (k + 1) a (field I d) := by
  rw [original, source_old]
  exact (P.original_readback I X T hA hB hC (Nat.le_succ k)
    (GrowthHigherSources.state X a) (GrowthHigherSources.state_admitted X a)
    (GrowthHigherSources.state_proper X a)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by
      rw [GrowthHigherSources.state_profile]
      exact GrowthHigherSources.anchor_bound X a f) d).trans
    (congrFun (GrowthHigherSources.state_profile X a) (field I d))

theorem leaf_row (a : Catalogue X (k + 1))
    (d : (carrier P hnext).below ((carrier P hnext).cell (controller P hnext a).1)) :
    (rows P hk hnext).E (controller P hnext a).1 d = source P hk hnext a d.1 :=
  (data P hk hnext).row_new _ _

theorem source_ceiling (a : Catalogue X (k + 1)) :
    source P hk hnext a (controller P hnext a).1 = ceiling P :=
  (data P hk hnext).profile_diagonal _

theorem protected_caps {b : ℕ} {a : Catalogue X (k + 1)} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S (k + 1) b)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    (d : Cell (carrier P hnext)) :
    min (r.decoder (source P hk hnext (GrowthPaddedDecode.repairAnchor r) d))
        (CanonicalPairedInverse.grid (k + 1) b) =
      min (source P hk hnext a d) (CanonicalPairedInverse.grid (k + 1) b) := by
  exact OrbitPrefixSupport.decode_agree r.witness (CanonicalPairedInverse.grid_visible _ _)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches
    (fun _ hz hlt => GrowthPaddedDecode.grid_fixed_below r hz hlt) r.boundary_fixed
    (source_supported P hk hnext a)
    (source_agreement P hk hnext (GrowthPaddedDecode.repairAnchor r) a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq) d

theorem protected_lawful {b : ℕ} {a : Catalogue X (k + 1)} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S (k + 1) b)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => r.decoder (source P hk hnext (GrowthPaddedDecode.repairAnchor r) d.1)) := by
  exact (OrbitPrefixSupport.decode_respects_of_positive_cut r.witness
    (source_lawful P hk hnext a) (source_lawful P hk hnext (GrowthPaddedDecode.repairAnchor r))
    (fun d => d.2.2) (CanonicalPairedInverse.grid_visible _ _) (ofOrd_ne_bot _) r.reaches
    (fun _ hz hlt => GrowthPaddedDecode.grid_fixed_below r hz hlt) r.boundary_fixed
    (fun d => source_supported P hk hnext a d.1)
    (fun d => source_agreement P hk hnext (GrowthPaddedDecode.repairAnchor r) a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq d.1)).1

theorem original_decode {b : ℕ} {a : Catalogue X (k + 1)} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S (k + 1) b) (d : Cell I.boundary) :
    r.decoder (source P hk hnext (GrowthPaddedDecode.repairAnchor r) (original P hnext d)) =
      S.profile (field I d) := by
  rw [source_original]
  exact r.readback _

def privateAt (d : I.right.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).below (A, k + 1) :=
  ⟨original P hnext (I.rightFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    exact hg.le.trans d.2.2⟩

def donorAt (d : I.left.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).below (A, k + 1) :=
  ⟨original P hnext (I.leftFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    exact hg.le.trans d.2.2⟩

theorem private_source_repair {b : ℕ} {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X (k + 1) S)
    (hc : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1))
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    {v : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hv : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) v)
    (hag : ∀ d, min (v d) (CanonicalPairedInverse.grid (k + 1) b) =
      min (S.privateValues d.1) (CanonicalPairedInverse.grid (k + 1) b)) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      (∀ d, w (privateAt P hnext d) = v d) ∧
      ∀ d, min (w d) (CanonicalPairedInverse.grid (k + 1) b) =
        min (source P hk hnext ⟨S.profile, hc, S, hS, rfl⟩ d.1)
          (CanonicalPairedInverse.grid (k + 1) b) := by
  obtain ⟨S', hS', he, _, _, _, ⟨r⟩⟩ := T.private_protected_all (by omega) hS hc hv hag
  refine ⟨_, protected_lawful P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source P hk hnext (GrowthPaddedDecode.repairAnchor r)
    (original P hnext (I.rightFace.map d.1))) = v d
  exact (original_decode P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r
    (I.rightFace.map d.1)).trans
    ((GrowthOrderedBase.field_private I X T hS' d.1).trans (he d))

theorem donor_source_repair (hN : k + 1 < X.req.N) {b : ℕ} {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X (k + 1) S)
    (hc : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1))
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    {u : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hu : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) u)
    (hag : ∀ d, min (u d) (CanonicalPairedInverse.grid (k + 1) b) =
      min (S.donorValues d.1) (CanonicalPairedInverse.grid (k + 1) b)) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      (∀ d, w (donorAt P hnext d) = u d) ∧
      ∀ d, min (w d) (CanonicalPairedInverse.grid (k + 1) b) =
        min (source P hk hnext ⟨S.profile, hc, S, hS, rfl⟩ d.1)
          (CanonicalPairedInverse.grid (k + 1) b) := by
  obtain ⟨S', _hS', he, _, _, _, ⟨r⟩⟩ := T.donor_protected_before (by omega) hN hS hc hu hag
  refine ⟨_, protected_lawful P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source P hk hnext (GrowthPaddedDecode.repairAnchor r)
    (original P hnext (I.leftFace.map d.1))) = u d
  exact (original_decode P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r
    (I.leftFace.map d.1)).trans
    ((GrowthOrderedBase.field_donor I S' d.1).trans (he d))

end
end VaughtConjecture.Knight.GrowthPaddedStepDecode

end

end _Consolidated_003
