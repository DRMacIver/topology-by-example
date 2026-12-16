/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part24
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.Knight.Part26
public import VaughtConjecture.Knight.Part27

/-!
# `VaughtConjecture.Knight.Part28`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.GrowthPaddedStepRows
section _Consolidated_001

/-! # A higher installed successor over the actual padded growth predecessor

The predecessor rendering constructs each incoming source. A fresh ceiling
leaf is installed for each member of the next native growth catalogue. Proper
old owners above that grade and the entire padded base retain their rows.
No ambient lifting or upward admission is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepRows
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources GrowthPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X attach hA hB hC k)

abbrev grid (_P : Layer I X attach hA hB hC k) :=
  sourceGrid (k + 1) (Fintype.card (Field I.right.scheme I.left.scheme))
abbrev ceiling (_P : Layer I X attach hA hB hC k) :=
  CanonicalFieldLayer.ceiling (k + 1) (Field I.right.scheme I.left.scheme)

def selected (a : Catalogue X (k + 1)) : Cell P.carrier → ExtOrd :=
  P.render (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    (grid P) (ceiling P)

theorem selected_lawful (a : Catalogue X (k + 1)) :
    RespectsSemanticsBelow P.rows (A, k + 1) (fun d => selected P a d.1) := by
  apply P.lawful (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro d
  rw [state_profile]
  exact GrowthHigherSources.anchor_bound X a d

theorem selected_bound (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    selected P a d ≤ ceiling P := by
  apply P.bound (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro f
  rw [state_profile]
  exact GrowthHigherSources.anchor_bound X a f

theorem selected_supported (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (fields X (k + 1) a)
      (selected P a d) := by
  simpa only [selected, state_profile] using P.supported (Nat.le_succ k) (state X a)
    (state_admitted X a) (state_proper X a) (Nat.le_succ k)
    (G := grid P) (H := ceiling P) (sourceGrid_endpoint le_rfl) d

theorem selected_agreement (a b : Catalogue X (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (fields X (k + 1) a) (fields X (k + 1) b) h) :
    Agree (selected P a) (selected P b) h := by
  apply P.agreement (Nat.le_succ k) (state X a) (state X b)
    (state_admitted X a) (state_admitted X b) (state_proper X a) (state_proper X b)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    hh (CanonicalFieldLayer.grid_bound _ _ hh)
  simpa only [state_profile] using hab

variable (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)
abbrev carrier := SourceLayerCarrier.scheme P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev old (d : Cell P.carrier) := SourceLayerCarrier.toCell P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (.inl d)
abbrev controller := SourceLayerCarrier.controller P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))).symm

theorem member_controller (a : Catalogue X (k + 1)) :
    member P hk hnext (controller P hnext a) = a :=
  (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext
    (P.separated I X attach hA hB hC (by omega))).symm_apply_apply a

def lower (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) : ExtOrd :=
  match SourceLayerCarrier.toOcc P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d with
  | .inl x => selected P a x
  | .inr _ => ⊥

theorem lower_old (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    lower P hnext a (old P hnext d) = selected P a d := by
  simp only [lower, old, SourceLayerCarrier.toOcc_toCell]

include hk in
theorem old_not_full (d : Cell P.carrier) :
    (carrier P hnext).cell (old P hnext d) ≠ (A, k + 1) :=
  SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _
    (P.separated I X attach hA hB hC (by omega)) d

def data : ScopedSourcePrefixLayer.Data (carrier P hnext) (k + 1)
    (Field I.right.scheme I.left.scheme) where
  base := SeparatedSourceLayerCarrier.base P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows
  separated c hc := by
    obtain ⟨d, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact P.separated I X attach hA hB hC (by omega) d
  grid := grid P
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling P
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound _ _ hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := fields X (k + 1) (member P hk hnext c)
  lower c := lower P hnext (member P hk hnext c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [lower_old]
    exact selected_bound P _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
      P.rows x _).mpr
    have hx : GradedLe (P.carrier.cell x) (A, k + 1) :=
      ⟨P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      lower_old, CellScheme.below.mono] using (selected_lawful P _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [lower_old] using selected_agreement P _ _ hh hag x

abbrev rows := (data P hk hnext).rows
abbrev source (a : Catalogue X (k + 1)) := (data P hk hnext).profile (controller P hnext a)

theorem source_old (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    source P hk hnext a (old P hnext d) = selected P a d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _ (old_not_full P hk hnext d)]
  change lower P hnext (member P hk hnext (controller P hnext a)) _ = _
  rw [member_controller, lower_old]

theorem source_new (a b : Catalogue X (k + 1)) :
    source P hk hnext a (controller P hnext b).1 =
      cut (grid P) (fields X (k + 1) a) (fields X (k + 1) b) := by
  change (data P hk hnext).profile _ _ = _
  rw [ScopedSourcePrefixLayer.Data.profile_new]
  simp only [data, member_controller]

theorem source_lawful (a : Catalogue X (k + 1)) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => source P hk hnext a d.1) := (data P hk hnext).profile_respects _

theorem source_supported (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (fields X (k + 1) a)
      (source P hk hnext a d) := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · change OrbitPrefixSupport.Supported _ _ _ ((data P hk hnext).profile _ d)
    rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ (k + 1)).1 from rfl,
      ScopedSourcePrefixLayer.Data.profile_new]
    exact Or.inr (Or.inl (cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_supported P a x

theorem source_short (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    Short (k + 1) (source P hk hnext a d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short _ _ hh)
    (GrowthHigherSources.anchor_short X a) (source_supported P hk hnext a d)

theorem source_bound (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    source P hk hnext a d ≤ ceiling P := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_bound _ d (congrArg Prod.snd hd).le
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_bound P a x

theorem source_agreement (a b : Catalogue X (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (fields X (k + 1) a) (fields X (k + 1) b) h) :
    Agree (source P hk hnext a) (source P hk hnext b) h := by
  intro d
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_prefix hh
      (by simpa only [data, member_controller] using hab)
      ⟨d, hd.symm ▸ GradedLe.refl _⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [source_old] using selected_agreement P a b hh hab x

theorem inherited_row (c : Cell P.carrier) (d : P.carrier.below (P.carrier.cell c)) :
    (rows P hk hnext).E (old P hnext c) (ownerEquiv P hk hnext c d) = P.rows.E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _ (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem old_respects (c : Cell P.carrier) (p : Cell (carrier P hnext) → ExtOrd) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (old P hnext c))
      (fun d => p d.1) ↔
      RespectsSemanticsBelow P.rows (P.carrier.cell c) (fun d => p (old P hnext d.1)) := by
  rw [(data P hk hnext).old_respects_iff (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows c _

theorem consistent : (rows P hk hnext).IsConsistent := by
  apply (data P hk hnext).consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows x _).mpr
  have he : (data P hk hnext).base.E (old P hnext x) ∘ ownerEquiv P hk hnext x = P.rows.E x :=
    funext (SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x)
  rw [he]
  exact P.consistent x

end
end VaughtConjecture.Knight.GrowthPaddedStepRows

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedStepRendering
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedIteration
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthPaddedInstallation
section _Consolidated_004

/-! # Coding and literal ordered faces of the recursive padded growth carrier

Each recursive output retains both original semantic faces, with their actual
ordered occurrences and exhaustive lower domains. Coding is derived from the
canonical fields and supported native grid, not merely from shortness. Under
the two-original scope cover, completeness holds through the installed height.
No bountifulness of higher outputs is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedInstallation
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedStepRows
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section

section Fields
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem field_coded {j : ℕ} (a : Catalogue X j) (d : Field DA DQ) :
    IsCodedLabel j (fields X j a d) := by
  rcases mem_codedAlphabet_iff.mp
      (CanonicalPairedProfiles.inventory_coded (Field DA DQ) j a.property.1 d)
      with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩
end Fields

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem initial_coded : (initial I X attach hA hB hC).rows.IsCoded := by
  let J := GrowthPaddedSuccessor.input I X attach hA hB hC
  apply CanonicalCodingSupport.layer J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows J.rows
    (RelativeLadderLayer.coded I.boundary I.rows (by omega)
      (field I) (fields X 1) (proper I hB hC) I.coded) J.inherited_row
  rintro ⟨a, v⟩ d
  cases v with
  | some v => exact Empty.elim v
  | none =>
    change IsCodedLabel 2 ((GrowthPaddedSuccessor.rows I X attach hA hB hC).E
      (GrowthPaddedSuccessor.leaf I X attach hA hB hC a) d)
    rw [GrowthPaddedSuccessor.leaf_row]
    exact CanonicalCodingSupport.supported
      (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded X a)
      (GrowthPaddedSuccessor.source_supported I X attach hA hB hC a d.1)

section Successor
variable {I X attach hA hB hC} {k : ℕ}
  (P : Layer I X attach hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem successor_coded (hc : P.rows.IsCoded) : (successor P hk hnext).rows.IsCoded := by
  apply CanonicalCodingSupport.layer P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
    P.rows (rows P hk hnext) hc (inherited_row P hk hnext)
  intro a d
  change IsCodedLabel (k + 1) ((rows P hk hnext).E (controller P hnext a).1 d)
  have he := (data P hk hnext).row_new (controller P hnext a) d
  exact he.symm ▸ CanonicalCodingSupport.supported
    (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded X a)
    (source_supported P hk hnext a d.1)

def successor_face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows P.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (successor P hk hnext).rows :=
  SeparatedLayerFace.face P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) G hT

end Successor

theorem build_coded (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I X attach hA hB hC t ht).rows.IsCoded := by
  induction t with
  | zero => exact initial_coded I X attach hA hB hC
  | succ t ih => exact successor_coded _ _ _ (ih (by omega))

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    (t : ℕ) → (ht : t + 2 ≤ A.card) →
      ExactSemanticFace oldRows (build I X attach hA hB hC t ht).rows
  | 0, _ => GrowthPaddedFaces.face I X attach hA hB hC G hT
  | t + 1, ht => successor_face (build I X attach hA hB hC t (by omega))
      (by omega) ht (face G hT t (by omega)) hT

theorem face_map {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T)
    (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell E) :
    (face I X attach hA hB hC G hT t ht).map d =
      (build I X attach hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) (G.map d)) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    exact congrArg (old (build I X attach hA hB hC t (by omega)) (by omega)) (ih (by omega))

def donorFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.leftRows (build I X attach hA hB hC t ht).rows :=
  face I X attach hA hB hC I.leftFace hB.not_ge t ht

def privateFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.rightRows (build I X attach hA hB hC t ht).rows :=
  face I X attach hA hB hC I.rightFace hC.not_ge t ht

theorem donor_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (donorFace I X attach hA hB hC t ht).map := by
  have he := funext (face_map I X attach hA hB hC I.leftFace hB.not_ge t ht)
  change StrictMono (face I X attach hA hB hC I.leftFace hB.not_ge t ht).map
  rw [he]
  exact (build I X attach hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.left_order)

theorem private_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (privateFace I X attach hA hB hC t ht).map := by
  have he := funext (face_map I X attach hA hB hC I.rightFace hC.not_ge t ht)
  change StrictMono (face I X attach hA hB hC I.rightFace hC.not_ge t ht).map
  rw [he]
  exact (build I X attach hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.right_order)

/-- Every installed full-scope grade has an actual owner, obtained from the
constructed ceiling receipt rather than an assumed completeness contract. -/
theorem full_occupied (t : ℕ) (ht : t + 2 ≤ A.card) (j : ℕ)
    (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    ∃ d, (build I X attach hA hB hC t ht).carrier.cell d = (A, j) := by
  obtain ⟨d, hd, _⟩ := (build I X attach hA hB hC t ht).ceiling_at le_rfl
    zero (zero_admitted X (t + 2)) (fun f => by cases f <;> exact bot_ne_top)
    (G := ∅) (H := ⊤) (by simp) (by simp [SelfVis]) (fun _ => le_top) j hj hjt
  exact ⟨d, hd⟩

theorem complete_through (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I X attach hA hB hC t ht).carrier.cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases hT : T = A
  · subst T
    exact full_occupied I X attach hA hB hC t ht j (Plan.mem_gradedPlan.mp hJ).2.1 hj
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 hT)
    refine ⟨(build I X attach hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact ((build I X attach hA hB hC t ht).base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the full available height every graded-plan index is occupied. This
packages completeness, not the still separate bountifulness assertion. -/
theorem complete (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (build I X attach hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hp := build_plan I X attach hA hB hC (A.card - 2) (by omega)
  have hJ' : J ∈ Plan.gradedPlan R := by rwa [hp] at hJ
  have hg := (Plan.mem_gradedPlan.mp hJ').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ').1
  have hc := Finset.card_le_card hs
  exact complete_through I X attach hA hB hC hcover (A.card - 2) (by omega) hJ' (by omega)

/-- The literal face transport also preserves the original bountiful clauses
for targets contained in either input, at all grades. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (build I X attach hA hB hC t ht).rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I X attach hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I X attach hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.GrowthPaddedInstallation

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDecode
section _Consolidated_005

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

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthPaddedStepCharts
section _Consolidated_006

/-! # Actual serving charts on higher padded rows

Locality and availability select an installed native leaf from an arbitrary
lawful target-local ambient. Its chart reads every physical coordinate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from the corresponding LOW physical endgame; scalar admission
and source sections here are exclusively the growth producers. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepCharts
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Locality and availability choose an actual installed native leaf. -/
theorem exists_chart
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : Catalogue X (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  let a₀ := Growth.zeroMember X (k + 1) (by omega)
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨(controller P hnext a₀).1, (controller P hnext a₀).2.symm ▸ GradedLe.refl _⟩,
      (controller P hnext a₀).2⟩
  let c : SourcePrefixLayer.Controller (carrier P hnext) (k + 1) := ⟨H.owner.1, H.index⟩
  let a := member P hk hnext c
  have ha : controller P hnext a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I X T hA hB hC (by omega))).apply_symm_apply c
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : (rows P hk hnext).E H.owner.1 (H.occurrence d d.2.2) =
      source P hk hnext a d.1 := by
    change (data P hk hnext).rows.E c.1 _ = (data P hk hnext).profile _ _
    rw [ScopedSourcePrefixLayer.Data.row_new _ c]
    rw [ha]
    rfl
  rwa [he] at hr

end
end VaughtConjecture.Knight.GrowthPaddedStepCharts

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDonorRepair
section _Consolidated_007

/-! # Constructed higher donor owner-capped repair

The actual chart supplies lawful source-cut factorization. The pre-activation donor fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from LowOnlyPaddedStepPrivateRepair using growth admission. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepDonorRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedStepDecode GrowthPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem donor_grade (d : I.left.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).grade (donorAt P hnext d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped (hN : k + 1 < X.req.N)
    (c : I.left.scheme.below (Finset.univ, k + 1))
    (hc : I.left.scheme.cell c.1 = (Finset.univ, k + 1)) (hg : I.left.scheme.grade c.1 = (k + 1))
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (donorAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X (k + 1)) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (Finset.univ, k + 1)) :
      source P hk hnext a (donorAt P hnext d).1 = S.donorValues d.1 := by
    change source P hk hnext a
      (original P hnext (I.leftFace.map d.1)) = _
    rw [source_original]
    change a.val (GrowthOrderedBase.field I (I.leftFace.map d.1)) = S.donorValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (Finset.univ, k + 1) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, k + 1) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.left.scheme.below (Finset.univ, k + 1) =>
    S.donorValues d.1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) s :=
    hS.donor_lawful.mono _
  have hp' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.right.scheme I.left.scheme)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inr d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inr d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.donorValues (toEff d).1)) γ = min (p (toEff d)) γ
      rw [← hdonor (toEff d)]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair P hk hnext hN hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedStepDonorRepair

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair
section _Consolidated_008

/-! # Constructed higher private owner-capped repair

The actual chart supplies lawful source-cut factorization. The private fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- Adapted from LowOnlyPaddedStepPrivateRepair using growth admission. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedContract GrowthPaddedStepRows GrowthOrderedBase
open GrowthPaddedStepDecode GrowthPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_grade (d : I.right.scheme.below (Finset.univ, k + 1)) :
    (carrier P hnext).grade (privateAt P hnext d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (Finset.univ, k + 1))
    (hc : I.right.scheme.cell c.1 = (Finset.univ, k + 1)) (hg : I.right.scheme.grade c.1 = (k + 1))
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (privateAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X (k + 1)) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (Finset.univ, k + 1)) :
      source P hk hnext a (privateAt P hnext d).1 = S.privateValues d.1 := by
    change source P hk hnext a
      (original P hnext (I.rightFace.map d.1)) = _
    rw [source_original]
    change a.val (GrowthOrderedBase.field I (I.rightFace.map d.1)) = S.privateValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_private I X T hS d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (Finset.univ, k + 1) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, k + 1) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.right.scheme.below (Finset.univ, k + 1) =>
    S.privateValues d.1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) s :=
    hS.private_lawful.mono _
  have hp' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.right.scheme I.left.scheme)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inl d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inl d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.privateValues (toEff d).1)) γ = min (p (toEff d)) γ
      rw [← hprivate (toEff d)]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedStepPrivateRepair

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthPaddedStepSupply
section _Consolidated_009

/-! # Literal-top section supply on the recursive padded growth rows

Terminal insertion supplies finite bottom reflection on the complete field
vector. The exact padded-base table then transports long-row lawfulness;
higher full-scope rows use short-row composition. No positive external cap,
predecessor lift or bountifulness of the new output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

/- The owner-by-owner argument adapts LowOnlyPaddedStepSupply; all scalar
admission, terminal insertion, and boundary lawfulness are growth results. -/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepSupply
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepRendering SharpWitnessComposition GrowthHigherSources
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def birth (a : Catalogue X (k + 1)) : Catalogue X 1 :=
  P.birth (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)

theorem birth_ranks (a : Catalogue X (k + 1)) (d : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (birth P a) d =
      LadderScalarRendering.fieldRank (fields X (k + 1) a) d := by
  rw [birth, P.birth_ranks, state_profile]

theorem source_base (a : Catalogue X (k + 1)) (d : Cell (base I X T hA hB hC)) :
    source P hk hnext a (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (birth P a) (fields X (k + 1) a) (ceiling P) d := by
  rw [baseMap, source_old]
  have he := P.render_base (Nat.le_succ k) (state X a) (state_admitted X a)
    (state_proper X a) (G := grid P) (H := ceiling P)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact anchor_bound X a f) d
  simpa only [selected, birth, state_profile] using he

theorem decoded_base (a : Catalogue X (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, k + 1)
      (fun d => δ (source P hk hnext a (baseMap P hnext d.1))) := by
  simp only [source_base]
  by_cases hz : δ (ceiling P) = ⊥
  · have he (d : Cell (base I X T hA hB hC)) :
        δ (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (fields X 1)
          (birth P a) (fields X (k + 1) a) (ceiling P) d) = ⊥ := by
      rw [← source_base P hk hnext a d]
      exact le_bot_iff.mp ((hδ.mono (source_bound P hk hnext a _)).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((baseRows I X T hA hB hC).E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (fields X (k + 1) a)) (ceiling P) i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows (by omega : 0 < A.card)
      (field I) (fields X 1) (proper I hB hC) (birth P a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (anchor_bound X a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (C := ceiling P)
        (anchor_visible_one X a)
        ((PairedSlotComparison.sourceGrid_visible
          (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.succ_pos k)) i
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (k + 1) a))
          (ceiling P) i) 1
        (by rw [gTop_of_le (Nat.succ_pos k)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (fields X (k + 1) a))
        (LadderScalarRendering.values_bound (anchor_bound X a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (fields X (k + 1) a)) (ceiling P) i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, birth_ranks, LadderScalarRendering.field_readback,
        GrowthHigherSources.fields] using horiginal

theorem decoded_lawful (a : Catalogue X (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => δ (source P hk hnext a d.1)) := by
  have hs := source_lawful P hk hnext a
  have hl := decoded_base P hk hnext a hδ hreflect horiginal
  apply map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  rcases GrowthPaddedStepRendering.cell_cases P hk hnext c.1 with
    ⟨b, he⟩ | ⟨hscope, hgrade, _⟩
  · right
    have hb : GradedLe ((base I X T hA hB hC).cell b) (A, k + 1) := by
      simpa only [he, base_index] using c.2
    have hr : RespectsSemanticsBelow (rows P hk hnext)
        ((carrier P hnext).cell (baseMap P hnext b))
        (fun d => δ (source P hk hnext a d.1)) :=
      (base_respects P hk hnext b (fun d => δ (source P hk hnext a d))).mpr (hl.mono hb)
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hr.locality ⟨_, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hscope hgrade)

/-- Independent native physical supply, including literal top. -/
theorem exists_section {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X (k + 1) S) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d : I.boundary.below (A, k + 1),
        w ⟨original P hnext d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (GrowthOrderedBase.field I d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, _⟩ :=
    Growth.exists_supported_decoder X (Nat.succ_pos k) hS
  let a : Catalogue X (k + 1) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1))) := by
    simpa only [a, hread] using boundary_lawful_at I X T hS
  refine ⟨_, decoded_lawful P hk hnext a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source P hk hnext a (original P hnext d.1)) = _
  rw [source_original]
  exact hread _

/-- Independent bottom-cap private supply, allowing literal top. -/
theorem private_bottom_supply
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (privateAt P hnext d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.private_bottom_state hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans
    ((GrowthOrderedBase.field_private I X T hS d.1).trans (hr d))

/-- Donor supply uses the pre-activation donor fibre, independently of any
positive-cap transport or symmetry assertion about growth admission. -/
theorem donor_bottom_supply (hN : k + 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (donorAt P hnext d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.donor_bottom_state hN hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans ((GrowthOrderedBase.field_donor I S d.1).trans (hr d))

end
end VaughtConjecture.Knight.GrowthPaddedStepSupply

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GrowthPaddedSupply
section _Consolidated_010

/-! # Independent physical section supply on the padded grade-two carrier

Long inherited ladder rows are handled by their actual rank tables. Only the
new grade-two leaves use short-row composition. No positive-cap transport is
used to obtain bottom supply. The owner-by-owner argument is adapted from
LowOnlyPaddedSupply and uses the growth terminal decoder and boundary theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedSupply
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem decoded_lower (a : Catalogue X 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1)))) :
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 2)
      (fun d => δ ((input I X T hA hB hC).predecessor a d.1)) := by
  let J := input I X T hA hB hC
  by_cases hz : δ J.ceiling = ⊥
  · have he (d) : δ (J.predecessor a d) = ⊥ :=
      le_bot_iff.mp ((hδ.mono (J.predecessor_bound a d)).trans_eq hz)
    change RespectsSemanticsBelow J.lowerRows (A, 2) (fun d => δ (J.predecessor a d.1))
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot (J.lowerRows.E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (GrowthHigherSources.fields X 2 a)) J.ceiling i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows J.one
      (GrowthOrderedBase.field I) (GrowthHigherSources.fields X 1)
      (GrowthOrderedBase.proper I hB hC)
      (baseAnchor X a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (J.bounded a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (J.visible a)
        ((J.grid_visible _ J.ceiling_mem).mono (by decide : 1 ≤ 2)) i
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (J.upper a)) J.ceiling i)
        1 (by rw [gTop_of_le (by decide : 1 ≤ 2)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (GrowthHigherSources.fields X 2 a))
        (LadderScalarRendering.values_bound (J.bounded a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (GrowthHigherSources.fields X 2 a))
          J.ceiling i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, baseAnchor_ranks, LadderScalarRendering.field_readback,
        GrowthHigherSources.fields] using horiginal

/-- Retained proper owners can have grade two or higher. Separation, rather
than a false global predecessor grade bound, identifies their domains. -/
theorem old_respects_iff (c : Cell (input I X T hA hB hC).lower)
    (p : (carrier I X T hA hB hC).below
      ((carrier I X T hA hB hC).cell (old I X T hA hB hC c)) → ExtOrd) :
    RespectsSemanticsBelow (rows I X T hA hB hC)
      ((carrier I X T hA hB hC).cell (old I X T hA hB hC c)) p ↔
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows
      ((input I X T hA hB hC).lower.cell c)
      (p ∘ SeparatedSourceLayerCarrier.ownerEquiv (input I X T hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (input I X T hA hB hC).separation c) := by
  let J := input I X T hA hB hC
  let e := SeparatedSourceLayerCarrier.ownerEquiv J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation c
  have hh := respects_iff_of_equiv e
    (fun d => (congrArg Prod.snd (SourceLayerCarrier.cell_toCell
      J.lower _ 2 (by decide) hA (.inl d.1))).symm)
    (fun d y => by simp only [e, CellScheme.scope,
      SeparatedSourceLayerCarrier.ownerEquiv_val, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index])
    (fun b d _ => (inherited_row I X T hA hB hC b.1 d).symm) (p ∘ e)
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hh.symm

theorem decoded_lawful (a : Catalogue X 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1)))) :
    RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2)
      (fun d => δ (source I X T hA hB hC a d.1)) := by
  let J := input I X T hA hB hC
  have hs := source_lawful I X T hA hB hC a
  have hl := decoded_lower I X T hA hB hC a hδ hreflect horiginal
  apply SharpWitnessComposition.map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  obtain ⟨x, hx⟩ | ⟨b, hb⟩ := GrowthPaddedSuccessor.cell_cases I X T hA hB hC c.1
  · right
    have hxc : GradedLe (J.lower.cell x) (A, 2) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    have hp : RespectsSemanticsBelow (rows I X T hA hB hC)
        ((carrier I X T hA hB hC).cell (old I X T hA hB hC x))
        (fun d => δ (source I X T hA hB hC a d.1)) := by
      apply (old_respects_iff I X T hA hB hC x _).mpr
      simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
        LadderWeightedSuccessor.Input.source_old, CellScheme.below.mono] using hl.mono hxc
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact hp.locality ⟨_, GradedLe.refl _⟩
  · left
    have hgrade : (carrier I X T hA hB hC).grade c.1 = 2 := by
      rw [hb]; exact congrArg Prod.snd (leaf_index I X T hA hB hC b)
    rw [hgrade, hb]
    intro d
    rw [leaf_row]
    exact source_short I X T hA hB hC b d.1

/-- Terminal insertion reflects bottom on every represented field. The long
rungs use the resulting rank table, not short-row composition. -/
theorem exists_section {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X 2 S) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d : I.boundary.below (A, 2),
        w ⟨original I X T hA hB hC d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (GrowthOrderedBase.field I d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, _⟩ :=
    Growth.exists_supported_decoder X (by decide : 1 ≤ 2) hS
  let a : Catalogue X 2 := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (GrowthOrderedBase.field I d.1))) := by
    simpa only [a, hread] using GrowthHigherSources.boundary_lawful_at I X T hS
  refine ⟨_, decoded_lawful I X T hA hB hC a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source I X T hA hB hC a (original I X T hA hB hC d.1)) = _
  rw [original_readback]
  exact hread _

/-- Independent bottom-cap private supply, allowing literal top. -/
theorem private_bottom_supply
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d, w (privateAt I X T hA hB hC d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.private_bottom_state hp
  obtain ⟨w, hw, hread⟩ := exists_section I X T hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans
    ((GrowthOrderedBase.field_private I X T hS d.1).trans (hr d))

/-- Donor supply uses the pre-activation donor fibre, independently of any
positive-cap transport or symmetry assertion about growth admission. -/
theorem donor_bottom_supply (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      ∀ d, w (donorAt I X T hA hB hC d) = p d := by
  obtain ⟨S, hS, hr⟩ := T.donor_bottom_state hN hp
  obtain ⟨w, hw, hread⟩ := exists_section I X T hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    exact (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2
  exact (hread ⟨_, hd⟩).trans ((GrowthOrderedBase.field_donor I S d.1).trans (hr d))

end
end VaughtConjecture.Knight.GrowthPaddedSupply

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.GrowthPaddedOriginalLifts
section _Consolidated_011

/-! # Both all-cap original-face grade-two lifts on unchanged growth rows

Bottom supply is independent. Inactive prescriptions use the capped ambient
and the checked lower lift; active ones use their own asymmetric scalar fibre.
No pair ledger or higher successor is constructed here. The proof structure
follows LowOnlyPaddedOriginalLifts, consuming growth repairs on growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOriginalLifts
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_inactive
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedPrivateLift.restore I X T hA hB hC hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem private_lift
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedSupply.private_bottom_supply I X T hA hB hC hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d
  · exact GrowthPaddedPrivateLift.active_private_lift I X T hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive I X T hA hB hC hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedDonorLift.restore I X T hA hB hC hN hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem donor_lift (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedSupply.donor_bottom_supply I X T hA hB hC hN hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d
  · exact GrowthPaddedDonorLift.active_donor_lift I X T hA hB hC hN hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact donor_inactive I X T hA hB hC (by omega) hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

end
end VaughtConjecture.Knight.GrowthPaddedOriginalLifts

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.GrowthPaddedStepDonorLift
section _Consolidated_012

/-! # Active positive-cap donor lifting on the unchanged padded successor

Literal restoration uses the previously proved original-face lift.
The concrete grade-three endpoint discharges the lower input using the
checked all-cap grade-two theorem. No output bountifulness is assumed.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepDonorLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepDonorRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The previous donor face, on the actual predecessor. -/
def previousDonorAt (d : I.left.scheme.below (Finset.univ, k)) :
    P.carrier.below (A, k) :=
  ⟨P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d.1)), by
    rw [P.base_index, RelativeLadderLayer.old_index]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
      (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2⟩⟩

/-- Only the predecessor's original-donor lift is needed for restoration. -/
def DonorLowerLift : Prop :=
  ∀ (p : I.left.scheme.below (Finset.univ, k) → ExtOrd)
    (q : P.carrier.below (A, k) → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow I.left.rows (Finset.univ, k) p →
    RespectsSemanticsBelow P.rows (A, k) q → SelfVis k γ →
    (∀ d, min (q (previousDonorAt P d)) γ = min (p d) γ) →
    ∃ r, RespectsSemanticsBelow P.rows (A, k) r ∧
      (∀ d, r (previousDonorAt P d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ

def lowerEquiv : P.carrier.below (A, k) ≃ (carrier P hnext).below (A, k) :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (A, k) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : P.carrier.below (A, k) → ExtOrd) :
    RespectsSemanticsBelow P.rows (A, k) p ↔
      RespectsSemanticsBelow (rows P hk hnext) (A, k)
        (p ∘ (lowerEquiv P hnext).symm) := by
  apply respects_iff_of_equiv (lowerEquiv P hnext)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row P hk hnext b.1 d).symm

/-- Restore the entire donor lower vector using the actual predecessor.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hprev : DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {u : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hu : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) u)
    {M : ExtOrd} (hM : SelfVis (k + 1) M)
    (hread : ∀ d, u (donorAt P hnext d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv P hnext
  let inc := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by omega : k ≤ k + 1) (e d))
  have hu₁ : RespectsSemanticsBelow P.rows (A, k) u₁ := by
    apply (lower_respects_iff P hk hnext u₁).mpr
    have h := hu.mono (show GradedLe (A, k) (A, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.left.scheme.below (Finset.univ, k)) :
      lowerIncl (by omega : k ≤ k + 1)
        (e (previousDonorAt P d)) =
      donorAt P hnext (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := hprev _ _ M
    (hp.mono (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by omega : k ≤ k + 1)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows P hk hnext) (A, k) v₁ :=
    (lower_respects_iff P hk hnext v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by omega : k ≤ k + 1) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by omega : k ≤ k + 1) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by omega : k ≤ k + 1) hag⟩
  intro d
  by_cases hd : I.left.scheme.grade d.1 ≤ k
  · have hd' : (carrier P hnext).grade
        (donorAt P hnext d).1 ≤ k :=
      (donor_grade P hnext d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.left.scheme.below (Finset.univ, k) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(donorAt P hnext d).1,
        (donorAt P hnext d).2.1, hd'⟩ :
        (carrier P hnext).below (A, k)) =
        e (previousDonorAt P d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [donor_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.left.scheme.grade d.1 ≤ k + 1 := d.2.2
    omega

/-- Arbitrary lawful donor prescription and target-local ambient, with an
active prescribed current-grade value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_donor_lift (hN : k + 1 < X.req.N) (hprev : DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = k + 1 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : k + 1 ≤ n + 1 := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (Finset.univ, k + 1)
    (Plan.mem_gradedPlan.mpr ⟨I.left.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.left.scheme.grade c.1 = k + 1 := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = (Finset.univ, k + 1) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext hN c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore P hk hnext hprev hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

variable (I X T hA hB hC)

/-- The actual grade-two lift initializes higher literal restoration. -/
theorem initial_donor (hN : 2 < X.req.N) : DonorLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedOriginalLifts.donor_lift I X T hA hB hC hN hp hq hγ hag

/-- First higher active lift, on integration's actual grade-three output.
There is no supplied predecessor lift, source-cut prescription, alignment,
admitted replacement, decoder, or decoded-lawfulness premise. -/
theorem grade_three (hN : 3 < X.req.N) (ht : 3 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, 3) → ExtOrd}
    {q : (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).carrier.below (A, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 3) p)
    (hq : RespectsSemanticsBelow
      (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = 3 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt (initial I X T hA hB hC) ht d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow
        (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) r ∧
      (∀ d, r (donorAt (initial I X T hA hB hC) ht d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  active_donor_lift (initial I X T hA hB hC) (by decide) ht hN
    (initial_donor I X T hA hB hC (by omega)) hp hq hγ hpos hactive hag

end
end VaughtConjecture.Knight.GrowthPaddedStepDonorLift

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.GrowthPaddedStepPrivateLift
section _Consolidated_013

/-! # Active positive-cap private lifting on the unchanged padded successor

Literal restoration uses the previously proved original-face lift.
The concrete grade-three endpoint discharges the lower input using the
checked all-cap grade-two theorem. No output bountifulness is assumed.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepPrivateLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
open GrowthPaddedStepPrivateRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The previous private face, on the actual predecessor. -/
def previousPrivateAt (d : I.right.scheme.below (Finset.univ, k)) :
    P.carrier.below (A, k) :=
  ⟨P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.rightFace.map d.1)), by
    rw [P.base_index, RelativeLadderLayer.old_index]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
      (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2⟩⟩

/-- Only the predecessor's original-private lift is needed for restoration. -/
def PrivateLowerLift : Prop :=
  ∀ (p : I.right.scheme.below (Finset.univ, k) → ExtOrd)
    (q : P.carrier.below (A, k) → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow I.right.rows (Finset.univ, k) p →
    RespectsSemanticsBelow P.rows (A, k) q → SelfVis k γ →
    (∀ d, min (q (previousPrivateAt P d)) γ = min (p d) γ) →
    ∃ r, RespectsSemanticsBelow P.rows (A, k) r ∧
      (∀ d, r (previousPrivateAt P d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ

def lowerEquiv : P.carrier.below (A, k) ≃ (carrier P hnext).below (A, k) :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (A, k) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : P.carrier.below (A, k) → ExtOrd) :
    RespectsSemanticsBelow P.rows (A, k) p ↔
      RespectsSemanticsBelow (rows P hk hnext) (A, k)
        (p ∘ (lowerEquiv P hnext).symm) := by
  apply respects_iff_of_equiv (lowerEquiv P hnext)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row P hk hnext b.1 d).symm

/-- Restore the entire private lower vector using the actual predecessor.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hprev : PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {u : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hu : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) u)
    {M : ExtOrd} (hM : SelfVis (k + 1) M)
    (hread : ∀ d, u (privateAt P hnext d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv P hnext
  let inc := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by omega : k ≤ k + 1) (e d))
  have hu₁ : RespectsSemanticsBelow P.rows (A, k) u₁ := by
    apply (lower_respects_iff P hk hnext u₁).mpr
    have h := hu.mono (show GradedLe (A, k) (A, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.right.scheme.below (Finset.univ, k)) :
      lowerIncl (by omega : k ≤ k + 1)
        (e (previousPrivateAt P d)) =
      privateAt P hnext (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := hprev _ _ M
    (hp.mono (show GradedLe (Finset.univ, k) (Finset.univ, k + 1) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by omega : k ≤ k + 1)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows P hk hnext) (A, k) v₁ :=
    (lower_respects_iff P hk hnext v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by omega : k ≤ k + 1) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by omega : k ≤ k + 1) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by omega : k ≤ k + 1) hag⟩
  intro d
  by_cases hd : I.right.scheme.grade d.1 ≤ k
  · have hd' : (carrier P hnext).grade
        (privateAt P hnext d).1 ≤ k :=
      (private_grade P hnext d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.right.scheme.below (Finset.univ, k) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(privateAt P hnext d).1,
        (privateAt P hnext d).2.1, hd'⟩ :
        (carrier P hnext).below (A, k)) =
        e (previousPrivateAt P d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [private_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.right.scheme.grade d.1 ≤ k + 1 := d.2.2
    omega

/-- Arbitrary lawful private prescription and target-local ambient, with an
active prescribed current-grade value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_private_lift (hprev : PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : k + 1 ≤ J := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (Finset.univ, k + 1)
    (Plan.mem_gradedPlan.mpr ⟨I.right.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.right.scheme.grade c.1 = k + 1 := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = (Finset.univ, k + 1) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore P hk hnext hprev hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

variable (I X T hA hB hC)

/-- The actual grade-two lift initializes higher literal restoration. -/
theorem initial_private : PrivateLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedOriginalLifts.private_lift I X T hA hB hC hp hq hγ hag

/-- First higher active lift, on integration's actual grade-three output.
There is no supplied predecessor lift, source-cut prescription, alignment,
admitted replacement, decoder, or decoded-lawfulness premise. -/
theorem grade_three (ht : 3 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, 3) → ExtOrd}
    {q : (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).carrier.below (A, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 3) p)
    (hq : RespectsSemanticsBelow
      (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = 3 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt (initial I X T hA hB hC) ht d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow
        (GrowthPaddedIteration.gradeThree I X T hA hB hC ht).rows (A, 3) r ∧
      (∀ d, r (privateAt (initial I X T hA hB hC) ht d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  active_private_lift (initial I X T hA hB hC) (by decide) ht
    (initial_private I X T hA hB hC) hp hq hγ hpos hactive hag

end
end VaughtConjecture.Knight.GrowthPaddedStepPrivateLift

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts
section _Consolidated_014

/-! # All-cap original-face successor lifting on unchanged growth rows

Bottom supply is independent. Inactive prescriptions use the capped ambient
and the predecessor's original-face lift; active ones use their own scalar fibre.
Donor inactivity is tested before bottom supply: strict arity makes the
activated branch inactive without any activated donor repair assumption.
No pair ledger or higher successor is constructed here. The proof structure
follows GrowthPaddedOriginalLifts, consuming the actual higher growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedContract GrowthPaddedStepRows GrowthPaddedStepDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_inactive (hprev : GrowthPaddedStepPrivateLift.PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedStepPrivateLift.restore P hk hnext hprev hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem private_lift (hprev : GrowthPaddedStepPrivateLift.PrivateLowerLift P)
    {p : I.right.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedStepSupply.private_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact GrowthPaddedStepPrivateLift.active_private_lift P hk hnext hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive P hk hnext hprev hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := GrowthPaddedStepDonorLift.restore P hk hnext hprev hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem donor_lift (hsmall : n + 1 < X.req.N)
    (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hi : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ
  · exact donor_inactive P hk hnext hprev hp hq hγ hi hag
  obtain ⟨d, hd⟩ := not_forall.mp hi
  obtain ⟨hg, hv⟩ := not_imp.mp hd
  have hN : k + 1 < X.req.N :=
    hg ▸ Growth.donor_grade_lt I.left hsmall d.1
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := GrowthPaddedStepSupply.donor_bottom_supply P hk hnext hN hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  exact GrowthPaddedStepDonorLift.active_donor_lift P hk hnext hN hprev hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) ⟨d, hg, not_le.mp hv⟩ hag

/-- At and above activation strict donor arity forces the inactive branch,
for every prescription and every cap. This includes bottom-cap supply. -/
theorem donor_after_activation (hsmall : n + 1 < X.req.N) (hN : X.req.N ≤ k + 1)
    (hprev : GrowthPaddedStepDonorLift.DonorLowerLift P)
    {p : I.left.scheme.below (Finset.univ, k + 1) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, k + 1) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  donor_inactive P hk hnext hprev hp hq hγ
    (fun d hd => False.elim ((Growth.donor_grade_lt I.left hsmall d.1).not_ge
      (by rwa [hd]))) hag

end
end VaughtConjecture.Knight.GrowthPaddedStepOriginalLifts

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GrowthPaddedOriginalInduction
section _Consolidated_015

/-! # Closed single-scope growth original-face lifting induction

The unchanged grade-two lifts initialize the actual installed recursion.
Strict donor arity excludes active donor owners at or above activation;
no activated donor fibre, mixed-scope lifting, or output bountifulness is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOriginalInduction
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration
open GrowthPaddedStepPrivateLift (PrivateLowerLift previousPrivateAt)
open GrowthPaddedStepDonorLift (DonorLowerLift previousDonorAt)
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Strict donor arity, not `2 < N`, suffices for the actual initial carrier.
If a grade-two donor owner exists, its own grade bound supplies `2 < N`.
Otherwise the inactive branch handles every cap, including bottom. -/
theorem initial_donor (hsmall : n + 1 < X.req.N) :
    DonorLowerLift (initial I X T hA hB hC) := by
  intro p q γ hp hq hγ hag
  by_cases hi : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ γ
  · exact GrowthPaddedOriginalLifts.donor_inactive I X T hA hB hC
      (by omega) hp hq hγ hi hag
  obtain ⟨d, hd⟩ := not_forall.mp hi
  obtain ⟨hg, _⟩ := not_imp.mp hd
  have hN : 2 < X.req.N := hg ▸ Growth.donor_grade_lt I.left hsmall d.1
  exact GrowthPaddedOriginalLifts.donor_lift I X T hA hB hC hN hp hq hγ hag

section Successor
variable {I X T hA hB hC} {k : ℕ}
  (P : Layer I X T hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The next output satisfies the same original-private lifting contract. -/
theorem successor_private (hprev : PrivateLowerLift P) :
    PrivateLowerLift (successor P hk hnext) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedStepOriginalLifts.private_lift P hk hnext hprev hp hq hγ hag

/-- The donor recurrence keeps the strict arity bound, not an upward admission
or an activated donor repair assumption. -/
theorem successor_donor (hsmall : n + 1 < X.req.N) (hprev : DonorLowerLift P) :
    DonorLowerLift (successor P hk hnext) := by
  intro p q γ hp hq hγ hag
  exact GrowthPaddedStepOriginalLifts.donor_lift P hk hnext hsmall hprev hp hq hγ hag

end Successor

/-- All-cap private lifting at every constructed height, with no supplied
predecessor lifting or physical rendering premise. -/
theorem build_private (t : ℕ) (ht : t + 2 ≤ A.card) :
    PrivateLowerLift (build I X T hA hB hC t ht) := by
  induction t with
  | zero => exact GrowthPaddedStepPrivateLift.initial_private I X T hA hB hC
  | succ t ih =>
    exact successor_private (build I X T hA hB hC t (by omega))
      (by omega) (by omega) (ih (by omega))

/-- All-cap donor lifting at every constructed height, even at and above
activation. Only the actual donor arity is restricted. -/
theorem build_donor (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card) :
    DonorLowerLift (build I X T hA hB hC t ht) := by
  induction t with
  | zero => exact initial_donor I X T hA hB hC hsmall
  | succ t ih =>
    exact successor_donor (build I X T hA hB hC t (by omega))
      (by omega) (by omega) hsmall (ih (by omega))

/-- Literal private readback and every physical external-cap receipt. -/
theorem private_lift (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, t + 2) → ExtOrd}
    {q : (build I X T hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, t + 2) p)
    (hq : RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) q)
    {γ : ExtOrd} (hγ : SelfVis (t + 2) γ)
    (hag : ∀ d, min (q (previousPrivateAt (build I X T hA hB hC t ht) d)) γ =
      min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      (∀ d, r (previousPrivateAt (build I X T hA hB hC t ht) d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  build_private I X T hA hB hC t ht p q γ hp hq hγ hag

/-- Literal donor readback, with all auxiliaries retained individually.
The endpoint includes bottom and top caps and literal-top prescriptions. -/
theorem donor_lift (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, t + 2) → ExtOrd}
    {q : (build I X T hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, t + 2) p)
    (hq : RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) q)
    {γ : ExtOrd} (hγ : SelfVis (t + 2) γ)
    (hag : ∀ d, min (q (previousDonorAt (build I X T hA hB hC t ht) d)) γ =
      min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      (∀ d, r (previousDonorAt (build I X T hA hB hC t ht) d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ :=
  build_donor I X T hA hB hC hsmall t ht p q γ hp hq hγ hag

/-- Grade three uses the closed all-cap recurrence, not just its active case. -/
theorem grade_three (hsmall : n + 1 < X.req.N) (ht : 3 ≤ A.card) :
    PrivateLowerLift (gradeThree I X T hA hB hC ht) ∧
      DonorLowerLift (gradeThree I X T hA hB hC ht) :=
  ⟨build_private I X T hA hB hC 1 ht, build_donor I X T hA hB hC hsmall 1 ht⟩

/-- Physical private supply at every installed height, with no ambient,
positive-cap, proper-prescription, or predecessor-lifting premise. -/
theorem private_bottom_supply (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.right.scheme.below (Finset.univ, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, t + 2) p) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      ∀ d, r (previousPrivateAt (build I X T hA hB hC t ht) d) = p d := by
  obtain ⟨r, hr, hread, _⟩ := private_lift I X T hA hB hC t ht hp
    (respectsBelow_bot _ _) (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, hread⟩

/-- Physical donor supply also covers heights at and above activation.
There the induction uses zero upper values and literal lower restoration,
not a nonexistent activated donor fibre. Literal top is allowed. -/
theorem donor_bottom_supply (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {p : I.left.scheme.below (Finset.univ, t + 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, t + 2) p) :
    ∃ r, RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2) r ∧
      ∀ d, r (previousDonorAt (build I X T hA hB hC t ht) d) = p d := by
  obtain ⟨r, hr, hread, _⟩ := donor_lift I X T hA hB hC hsmall t ht hp
    (respectsBelow_bot _ _) (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  exact ⟨r, hr, hread⟩

/-- A genuine following successor is supplied by the same induction. -/
theorem grade_four (hsmall : n + 1 < X.req.N) (ht : 4 ≤ A.card) :
    PrivateLowerLift (gradeFour I X T hA hB hC ht) ∧
      DonorLowerLift (gradeFour I X T hA hB hC ht) :=
  ⟨build_private I X T hA hB hC 2 ht, build_donor I X T hA hB hC hsmall 2 ht⟩

/-- Both original-face contracts at full height; no mixed-scope ledger or
whole-carrier bountifulness assertion is made here. -/
theorem full_height (hsmall : n + 1 < X.req.N) :
    PrivateLowerLift (build I X T hA hB hC (A.card - 2) (by omega)) ∧
      DonorLowerLift (build I X T hA hB hC (A.card - 2) (by omega)) :=
  ⟨build_private I X T hA hB hC _ _, build_donor I X T hA hB hC hsmall _ _⟩

end
end VaughtConjecture.Knight.GrowthPaddedOriginalInduction

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.GrowthPaddedCutTransport
section _Consolidated_016

/-! # Actual lower domains on a fixed installed growth carrier

Only occurrences and literal rows are transported. Independently selected
renderings at different grades are not identified.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedCutTransport
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedStepRows
open CoatomBoundaryExtension
noncomputable section
section Local
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

variable (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- No added owner lies below a strictly lower cutoff. -/
def stepEquiv (U : Finset ι × ℕ) (hu : U.2 ≤ k) :
    P.carrier.below U ≃ (successor P hk hnext).carrier.below U :=
  HighLayerBountiful.equiv P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext U (fun h => by have := h.2; omega)

theorem step_index (U : Finset ι × ℕ) (hu : U.2 ≤ k) (d : P.carrier.below U) :
    (successor P hk hnext).carrier.cell (stepEquiv P hk hnext U hu d).1 =
      P.carrier.cell d.1 :=
  HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d

theorem step_respects_iff (U : Finset ι × ℕ) (hu : U.2 ≤ k)
    (p : P.carrier.below U → ExtOrd) :
    RespectsSemanticsBelow P.rows U p ↔
      RespectsSemanticsBelow (successor P hk hnext).rows U
        (p ∘ (stepEquiv P hk hnext U hu).symm) :=
  SeparatedLayerFace.respects_iff P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X T hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) U
    (fun h => by have := h.2; omega) p

theorem step_lift {U V : Finset ι × ℕ} (h : GradedLe U V) (hv : V.2 ≤ k)
    (hl : CappedLift P.rows h) : CappedLift (successor P hk hnext).rows h :=
  SeparatedLayerFace.lift P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X T hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) h
    (fun h => by have := h.2; omega) hl

/-- Grade one is exactly the retained padded base, on every installed layer. -/
def baseEquiv : (base I X T hA hB hC).below (A, 1) ≃ P.carrier.below (A, 1) :=
  Equiv.ofBijective
    (fun d => ⟨P.baseMap d.1, by simpa only [P.base_index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (P.base_mono.injective (congrArg Subtype.val h)), by
      intro d
      rcases P.cases d.1 with ⟨b, hb⟩ | ⟨_, hg, _⟩
      · have hbm : GradedLe ((base I X T hA hB hC).cell b) (A, 1) := by
          simpa only [hb, P.base_index] using d.2
        exact ⟨⟨b, hbm⟩, Subtype.ext hb.symm⟩
      · have := d.2.2
        change 2 ≤ (P.carrier.cell d.1).2 at hg
        omega⟩

theorem base_index (d : (base I X T hA hB hC).below (A, 1)) :
    P.carrier.cell (baseEquiv P d).1 = (base I X T hA hB hC).cell d.1 :=
  P.base_index d.1

theorem baseEquiv_val (d : (base I X T hA hB hC).below (A, 1)) :
    (baseEquiv P d).1 = P.baseMap d.1 := rfl

theorem base_respects_iff (p : (base I X T hA hB hC).below (A, 1) → ExtOrd) :
    RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) p ↔
      RespectsSemanticsBelow P.rows (A, 1) (p ∘ (baseEquiv P).symm) := by
  apply respects_iff_of_equiv (baseEquiv P)
    (fun d => (congrArg Prod.snd (base_index P d)).symm)
    (fun d e => ?_) (fun c d _ => (P.base_row c.1 d).symm) p
  simp only [CellScheme.scope, base_index]

end Local

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The literal occurrence embedding through a finite suffix of installations. -/
def advanceMap (s : ℕ) (hs : s + 2 ≤ A.card) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      Cell (build I X T hA hB hC s hs).carrier →
      Cell (build I X T hA hB hC (s + u) hu).carrier
  | 0, _, d => d
  | u + 1, hu, d => old (build I X T hA hB hC (s + u) (by omega)) (by omega)
      (advanceMap s hs u (by omega) d)

theorem advance_index (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) (d : Cell (build I X T hA hB hC s hs).carrier) :
    (build I X T hA hB hC (s + u) hu).carrier.cell
      (advanceMap I X T hA hB hC s hs u hu d) =
        (build I X T hA hB hC s hs).carrier.cell d := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (ih (by omega))

theorem advance_order (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) :
    StrictMono (advanceMap I X T hA hB hC s hs u hu) := by
  induction u with
  | zero => exact strictMono_id
  | succ u ih => exact (SourceLayerCarrier.old_order _ _ _ _ _).comp (ih (by omega))

/-- The occurrence of every retained rung, shadow and original is the one
already named by the final carrier's base map. -/
theorem advance_baseMap (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card) (d : Cell (base I X T hA hB hC)) :
    advanceMap I X T hA hB hC s hs u hu
      ((build I X T hA hB hC s hs).baseMap d) =
        (build I X T hA hB hC (s + u) hu).baseMap d := by
  induction u with
  | zero => rfl
  | succ u ih => exact congrArg (old _ _) (ih (by omega))

/-- Entire inherited rows, including inherited high proper owners, remain literal. -/
theorem advance_row (s : ℕ) (hs : s + 2 ≤ A.card)
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC s hs).carrier)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell c)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu c)
      ⟨advanceMap I X T hA hB hC s hs u hu d.1, by
        rw [advance_index, advance_index]; exact d.2⟩ =
      (build I X T hA hB hC s hs).rows.E c d := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (inherited_row (build I X T hA hB hC (s + u) (by omega))
      (by omega) (by omega) (advanceMap I X T hA hB hC s hs u (by omega) c)
      ⟨advanceMap I X T hA hB hC s hs u (by omega) d.1, by
        rw [advance_index, advance_index]; exact d.2⟩).trans (ih (by omega))

/-- Exact lower domain of an earlier layer inside one fixed later carrier. -/
def advanceEquiv (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      (build I X T hA hB hC s hs).carrier.below U ≃
      (build I X T hA hB hC (s + u) hu).carrier.below U
  | 0, _ => Equiv.refl _
  | u + 1, hu => (advanceEquiv s hs U hU u (by omega)).trans
      (stepEquiv (build I X T hA hB hC (s + u) (by omega)) (by omega)
        (by omega) U (by omega))

theorem advanceEquiv_val (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (d : (build I X T hA hB hC s hs).carrier.below U) :
    (advanceEquiv I X T hA hB hC s hs U hU u hu d).1 =
      advanceMap I X T hA hB hC s hs u hu d.1 := by
  induction u with
  | zero => rfl
  | succ u ih => exact congrArg (old _ _) (ih (by omega))

theorem advance_respects_iff (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (p : (build I X T hA hB hC s hs).carrier.below U → ExtOrd) :
    RespectsSemanticsBelow (build I X T hA hB hC s hs).rows U p ↔
      RespectsSemanticsBelow (build I X T hA hB hC (s + u) hu).rows U
        (p ∘ (advanceEquiv I X T hA hB hC s hs U hU u hu).symm) := by
  induction u with
  | zero => rfl
  | succ u ih =>
    exact (ih (by omega)).trans
      (step_respects_iff (build I X T hA hB hC (s + u) (by omega))
        (by omega) (by omega) U (by omega) _)

/-- Literal rows on the exact lower-domain equivalence, not just equivalent
lawfulness or equality of selected numerical readings. -/
theorem advanceEquiv_row (s : ℕ) (hs : s + 2 ≤ A.card)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (c : (build I X T hA hB hC s hs).carrier.below U)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell c.1))
    (hd : GradedLe
      ((build I X T hA hB hC (s + u) hu).carrier.cell
        (advanceEquiv I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩).1)
      ((build I X T hA hB hC (s + u) hu).carrier.cell
        (advanceEquiv I X T hA hB hC s hs U hU u hu c).1)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceEquiv I X T hA hB hC s hs U hU u hu c).1
      ⟨(advanceEquiv I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩).1, hd⟩ =
      (build I X T hA hB hC s hs).rows.E c.1 d :=
  ((build I X T hA hB hC (s + u) hu).rows.E_congr'
    (advanceEquiv_val I X T hA hB hC s hs U hU u hu c)
    (advanceEquiv_val I X T hA hB hC s hs U hU u hu ⟨d.1, d.2.trans c.2⟩)).trans
    (advance_row I X T hA hB hC s hs u hu c.1 d)

/-- Direct earlier-to-final producer. At cutoff j ≥ 2, choose s = j-2.
Grade one is supplied separately by baseEquiv on the same final layer. -/
theorem exists_earlier_transport (s t : ℕ) (ht : t + 2 ≤ A.card) (hst : s ≤ t)
    (U : Finset ι × ℕ) (hU : U.2 ≤ s + 2) :
    ∃ e : (build I X T hA hB hC s (by omega)).carrier.below U ≃
        (build I X T hA hB hC t ht).carrier.below U,
      (∀ d, (build I X T hA hB hC t ht).carrier.cell (e d).1 =
        (build I X T hA hB hC s (by omega)).carrier.cell d.1) ∧
      (∀ p, RespectsSemanticsBelow (build I X T hA hB hC s (by omega)).rows U p ↔
        RespectsSemanticsBelow (build I X T hA hB hC t ht).rows U (p ∘ e.symm)) := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le hst
  refine ⟨advanceEquiv I X T hA hB hC s (by omega) U hU u ht, ?_, ?_⟩
  · intro d
    rw [advanceEquiv_val, advance_index]
  · exact advance_respects_iff I X T hA hB hC s (by omega) U hU u ht

end
end VaughtConjecture.Knight.GrowthPaddedCutTransport

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.GrowthPaddedLayerFaces
section _Consolidated_017

/-! # Literal original faces of every installed growth layer

The geometric argument follows LowOnlyPaddedStepFaces, with actual growth
occurrences and rows. No selected-rendering equality or LOW fibre is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedLayerFaces
open Transform Value ExtOrd Growth GrowthOrderedBase
open GrowthPaddedContract AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

/-- Literal faces survive the entire installed tower, not just its field readings. -/
def layerFace {S : Finset ι} {E : CellScheme S} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ S) :
    ExactSemanticFace oldRows P.rows := by
  let L := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (GrowthOrderedBase.proper I hB hC)) I.rows (baseRows I X T hA hB hC)
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (field I) (GrowthHigherSources.fields X 1) (GrowthOrderedBase.proper I hB hC)) G hT
  exact {
    map := L.map.trans ⟨P.baseMap, P.base_mono.injective⟩
    index := fun d => (P.base_index _).trans (L.index d)
    exhaustive := fun z hz => by
      rcases P.cases z with ⟨d, rfl⟩ | ⟨hs, _, _⟩
      · obtain ⟨c, rfl⟩ := L.exhaustive d (by
          change (P.carrier.cell (P.baseMap d)).1 ⊆ S at hz
          rwa [P.base_index] at hz)
        exact ⟨c, rfl⟩
      · exact False.elim (hT (hs ▸ hz))
    row := fun c d => (P.base_row (L.map c)
      ⟨L.map d.1, by rw [L.index, L.index]; exact d.2⟩).trans (L.row c d) }

def privateFace : ExactSemanticFace I.rightRows P.rows :=
  layerFace P I.rightFace hC.not_ge

def donorFace : ExactSemanticFace I.leftRows P.rows :=
  layerFace P I.leftFace hB.not_ge

theorem private_map (d : Cell I.right.scheme) :
    (privateFace P).map d =
      P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.rightFace.map d)) := rfl

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace P).map d =
      P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d)) := rfl

theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift P.rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace P).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace P).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

section FullFace
variable {κ : Type*} [DecidableEq κ] {U V : Finset κ} {a : ℕ}
  (S : SemScheme a) (e : Fin a ↪ κ) (he : Finset.univ.image e = V)
  {D : CellScheme U} {sem : Semantics D}
  (G : ExactSemanticFace (PointImageSemantics.rows S.scheme e he S.rows) sem)

/-- Literal full original face at a nominal cutoff, even above its arity. -/
def fullEquiv (j : ℕ) : S.scheme.below (Finset.univ, j) ≃ D.below (V, j) :=
  (show S.scheme.below (Finset.univ, j) ≃
      (AmalgamatedBoundary.pointImage S.scheme e he).below (V, j) from {
    toFun := fun d => ⟨d.1,
      (Finset.image_subset_image (Finset.subset_univ _)).trans he.subset, d.2.2⟩
    invFun := fun d => ⟨d.1, Finset.subset_univ _, d.2.2⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }).trans (G.belowEquiv (V, j) (Finset.Subset.refl _))

theorem full_respects_iff (j : ℕ) (q : D.below (V, j) → ExtOrd) :
    RespectsSemanticsBelow sem (V, j) q ↔
      RespectsSemanticsBelow S.rows (Finset.univ, j) (q ∘ fullEquiv S e he G j) := by
  have h := respects_iff_of_equiv (sem' := S.rows) (sem := sem)
    (fullEquiv S e he G j) (fun d => (congrArg Prod.snd (G.index d.1)).symm)
    (fun d f => ?_) (fun c d _ => ?_) (q ∘ fullEquiv S e he G j)
  · simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm
  · change S.scheme.scope d.1 ⊆ S.scheme.scope f.1 ↔
      D.scope (G.map d.1) ⊆ D.scope (G.map f.1)
    change (S.scheme.cell d.1).1 ⊆ (S.scheme.cell f.1).1 ↔
      (D.cell (G.map d.1)).1 ⊆ (D.cell (G.map f.1)).1
    rw [G.index d.1, G.index f.1]
    exact (Finset.image_subset_image_iff e.injective).symm
  · exact (G.row c.1 (PointImageSemantics.belowEquiv S.scheme e he c.1 d)).symm
end FullFace

end
end VaughtConjecture.Knight.GrowthPaddedLayerFaces

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.GrowthPaddedAllCutoff
section _Consolidated_018

/-! # Original-face lifting at all cutoffs on one fixed growth carrier

The native-height lifts transport through literal later installations. Proper
subface prescriptions are first extended inside their original legal scheme.
No mixed-prescription lifting or whole-carrier bountifulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedAllCutoff
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedLayerFaces
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section
section Layer
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

theorem native_private (hl : GrowthPaddedStepPrivateLift.PrivateLowerLift P) :
    CappedLift P.rows (show GradedLe (C, k) (A, k) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P) k
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k) (A, k) from ⟨hC.subset, le_rfl⟩) (e d) =
      GrowthPaddedStepPrivateLift.previousPrivateAt P d := rfl
  obtain ⟨r, hr, hread, hcap⟩ := hl (p ∘ e) q γ
    ((full_respects_iff I.right I.placeRight I.imageRight (privateFace P) k p).mp hp)
    hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

theorem native_donor (hl : GrowthPaddedStepDonorLift.DonorLowerLift P) :
    CappedLift P.rows (show GradedLe (B, k) (A, k) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P) k
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k) (A, k) from ⟨hB.subset, le_rfl⟩) (e d) =
      GrowthPaddedStepDonorLift.previousDonorAt P d := rfl
  obtain ⟨r, hr, hread, hcap⟩ := hl (p ∘ e) q γ
    ((full_respects_iff I.left I.placeLeft I.imageLeft (donorFace P) k p).mp hp)
    hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

/-- Every installed layer has exactly the checked padded grade-one lift. -/
theorem private_one :
    CappedLift P.rows (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P) 1
  let b := GrowthPaddedCutTransport.baseEquiv P
  have hq' : RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) (q ∘ b) := by
    apply (GrowthPaddedCutTransport.base_respects_iff P _).mpr
    simpa only [b, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := GrowthOrderedBase.private_lift I X T
    (by omega) hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight (privateFace P) 1 p).mp hp)
    hq' hγ (fun d => hag (e d))
  refine ⟨r ∘ b.symm, (GrowthPaddedCutTransport.base_respects_iff P r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (b.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := e.surjective d
    have hid : CellScheme.below.mono
        (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) (e x) =
        b (GrowthOrderedBase.privateAt I X (by omega) x) := rfl
    rw [Function.comp_apply, hid, Equiv.symm_apply_apply]
    exact hread x

theorem donor_one (hsmall : n + 1 < X.req.N) :
    CappedLift P.rows (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P) 1
  let b := GrowthPaddedCutTransport.baseEquiv P
  have hq' : RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) (q ∘ b) := by
    apply (GrowthPaddedCutTransport.base_respects_iff P _).mpr
    simpa only [b, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := GrowthOrderedBase.donor_lift_of_arity I X T
    (by omega) hB hC hsmall
    ((full_respects_iff I.left I.placeLeft I.imageLeft (donorFace P) 1 p).mp hp)
    hq' hγ (fun d => hag (e d))
  refine ⟨r ∘ b.symm, (GrowthPaddedCutTransport.base_respects_iff P r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (b.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := e.surjective d
    have hid : CellScheme.below.mono
        (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) (e x) =
        b (GrowthOrderedBase.donorAt I X (by omega) x) := rfl
    rw [Function.comp_apply, hid, Equiv.symm_apply_apply]
    exact hread x
end Layer

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Every positive cutoff on one fixed built carrier; all external caps. -/
theorem private_clause (t : ℕ) (ht : t + 2 ≤ A.card)
    (j : ℕ) (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (C, j) (A, j) from ⟨hC.subset, le_rfl⟩) := by
  induction t with
  | zero =>
    have he : j = 1 ∨ j = 2 := by omega
    rcases he with rfl | rfl
    · exact private_one _
    · exact native_private _ (GrowthPaddedOriginalInduction.build_private I X T hA hB hC 0 ht)
  | succ t ih =>
    by_cases he : j = t + 1 + 2
    · subst j
      exact native_private _ (GrowthPaddedOriginalInduction.build_private I X T hA hB hC _ ht)
    · exact GrowthPaddedCutTransport.step_lift (build I X T hA hB hC t (by omega))
        (by omega) (by omega) _ (by omega) (ih (by omega) (by omega))

/-- Strict donor arity suffices at every cutoff, including activated heights. -/
theorem donor_clause (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    (j : ℕ) (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (B, j) (A, j) from ⟨hB.subset, le_rfl⟩) := by
  induction t with
  | zero =>
    have he : j = 1 ∨ j = 2 := by omega
    rcases he with rfl | rfl
    · exact donor_one _ hsmall
    · exact native_donor _
        (GrowthPaddedOriginalInduction.build_donor I X T hA hB hC hsmall 0 ht)
  | succ t ih =>
    by_cases he : j = t + 1 + 2
    · subst j
      exact native_donor _
        (GrowthPaddedOriginalInduction.build_donor I X T hA hB hC hsmall _ ht)
    · exact GrowthPaddedCutTransport.step_lift (build I X T hA hB hC t (by omega))
        (by omega) (by omega) _ (by omega) (ih (by omega) (by omega))

/-- A private-contained subface is extended inside the original legal scheme
against the restricted actual ambient before the full private lift is used. -/
theorem private_subface (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hSC : S ⊆ C) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (S, i) (A, j) from ⟨hSC.trans hC.subset, hij⟩) := by
  have hCi : (C, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, (Plan.mem_gradedPlan.mp hS).2.1,
      (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hSC)⟩
  have hl := (inherited_lift (build I X T hA hB hC t ht) hS hCi
    (show GradedLe (S, i) (C, i) from ⟨hSC, le_rfl⟩)
    (Or.inr (Finset.Subset.refl _))).comp
      (private_clause I X T hA hB hC t ht i (Plan.mem_gradedPlan.mp hS).2.1 (hij.trans hj))
  exact hl.raise_target (h := hSC.trans hC.subset) hij

/-- The donor direction uses its own constructed lifts; the asymmetric
growth admission is not exchanged with the private family. -/
theorem donor_subface (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hSB : S ⊆ B) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (S, i) (A, j) from ⟨hSB.trans hB.subset, hij⟩) := by
  have hBi : (B, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, (Plan.mem_gradedPlan.mp hS).2.1,
      (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hSB)⟩
  have hl := (inherited_lift (build I X T hA hB hC t ht) hS hBi
    (show GradedLe (S, i) (B, i) from ⟨hSB, le_rfl⟩)
    (Or.inl (Finset.Subset.refl _))).comp
      (donor_clause I X T hA hB hC hsmall t ht i (Plan.mem_gradedPlan.mp hS).2.1
        (hij.trans hj))
  exact hl.raise_target (h := hSB.trans hB.subset) hij

/-- Exactly the original-contained pair fragment. There is no mixed-source
clause and no assertion of TargetGradeLifting.Through. -/
theorem lift (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V)
    (hcase : (V.1 ⊆ B ∨ V.1 ⊆ C) ∨
      (V.1 = A ∧ V.2 ≤ t + 2 ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (build I X T hA hB hC t ht).rows h := by
  rcases hcase with ho | ⟨hf, hj, ho⟩
  · exact inherited_lift _ hU hV h ho
  · rcases U with ⟨S, i⟩
    rcases V with ⟨V, j⟩
    dsimp only at hf hj ho
    subst V
    rcases ho with hb | hc
    · exact donor_subface I X T hA hB hC hsmall t ht hU hb h.2 hj
    · exact private_subface I X T hA hB hC t ht hU hc h.2 hj

/-- Acceptance endpoint on the final full-height carrier. The entire lawful
subface prescription, including invisible values and top above the cap, is
retained; cap equality quantifies over every actual target occurrence. -/
theorem full_height (hsmall : n + 1 < X.req.N)
    {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R) (h : GradedLe U V)
    (hcase : (V.1 ⊆ B ∨ V.1 ⊆ C) ∨ (V.1 = A ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (build I X T hA hB hC (A.card - 2) (by omega)).rows h := by
  apply lift I X T hA hB hC hsmall _ _ hU hV h
  rcases hcase with ho | ⟨hf, ho⟩
  · exact Or.inl ho
  · refine Or.inr ⟨hf, ?_, ho⟩
    have hg := (Plan.mem_gradedPlan.mp hV).2.2
    rw [hf] at hg
    omega

/-- Expanded acceptance test: a genuinely lower target cutoff on the final
full-height carrier, arbitrary original-contained subface input and all caps.
No bound is imposed on prescribed values above the cap, and top is allowed. -/
theorem lower_cutoff (hsmall : n + 1 < X.req.N)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hface : S ⊆ B ∨ S ⊆ C) (hij : i ≤ j) (hj : j < A.card)
    {p : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (S, i) → ExtOrd}
    {q : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow
      (build I X T hA hB hC (A.card - 2) (by omega)).rows (S, i) p)
    (hq : RespectsSemanticsBelow
      (build I X T hA hB hC (A.card - 2) (by omega)).rows (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (S, i) (A, j) from
        ⟨hface.elim (fun h => h.trans hB.subset) (fun h => h.trans hC.subset), hij⟩) d)) γ =
      min (p d) γ) :
    ∃ r : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (A, j) → ExtOrd,
      RespectsSemanticsBelow
        (build I X T hA hB hC (A.card - 2) (by omega)).rows (A, j) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono
        (show GradedLe (S, i) (A, j) from
          ⟨hface.elim (fun h => h.trans hB.subset) (fun h => h.trans hC.subset), hij⟩) d) =
        p d := by
  apply full_height I X T hA hB hC hsmall hS
    (Plan.mem_gradedPlan.mpr ⟨I.isPlan.domain_mem,
      (Plan.mem_gradedPlan.mp hS).2.1.trans_le hij, hj.le⟩) _
    (Or.inr ⟨rfl, hface⟩) p q γ hp hq hγ hag

end
end VaughtConjecture.Knight.GrowthPaddedAllCutoff

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.GrowthPaddedNativeRows
section _Consolidated_019

/-! # Native higher-owner columns on the installed growth tower

The catalogue member at the owner's birth determines its entire padded table.
These are native row identities, not recognition assumptions or equalities
between independently selected renderings. The shadow maximum calculation
follows the grade-two calculation in V-C's GrowthLeafRecognition.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedNativeRows
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- An actual leaf in its native build. -/
def owner : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) →
    Cell (build I X T hA hB hC t ht).carrier
  | 0, _, a => GrowthPaddedSuccessor.leaf I X T hA hB hC a
  | t + 1, _, a => (GrowthPaddedStepRows.controller
      (build I X T hA hB hC t (by omega)) (by omega) a).1

def source : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) →
    Cell (build I X T hA hB hC t ht).carrier → ExtOrd
  | 0, _, a => GrowthPaddedSuccessor.source I X T hA hB hC a
  | t + 1, _, a => GrowthPaddedStepRows.source
      (build I X T hA hB hC t (by omega)) (by omega) (by omega) a

def anchor : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) → Catalogue X 1
  | 0, _, a => GrowthPaddedSuccessor.baseAnchor X a
  | t + 1, _, a => GrowthPaddedStepSupply.birth
      (build I X T hA hB hC t (by omega)) a

def ceiling (t : ℕ) : ExtOrd := CanonicalFieldLayer.ceiling (t + 2)
  (Field I.right.scheme I.left.scheme)

theorem owner_index (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    (build I X T hA hB hC t ht).carrier.cell (owner I X T hA hB hC t ht a) =
      (A, t + 2) := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.leaf_index I X T hA hB hC a
  | succ t => exact (GrowthPaddedStepRows.controller _ _ a).2

theorem owner_row (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell (owner I X T hA hB hC t ht a))) :
    (build I X T hA hB hC t ht).rows.E (owner I X T hA hB hC t ht a) d =
      source I X T hA hB hC t ht a d.1 := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.leaf_row I X T hA hB hC a d
  | succ t => exact ScopedSourcePrefixLayer.Data.row_new _ _ d

theorem anchor_ranks (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a) f =
      LadderScalarRendering.fieldRank (fields X (t + 2) a) f := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.baseAnchor_ranks X a f
  | succ t => exact GrowthPaddedStepSupply.birth_ranks _ a f

/-- The complete table, including unused ranks and every foreign shadow. -/
theorem source_base (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell (base I X T hA hB hC)) :
    source I X T hA hB hC t ht a ((build I X T hA hB hC t ht).baseMap d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (anchor I X T hA hB hC t ht a)
        (fields X (t + 2) a) (ceiling I t) d := by
  cases t with
  | zero => exact LadderWeightedSuccessor.Input.source_old _ a d
  | succ t => exact GrowthPaddedStepSupply.source_base _ _ _ a d

theorem source_bound (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell (build I X T hA hB hC t ht).carrier) :
    source I X T hA hB hC t ht a d ≤ ceiling I t := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_bound I X T hA hB hC a d
  | succ t => exact GrowthPaddedStepRows.source_bound _ _ _ a d

theorem source_diagonal (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    source I X T hA hB hC t ht a (owner I X T hA hB hC t ht a) =
      ceiling I t := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_ceiling I X T hA hB hC a
  | succ t => exact ScopedSourcePrefixLayer.Data.profile_diagonal _ _

theorem source_lawful (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2)
      (fun d => source I X T hA hB hC t ht a d.1) := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_lawful I X T hA hB hC a
  | succ t => exact GrowthPaddedStepRows.source_lawful _ _ _ a

theorem source_original (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell I.boundary) :
    source I X T hA hB hC t ht a ((build I X T hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)) =
        fields X (t + 2) a (field I d) := by
  rw [source_base]
  exact RelativeLadderLayer.renderWith_old _ _ _ _ _ _ _ (anchor_ranks I X T hA hB hC t ht a) d

abbrev ladder (t : ℕ) (ht : t + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :=
  (build I X T hA hB hC t ht).baseMap
    (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)

theorem ladder_index (t : ℕ) (ht : t + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).carrier.cell (ladder I X T hA hB hC t ht v) = (A, 1) := by
  rw [ladder, Layer.base_index, RelativeLadderLayer.added_index]

theorem source_ladder (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht v) =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC t ht a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (t + 2) a))
          (ceiling I t)) v := by
  rw [ladder, source_base]
  change RelativeLadderLayer.image _ _ _ _ _ _ (RelativeLadderLayer.added _ _ v) = _
  rw [RelativeLadderLayer.image, RelativeLadderLayer.rankIndex_added]
  rfl

theorem source_shadow_birth (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht
      (SupportLadderRows.shadow (anchor I X T hA hB hC t ht a) f)) =
        fields X (t + 2) a f := by
  rw [source_ladder, SupportLadderRows.image]
  have he : SupportLadderRows.index (H := RelativeLadderLayer.rungs
      (X := Field I.right.scheme I.left.scheme)) (RelativeLadderLayer.ranks (fields X 1))
      (anchor I X T hA hB hC t ht a)
      (SupportLadderRows.shadow (anchor I X T hA hB hC t ht a) f) =
        RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a) f := by
    change min (FiniteProfileControllers.cut _
      (RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a))
      (RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a))) _ = _
    rw [FiniteProfileControllers.cut_refl]
    exact min_eq_right (le_of_lt (RelativeLadderLayer.rank_bound _ _ _))
  unfold ceiling
  rw [he, anchor_ranks, LadderScalarRendering.field_readback]

/-- Complete fields, including hidden/future fields, are actual shadow maxima. -/
theorem source_shadow_sup (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    (Finset.univ : Finset (Catalogue X 1)).sup (fun b =>
      source I X T hA hB hC t ht a
        (ladder I X T hA hB hC t ht (SupportLadderRows.shadow b f))) =
          fields X (t + 2) a f := by
  classical
  have he := SupportLadderRows.readout_image
    (H := RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme))
    (fun b f => le_of_lt (RelativeLadderLayer.rank_bound (fields X 1) b f))
    (anchor I X T hA hB hC t ht a)
    (LadderScalarRendering.level_mono (LadderScalarRendering.values_bound (anchor_bound X a))) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1))
    from Subsingleton.elim _ _] at he
  simp only [source_ladder]
  unfold ceiling
  rw [he, anchor_ranks, LadderScalarRendering.field_readback]

theorem source_spare (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht
      (SupportLadderRows.leaf (by exact Nat.succ_pos _) (anchor I X T hA hB hC t ht a))) =
        ceiling I t := by
  rw [source_ladder, SupportLadderRows.image]
  have he := SupportLadderRows.index_leaf (profile := RelativeLadderLayer.ranks (fields X 1))
    (show 0 < RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme)
      from Nat.succ_pos _) (anchor I X T hA hB hC t ht a) (anchor I X T hA hB hC t ht a)
  rw [FiniteProfileControllers.cut_refl] at he
  exact (congrArg (LadderScalarRendering.level
    (LadderScalarRendering.values (fields X (t + 2) a)) (ceiling I t)) he).trans (by
    rw [LadderScalarRendering.level]
    apply ite_eq_left
    exact lt_of_le_of_lt (LadderScalarRendering.values_card_le (fields X (t + 2) a))
      (Nat.lt_succ_self _))

/-- Every earlier grade has a real ceiling occurrence in this native row.
The lower renderer is invoked with this row's fixed outer grid and ceiling. -/
theorem source_ceiling_at (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (i : ℕ) (hi : 1 ≤ i) (hit : i ≤ t + 2) :
    ∃ c : Cell (build I X T hA hB hC t ht).carrier,
      (build I X T hA hB hC t ht).carrier.cell c = (A, i) ∧
        source I X T hA hB hC t ht a c = ceiling I t := by
  by_cases he : i = t + 2
  · subst i
    exact ⟨_, owner_index I X T hA hB hC t ht a, source_diagonal I X T hA hB hC t ht a⟩
  cases t with
  | zero =>
    have hie : i = 1 := by omega
    subst i
    exact ⟨_, ladder_index I X T hA hB hC 0 ht _, source_spare I X T hA hB hC 0 ht a⟩
  | succ t =>
    let P := build I X T hA hB hC t (by omega)
    obtain ⟨c, hc, hv⟩ := P.ceiling_at (Nat.le_succ (t + 2))
      (state X a) (state_admitted X a) (state_proper X a)
      (G := GrowthPaddedStepRows.grid P) (H := GrowthPaddedStepRows.ceiling P)
      (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ _))
      ((PairedSlotComparison.sourceGrid_visible
        (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _))
      (fun f => by rw [state_profile]; exact anchor_bound X a f) i hi (by omega)
    refine ⟨GrowthPaddedStepRows.old P (by omega) c,
      (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans hc, ?_⟩
    change GrowthPaddedStepRows.source P _ _ a (GrowthPaddedStepRows.old P _ c) = _
    rw [GrowthPaddedStepRows.source_old]
    exact hv

end
end VaughtConjecture.Knight.GrowthPaddedNativeRows

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.GrowthPaddedOwnerProvenance
section _Consolidated_020

/-! # Birth provenance for every inherited higher growth owner

The producer exhausts the actual installed inventory. Its returned maps preserve
occurrence order, every base coordinate, and the owner's entire native row.
No provenance or hidden-completion hypothesis is supplied by the caller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOwnerProvenance
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedNativeRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Constructed birth data for an actual owner on a fixed final carrier. -/
structure Origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier) where
  birth : ℕ
  birth_le : birth ≤ t
  height : birth + 2 ≤ A.card
  member : Catalogue X (birth + 2)
  map : Cell (build I X T hA hB hC birth height).carrier →
    Cell (build I X T hA hB hC t ht).carrier
  order : StrictMono map
  index : ∀ d, (build I X T hA hB hC t ht).carrier.cell (map d) =
    (build I X T hA hB hC birth height).carrier.cell d
  base : ∀ d, map ((build I X T hA hB hC birth height).baseMap d) =
    (build I X T hA hB hC t ht).baseMap d
  occurrence : map (owner I X T hA hB hC birth height member) = c
  domain : (build I X T hA hB hC birth height).carrier.below
      ((build I X T hA hB hC birth height).carrier.cell
        (owner I X T hA hB hC birth height member)) ≃
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c)
  domain_val : ∀ d, (domain d).1 = map d.1
  row : ∀ d, (build I X T hA hB hC t ht).rows.E c (domain d) =
    source I X T hA hB hC birth height member d.1

def native (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    Origin I X T hA hB hC t ht (owner I X T hA hB hC t ht a) where
  birth := t
  birth_le := le_rfl
  height := ht
  member := a
  map := id
  order := strictMono_id
  index _ := rfl
  base _ := rfl
  occurrence := rfl
  domain := Equiv.refl _
  domain_val _ := rfl
  row := owner_row I X T hA hB hC t ht a

def inherit (t : ℕ) (ht : (t + 1) + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t (by omega)).carrier)
    (O : Origin I X T hA hB hC t (by omega) c) :
    Origin I X T hA hB hC (t + 1) ht
      (GrowthPaddedStepRows.old (build I X T hA hB hC t (by omega)) (by omega) c) where
  birth := O.birth
  birth_le := O.birth_le.trans (Nat.le_succ t)
  height := O.height
  member := O.member
  map d := GrowthPaddedStepRows.old (build I X T hA hB hC t (by omega)) (by omega) (O.map d)
  order := (SourceLayerCarrier.old_order _ _ _ (Nat.succ_pos _) (by omega)).comp O.order
  index d := (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (O.index d)
  base d := congrArg (GrowthPaddedStepRows.old _ _) (O.base d)
  occurrence := congrArg (GrowthPaddedStepRows.old _ _) O.occurrence
  domain := O.domain.trans (GrowthPaddedStepRows.ownerEquiv
    (build I X T hA hB hC t (by omega)) (by omega) (by omega) c)
  domain_val d := congrArg (GrowthPaddedStepRows.old _ _) (O.domain_val d)
  row d := (GrowthPaddedStepRows.inherited_row
    (build I X T hA hB hC t (by omega)) (by omega) (by omega) c (O.domain d)).trans (O.row d)

/-- Exhaustive actual-owner provenance, including every inherited layer. -/
theorem exists_origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c) :
    Nonempty (Origin I X T hA hB hC t ht c) := by
  induction t with
  | zero =>
    rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
    · have hi : (build I X T hA hB hC 0 ht).carrier.cell
          (GrowthPaddedSuccessor.old I X T hA hB hC d) =
          (base I X T hA hB hC).cell d :=
        SourceLayerCarrier.cell_toCell _ _ _ _ _ _
      have hs : (base I X T hA hB hC).scope d = A :=
        (congrArg Prod.fst hi).symm.trans hc
      have he := base_full_grade I X T hA hB hC d hs
      have hh : 2 ≤ (base I X T hA hB hC).grade d :=
        hg.trans_eq (congrArg Prod.snd hi)
      omega
    · exact ⟨native I X T hA hB hC 0 ht a⟩
  | succ t ih =>
    let P := build I X T hA hB hC t (by omega)
    obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration P.carrier
      (Catalogue X (t + 2 + 1)) (t + 2 + 1) (Nat.succ_pos _) (by omega)).surjective c
    change SourceLayerCarrier.toCell _ _ _ _ _ x = c at hx
    rcases x with d | a
    · rw [← hx] at hc hg ⊢
      have hi : (build I X T hA hB hC (t + 1) ht).carrier.cell
          (SourceLayerCarrier.toCell P.carrier (Catalogue X (t + 2 + 1))
            (t + 2 + 1) (Nat.succ_pos _) (by omega) (.inl d)) = P.carrier.cell d :=
        SourceLayerCarrier.cell_toCell _ _ _ _ _ _
      obtain ⟨O⟩ := ih (by omega) d ((congrArg Prod.fst hi).symm.trans hc)
        (hg.trans_eq (congrArg Prod.snd hi))
      exact ⟨inherit I X T hA hB hC t ht d O⟩
    · rw [← hx]
      exact ⟨native I X T hA hB hC (t + 1) ht a⟩

/-- Canonical chosen provenance, constructed from the actual inventory. -/
def origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c) :
    Origin I X T hA hB hC t ht c :=
  Classical.choice (exists_origin I X T hA hB hC t ht c hc hg)

/-- Arbitrary actual higher owner, arbitrary argument in its entire final
domain: the native source is recovered without supplied provenance. -/
theorem row_of_owner (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c)
    (d : (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c)) :
    let O := origin I X T hA hB hC t ht c hc hg
    (build I X T hA hB hC t ht).rows.E c d =
      source I X T hA hB hC O.birth O.height O.member (O.domain.symm d).1 := by
  dsimp only
  let O := origin I X T hA hB hC t ht c hc hg
  exact (congrArg ((build I X T hA hB hC t ht).rows.E c)
    (O.domain.apply_symm_apply d)).symm.trans (O.row (O.domain.symm d))

namespace Origin
variable {I X T hA hB hC} {t : ℕ} {ht : t + 2 ≤ A.card}
  {c : Cell (build I X T hA hB hC t ht).carrier}
  (O : Origin I X T hA hB hC t ht c)

theorem owner_index : (build I X T hA hB hC t ht).carrier.cell c = (A, O.birth + 2) :=
  (congrArg _ O.occurrence).symm.trans ((O.index _).trans
    (GrowthPaddedNativeRows.owner_index I X T hA hB hC O.birth O.height O.member))

theorem row_bound (d : (build I X T hA hB hC t ht).carrier.below
    ((build I X T hA hB hC t ht).carrier.cell c)) :
    (build I X T hA hB hC t ht).rows.E c d ≤ ceiling I O.birth := by
  have he := O.row (O.domain.symm d)
  rw [O.domain.apply_symm_apply] at he
  exact he.le.trans (source_bound I X T hA hB hC O.birth O.height O.member _)

theorem row_diagonal :
    (build I X T hA hB hC t ht).rows.E c ⟨c, GradedLe.refl _⟩ =
      ceiling I O.birth := by
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨owner I X T hA hB hC O.birth O.height O.member, GradedLe.refl _⟩
  have he : O.domain e = ⟨c, GradedLe.refl _⟩ :=
    Subtype.ext ((O.domain_val e).trans O.occurrence)
  exact (congrArg ((build I X T hA hB hC t ht).rows.E c) he).symm.trans
    ((O.row e).trans (source_diagonal I X T hA hB hC O.birth O.height O.member))

/-- An actual base occurrence in this inherited owner's domain. -/
def baseArgument (d : Cell (GrowthPaddedContract.base I X T hA hB hC))
    (hd : GradedLe ((GrowthPaddedContract.base I X T hA hB hC).cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c) :=
  ⟨(build I X T hA hB hC t ht).baseMap d, by rw [Layer.base_index, O.owner_index]; exact hd⟩

theorem row_base_source (d : Cell (GrowthPaddedContract.base I X T hA hB hC))
    (hd : GradedLe ((GrowthPaddedContract.base I X T hA hB hC).cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).rows.E c (O.baseArgument d hd) =
      source I X T hA hB hC O.birth O.height O.member
        ((build I X T hA hB hC O.birth O.height).baseMap d) := by
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨(build I X T hA hB hC O.birth O.height).baseMap d, by
      rw [Layer.base_index, GrowthPaddedNativeRows.owner_index]; exact hd⟩
  have he : O.domain e = O.baseArgument d hd := Subtype.ext
    ((O.domain_val e).trans (O.base d))
  rw [← he, O.row]

/-- Present original fields are literal numerical columns. The membership
premise only asserts presence; absent future fields use the shadow theorem. -/
theorem row_original (d : Cell I.boundary)
    (hd : GradedLe (I.boundary.cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).rows.E c
      (O.baseArgument (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)
        (by simpa only [RelativeLadderLayer.old_index] using hd)) =
      fields X (O.birth + 2) O.member (field I d) := by
  rw [row_base_source, source_original]

def ladderArgument (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c) :=
  O.baseArgument (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)
    (by rw [RelativeLadderLayer.added_index]; exact ⟨le_rfl, by omega⟩)

theorem row_ladder_source (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).rows.E c (O.ladderArgument v) =
      source I X T hA hB hC O.birth O.height O.member
        (ladder I X T hA hB hC O.birth O.height v) :=
  O.row_base_source _ _

/-- The full rank table, not merely represented-field readouts. -/
theorem row_ladder (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).rows.E c (O.ladderArgument v) =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC O.birth O.height O.member)
        (LadderScalarRendering.level
          (LadderScalarRendering.values (fields X (O.birth + 2) O.member))
          (ceiling I O.birth)) v := by
  rw [O.row_ladder_source, source_ladder]

theorem row_shadow_sup (f : Field I.right.scheme I.left.scheme) :
    (Finset.univ : Finset (Catalogue X 1)).sup
      (fun b => (build I X T hA hB hC t ht).rows.E c
        (O.ladderArgument (SupportLadderRows.shadow b f))) =
      fields X (O.birth + 2) O.member f := by
  simp only [O.row_ladder_source]
  exact source_shadow_sup I X T hA hB hC O.birth O.height O.member f

theorem row_spare :
    (build I X T hA hB hC t ht).rows.E c
      (O.ladderArgument (SupportLadderRows.leaf (by exact Nat.succ_pos _)
        (anchor I X T hA hB hC O.birth O.height O.member))) = ceiling I O.birth := by
  rw [O.row_ladder_source]
  exact source_spare I X T hA hB hC O.birth O.height O.member

theorem row_ceiling_at (i : ℕ) (hi : 1 ≤ i) (hib : i ≤ O.birth + 2) :
    ∃ d : (build I X T hA hB hC t ht).carrier.below
        ((build I X T hA hB hC t ht).carrier.cell c),
      (build I X T hA hB hC t ht).carrier.cell d.1 = (A, i) ∧
        (build I X T hA hB hC t ht).rows.E c d = ceiling I O.birth := by
  obtain ⟨d, hd, hv⟩ := source_ceiling_at I X T hA hB hC O.birth O.height O.member i hi hib
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨d, by rw [hd, GrowthPaddedNativeRows.owner_index]; exact ⟨le_rfl, hib⟩⟩
  exact ⟨O.domain e, (congrArg _ (O.domain_val e)).trans ((O.index d).trans hd),
    (O.row e).trans hv⟩

end Origin

open GrowthPaddedCutTransport

/-- Explicit provenance of a specified birth leaf after any suffix of
installations. This uses the existing literal occurrence embedding. -/
def retained (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2)) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      Origin I X T hA hB hC (s + u) hu
        (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
  | 0, _ => native I X T hA hB hC s hs a
  | u + 1, hu => inherit I X T hA hB hC (s + u) hu _
      (retained s hs a u (by omega))

theorem retained_birth (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card) :
    (retained I X T hA hB hC s hs a u hu).birth = s := by
  induction u with
  | zero => rfl
  | succ u ih => exact ih (by omega)

/-- Literal native row in every later build, at every actual birth-domain
argument (the domain transport is an equivalence). -/
theorem retained_row (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell (owner I X T hA hB hC s hs a))) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
      ⟨advanceMap I X T hA hB hC s hs u hu d.1, by
        rw [advance_index, advance_index]; exact d.2⟩ =
      source I X T hA hB hC s hs a d.1 :=
  (advance_row I X T hA hB hC s hs u hu _ d).trans
    (GrowthPaddedNativeRows.owner_row I X T hA hB hC s hs a d)

theorem retained_ladder_row (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point
      (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
      ⟨ladder I X T hA hB hC (s + u) hu v, by
        rw [ladder_index, advance_index, GrowthPaddedNativeRows.owner_index]
        exact ⟨le_rfl, by omega⟩⟩ =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC s hs a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (s + 2) a))
          (ceiling I s)) v := by
  have hr := retained_row I X T hA hB hC s hs a u hu
    ⟨ladder I X T hA hB hC s hs v, by
      rw [ladder_index, GrowthPaddedNativeRows.owner_index]; exact ⟨le_rfl, by omega⟩⟩
  have hv := advance_baseMap I X T hA hB hC s hs u hu
    (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)
  exact ((build I X T hA hB hC (s + u) hu).rows.E_congr' rfl hv.symm).trans
    (hr.trans (source_ladder I X T hA hB hC s hs a v))

/-- Acceptance regression: a grade-three owner inherited in grade four or
any later build retains its entire native padded table, unused rungs and
foreign shadows included. -/
theorem grade_three_in_later (h3 : 3 ≤ A.card) (u : ℕ)
    (hu : 1 + (u + 1) + 2 ≤ A.card) (a : Catalogue X 3)
    (v : RelativeLadderLayer.Point
      (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC (1 + (u + 1)) hu).rows.E
      (advanceMap I X T hA hB hC 1 h3 (u + 1) hu (owner I X T hA hB hC 1 h3 a))
      ⟨ladder I X T hA hB hC (1 + (u + 1)) hu v, by
        rw [ladder_index, advance_index, GrowthPaddedNativeRows.owner_index]
        exact ⟨le_rfl, by omega⟩⟩ =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC 1 h3 a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X 3 a))
          (ceiling I 1)) v :=
  retained_ladder_row I X T hA hB hC 1 h3 a (u + 1) hu v

end
end VaughtConjecture.Knight.GrowthPaddedOwnerProvenance

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.GrowthReplicatedRows
section _Consolidated_021

/-! # The actual growth rows on every mixed scope

Instantiate scope replication on the constructed one-scope growth layers.
The catalogue and the full padded grade-one base are unchanged. Every mixed
scope receives each eligible full-scope prototype, with actual enlarged rows.
Consistency, coding, selected lawfulness, prefix agreement and support are
derived. Original faces remain literal and ordered. Completeness through the
installed height no longer assumes that proper scopes lie in an original face.
This does not yet prove arbitrary mixed-section extension or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedRows
open AmalgamationPlan Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration ScopeReplicationCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A}
  {k : ℕ} (P : Layer I X attach hA hB hC k)

/-- Every proper old owner lies inside an original face. This concerns
occupied cells, not a two-face cover of the whole plan. -/
theorem proper_covered (c : Cell P.carrier) (hc : P.carrier.scope c ≠ A) :
    P.carrier.scope c ⊆ B ∨ P.carrier.scope c ⊆ C := by
  rcases P.cases c with ⟨d, rfl⟩ | ⟨hs, _, _⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · have hi := (P.base_index (RelativeLadderLayer.old I.boundary (by omega) e)).trans
        (RelativeLadderLayer.old_index I.boundary (by omega) e)
      have he := (I.occupied_iff (I.boundary.cell_mem e)).mp ⟨e, rfl⟩
      simpa only [CellScheme.scope, hi] using he
    · exact (hc ((congrArg Prod.fst (P.base_index _)).trans
        (congrArg Prod.fst (RelativeLadderLayer.added_index I.boundary (by omega) v)))).elim
  · exact (hc hs).elim

abbrev carrier := ScopeReplicationCarrier.scheme P.carrier B C
abbrev old := ScopeReplicationCarrier.old P.carrier B C
abbrev erase := ScopeReplicationCarrier.erase P.carrier B C

def rows : Semantics (carrier P) :=
  ScopeReplicationSemantics.rows P.carrier B C (proper_covered P) P.rows

theorem consistent : (rows P).IsConsistent :=
  ScopeReplicationSemantics.consistent P.carrier B C (proper_covered P) P.rows P.consistent

theorem coded (hp : P.rows.IsCoded) : (rows P).IsCoded := by
  intro c d
  change IsCodedLabel ((carrier P).grade c) (P.rows.E (erase P c) _)
  rw [← ScopeReplicationCarrier.erase_grade P.carrier B C c]
  exact hp _ _

theorem inherited_row (c : Cell P.carrier) (d : P.carrier.below (P.carrier.cell c)) :
    (rows P).E (old P c)
      ⟨old P d.1, by rw [old_index, old_index]; exact d.2⟩ = P.rows.E c d :=
  ScopeReplicationSemantics.inherited_row P.carrier B C (proper_covered P) P.rows c d

def render {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) (G : Finset ExtOrd) (H : ExtOrd) :
    Cell (carrier P) → ExtOrd := P.render hj S hS hp G H ∘ erase P

theorem render_lawful {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) {G H}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hb : ∀ f, S.profile f ≤ H) :
    RespectsSemanticsBelow (rows P) (A, j) (fun d => render P hj S hS hp G H d.1) := by
  apply ScopeReplicationSemantics.duplicateBelow_respects P.carrier B C (proper_covered P)
    P.rows (K := (A, j))
      (fun d => ⟨P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan _),
        (ScopeReplicationCarrier.erase_grade P.carrier B C d.1).le.trans d.2.2⟩)
      (P.lawful hj S hS hp hG hH hb)

theorem render_prefix {j : ℕ} (hj : k ≤ j) (S T : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hT : Admitted X j T)
    (hp : ∀ f, S.profile f ≠ ⊤) (ht : ∀ f, T.profile f ≠ ⊤) {G H h}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hh : h ∈ G) (hb : h ≤ H)
    (hag : SourcePrefixRows.Agree S.profile T.profile h) :
    SourcePrefixRows.Agree (render P hj S hS hp G H) (render P hj T hT ht G H) h :=
  fun d => P.agreement hj S T hS hT hp ht hG hH hh hb hag (erase P d)

theorem render_supported {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) {G : Finset ExtOrd} {H : ExtOrd}
    {l : ℕ} (hl : k ≤ l) (hH : H ∈ G) (d : Cell (carrier P)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile (render P hj S hS hp G H d) :=
  P.supported hj S hS hp hl hH (erase P d)

def face {T : Finset ι} {E : CellScheme T} {semE : Semantics E}
    (F : ExactSemanticFace semE P.rows) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace semE (rows P) :=
  ScopeReplicationSemantics.face P.carrier B C (proper_covered P) P.rows F hT

theorem copy_eq {V : Finset ι × ℕ} {p : (carrier P).below V → ExtOrd}
    (hp : RespectsSemanticsBelow (rows P) V p) (a b : (carrier P).below V)
    (hs : (carrier P).scope a.1 ⊆ (carrier P).scope b.1) (he : erase P a.1 = erase P b.1) :
    p a = p b :=
  ScopeReplicationSemantics.copy_eq P.carrier B C (proper_covered P) P.rows hp a b hs he

/-- Replication consumes the single-scope lift, not a selected rendering or
an assumed extension of the replicated ambient. -/
theorem lift_to_full {U : Finset ι × ℕ} {j : ℕ} (h : GradedLe U (A, j))
    (hside : U.1 ⊆ B ∨ U.1 ⊆ C) (hl : CoatomBoundaryExtension.CappedLift P.rows h) :
    CoatomBoundaryExtension.CappedLift (rows P) h :=
  ScopeReplicationLifting.lift_to_full P.carrier B C (proper_covered P) P.rows h hside hl

section Constructed
variable (I X attach hA hB hC) (t : ℕ) (ht : t + 2 ≤ A.card)

abbrev built := build I X attach hA hB hC t ht

theorem build_consistent : (rows (built I X attach hA hB hC t ht)).IsConsistent :=
  consistent _

theorem build_coded : (rows (built I X attach hA hB hC t ht)).IsCoded :=
  coded _ (GrowthPaddedInstallation.build_coded I X attach hA hB hC t ht)

def donorFace : ExactSemanticFace I.leftRows (rows (built I X attach hA hB hC t ht)) :=
  face _ (GrowthPaddedInstallation.donorFace I X attach hA hB hC t ht) (Or.inl le_rfl)

def privateFace : ExactSemanticFace I.rightRows (rows (built I X attach hA hB hC t ht)) :=
  face _ (GrowthPaddedInstallation.privateFace I X attach hA hB hC t ht) (Or.inr le_rfl)

theorem donor_order : StrictMono (donorFace I X attach hA hB hC t ht).map :=
  (old_order _ B C).comp (GrowthPaddedInstallation.donor_order I X attach hA hB hC t ht)

theorem private_order : StrictMono (privateFace I X attach hA hB hC t ht).map :=
  (old_order _ B C).comp (GrowthPaddedInstallation.private_order I X attach hA hB hC t ht)

/-- All actual plan scopes, mixed ones included, are occupied through the
installed height. No two-face coverage hypothesis remains. -/
theorem complete_through {V : Finset ι × ℕ} (hV : V ∈ Plan.gradedPlan R)
    (hv : V.2 ≤ t + 2) :
    ∃ d, (carrier (built I X attach hA hB hC t ht)).cell d = V := by
  classical
  let P := built I X attach hA hB hC t ht
  by_cases hside : V.1 ⊆ B ∨ V.1 ⊆ C
  · obtain ⟨d, hd⟩ := (I.occupied_iff hV).mpr hside
    refine ⟨old P (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d)), ?_⟩
    exact (old_index _ B C _).trans ((P.base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd))
  · obtain ⟨c, hc⟩ := GrowthPaddedInstallation.full_occupied I X attach hA hB hC t ht
      V.2 (Plan.mem_gradedPlan.mp hV).2.1 hv
    have hs : P.carrier.scope c = A := congrArg Prod.fst hc
    have hg := congrArg Prod.snd hc
    change P.carrier.grade c = V.2 at hg
    have hm : V.1 = A ∨ Mixed B C V.1 := Or.inr
      ⟨fun h => hside (Or.inl h), fun h => hside (Or.inr h)⟩
    have hplan : V.1 ∈ P.carrier.plan := by
      rw [GrowthPaddedIteration.build_plan]; exact (Plan.mem_gradedPlan.mp hV).1
    refine ⟨atScope P.carrier B C V.1 hplan hm c hs
      (hg ▸ (Plan.mem_gradedPlan.mp hV).2.2), ?_⟩
    exact (atScope_index P.carrier B C _ _ _ _ _ _).trans (by rw [hg])

end Constructed

/-- At full installed height every graded-plan index is occupied, including
all mixed scopes. This is completeness, not bountifulness. -/
theorem complete :
    (carrier (built I X attach hA hB hC (A.card - 2) (by omega))).IsComplete := by
  intro V hV
  have hp : (carrier (built I X attach hA hB hC (A.card - 2) (by omega))).plan = R :=
    GrowthPaddedIteration.build_plan I X attach hA hB hC (A.card - 2) (by omega)
  have hV' : V ∈ Plan.gradedPlan R := by rwa [hp] at hV
  have hg := (Plan.mem_gradedPlan.mp hV').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hV').1
  have hc := Finset.card_le_card hs
  exact complete_through I X attach hA hB hC (A.card - 2) (by omega) hV' (by omega)

/-- Targets inside either literal original face use that face's existing
bountifulness, with no mixed-target extension premise. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CoatomBoundaryExtension.CappedLift (rows (built I X attach hA hB hC t ht)) h := by
  by_cases he : U = V
  · subst V; exact CoatomBoundaryExtension.lift_refl
  rcases hv with hb | hc
  · exact (donorFace I X attach hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I X attach hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.GrowthReplicatedRows

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRows
section _Consolidated_022

/-! # Higher-owner columns on the actual replicated growth carrier

The final build and observation cutoff are independent. Every inherited higher
owner has its own birth provenance, and the entire padded base has named copies
at the observed mixed scope. No lawful extension is used to obtain these rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)

abbrev tower := build I X T hA hB hC t ht
abbrev carrier := GrowthReplicatedRows.carrier (tower I X T hA hB hC t ht)
abbrev rows := GrowthReplicatedRows.rows (tower I X T hA hB hC t ht)
abbrev erase := GrowthReplicatedRows.erase (tower I X T hA hB hC t ht)

local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)

def original (d : Cell I.boundary) : Cell (P).carrier :=
  (P).baseMap (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

theorem original_index (d : Cell I.boundary) : (P).carrier.cell
    (original I X T hA hB hC t ht d) = I.boundary.cell d :=
  ((P).base_index _).trans (RelativeLadderLayer.old_index _ _ d)

abbrev ladder (v : Pt) : Cell (P).carrier :=
  GrowthPaddedNativeRows.ladder I X T hA hB hC t ht v

theorem ladder_index (v : Pt) : (P).carrier.cell
    (ladder I X T hA hB hC t ht v) = (A, 1) :=
  GrowthPaddedNativeRows.ladder_index I X T hA hB hC t ht v

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card)

def place (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) : (D).below (U, j) :=
  ⟨ScopeReplicationCarrier.atScope (P).carrier B C U
      (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm c hc (hg.trans hj),
    by rw [ScopeReplicationCarrier.atScope_index]; exact ⟨le_rfl, hg⟩⟩

theorem place_index (c) (hc) (hg) : (D).cell
    (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 = (U, (P).carrier.grade c) :=
  ScopeReplicationCarrier.atScope_index (P).carrier B C U _ hm c hc (hg.trans hj)

theorem erase_place (c) (hc) (hg) : erase I X T hA hB hC t ht
    (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 = c :=
  ScopeReplicationCarrier.erase_atScope (P).carrier B C U _ hm c hc (hg.trans hj)

variable (hj0 : 1 ≤ j)

def ladderAt (v : Pt) : (D).below (U, j) :=
  place I X T hA hB hC t ht U hU hm j hj (ladder I X T hA hB hC t ht v)
    (congrArg Prod.fst (ladder_index I X T hA hB hC t ht v))
    ((congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)).le.trans hj0)

theorem ladderAt_index (v : Pt) : (D).cell
    (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 = (U, 1) :=
  (place_index I X T hA hB hC t ht U hU hm j hj _ _ _).trans
    (congrArg (fun k => (U, k)) (congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)))

theorem erase_ladderAt (v : Pt) : erase I X T hA hB hC t ht
    (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 =
      ladder I X T hA hB hC t ht v :=
  erase_place I X T hA hB hC t ht U hU hm j hj _ _ _

def shadowSup (p : (D).below (U, j) → ExtOrd) (f : Fld) : ExtOrd :=
  Finset.univ.sup fun a : Catalogue X 1 =>
    p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f))

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.GrowthHigherMixedCharts
section _Consolidated_023

/-! # Actual higher-owner charts and decreasing grade maxima

The row identities are consumed on an arbitrary lawful mixed prescription.
Each owner's own locality reads the complete shadow vector capped at that
owner. Its actual lower ceiling occurrences force the bounds needed for a
grade-dependent original projection. No cross-grade rendering equality occurs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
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
local notation "Fld" => Field I.right.scheme I.left.scheme

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

def nativeArgument (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (z : (D).below (U, j)) (hz : (D).grade z.1 ≤ (P).carrier.grade c) :
    (P).carrier.below ((P).carrier.cell c) :=
  ⟨erase I X T hA hB hC t ht z.1,
    ((P).carrier.isPlan.subset_of_mem ((P).carrier.scope_mem_plan _)).trans hc.symm.le,
    (ScopeReplicationCarrier.erase_grade (P).carrier B C z.1).le.trans hz⟩

theorem exists_owner_chart (hp : RespectsSemanticsBelow Rows (U, j) p)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A) (hg : (P).carrier.grade c ≤ j) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop ((P).carrier.grade c)) τ ∧
      ∀ (z : (D).below (U, j)) (hz : (D).grade z.1 ≤ (P).carrier.grade c),
        τ ((P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
          min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  let q := place I X T hA hB hC t ht U hU hm j hj c hc hg
  let self : (D).below ((D).cell q.1) := ⟨q.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, -, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly q).symm (hp.locality q)
  have hgrade := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg)
  change (D).grade q.1 = (P).carrier.grade c at hgrade
  change Witness (gTop ((D).grade q.1)) τ at hτ
  rw [hgrade] at hτ
  refine ⟨τ, hτ, ?_⟩
  intro z hz
  let d : (D).below ((D).cell q.1) :=
    ⟨z.1, by rw [place_index]; exact ⟨z.2.1, hz⟩⟩
  have he : Semantics.E Rows q.1 d =
      (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hz) :=
    (P).rows.E_congr (erase_place I X T hA hB hC t ht U hU hm j hj c hc hg) rfl
  exact (congrArg τ he.symm).trans (hr d)

section Owner
variable (c : Cell (tower I X T hA hB hC t ht).carrier)
  (hc : (tower I X T hA hB hC t ht).carrier.scope c = A)
  (hg : (tower I X T hA hB hC t ht).carrier.grade c ≤ j)
  (O : GrowthPaddedOwnerProvenance.Origin I X T hA hB hC t ht c)
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop ((tower I X T hA hB hC t ht).carrier.grade c)) τ)
  (hread : ∀ (z : CellScheme.below (carrier I X T hA hB hC t ht) (U, j))
      (hz : (carrier I X T hA hB hC t ht).grade z.1 ≤
        (tower I X T hA hB hC t ht).carrier.grade c),
    τ ((tower I X T hA hB hC t ht).rows.E c
      (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
        min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)))

include hτ hread in
theorem owner_recognition (f : Fld) :
    τ (fields X (O.birth + 2) O.member f) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p f)
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  rw [← O.row_shadow_sup f, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot,
    shadowSup, GrowthLeafRecognition.cap_sup]
  apply Finset.sup_congr rfl
  intro a _
  have hz : (D).grade
      (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f)).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 _)).le.trans
      ((P).carrier.grade_pos c)
  exact (congrArg τ ((P).rows.E_congr rfl
    (erase_ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f))).symm).trans
      (hread _ hz)

include hread in
theorem owner_ceiling : τ (GrowthPaddedNativeRows.ceiling I O.birth) =
    p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
  have hz : (D).grade (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg)).le
  have hr := hread (place I X T hA hB hC t ht U hU hm j hj c hc hg) hz
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
      (place I X T hA hB hC t ht U hU hm j hj c hc hg) hz) =
        GrowthPaddedNativeRows.ceiling I O.birth :=
    ((P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj c hc hg)).trans
      O.row_diagonal
  rw [he, min_self] at hr
  exact hr

include O hread in
/-- An actual earlier-grade occurrence, not just a numerical height bound. -/
theorem exists_lower_dominator (i : ℕ) (hi : 1 ≤ i) (hic : i ≤ (P).carrier.grade c) :
    ∃ d : (D).below (U, j), (D).cell d.1 = (U, i) ∧
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≤ p d := by
  have hbirth := congrArg Prod.snd O.owner_index
  change (P).carrier.grade c = O.birth + 2 at hbirth
  obtain ⟨d, hd, hv⟩ := O.row_ceiling_at i hi (hic.trans_eq hbirth)
  have hds : (P).carrier.scope d.1 = A := congrArg Prod.fst hd
  have hdg : (P).carrier.grade d.1 = i := congrArg Prod.snd hd
  let z := place I X T hA hB hC t ht U hU hm j hj d.1 hds (hdg.le.trans (hic.trans hg))
  have hzi : (D).cell z.1 = (U, i) :=
    (place_index I X T hA hB hC t ht U hU hm j hj _ _ _).trans
      (congrArg (fun k => (U, k)) hdg)
  have hzg : (D).grade z.1 ≤ (P).carrier.grade c := (congrArg Prod.snd hzi).le.trans hic
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hzg) =
      GrowthPaddedNativeRows.ceiling I O.birth :=
    ((P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj _ _ _)).trans hv
  have hr := hread z hzg
  rw [he, owner_ceiling I X T hA hB hC t ht U hU hm j hj c hc hg O hread] at hr
  exact ⟨z, hzi, min_eq_right_iff.mp hr.symm⟩

include O hτ hread in
theorem owner_original_readback (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hzc : (D).grade z.1 ≤ (P).carrier.grade c) :
    min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  have hdg : I.boundary.grade d ≤ O.birth + 2 := by
    have he := ScopeReplicationCarrier.erase_grade (P).carrier B C z.1
    change (P).carrier.grade (erase I X T hA hB hC t ht z.1) = (D).grade z.1 at he
    rw [hz] at he
    have hi := congrArg Prod.snd (original_index I X T hA hB hC t ht d)
    have hb := congrArg Prod.snd O.owner_index
    change (P).carrier.grade c = O.birth + 2 at hb
    exact hi.symm.le.trans (he.le.trans (hzc.trans_eq hb))
  have hd : GradedLe (I.boundary.cell d) (A, O.birth + 2) :=
    ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hdg⟩
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hzc) =
      fields X (O.birth + 2) O.member (GrowthOrderedBase.field I d) :=
    ((P).rows.E_congr rfl hz).trans (O.row_original d hd)
  exact (hread z hzc).symm.trans ((congrArg τ he).trans
    (owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hτ hread _))

end Owner

/-- Maximum over every actual occurrence of this grade, not just selected leaves. -/
def gradeMax (p : (D).below (U, j) → ExtOrd) (i : ℕ) : ExtOrd := by
  classical
  letI := Fintype.ofFinite ((D).below (U, j))
  exact (Finset.univ : Finset ((D).below (U, j))).sup fun z =>
    if (D).grade z.1 = i then p z else ⊥

theorem le_gradeMax (p : (D).below (U, j) → ExtOrd) (i : ℕ)
    (z : (D).below (U, j)) (hz : (D).grade z.1 = i) :
    p z ≤ gradeMax I X T hA hB hC t ht U j p i := by
  classical
  let _ := Fintype.ofFinite ((D).below (U, j))
  have h := Finset.le_sup (s := (Finset.univ : Finset ((D).below (U, j))))
    (f := fun w => if (D).grade w.1 = i then p w else ⊥) (Finset.mem_univ z)
  simpa only [gradeMax, ite_eq_left hz] using h

theorem chart_gradeMax {i : ℕ} (Ch : AmbientGradeCharts.Chart Rows (U, j) p i) :
    p Ch.owner = gradeMax I X T hA hB hC t ht U j p i := by
  classical
  let _ := Fintype.ofFinite ((D).below (U, j))
  refine le_antisymm (le_gradeMax I X T hA hB hC t ht U j p i _ Ch.grade) ?_
  apply Finset.sup_le
  intro z _
  split_ifs with hz
  · exact Ch.dominates z hz
  · exact bot_le

include hU hj in
theorem exists_grade_chart (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i : ℕ) (hi : 1 ≤ i) (hij : i ≤ j) (hit : i ≤ t + 2) :
    Nonempty (AmbientGradeCharts.Chart Rows (U, j) p i) := by
  obtain ⟨c, hc⟩ := GrowthReplicatedRows.complete_through I X T hA hB hC t ht
    (V := (U, i)) (Plan.mem_gradedPlan.mpr ⟨hU, hi, hij.trans hj⟩) hit
  exact AmbientGradeCharts.exists_chart hp
    ⟨⟨c, by rw [hc]; exact ⟨le_rfl, hij⟩⟩, hc⟩

theorem exists_maximal_owner (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i : ℕ) (hi : 1 ≤ i) (hij : i ≤ j) (hit : i ≤ t + 2) :
    ∃ (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
      (hg : (P).carrier.grade c = i),
      p (place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij)) =
        gradeMax I X T hA hB hC t ht U j p i := by
  obtain ⟨Ch⟩ := exists_grade_chart I X T hA hB hC t ht U hU j hj hp i hi hij hit
  have he := ScopeReplicationCharts.erase_index (P).carrier B C
    (GrowthReplicatedRows.proper_covered P) hm Ch.owner.1 Ch.index
  let c := erase I X T hA hB hC t ht Ch.owner.1
  have hc : (P).carrier.scope c = A := congrArg Prod.fst he
  have hg : (P).carrier.grade c = i := congrArg Prod.snd he
  refine ⟨c, hc, hg, ?_⟩
  have hv := GrowthReplicatedRows.copy_eq P hp Ch.owner
    (place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij))
    (by change ((D).cell Ch.owner.1).1 ⊆ ((D).cell _).1
        rw [Ch.index, place_index])
    (erase_place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij)).symm
  exact hv.symm.trans (chart_gradeMax I X T hA hB hC t ht U j Ch)

include hU hm hj in
/-- Native lower ceilings force decreasing maxima, including comparison to
grade one. Nothing is inferred from independent selected renderings. -/
theorem gradeMax_antitone (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i k : ℕ) (hi : 1 ≤ i) (hk : 2 ≤ k) (hik : i ≤ k)
    (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    gradeMax I X T hA hB hC t ht U j p k ≤ gradeMax I X T hA hB hC t ht U j p i := by
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    k (by omega) hkj hkt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hk.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans hkj)
  obtain ⟨d, hd, hle⟩ := exists_lower_dominator I X T hA hB hC t ht U hU hm j hj
    c hc (hg.le.trans hkj) O hr i hi (hik.trans_eq hg.symm)
  exact hmax.symm.le.trans (hle.trans (le_gradeMax I X T hA hB hC t ht U j p i d
    (congrArg Prod.snd hd)))

/-- Exact present-original readback at every grade at least two on the fixed
final carrier. Lower values are not clipped to a higher owner's maximum. -/
theorem original_readback (hp : RespectsSemanticsBelow Rows (U, j) p)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hg2 : 2 ≤ (D).grade z.1) (hgt : (D).grade z.1 ≤ t + 2) :
    p z = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
      (gradeMax I X T hA hB hC t ht U j p ((D).grade z.1)) := by
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    ((D).grade z.1) (by omega) z.2.2 hgt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hg2.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans z.2.2)
  have he := owner_original_readback I X T hA hB hC t ht U hU hm j hj hj0
    c hc (hg.le.trans z.2.2) O hτ hr z d hz hg.symm.le
  rw [hmax, min_eq_left (le_gradeMax I X T hA hB hC t ht U j p _ z rfl)] at he
  exact he

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.GrowthMixedLeafRecognition
section _Consolidated_024

/-! # Grade-two recognition directly on an actual mixed scope

Extract the maximal chart on the mixed lower domain itself. The old full-scope
carrier is used only to name source prototypes and reuse their row identities;
no lawful section or extension on that carrier is assumed. Hidden and future
fields are read through the complete physical shadow family at this scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedLeafRecognition
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev layer := GrowthPaddedContract.initial I X T hA hB hC
abbrev carrier := GrowthReplicatedRows.carrier (layer I X T hA hB hC)
abbrev rows := GrowthReplicatedRows.rows (layer I X T hA hB hC)
abbrev erase := GrowthReplicatedRows.erase (layer I X T hA hB hC)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U) (hu : 2 ≤ U.card)

def place (c : Cell (GrowthPaddedSuccessor.carrier I X T hA hB hC))
    (hc : (GrowthPaddedSuccessor.carrier I X T hA hB hC).scope c = A)
    (hg : (GrowthPaddedSuccessor.carrier I X T hA hB hC).grade c ≤ 2) :
    (carrier I X T hA hB hC).below (U, 2) :=
  ⟨ScopeReplicationCarrier.atScope (GrowthPaddedSuccessor.carrier I X T hA hB hC)
      B C U hU hm c hc (hg.trans hu),
    (ScopeReplicationCarrier.atScope_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
      B C U hU hm c hc (hg.trans hu)) ▸ ⟨le_rfl, hg⟩⟩

theorem at_index (c) (hc) (hg) :
    (carrier I X T hA hB hC).cell (place I X T hA hB hC U hU hm hu c hc hg).1 =
      (U, (GrowthPaddedSuccessor.carrier I X T hA hB hC).grade c) :=
  ScopeReplicationCarrier.atScope_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C U hU hm c hc (hg.trans hu)

theorem erase_at (c) (hc) (hg) :
    erase I X T hA hB hC (place I X T hA hB hC U hU hm hu c hc hg).1 = c :=
  ScopeReplicationCarrier.erase_atScope (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C U hU hm c hc (hg.trans hu)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "ceil" => RecursiveRungRendering.ceiling Fld 2
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (U, 2)
local notation "Rows" => rows I X T hA hB hC

def ladderAt (v : Pt) : Occ :=
  place I X T hA hB hC U hU hm hu (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1
    (congrArg Prod.fst (GrowthLeafRecognition.cell_ladderAt I X T hA hB hC v))
    ((GrowthLeafRecognition.grade_ladderAt I X T hA hB hC v).le.trans (by decide))

def leafAt (a : Catalogue X 2) : Occ :=
  place I X T hA hB hC U hU hm hu (GrowthPaddedSuccessor.leaf I X T hA hB hC a)
    (congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))
    (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)).le

theorem ladder_index (v : Pt) :
    (carrier I X T hA hB hC).cell (ladderAt I X T hA hB hC U hU hm hu v).1 = (U, 1) := by
  exact (at_index I X T hA hB hC U hU hm hu _ _ _).trans
    (congrArg (fun j => (U, j)) (GrowthLeafRecognition.grade_ladderAt I X T hA hB hC v))

theorem leaf_index (a : Catalogue X 2) :
    (carrier I X T hA hB hC).cell (leafAt I X T hA hB hC U hU hm hu a).1 = (U, 2) := by
  exact (at_index I X T hA hB hC U hU hm hu _ _ _).trans
    (congrArg (fun j => (U, j))
      (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)))

theorem erase_ladder (v : Pt) :
    erase I X T hA hB hC (ladderAt I X T hA hB hC U hU hm hu v).1 =
      (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1 := erase_at _ _ _ _ _ _ _ _ _ _ _ _ _

theorem erase_leaf (a : Catalogue X 2) :
    erase I X T hA hB hC (leafAt I X T hA hB hC U hU hm hu a).1 =
      GrowthPaddedSuccessor.leaf I X T hA hB hC a := erase_at _ _ _ _ _ _ _ _ _ _ _ _ _

def source (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) : ExtOrd :=
  GrowthPaddedSuccessor.source I X T hA hB hC a (erase I X T hA hB hC d)

theorem source_ladder (a : Catalogue X 2) (v : Pt) :
    source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu v).1 =
      SupportLadderRows.image ranks₁ (GrowthPaddedSuccessor.baseAnchor X a)
        (LadderScalarRendering.level (values (fields X 2 a)) ceil) v := by
  rw [source, erase_ladder]
  exact GrowthLeafRecognition.source_ladder I X T hA hB hC a v

theorem source_shadow_sup (a : Catalogue X 2) (f : Fld) :
    Finset.univ.sup (fun b : Catalogue X 1 =>
      source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu (shadow b f)).1) =
      fields X 2 a f := by
  simp only [source, erase_ladder]
  exact GrowthLeafRecognition.source_shadow_sup I X T hA hB hC a f

def ladderBelow (c v : Pt) : (carrier I X T hA hB hC).below
    ((carrier I X T hA hB hC).cell (ladderAt I X T hA hB hC U hU hm hu c).1) :=
  ⟨(ladderAt I X T hA hB hC U hU hm hu v).1,
    by rw [ladder_index, ladder_index]; exact GradedLe.refl _⟩

theorem row_ladder (c v : Pt) :
    Semantics.E Rows (ladderAt I X T hA hB hC U hU hm hu c).1
      (ladderBelow I X T hA hB hC U hU hm hu c v) = SupportLadderRows.row ranks₁ c v := by
  change (GrowthPaddedSuccessor.rows I X T hA hB hC).E _ _ = _
  exact ((GrowthPaddedSuccessor.rows I X T hA hB hC).E_congr
    (erase_ladder I X T hA hB hC U hU hm hu c)
    (erase_ladder I X T hA hB hC U hU hm hu v)).trans
      (GrowthLeafRecognition.row_ladder I X T hA hB hC c v)

variable (p : (carrier I X T hA hB hC).below (U, 2) → ExtOrd)

def shadowSup (f : Fld) : ExtOrd :=
  Finset.univ.sup fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu (shadow b f))

def leafSup : ExtOrd :=
  Finset.univ.sup fun a : Catalogue X 2 => p (leafAt I X T hA hB hC U hU hm hu a)

def spareSup : ExtOrd :=
  Finset.univ.sup fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu
    (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) b))

variable {p}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    SupportLadderRows.Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC U hU hm hu v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC U hU hm hu v)
    change p _ = extVisibilityReplace (p _)
      ((carrier I X T hA hB hC).cell _).2 ((carrier I X T hA hB hC).cell _).2 at hv
    rw [ladder_index] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC U hU hm hu c)).reindex
      (ladderBelow I X T hA hB hC U hU hm hu c)
    exact transformsTo_congr
      (funext fun v => congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu v))
      (funext fun v => row_ladder I X T hA hB hC U hU hm hu c v) rfl ht

/-- The maximal chart is extracted at `(U,2)`, not from a postulated full
extension. Its erased owner is an existing catalogue leaf. -/
theorem exists_leaf_chart (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p ∧
      (∀ x, σ x ≤ leafSup I X T hA hB hC U hU hm hu p) ∧
      ∀ z : Occ, σ (source I X T hA hB hC a z.1) =
        min (p z) (leafSup I X T hA hB hC U hU hm hu p) := by
  obtain ⟨Ch⟩ := AmbientGradeCharts.exists_chart hp
    ⟨leafAt I X T hA hB hC U hU hm hu (GrowthLeafRecognition.zeroMember I X 2 (by decide)),
      leaf_index I X T hA hB hC U hU hm hu _⟩
  have hi := ScopeReplicationCharts.chart_prototype_index
    (GrowthPaddedSuccessor.carrier I X T hA hB hC) B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
    (GrowthPaddedSuccessor.rows I X T hA hB hC) Ch hm
  obtain ⟨a, ha⟩ := GrowthLeafRecognition.eq_leaf_of_index I X T hA hB hC _ hi
  have he : p Ch.owner = p (leafAt I X T hA hB hC U hU hm hu a) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp Ch.owner
      (leafAt I X T hA hB hC U hU hm hu a)
      (by change ((carrier I X T hA hB hC).cell Ch.owner.1).1 ⊆ _
          rw [Ch.index]; exact (congrArg Prod.fst (leaf_index I X T hA hB hC U hU hm hu a)).ge)
      (ha.trans (erase_leaf I X T hA hB hC U hU hm hu a).symm)
  have hmax : p Ch.owner = leafSup I X T hA hB hC U hU hm hu p := by
    apply le_antisymm
    · rw [he]; exact Finset.le_sup (f := fun b => p (leafAt I X T hA hB hC U hU hm hu b))
        (Finset.mem_univ a)
    · exact Finset.sup_le fun b _ => Ch.dominates _
        (congrArg Prod.snd (leaf_index I X T hA hB hC U hU hm hu b))
  refine ⟨a, Ch.shift, Ch.witness, he.symm.trans hmax,
    fun x => (Ch.bounded x).trans_eq hmax, fun z => ?_⟩
  have hr := ScopeReplicationCharts.read_erased
    (GrowthPaddedSuccessor.carrier I X T hA hB hC) B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
    (GrowthPaddedSuccessor.rows I X T hA hB hC) Ch z
  have hs := GrowthLeafRecognition.row_of_eq_leaf I X T hA hB hC a ha
    (ScopeReplicationCarrier.belowErase _ B C
      (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) Ch.owner.1
      (Ch.occurrence z z.2.2))
  exact (congrArg Ch.shift hs.symm).trans
    (hr.trans (congrArg (fun x => min (p z) x) hmax))

theorem source_spare (a : Catalogue X 2) :
    source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
        (GrowthPaddedSuccessor.baseAnchor X a))).1 = ceil := by
  rw [source, erase_ladder]
  exact GrowthLeafRecognition.source_spare I X T hA hB hC a

theorem source_ceiling (a : Catalogue X 2) :
    source I X T hA hB hC a (leafAt I X T hA hB hC U hU hm hu a).1 = ceil := by
  rw [source, erase_leaf]
  exact GrowthPaddedSuccessor.source_ceiling I X T hA hB hC a

section Chart
variable {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
  (hread : ∀ z : (carrier I X T hA hB hC).below (U, 2),
    σ (source I X T hA hB hC a z.1) =
      min (p z) (leafSup I X T hA hB hC U hU hm hu p))

include hσ hread
theorem recognition (f : Fld) :
    σ (fields X 2 a f) = min (shadowSup I X T hA hB hC U hU hm hu p f)
      (leafSup I X T hA hB hC U hU hm hu p) := by
  rw [← source_shadow_sup I X T hA hB hC U hU hm hu a f,
    Finset.apply_sup_eq_sup_comp_of_linearOrder σ hσ.mono hσ.bot, shadowSup,
    GrowthLeafRecognition.cap_sup]
  congr 1
  funext b
  exact hread _

omit hσ in
theorem read_ceiling
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p) :
    σ ceil = leafSup I X T hA hB hC U hU hm hu p := by
  have h := hread (leafAt I X T hA hB hC U hU hm hu a)
  rw [source_ceiling] at h
  rw [h, hmax, min_self]

omit hσ in
theorem leafSup_le_spareSup
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p) :
    leafSup I X T hA hB hC U hU hm hu p ≤ spareSup I X T hA hB hC U hU hm hu p := by
  have h := hread (ladderAt I X T hA hB hC U hU hm hu
    (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
      (GrowthPaddedSuccessor.baseAnchor X a)))
  rw [source_spare, read_ceiling I X T hA hB hC U hU hm hu hread hmax] at h
  exact (min_eq_right_iff.mp h.symm).trans
    (Finset.le_sup (f := fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) b))) (Finset.mem_univ _))

/-- Reflection is proved on every complete field, using the actual mixed
ladder restriction and the birth spare. No global reflection is required. -/
theorem bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p)
    (hne : leafSup I X T hA hB hC U hU hm hu p ≠ ⊥) (f : Fld) :
    σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥ := by
  have hCne : ceil ≠ ⊥ := fun hz =>
    hne (by rw [← read_ceiling I X T hA hB hC U hU hm hu hread hmax, hz, hσ.bot])
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (values (fields X 2 a)) ceil 0 = ⊥ := level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (values (fields X 2 a)) ceil i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X a)) hCne hi
  have hspare : σ (LadderScalarRendering.level (values (fields X 2 a)) ceil rungs) =
      leafSup I X T hA hB hC U hU hm hu p := by
    have h := source_spare I X T hA hB hC U hU hm hu a
    rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at h
    rw [h]
    exact read_ceiling I X T hA hB hC U hU hm hu hread hmax
  have hread' : ∀ v : Pt,
      σ (SupportLadderRows.image ranks₁ (GrowthPaddedSuccessor.baseAnchor X a)
        (LadderScalarRendering.level (values (fields X 2 a)) ceil) v) =
      min (p (ladderAt I X T hA hB hC U hU hm hu v))
        (leafSup I X T hA hB hC U hU hm hu p) := fun v => by
    rw [← source_ladder]
    exact hread _
  have hrefl := SupportLadderRows.bottom_reflection_image (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC U hU hm hu hp)
    (GrowthPaddedSuccessor.baseAnchor X a) h0 hf hne hread' hspare
    (shadow (GrowthPaddedSuccessor.baseAnchor X a) f)
  rw [SupportLadderRows.image, GrowthLeafRecognition.index_shadow_self,
    GrowthPaddedSuccessor.baseAnchor_ranks, field_readback] at hrefl
  exact hrefl.mp

/-- Any visible original occurrence is read correctly below the local grade-two
maximum. This deliberately does not clip a lower prescribed value literally. -/
theorem original_readback (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d) :
    min (p z) (leafSup I X T hA hB hC U hU hm hu p) =
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC U hU hm hu p) := by
  rw [← recognition I X T hA hB hC U hU hm hu hσ hread, ← hread z]
  change σ (GrowthPaddedSuccessor.source I X T hA hB hC a (erase I X T hA hB hC z.1)) = _
  rw [hz, GrowthPaddedSuccessor.original_readback]

end Chart

/-- Every lawful mixed grade-two section has an admitted complete capped
shadow vector. The zero-maximum case is supplied independently. -/
theorem exists_admitted (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC U hU hm hu p f)
        (leafSup I X T hA hB hC U hU hm hu p) := by
  by_cases hzero : leafSup I X T hA hB hC U hU hm hu p = ⊥
  · exact ⟨zero, zero_admitted X 2, fun f => by rw [hzero, min_bot_right]; cases f <;> rfl⟩
  obtain ⟨a, σ, hσ, hmax, -, hread⟩ := exists_leaf_chart I X T hA hB hC U hU hm hu hp
  refine ⟨(state X a).map σ, ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X a) hσ (by decide) fun f hz => ?_
    rw [state_profile] at hz ⊢
    exact bottom_reflection I X T hA hB hC U hU hm hu hσ hread hp hmax hzero f hz
  · rw [State.profile_map, state_profile]
    exact recognition I X T hA hB hC U hU hm hu hσ hread f

/-- Availability bounds every actual grade-two value by the local leaf maximum,
including original occurrences and copies at smaller mixed scopes. -/
theorem grade_two_le (hp : RespectsSemanticsBelow Rows (U, 2) p) (z : Occ)
    (hz : (carrier I X T hA hB hC).grade z.1 = 2) :
    p z ≤ leafSup I X T hA hB hC U hU hm hu p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 2 (by decide)
  obtain ⟨w, hw, hzw⟩ := hp.availability z (leafAt I X T hA hB hC U hU hm hu a₀)
    (by
      change (carrier I X T hA hB hC).scope z.1 ⊆ ((carrier I X T hA hB hC).cell _).1
      rw [leaf_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (leaf_index I X T hA hB hC U hU hm hu a₀)).symm)
  have hw' := hw.trans (leaf_index I X T hA hB hC U hU hm hu a₀)
  have hei := ScopeReplicationCharts.erase_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) hm w.1 hw'
  obtain ⟨b, hb⟩ := GrowthLeafRecognition.eq_leaf_of_index I X T hA hB hC _ hei
  have hew : p w = p (leafAt I X T hA hB hC U hU hm hu b) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp w _
      (by
        change ((carrier I X T hA hB hC).cell w.1).1 ⊆
          ((carrier I X T hA hB hC).cell _).1
        rw [hw', leaf_index])
      (hb.trans (erase_leaf I X T hA hB hC U hU hm hu b).symm)
  exact hzw.trans (hew.trans_le
    (Finset.le_sup (f := fun b => p (leafAt I X T hA hB hC U hU hm hu b)) (Finset.mem_univ b)))

/-- Exact original readback on grade two. Lower grades deliberately retain only
the capped conclusion of `original_readback`. -/
theorem original_readback_two (hp : RespectsSemanticsBelow Rows (U, 2) p)
    {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
    (hread : ∀ z : Occ, σ (source I X T hA hB hC a z.1) =
      min (p z) (leafSup I X T hA hB hC U hU hm hu p))
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : (carrier I X T hA hB hC).grade z.1 = 2) :
    p z = min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
      (leafSup I X T hA hB hC U hU hm hu p) := by
  have h := original_readback I X T hA hB hC U hU hm hu hσ hread z d hz
  rwa [min_eq_left (grade_two_le I X T hA hB hC U hU hm hu hp z hg)] at h

end
end VaughtConjecture.Knight.GrowthMixedLeafRecognition

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.GrowthReplicatedAllCutoff
section _Consolidated_025

/-! # Fixed-carrier original-contained lifting on the replicated growth rows

KVC's literal lower-domain transport and all-cutoff producers at 3cfacaf are
consumed without changes. Replication retains the cap at each actual copy.
Mixed prescriptions and proper mixed targets remain separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedAllCutoff
open AmalgamationPlan Transform Value ExtOrd Growth CoatomBoundaryExtension
open GrowthPaddedIteration GrowthReplicatedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)

theorem private_subface {S : Finset ι} {i j : ℕ}
    (hS : (S, i) ∈ Plan.gradedPlan R) (hSC : S ⊆ C) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (rows (build I X T hA hB hC t ht))
      (show GradedLe (S, i) (A, j) from ⟨hSC.trans hC.subset, hij⟩) :=
  lift_to_full (build I X T hA hB hC t ht) _ (Or.inr hSC)
    (GrowthPaddedAllCutoff.private_subface I X T hA hB hC t ht hS hSC hij hj)

theorem donor_subface (hsmall : n + 1 < X.req.N) {S : Finset ι} {i j : ℕ}
    (hS : (S, i) ∈ Plan.gradedPlan R) (hSB : S ⊆ B) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (rows (build I X T hA hB hC t ht))
      (show GradedLe (S, i) (A, j) from ⟨hSB.trans hB.subset, hij⟩) :=
  lift_to_full (build I X T hA hB hC t ht) _ (Or.inl hSB)
    (GrowthPaddedAllCutoff.donor_subface I X T hA hB hC hsmall t ht hS hSB hij hj)

/-- The fixed-carrier ledger fragment: original-contained targets, or a full
target with an original-contained source. No mixed extension is a premise. -/
theorem lift (hsmall : n + 1 < X.req.N) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R) (h : GradedLe U V)
    (hcases : V.1 ⊆ B ∨ V.1 ⊆ C ∨
      (V.1 = A ∧ V.2 ≤ t + 2 ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (rows (build I X T hA hB hC t ht)) h := by
  rcases hcases with hb | hc | ⟨hv, hj, hs⟩
  · exact inherited_lift t ht hU hV h (Or.inl hb)
  · exact inherited_lift t ht hU hV h (Or.inr hc)
  · rcases U with ⟨S, i⟩
    rcases V with ⟨V, j⟩
    change V = A at hv
    subst V
    rcases hs with hb | hc
    · exact donor_subface I X T hA hB hC t ht hsmall hU hb h.2 hj
    · exact private_subface I X T hA hB hC t ht hU hc h.2 hj

end
end VaughtConjecture.Knight.GrowthReplicatedAllCutoff

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.GrowthSpareRecognition
section _Consolidated_026

/-! # Grade-one recognition from the maximal spare chart, and the two-grade projection

`GrowthLeafRecognition` recognizes the **capped** vector `min (B_p f) (M₂ p)` from the maximal
leaf chart.  The mixed extension needs the **uncapped** shadow vector `B_p f` at grade one:
grade-one values above `M₂ p` must survive literally.  This module supplies it on the same
installed rows, again for an arbitrary lawful section `p` below `(A, 2)`, and combines the two
grades.

* **The base restriction** (`oldAt`, `base_lawful`): `p` restricted to the checked padded base
  below `(A, 1)` is lawful for the base rows (the inherited rows are literal, availability at
  grade one stays inside the base).
* **The maximal spare chart** (`exists_spare_chart`, from `RelativeLadderLayer.exists_leaf_chart`
  on the base): a spare rung attaining `M₁ p` whose chart `τ` through grade one reads every
  padded point **exactly** (uncapped) and every present grade-one original as the rank-coded
  source of its field.
* **Uncapped recognition** (`shadowSup_eq_spare`): `B_p f = τ (source rungs (rank_a f))` for every
  complete field, present, hidden or future; hence `present_readback_of_grade_one`.
* **Finite bottom reflection** (`spare_bottom_reflection`) on the rank-coded values when
  `M₁ p ≠ ⊥`, from `SupportLadderRows.bottom_reflection` on the ladder restriction.
* **Lawfulness and admission of `B_p` at grade one** (`private_uncapped_lawful`,
  `donor_uncapped_lawful`, `uncapped_visible`, `uncapped_shared`, `admitted_one`): the rank-coded
  original vectors are lawful (`RelativeLadderLayer.rank_respects`) and the chart transports them
  by finite reflection; admission at grade one additionally needs the activation grade to lie
  above one (`1 < X.req.N`, explicit: the correctness clause is not transported by a grade-one
  chart, and grade one is below activation in the intended regime).
* **The two-grade hidden-original projection** (`gradeHeight`, `private_projection_lawful`,
  `donor_projection_lawful`, `two_grade_projection`): the section `d ↦ min (B_p (field d))
  (H (grade d))` with `H 1 = ⊤` and `H 2 = M₂ p` is lawful below grade two on each original
  scheme (`GradePrefixProjection.respectsBelow`, antitone heights), and every present original
  reads it exactly: grade-one values uncapped, grade-two values at the leaf maximum.

Everything stays on the actual one-scope carrier; replication, mixed extension and lifting are not
touched.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthSpareRecognition

open Transform Value ExtOrd Growth GrowthHigherSources GrowthPaddedSuccessor GrowthLeafRecognition
open SupportLadderRows LadderScalarRendering SharpWitnessComposition CappedDonor.Ref

noncomputable section

theorem one_le_two_index {ι : Type*} {A : Finset ι} : GradedLe ((A, 1) : Finset ι × ℕ) (A, 2) :=
  ⟨Finset.Subset.refl _, Nat.le_succ 1⟩

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Ωc" => carrier I X T hA hB hC
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (A, 2)
local notation "cellΩ" => CellScheme.cell (carrier I X T hA hB hC)
local notation "gradeΩ" => CellScheme.grade (carrier I X T hA hB hC)
local notation "Eρ" => Semantics.E (rows I X T hA hB hC)
local notation "Rows" => rows I X T hA hB hC
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "lowerΩ" => LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)
local notation "BaseRows" => LadderWeightedSuccessor.Input.lowerRows (input I X T hA hB hC)
local notation "Low" =>
  CellScheme.below (LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)) (A, 1)
local notation "spare" => SupportLadderRows.leaf (rungs_pos I)

/-! ## The base restriction of an arbitrary lawful section -/

/-- A cell of the checked base below `(A, 1)` as an occurrence of the successor. -/
def oldAt (x : Low) : Occ :=
  ⟨GrowthPaddedSuccessor.old I X T hA hB hC x.1, by
    rw [cell_old]; exact x.2.trans one_le_two_index⟩

theorem cell_oldAt (x : Low) : cellΩ (oldAt I X T hA hB hC x).1 = CellScheme.cell lowerΩ x.1 :=
  cell_old I X T hA hB hC x.1

theorem grade_oldAt (x : Low) : gradeΩ (oldAt I X T hA hB hC x).1 = CellScheme.grade lowerΩ x.1 :=
  congrArg Prod.snd (cell_oldAt I X T hA hB hC x)

variable {p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd}

/-- **The base restriction is lawful for the base rows.**  Inherited rows are literal; availability
at grade one stays inside the base since every index-`(A, 2)` occurrence is a leaf. -/
theorem base_lawful (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow BaseRows (A, 1) (fun x => p (oldAt I X T hA hB hC x)) := by
  refine ⟨fun x => ?_, fun c => ?_, fun c v hs hg => ?_⟩
  · have h := hp.orderly (oldAt I X T hA hB hC x)
    change p _ = extVisibilityReplace (p _) (gradeΩ (oldAt I X T hA hB hC x).1)
      (gradeΩ (oldAt I X T hA hB hC x).1) at h
    rw [grade_oldAt] at h
    exact h
  · let e := SeparatedSourceLayerCarrier.ownerEquiv lowerΩ
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
      2 (by decide) hA (input I X T hA hB hC).separation c.1
    have ht := (hp.locality (oldAt I X T hA hB hC c)).reindex e
    have hg : ((fun d : CellScheme.below Ωc (cellΩ (oldAt I X T hA hB hC c).1) =>
        gradeΩ d.1) ∘ e) = fun d => CellScheme.grade lowerΩ d.1 := by
      funext d
      change gradeΩ (GrowthPaddedSuccessor.old I X T hA hB hC d.1) = _
      exact congrArg Prod.snd (cell_old I X T hA hB hC d.1)
    have hr : (Eρ (oldAt I X T hA hB hC c).1 ∘ e) = Semantics.E BaseRows c.1 :=
      funext fun d => GrowthPaddedSuccessor.inherited_row I X T hA hB hC c.1 d
    have hq : ((fun d : CellScheme.below Ωc (cellΩ (oldAt I X T hA hB hC c).1) =>
        min (p (CellScheme.below.incl (oldAt I X T hA hB hC c) d))
          (p (oldAt I X T hA hB hC c))) ∘ e) =
        fun d => min (p (oldAt I X T hA hB hC (CellScheme.below.incl c d)))
          (p (oldAt I X T hA hB hC c)) :=
      funext fun d => rfl
    rw [hg, hr, hq] at ht
    exact ht
  · obtain ⟨w, hw, hle⟩ := hp.availability (oldAt I X T hA hB hC c) (oldAt I X T hA hB hC v)
      (by
        change (cellΩ (oldAt I X T hA hB hC c).1).1 ⊆ (cellΩ (oldAt I X T hA hB hC v).1).1
        rw [cell_oldAt, cell_oldAt]; exact hs)
      (by rw [grade_oldAt, grade_oldAt]; exact hg)
    rw [cell_oldAt] at hw
    have hne : cellΩ w.1 ≠ (A, 2) := by
      rw [hw]
      intro h
      have h2 := congrArg Prod.snd h
      have h1 := v.2.2
      change CellScheme.grade lowerΩ v.1 ≤ 1 at h1
      change CellScheme.grade lowerΩ v.1 = 2 at h2
      omega
    obtain ⟨y, hy⟩ := SourceLayerCarrier.old_occurrence lowerΩ
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty)) 2 (by decide) hA
      w.1 hne
    have hcy : CellScheme.cell lowerΩ y = CellScheme.cell lowerΩ v.1 := by
      rw [← hw, hy]; exact (cell_old I X T hA hB hC y).symm
    refine ⟨⟨y, hcy ▸ v.2⟩, hcy, ?_⟩
    have hwy : w = oldAt I X T hA hB hC ⟨y, hcy ▸ v.2⟩ := Subtype.ext hy
    rw [hwy] at hle
    exact hle

/-! ## The maximal spare chart -/

/-- The spare rung of an anchor as an occurrence of the base. -/
def spareLow (a : Catalogue X 1) : Low :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) (spare a), by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.added_index]; exact GradedLe.refl _⟩

/-- A padded point as an occurrence of the base. -/
def ladderLow (v : Pt) : Low :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) v, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.added_index]; exact GradedLe.refl _⟩

/-- A present grade-one original as an occurrence of the base. -/
def originalLow (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) : Low :=
  ⟨RelativeLadderLayer.old I.boundary (card_pos hA) d, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.old_index]; exact hd⟩

theorem oldAt_ladderLow (v : Pt) :
    oldAt I X T hA hB hC (ladderLow I X T hA hB hC v) = ladderAt I X T hA hB hC v := rfl

theorem oldAt_originalLow (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) :
    oldAt I X T hA hB hC (originalLow I X T hA hB hC d hd) =
      originalAt I X T hA hB hC d (hd.trans one_le_two_index) := rfl

/-- The ladder row of a spare at a padded point is the actual ladder row. -/
theorem ladderRow_spare_added (a : Catalogue X 1) (v : Pt) :
    RelativeLadderLayer.ladderRow I.boundary (card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
      (spare a) (RelativeLadderLayer.added I.boundary (card_pos hA) v) =
      SupportLadderRows.row ranks₁ (spare a) v := by
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ (spare a))
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent (spare a))
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [RelativeLadderLayer.rankIndex_added]
  rfl

/-- The ladder row of a spare at an original is the rank-coded source of its field. -/
theorem ladderRow_spare_old (a : Catalogue X 1) (d : Cell I.boundary) :
    RelativeLadderLayer.ladderRow I.boundary (card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
      (spare a) (RelativeLadderLayer.old I.boundary (card_pos hA) d) =
      SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d)) := by
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ (spare a))
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent (spare a))
      (RelativeLadderLayer.old I.boundary (card_pos hA) d)) = _
  rw [RelativeLadderLayer.rankIndex_old, SupportLadderRows.ceiling_leaf]
  rfl

/-- The spare's row at a padded point is the rank-coded source at the point's index. -/
theorem row_spare (a : Catalogue X 1) (v : Pt) :
    SupportLadderRows.row ranks₁ (spare a) v =
      SupportLadderRows.source rungs (SupportLadderRows.index ranks₁ a v) := by
  rw [SupportLadderRows.row, SupportLadderRows.ceiling_leaf]
  rfl

/-- **The maximal spare chart**: a spare rung attaining `M₁ p`, with a chart through grade one,
bounded by `M₁ p`, reading every padded point exactly and every present grade-one original as the
rank-coded source of its field.  Extracted from lawfulness alone. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) = p (ladderAt I X T hA hB hC v)) ∧
      ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) =
          p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) := by
  obtain ⟨a, τ, hτ, hb, hr⟩ := RelativeLadderLayer.exists_leaf_chart I.boundary I.rows
    (card_pos hA) (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC)
    (zeroMember I X 1 le_rfl) (base_lawful I X T hA hB hC hp)
  have hleaf : RelativeLadderLayer.leafOccurrence I.boundary (card_pos hA) a =
      spareLow I X T hA hB hC a := rfl
  have hread (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      p (ladderAt I X T hA hB hC v) := by
    have h := hr (ladderLow I X T hA hB hC v)
    rw [← ladderRow_spare_added I X hA a v]
    exact h
  have hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p := by
    apply le_antisymm (le_spareSup I X T hA hB hC p a)
    apply Finset.sup_le
    intro b _
    rw [← hread]
    exact hb _
  refine ⟨a, τ, hτ, hmax, fun x => (hb x).trans_eq hmax, hread, fun d hd => ?_⟩
  have h := hr (originalLow I X T hA hB hC d hd)
  rw [← ladderRow_spare_old I X hA a d]
  exact h

/-! ## Uncapped recognition of the complete shadow vector -/

section Chart

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hτ hread

/-- **Uncapped complete-field recognition**: every shadow maximum is the chart's reading of the
rank-coded source of that field, present, hidden or future. -/
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC p f = τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs) (rank_le_rungs I X) a
    (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, row_spare]
  rfl

omit hτ in
/-- The spare reads `M₁ p`. -/
theorem read_spare (hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p) :
    τ (SupportLadderRows.source rungs rungs) = spareSup I X T hA hB hC p := by
  rw [← hmax, ← hread, row_spare, SupportLadderRows.index_leaf,
    FiniteProfileControllers.cut_refl]

/-- **Finite bottom reflection on the rank-coded values** of every field, when `M₁ p ≠ ⊥`. -/
theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p)
    (hne : spareSup I X T hA hB hC p ≠ ⊥) (f : Fld) :
    τ (SupportLadderRows.source rungs (ranks₁ a f)) = ⊥ ↔
      SupportLadderRows.source rungs (ranks₁ a f) = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨zeroMember I X 1 le_rfl⟩
  have hread' (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      min (p (ladderAt I X T hA hB hC v)) (spareSup I X T hA hB hC p) := by
    rw [hread]
    refine (min_eq_left ?_).symm
    rw [← hmax, ← hread, ← hread]
    exact hτ.mono (by
      rw [row_spare, row_spare, SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]
      exact SupportLadderRows.source_mono rungs (SupportLadderRows.index_le a v))
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC p := by
    rw [hread]; exact hmax
  have h := SupportLadderRows.bottom_reflection (rank_le_rungs I X) (rungs_pos I)
    (ladder_lawful I X T hA hB hC hp) (spare a) hτ.bot hne hread' hdiag (shadow a f)
  rwa [row_spare, index_shadow_self] at h

end Chart

/-- **Exact readback of present grade-one originals**: uncapped. -/
theorem present_readback_of_grade_one (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) :
    p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
      shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC hp
  rw [← horig d hd, shadowSup_eq_spare I X T hA hB hC hτ hread]

/-! ## Lawfulness and admission of the uncapped vector at grade one -/

theorem profile_inl (S : State I.right.scheme I.left.scheme) (d : Cell I.right.scheme) :
    S.profile (Sum.inl d) = S.privateValues d := rfl

theorem profile_inr (S : State I.right.scheme I.left.scheme) (d : Cell I.left.scheme) :
    S.profile (Sum.inr d) = S.donorValues d := rfl

/-- The uncapped shadow vector, as a growth state. -/
def uncapped (p : Occ → ExtOrd) : State I.right.scheme I.left.scheme :=
  ⟨fun d => shadowSup I X T hA hB hC p (Sum.inl d), fun d => shadowSup I X T hA hB hC p (Sum.inr d)⟩

theorem uncapped_profile (p : Occ → ExtOrd) (f : Fld) :
    (uncapped I X T hA hB hC p).profile f = shadowSup I X T hA hB hC p f := by
  cases f <;> rfl

section Admission

variable (hp : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) p) {a : Catalogue X 1}
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hmax : p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) a)) =
    spareSup I X T hA hB hC p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hp hτ hmax hb hread

/-- The transported rank-coded original vector on either original scheme is lawful through grade
one; at `M₁ p = ⊥` every value is `⊥`. -/
theorem uncapped_values_lawful {ιS : Type*} [DecidableEq ιS] {S : Finset ιS}
    {DS : CellScheme S} (semS : Semantics DS) (emb : Cell DS → Fld)
    (hlaw : RespectsSemanticsBelow semS (S, 1) (fun d => fields X 1 a (emb d.1))) :
    RespectsSemanticsBelow semS (S, 1) (fun d => shadowSup I X T hA hB hC p (emb d.1)) := by
  have hcoded := RelativeLadderLayer.rank_respects DS semS emb (fields X 1) a hlaw rungs
  have he : (fun d : DS.below (S, 1) => shadowSup I X T hA hB hC p (emb d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (emb d.1))) :=
    funext fun d => shadowSup_eq_spare I X T hA hB hC hτ hread (emb d.1)
  rw [he]
  by_cases hne : spareSup I X T hA hB hC p = ⊥
  · have hz : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hne)
    simp only [hz]
    exact respectsBelow_bot semS (S, 1)
  · exact map_respects_of_bottom_reflection hcoded (fun d => d.2.2) (boundedMap_of_witness hτ)
      (fun d => spare_bottom_reflection I X T hA hB hC hτ hread hp hmax hne (emb d.1))

/-- The uncapped vector is lawful on the private scheme through grade one. -/
theorem private_uncapped_lawful :
    RespectsSemanticsBelow I.right.rows (Finset.univ, 1)
      (fun d => (uncapped I X T hA hB hC p).privateValues d.1) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.right.rows Sum.inl (by
    have h := (state_admitted X a).private_lawful
    have he : (fun d : I.right.scheme.below (Finset.univ, 1) => (state X a).privateValues d.1) =
        fun d => fields X 1 a (Sum.inl d.1) :=
      funext fun d => congrFun (state_profile X a) (Sum.inl d.1)
    rw [he] at h
    exact h)

/-- The uncapped vector is lawful on the donor scheme through grade one. -/
theorem donor_uncapped_lawful :
    RespectsSemanticsBelow I.left.rows (Finset.univ, 1)
      (fun d => (uncapped I X T hA hB hC p).donorValues d.1) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.left.rows Sum.inr (by
    have h := (state_admitted X a).donor_lawful
    have he : (fun d : I.left.scheme.below (Finset.univ, 1) => (state X a).donorValues d.1) =
        fun d => fields X 1 a (Sum.inr d.1) :=
      funext fun d => congrFun (state_profile X a) (Sum.inr d.1)
    rw [he] at h
    exact h)

omit hp hmax hb in
/-- Every uncapped value is one-visible. -/
theorem uncapped_visible (f : Fld) : SelfVis 1 (shadowSup I X T hA hB hC p f) := by
  rw [shadowSup_eq_spare I X T hA hB hC hτ hread]
  exact selfVis_map hτ le_rfl (SupportLadderRows.source_visible _ _)

omit hp hmax hb in
/-- The uncapped vector agrees on the root: the anchor's fields do, hence their ranks. -/
theorem uncapped_shared (d : I.left.scheme.below X.root) :
    (uncapped I X T hA hB hC p).donorValues d.1 =
      (uncapped I X T hA hB hC p).privateValues (X.κ d).1 := by
  change shadowSup I X T hA hB hC p (Sum.inr d.1) = shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1)
  rw [shadowSup_eq_spare I X T hA hB hC hτ hread, shadowSup_eq_spare I X T hA hB hC hτ hread]
  have hv : fields X 1 a (Sum.inr d.1) = fields X 1 a (Sum.inl (X.κ d).1) := by
    rw [← state_profile X a]
    exact (state_admitted X a).shared d
  simp only [RelativeLadderLayer.ranks, fieldRank, hv]

/-- **Admission of the uncapped vector at grade one.**  The correctness clause is vacuous below the
activation grade; a grade-one chart does not transport it, so `1 < X.req.N` is explicit. -/
theorem admitted_one (hN : 1 < X.req.N) : Admitted X 1 (uncapped I X T hA hB hC p) where
  private_lawful := private_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  donor_lawful := donor_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  visible f := by rw [uncapped_profile]; exact uncapped_visible I X T hA hB hC hτ hread f
  shared := uncapped_shared I X T hA hB hC hτ hread
  correct h := absurd h (by omega)

end Admission

/-- **The uncapped shadow vector is admitted at grade one**, for every lawful section, below the
activation grade. -/
theorem exists_admitted_one (hp : RespectsSemanticsBelow Rows (A, 2) p) (hN : 1 < X.req.N) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 1 S ∧
      ∀ f, S.profile f = shadowSup I X T hA hB hC p f := by
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ := exists_spare_chart I X T hA hB hC hp
  exact ⟨uncapped I X T hA hB hC p, admitted_one I X T hA hB hC hp hτ hmax hb hread hN,
    uncapped_profile I X T hA hB hC p⟩

/-! ## The two-grade hidden-original projection -/

/-- The height at each grade: uncapped through grade one, the leaf maximum above. -/
def gradeHeight (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) (j : ℕ) :
    ExtOrd :=
  if j ≤ 1 then ⊤ else leafSup I X T hA hB hC p

theorem gradeHeight_antitone (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    Antitone (gradeHeight I X T hA hB hC p) := by
  intro j k hjk
  unfold gradeHeight
  split_ifs with hk hj hj
  · exact le_rfl
  · exact absurd (hjk.trans hk) hj
  · exact le_top
  · exact le_rfl

theorem gradeHeight_one (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    gradeHeight I X T hA hB hC p 1 = ⊤ := by
  unfold gradeHeight; rfl

theorem gradeHeight_two (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    gradeHeight I X T hA hB hC p 2 = leafSup I X T hA hB hC p := by
  unfold gradeHeight; rfl

/-- Lawfulness below grade zero is vacuous: every cell has positive grade. -/
theorem respectsBelow_zero {ιS : Type*} [DecidableEq ιS] {S : Finset ιS} {DS : CellScheme S}
    (semS : Semantics DS) (r : DS.below (S, 0) → ExtOrd) :
    RespectsSemanticsBelow semS (S, 0) r := by
  have hno (d : DS.below (S, 0)) : False := by
    have h1 := d.2.2
    have h2 := DS.grade_pos d.1
    change DS.grade d.1 ≤ 0 at h1
    omega
  exact ⟨fun d => (hno d).elim, fun d => (hno d).elim, fun d => (hno d).elim⟩

/-- **The projected section on one original scheme is lawful through grade two**, from the
uncapped grade-one section and the capped grade-two section. -/
theorem projection_lawful {ιS : Type*} [DecidableEq ιS] {S : Finset ιS} {DS : CellScheme S}
    (semS : Semantics DS) (ρ : Cell DS → ExtOrd)
    (h₁ : RespectsSemanticsBelow semS (S, 1) (fun d => ρ d.1))
    (h₂ : RespectsSemanticsBelow semS (S, 2)
      (fun d => min (ρ d.1) (leafSup I X T hA hB hC p))) :
    RespectsSemanticsBelow semS (S, 2)
      (fun d => min (ρ d.1) (gradeHeight I X T hA hB hC p (DS.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (gradeHeight_antitone I X T hA hB hC p)
  intro j hj
  change j ≤ 2 at hj
  rcases Nat.lt_or_ge j 1 with h0 | h1
  · have hj0 : j = 0 := by omega
    subst hj0
    exact respectsBelow_zero semS _
  rcases Nat.lt_or_ge j 2 with h1' | h2
  · have hj1 : j = 1 := by omega
    subst hj1
    rw [gradeHeight_one]
    have he : (fun d : DS.below (S, 1) => min (ρ d.1) (⊤ : ExtOrd)) = fun d => ρ d.1 :=
      funext fun d => min_eq_left le_top
    rw [he]
    exact h₁
  · have hj2 : j = 2 := by omega
    subst hj2
    rw [gradeHeight_two]
    exact h₂

/-- **The two-grade hidden-original projection.**  For every lawful section `p` below `(A, 2)`:
the projection `d ↦ min (B_p (field d)) (H (grade d))`, uncapped at grade one and capped at the
leaf maximum at grade two, is lawful through grade two on the private and on the donor scheme,
and every present original reads it exactly. -/
theorem two_grade_projection (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow I.right.rows (Finset.univ, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (Sum.inl d.1))
        (gradeHeight I X T hA hB hC p (I.right.scheme.grade d.1))) ∧
    RespectsSemanticsBelow I.left.rows (Finset.univ, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (Sum.inr d.1))
        (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1))) ∧
    (∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
      p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
        shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d)) ∧
    ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)),
      I.boundary.grade d = 2 →
      p (originalAt I X T hA hB hC d hd) =
        min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
          (leafSup I X T hA hB hC p) := by
  obtain ⟨a₁, τ, hτ, hmax₁, hb, hread₁, -⟩ := exists_spare_chart I X T hA hB hC hp
  obtain ⟨a₂, σ, hσ, hmax₂, -, hread₂⟩ := exists_leaf_chart I X T hA hB hC hp
  obtain ⟨S₂, hS₂, hS₂p⟩ := exists_admitted I X T hA hB hC hσ hread₂ hp hmax₂
  refine ⟨?_, ?_, present_readback_of_grade_one I X T hA hB hC hp,
    present_readback_of_grade_two I X T hA hB hC hp hσ hread₂⟩
  · apply projection_lawful I X T hA hB hC (p := p) I.right.rows
      (fun c => shadowSup I X T hA hB hC p (Sum.inl c))
    · exact private_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁
    · have h := hS₂.private_lawful
      have he : (fun d : I.right.scheme.below (Finset.univ, 2) => S₂.privateValues d.1) =
          fun d => min (shadowSup I X T hA hB hC p (Sum.inl d.1)) (leafSup I X T hA hB hC p) :=
        funext fun d => hS₂p (Sum.inl d.1)
      rw [he] at h
      exact h
  · apply projection_lawful I X T hA hB hC (p := p) I.left.rows
      (fun c => shadowSup I X T hA hB hC p (Sum.inr c))
    · exact donor_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁
    · have h := hS₂.donor_lawful
      have he : (fun d : I.left.scheme.below (Finset.univ, 2) => S₂.donorValues d.1) =
          fun d => min (shadowSup I X T hA hB hC p (Sum.inr d.1)) (leafSup I X T hA hB hC p) :=
        funext fun d => hS₂p (Sum.inr d.1)
      rw [he] at h
      exact h

/-! ## On the whole ordered boundary

The same conclusions on `I.rows`, the native catalogue's whole ordered boundary, without
reconstructing and gluing the two faces: the anchor's boundary lawfulness
(`GrowthOrderedBase.anchor_lawful`, `GrowthHigherSources.boundary_lawful_at`) feeds the generic
transports directly.  Root agreement of the grade-dependent projection follows from the uncapped
root agreement and root-grade preservation (`RootAttachment.grade`).  None of this uses the
admission hypothesis `1 < X.req.N`. -/

section Boundary

variable (hp : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) p) {a : Catalogue X 1}
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hmax : p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) a)) =
    spareSup I X T hA hB hC p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hp hτ hmax hb hread

/-- **Uncapped grade-one lawfulness on the whole ordered boundary.** -/
theorem boundary_uncapped_lawful :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1)) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.rows (GrowthOrderedBase.field I)
    (GrowthOrderedBase.anchor_lawful I X T a)

/-- **The two-grade projection on the whole ordered boundary**, from the uncapped grade-one
section and any admitted grade-two state with the capped profile. -/
theorem boundary_projection_lawful {S₂ : State I.right.scheme I.left.scheme}
    (hS₂ : Admitted X 2 S₂)
    (hS₂p : ∀ f, S₂.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p)) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
        (gradeHeight I X T hA hB hC p (I.boundary.grade d.1))) := by
  apply projection_lawful I X T hA hB hC (p := p) I.rows
    (fun c => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I c))
  · exact boundary_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  · have h := boundary_lawful_at I X T hS₂
    have he : (fun d : I.boundary.below (A, 2) => S₂.profile (GrowthOrderedBase.field I d.1)) =
        fun d => min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
          (leafSup I X T hA hB hC p) :=
      funext fun d => hS₂p _
    rw [he] at h
    exact h

omit hp hmax hb in
/-- **Root agreement of the grade-dependent projection**: uncapped root agreement together with
root-grade preservation. -/
theorem projection_shared (d : I.left.scheme.below X.root) :
    min (shadowSup I X T hA hB hC p (Sum.inr d.1))
        (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1)) =
      min (shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1))
        (gradeHeight I X T hA hB hC p (I.right.scheme.grade (X.κ d).1)) := by
  rw [T.grade d]
  exact congrArg (fun x => min x _) (uncapped_shared I X T hA hB hC hτ hread d)

end Boundary

/-- **The headline on the whole ordered boundary.**  For every lawful section `p` below `(A, 2)`:
the uncapped shadow vector is lawful through grade one on `I.rows`; the two-grade projection is
lawful through grade two on `I.rows`; the projection agrees on the root; every present original
reads it exactly.  No admission hypothesis is used. -/
theorem boundary_two_grade_projection (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1)) ∧
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
        (gradeHeight I X T hA hB hC p (I.boundary.grade d.1))) ∧
    (∀ d : I.left.scheme.below X.root,
      min (shadowSup I X T hA hB hC p (Sum.inr d.1))
          (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1)) =
        min (shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1))
          (gradeHeight I X T hA hB hC p (I.right.scheme.grade (X.κ d).1))) ∧
    (∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
      p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
        shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d)) ∧
    ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)),
      I.boundary.grade d = 2 →
      p (originalAt I X T hA hB hC d hd) =
        min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
          (leafSup I X T hA hB hC p) := by
  obtain ⟨a₁, τ, hτ, hmax₁, hb, hread₁, -⟩ := exists_spare_chart I X T hA hB hC hp
  obtain ⟨a₂, σ, hσ, hmax₂, -, hread₂⟩ := exists_leaf_chart I X T hA hB hC hp
  obtain ⟨S₂, hS₂, hS₂p⟩ := exists_admitted I X T hA hB hC hσ hread₂ hp hmax₂
  exact ⟨boundary_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁,
    boundary_projection_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁ hS₂ hS₂p,
    projection_shared I X T hA hB hC hτ hread₁,
    present_readback_of_grade_one I X T hA hB hC hp,
    present_readback_of_grade_two I X T hA hB hC hp hσ hread₂⟩

end
end VaughtConjecture.Knight.GrowthSpareRecognition

end

end _Consolidated_026
