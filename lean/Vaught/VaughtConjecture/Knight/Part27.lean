/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part20
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part23
public import VaughtConjecture.Knight.Part24
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.Knight.Part26

/-!
# `VaughtConjecture.Knight.Part27`

Consolidated from 31 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.FinalGateDecoding
section _Consolidated_001

/-! # Decoding the physical final-grade layer

Original-field support and common-grid agreement propagate to every physical
coordinate, including all marked nodes. A supported inverse therefore gives a
lawful decoded replacement with the whole source-cut vector retained. Neither
short original rows nor global bottom reflection is required for this step.

For a selected display without positive-prefix comparison, the separate decoder
theorem consumes lawful decoded predecessor sections and repairs composition
only at the newly installed short rows. The predecessor and catalogue producers
remain outside this module; no bountifulness of the output is assumed or proved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (I : Input D N X Q)

theorem master_eq_source (q : SourcePrefixLayer.Controller I.carrier N) (d : Cell I.carrier) :
    WeightedSourcePrefixLayer.master I.data I.weight q d = I.source (I.member q).1 d := by
  unfold source WeightedSourcePrefixLayer.master ScopedSourcePrefixLayer.Data.profile
  simp only [data, member_controller]

variable (hsupport : ∀ a d, D.grade d ≤ N →
  OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.lower a d))

include hsupport in
/-- All marked columns are included, regardless of whether they are selected. -/
theorem decode_source_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ I.grid) (hpos : h ≠ ⊥)
    (hag : Agree (I.fields b) (I.fields a) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop N) ν) (hreach : h ≤ ν h)
    (hgrid : ∀ z ∈ I.grid, z < h → ν z = z)
    (hfields : ∀ x, I.fields a x < h → ν (I.fields a x) = I.fields a x) :
    RespectsSemanticsBelow I.rows (A, N) (fun d => ν (I.source b d.1)) ∧
      ∀ d : I.carrier.below (A, N),
        min (ν (I.source b d.1)) h = min (I.source a d.1) h :=
  OrbitPrefixSupport.decode_respects_of_positive_cut hν
    (I.source_lawful a) (I.source_lawful b) (fun d => d.2.2)
    (I.grid_visible h hh) hpos hreach hgrid hfields
    (fun d => I.source_supported hsupport a d.1 d.2.2) (I.source_prefix b a hh hag)

variable (hfields : ∀ a x, Short N (I.fields a x))
variable (hgrid : ∀ z ∈ I.grid, Short N z)

include hsupport hfields hgrid in
theorem source_short (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    Short N (I.source a d) := by
  rcases I.source_supported hsupport a d hd with hz | hg | ⟨x, i, hi, he⟩
  · exact Or.inl hz
  · exact hgrid _ hg
  · rw [he]
    exact PrivateRowFactorization.short_replace (hfields a x) le_rfl hi

include hsupport hfields hgrid in
/-- Shortness is asserted only for the new owners, at their own grade. -/
theorem added_row_short (q : SourcePrefixLayer.Controller I.carrier N)
    (d : I.carrier.below (I.carrier.cell q.1)) : Short N (I.rows.E q.1 d) := by
  rw [WeightedSourcePrefixLayer.row_new, I.master_eq_source]
  have hs := I.source_short hsupport hfields hgrid (I.member q).1 d.1
    (by simpa only [CellScheme.grade, q.2] using d.2.2)
  rcases le_total (I.source (I.member q).1 d.1) (I.weight q) with h | h
  · rwa [min_eq_left h]
  · rw [min_eq_right h]
    rcases I.weight_kind q with hw | ⟨x, hw⟩
    · rw [hw]; exact hgrid _ I.ceiling_mem
    · rw [hw]; exact hfields (I.member q).1 x

include hsupport hfields hgrid in
/-- Long predecessor rows use their independently established decoded lawfulness;
only the new own-grade-short rows use repaired witness composition. -/
theorem decoded_respects (a : Q) {ν : ExtOrd → ExtOrd} (hν : Witness (gTop N) ν)
    (hlower : RespectsSemanticsBelow I.sem (A, N) (fun d => ν (I.lower a d.1))) :
    RespectsSemanticsBelow I.rows (A, N) (fun d => ν (I.source a d.1)) := by
  have hr := I.source_lawful a
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hh := hν.clause5 (I.source a d.1) (I.carrier.grade d.1)
      (by rw [gTop_of_le (show I.carrier.grade d.1 ≤ N from d.2.2)]; exact le_top)
      (I.carrier.grade d.1) le_rfl
    rwa [← hr.orderly d] at hh
  · intro c
    by_cases hc : I.carrier.cell c.1 = (A, N)
    · apply map_capped_locality
        (X := I.carrier.below (I.carrier.cell c.1))
        (c := (⟨c.1, GradedLe.refl _⟩ : I.carrier.below (I.carrier.cell c.1)))
        (grade := fun d => I.carrier.grade d.1) (E := I.rows.E c.1)
        (p := fun d => I.source a (CellScheme.below.incl c d).1)
        (fun d => d.2.2) c.2.2 _ (hr.orderly c).symm (hr.locality c) hν
      intro d
      change Short (I.carrier.cell c.1).2 (I.rows.E c.1 d)
      rw [hc]
      exact I.added_row_short hsupport hfields hgrid ⟨c.1, hc⟩ d
    · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
        I.positive I.height c.1 hc
      have hxc : GradedLe (D.cell x) (A, N) := by
        simpa only [hx, I.old_index] using c.2
      have ho : RespectsSemanticsBelow I.rows (I.carrier.cell (I.old x))
          (fun d => ν (I.source a d.1)) := by
        apply (WeightedSourcePrefixLayer.old_respects_iff I.data I.weight I.weight_visible
          (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated x)).mpr
        apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
          I.positive I.height I.separated I.sem x _).mpr
        simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
          I.source_old, CellScheme.below.mono] using hlower.mono hxc
      rcases c with ⟨c, hcl⟩
      dsimp only at hx
      subst c
      exact ho.locality ⟨I.old x, GradedLe.refl _⟩
  · intro c t hs hg
    obtain ⟨w, hw, hle⟩ := hr.availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FinalGateTransport
section _Consolidated_002

/-! # Exact predecessor lifting transport past the final gate layer

Any graded target excluding the new full grade-N index has exactly its old
occurrences and rows. The actual lower-domain equivalence transports arbitrary
local sections and original-cap lifting, not just selected source vectors.
This includes every proper-scope target and every target of grade below N.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (F : Input D N X Q)

/-- All occurrences below a target that excludes the added index are old. -/
def inheritedBelow (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, N) J) :
    D.below J ≃ F.carrier.below J :=
  Equiv.ofBijective (fun d => ⟨F.old d.1, by rw [F.old_index]; exact d.2⟩) ⟨by
    intro d e he
    exact Subtype.ext (F.old_strictMono.injective (congrArg Subtype.val he)), by
    intro d
    have hn : F.carrier.cell d.1 ≠ (A, N) := fun he => hJ (he ▸ d.2)
    obtain ⟨e, he⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      F.positive F.height d.1 hn
    have hd : GradedLe (D.cell e) J := by simpa only [he, F.old_index] using d.2
    exact ⟨⟨e, hd⟩, Subtype.ext he.symm⟩⟩

theorem inheritedBelow_respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, N) J)
    (p : F.carrier.below J → ExtOrd) :
    RespectsSemanticsBelow F.rows J p ↔
      RespectsSemanticsBelow F.sem J (p ∘ F.inheritedBelow J hJ) := by
  have h := respects_iff_of_equiv (sem' := F.sem) (sem := F.rows)
    (F.inheritedBelow J hJ)
    (fun d => (congrArg Prod.snd (F.old_index d.1)).symm)
    (fun d e => ?_) (fun c d hd => ?_) (p ∘ F.inheritedBelow J hJ)
  · have he : (p ∘ F.inheritedBelow J hJ) ∘ (F.inheritedBelow J hJ).symm = p := by
      funext d
      simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      (F.carrier.cell (F.old d.1)).1 ⊆ (F.carrier.cell (F.old e.1)).1
    rw [F.old_index, F.old_index]
    rfl
  · exact (F.inherited_row c.1 d).symm

/-- Old lifting clauses transport on their actual target-local domains.
No bountifulness of the extended output is assumed. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, N) J) (hlift : CappedLift F.sem h) : CappedLift F.rows h := by
  let hI : ¬ GradedLe (A, N) I := fun he => hJ (he.trans h)
  let eI := F.inheritedBelow I hI
  let eJ := F.inheritedBelow J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  intro p q γ hp hq hγ hag
  obtain ⟨r, hr, hcaps, hread⟩ := hlift (p ∘ eI) (q ∘ eJ) γ
    ((F.inheritedBelow_respects_iff I hI p).mp hp)
    ((F.inheritedBelow_respects_iff J hJ q).mp hq) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, ?_, ?_, ?_⟩
  · apply (F.inheritedBelow_respects_iff J hJ _).mpr
    have he : (r ∘ eJ.symm) ∘ eJ = r := by
      funext d
      simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact he.symm ▸ hr
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcaps (eJ.symm d)
  · intro d
    have he : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, he, hread]
    exact congrArg p (eI.apply_symm_apply d)

/-- The predecessor's lower-grade lift is the restoration clause on the
installed carrier, even when old proper grade-N owners remain present. -/
theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 < N)
    (hlift : CappedLift F.sem h) : CappedLift F.rows h :=
  F.inherited_lift h (fun he => not_le_of_gt hJ he.2) hlift

/-- Literal restoration above an owner cap on the installed rows. Only the
predecessor's lower-grade lifting clause is consumed. -/
theorem restore {S : Finset ι} (hS : S ⊆ A)
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hS, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {u : F.carrier.below (A, N) → ExtOrd}
    (hu : RespectsSemanticsBelow F.rows (A, N) u)
    {M : ExtOrd} (hM : SelfVis N M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = min (p e) M)
    (hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ M) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = p e) ∧
      (∀ d, min (r d) M = min (u d) M) ∧
      ∀ d, N - 1 < F.carrier.grade d.1 → r d ≤ M := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt F.positive)
  exact SingleFaceTailRestoration.exists_restore F.rows hS
    (F.lower_lift (show GradedLe (S, j) (A, j) from ⟨hS, le_rfl⟩)
      (Nat.lt_succ_self j) hlift) hp hu hM hread hhigh

/-- The complementary inactive branch needs no catalogue repair. -/
theorem lift_inactive {S : Finset ι} (hS : S ⊆ A)
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hS, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e)) γ = min (p e) γ)
    (hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ γ) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = p e := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt F.positive)
  exact SingleFaceTailRestoration.exists_inactive F.rows hS
    (F.lower_lift (show GradedLe (S, j) (A, j) from ⟨hS, le_rfl⟩)
      (Nat.lt_succ_self j) hlift) hp hq hγ hag hhigh

/-- A proper original semantic face stays occurrence-exact after the final
installation, with its full lower domains and long rows unchanged. -/
def inheritedFace {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : S ⊆ A) (hne : S ≠ A) (E : ExactSemanticFace sem₀ F.sem) :
    ExactSemanticFace sem₀ F.rows where
  map := ⟨F.old ∘ E.map, F.old_strictMono.injective.comp E.map.injective⟩
  index d := (F.old_index (E.map d)).trans (E.index d)
  exhaustive z hz := by
    obtain ⟨d, hd⟩ := F.proper_occurrence hS hne
      (⟨z, hz, le_rfl⟩ : F.carrier.below (S, F.carrier.grade z))
    obtain ⟨e, he⟩ := E.exhaustive d.1 d.2.1
    exact ⟨e, (congrArg F.old he).trans hd.symm⟩
  row c d := (F.inherited_row (E.map c) (E.belowMap c d)).trans (E.row c d)

theorem inheritedFace_order {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : S ⊆ A) (hne : S ≠ A) (E : ExactSemanticFace sem₀ F.sem)
    (hE : StrictMono E.map) : StrictMono (F.inheritedFace hS hne E).map :=
  F.old_strictMono.comp hE

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LadderWeightedSuccessor
section _Consolidated_003

/-! # A weighted grade-two successor of the installed ladder

The scalar input distinguishes retained birth-grade anchors from upper sources.
Only an upper source must have a lawful grade-two original restriction. Physical
predecessor lawfulness, bounds and prefix equations are constructed from the
grade-one renderer, including all unused rungs and shadows. Every weighted node
has a separately installed ceiling parent, including nodes of weight bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LadderWeightedSuccessor
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section
variable {ι X Q U V : Type*} [DecidableEq ι]
  [Fintype X] [Fintype Q] [Fintype U] [Fintype V] {A : Finset ι}

/-- Only original scalar conditions are supplied. None of the physical
predecessor receipts consumed by the weighted installer is a field. -/
structure Input (D : CellScheme A) where
  sem : Semantics D
  proper : ∀ d : Cell D, D.scope d ≠ A
  height : 2 ≤ A.card
  field : Cell D → X
  fields : Q → X → ExtOrd
  birth : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))
  anchor : U → Q
  upper : U → X → ExtOrd
  rank_match : ∀ u x, RelativeLadderLayer.ranks fields (anchor u) x =
    LadderScalarRendering.fieldRank (upper u) x
  incoming : ∀ u, RespectsSemanticsBelow sem (A, 2) (fun d => upper u (field d.1))
  visible : ∀ u x, SelfVis 1 (upper u x)
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis 2 h
  bounded : ∀ u x, upper u x ≤ ceiling
  nodeField : V → X
  node_visible : ∀ u v, SelfVis 2 (upper u (nodeField v))

namespace Input
variable {D : CellScheme A} (I : Input (X := X) (Q := Q) (U := U) (V := V) D)

abbrev one : 0 < A.card := lt_of_lt_of_le (by decide : 0 < 2) I.height
abbrev lower := RelativeLadderLayer.carrier D I.one (X := X) (Q := Q)
abbrev lowerRows := RelativeLadderLayer.rows D I.sem I.one I.field I.fields I.proper
abbrev Node := U × Option V
abbrev carrier := SourceLayerCarrier.scheme I.lower (Node (U := U) (V := V)) 2
  (by decide) I.height
abbrev old (d : Cell I.lower) : Cell I.carrier :=
  SourceLayerCarrier.toCell I.lower (Node (U := U) (V := V)) 2 (by decide) I.height (.inl d)
abbrev added (v : Node (U := U) (V := V)) : Cell I.carrier :=
  SourceLayerCarrier.toCell I.lower (Node (U := U) (V := V)) 2 (by decide) I.height (.inr v)

omit [Fintype U] [Fintype V] in
theorem separation (d : Cell I.lower) : ¬ GradedLe (A, 2) (I.lower.cell d) := by
  rcases RelativeLadderLayer.cell_cases D I.one d with ⟨x, rfl⟩ | ⟨v, rfl⟩
  · rw [RelativeLadderLayer.old_index]
    exact SeparatedSourceLayerCarrier.separated_of_proper D 2 I.proper x
  · rw [RelativeLadderLayer.added_index]
    exact fun h => (by omega : ¬ 2 ≤ 1) h.2

abbrev controller := SeparatedSourceLayerCarrier.controller I.lower (Node (U := U) (V := V))
  2 (by decide) I.height
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv I.lower (Node (U := U) (V := V))
  2 (by decide) I.height I.separation).symm
@[simp] theorem member_controller (v : Node (U := U) (V := V)) :
    I.member (I.controller v) = v := Equiv.symm_apply_apply _ v

def predecessor (u : U) : Cell I.lower → ExtOrd :=
  RelativeLadderLayer.renderWith D I.one I.field I.fields (I.anchor u) (I.upper u) I.ceiling

omit [Fintype U] [Fintype V] in
theorem predecessor_lawful (u : U) : RespectsSemanticsBelow I.lowerRows (A, 2)
    (fun d => I.predecessor u d.1) :=
  RelativeLadderLayer.renderWith_respects D I.sem I.one I.field I.fields I.proper _ _
    (I.rank_match u) (I.bounded u) (I.visible u)
    ((I.grid_visible _ I.ceiling_mem).mono (by decide)) (I.incoming u)

omit [Fintype U] [Fintype V] in
theorem predecessor_bound (u : U) (d : Cell I.lower) : I.predecessor u d ≤ I.ceiling :=
  RelativeLadderLayer.renderWith_bound D I.one I.field I.fields _ _ (I.bounded u) d

omit [Fintype U] [Fintype V] in
theorem predecessor_prefix (u v : U) {h : ExtOrd} (hh : h ≤ I.ceiling)
    (hag : Agree (I.upper u) (I.upper v) h) (d : Cell I.lower) :
    min (I.predecessor u d) h = min (I.predecessor v d) h :=
  RelativeLadderLayer.renderWith_agreement D I.one I.field I.fields
    (I.rank_match u) (I.rank_match v) (I.bounded u) (I.bounded v) hh hag d

def lowerVector (u : U) (d : Cell I.carrier) : ExtOrd :=
  match SourceLayerCarrier.toOcc I.lower (Node (U := U) (V := V)) 2 (by decide) I.height d with
  | .inl x => I.predecessor u x
  | .inr _ => ⊥

theorem lowerVector_old (u : U) (d : Cell I.lower) :
    I.lowerVector u (I.old d) = I.predecessor u d := by
  simp only [lowerVector, old, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data I.carrier 2 X where
  base := SeparatedSourceLayerCarrier.base I.lower (Node (U := U) (V := V)) 2
    (by decide) I.height I.separation I.lowerRows
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact I.separation x
  grid := I.grid
  bot_mem := I.bot_mem
  ceiling := I.ceiling
  ceiling_mem := I.ceiling_mem
  grid_bound := I.grid_bound
  grid_visible := I.grid_visible
  boundary q := I.upper (I.member q).1
  lower q := I.lowerVector (I.member q).1
  lower_bound q d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [lowerVector_old]
    exact I.predecessor_bound _ x
  lower_lawful q c hg hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c hc
    apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation I.lowerRows x _).mpr
    change RespectsSemanticsBelow I.lowerRows _ (fun d => I.lowerVector _ (I.old d.1))
    have hx : GradedLe (I.lower.cell x) (A, 2) :=
      ⟨I.lower.isPlan.subset_of_mem (I.lower.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [lowerVector_old, CellScheme.below.mono] using (I.predecessor_lawful _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    simpa only [lowerVector_old] using I.predecessor_prefix _ _ (I.grid_bound h hh) hag x

def nodeWeight (v : Node (U := U) (V := V)) : ExtOrd :=
  match v.2 with
  | none => I.ceiling
  | some x => I.upper v.1 (I.nodeField x)
def weight (q : Controller I.carrier 2) : ExtOrd := I.nodeWeight (I.member q)

theorem weight_visible (q : Controller I.carrier 2) : SelfVis 2 (I.weight q) := by
  unfold weight nodeWeight
  split
  · exact I.grid_visible _ I.ceiling_mem
  · exact I.node_visible _ _

theorem weight_bound (q : Controller I.carrier 2) : I.weight q ≤ I.ceiling := by
  unfold weight nodeWeight
  split
  · exact le_rfl
  · exact I.bounded _ _

theorem parent (q : Controller I.carrier 2) :
    ∃ p, I.data.boundary p = I.data.boundary q ∧ I.weight p = I.data.ceiling := by
  refine ⟨I.controller ((I.member q).1, none), ?_, ?_⟩
  · change I.upper (I.member (I.controller _)).1 = _
    rw [member_controller]; rfl
  · simp only [weight, member_controller, nodeWeight]; rfl

abbrev rows := WeightedSourcePrefixLayer.rows I.data I.weight I.weight_visible
abbrev source (u : U) := WeightedSourcePrefixLayer.master I.data I.weight (I.controller (u, none))

theorem source_lawful (u : U) : RespectsSemanticsBelow I.rows (A, 2)
    (fun d => I.source u d.1) :=
  WeightedSourcePrefixLayer.master_respects I.data I.weight I.weight_visible I.parent _

theorem inherited_row (c : Cell I.lower) (d : I.lower.below (I.lower.cell c)) :
    I.rows.E (I.old c) (SeparatedSourceLayerCarrier.ownerEquiv I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation c d) = I.lowerRows.E c d := by
  rw [WeightedSourcePrefixLayer.row_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ I.separation _ c d

theorem consistent (hs : I.sem.IsConsistent) : I.rows.IsConsistent := by
  apply WeightedSourcePrefixLayer.consistent I.data I.weight I.weight_visible I.parent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
    2 (by decide) I.height c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
    2 (by decide) I.height I.separation I.lowerRows x _).mpr
  simpa only [Function.comp_def, data, SeparatedSourceLayerCarrier.base_old] using
    RelativeLadderLayer.consistent D I.sem I.one I.field I.fields I.proper hs I.birth x

theorem source_old (u : U) (d : Cell I.lower) : I.source u (I.old d) = I.predecessor u d := by
  rw [source, WeightedSourcePrefixLayer.master_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation d)]
  change I.lowerVector (I.member (I.controller (u, none))).1 (I.old d) = _
  rw [member_controller, lowerVector_old]

theorem source_original (u : U) (d : Cell D) :
    I.source u (I.old (RelativeLadderLayer.old D I.one d)) = I.upper u (I.field d) := by
  rw [source_old]
  exact RelativeLadderLayer.renderWith_old D I.one I.field I.fields _ _ _ (I.rank_match u) d

theorem source_prefix (u v : U) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.upper u) (I.upper v) h)
    (d : I.carrier.below (A, 2)) : min (I.source u d.1) h = min (I.source v d.1) h := by
  apply WeightedSourcePrefixLayer.master_prefix I.data I.weight hh (q := I.controller (v, none))
    (p := I.controller (u, none)) ?_ d
  change Agree (I.upper (I.member (I.controller _)).1)
    (I.upper (I.member (I.controller _)).1) h
  simpa only [member_controller] using hag

/-- Higher proper original owners retain their own lawful domains. No grade
bound on the entire inherited carrier is used. -/
theorem source_below_lawful {j : ℕ} (u : U)
    (hj : RespectsSemanticsBelow I.sem (A, j)
      (fun d => I.upper u (I.field d.1))) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => I.source u d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : I.carrier.cell c.1 = (A, 2)
  · exact GradeCutLayerRows.cast_respects I.carrier I.rows hc.symm (I.source_lawful u)
  · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c.1 hc
    have hxc : GradedLe (I.lower.cell x) (A, j) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    rw [hx]
    apply (WeightedSourcePrefixLayer.old_respects_iff I.data I.weight I.weight_visible
      (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation x)).mpr
    apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation I.lowerRows x _).mpr
    have h := (RelativeLadderLayer.renderWith_respects D I.sem I.one I.field I.fields I.proper
      (I.anchor u) (I.upper u) (I.rank_match u) (I.bounded u) (I.visible u)
      ((I.grid_visible _ I.ceiling_mem).mono (by decide : 1 ≤ 2)) hj).mono hxc
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      source_old, predecessor, CellScheme.below.mono] using h

theorem source_bound (u : U) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ 2) :
    I.source u d ≤ I.ceiling :=
  WeightedSourcePrefixLayer.master_bound I.data I.weight _ d hd

theorem node_diagonal (v : Node (U := U) (V := V)) :
    I.rows.E (I.added v) ⟨I.added v, GradedLe.refl _⟩ = I.nodeWeight v := by
  have h := WeightedSourcePrefixLayer.diagonal I.data I.weight I.weight_visible I.weight_bound
    (I.controller v)
  change I.rows.E (I.controller v).1 ⟨(I.controller v).1, GradedLe.refl _⟩ = _
  exact h.trans (congrArg I.nodeWeight (I.member_controller v))

theorem source_parent (u : U) : I.source u (I.added (u, none)) = I.ceiling := by
  change WeightedSourcePrefixLayer.master I.data I.weight (I.controller (u, none))
    (I.controller (u, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  change min (cut I.grid _ _) (I.weight (I.controller (u, none))) = _
  simp only [data, member_controller, weight, nodeWeight]
  rw [cut_refl I.ceiling_mem I.grid_bound, min_self]

theorem weight_kind (q : Controller I.carrier 2) :
    I.weight q = I.data.ceiling ∨ ∃ x, I.weight q = I.data.boundary q x := by
  unfold weight nodeWeight
  split
  · exact Or.inl rfl
  · exact Or.inr ⟨I.nodeField _, rfl⟩

omit [Fintype U] [Fintype V] in
theorem predecessor_supported (u : U) (d : Cell I.lower) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd) (I.upper u)
      (I.predecessor u d) := by
  rcases RelativeLadderLayer.renderWith_supported D I.one I.field I.fields
      (I.anchor u) (I.upper u) I.ceiling d with hz | ⟨x, hx⟩ | hc
  · exact Or.inl hz
  · rw [show I.predecessor u d = I.upper u x from hx]
    rcases ExtOrd.cases (I.upper u x) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨x, 2, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < 2
      · exact Or.inr (Or.inr ⟨x, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨x, 2, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · apply Or.inr; apply Or.inl
    change RelativeLadderLayer.renderWith D I.one I.field I.fields _ _ _ _ ∈ I.grid
    rw [hc]; exact I.ceiling_mem

theorem source_supported (u : U) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ 2) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper u) (I.source u d) := by
  have h := WeightedSourcePrefixLayer.master_supported I.data I.weight I.weight_visible
    I.weight_kind (fun q d _ hn => ?_) (I.controller (u, none)) d hd
  · simpa only [source, data, member_controller] using h
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hn
    change OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper (I.member q).1) (I.lowerVector _ (I.old x))
    rw [lowerVector_old]
    exact I.predecessor_supported (I.member q).1 x

theorem source_prefix_all (u v : U) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.upper u) (I.upper v) h) (d : Cell I.carrier) :
    min (I.source u d) h = min (I.source v d) h := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_prefix u v hh hag ⟨d, hd.symm ▸ GradedLe.refl _⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old, source_old]
    exact I.predecessor_prefix u v (I.grid_bound h hh) hag x

theorem source_supported_all (u : U) (d : Cell I.carrier) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper u) (I.source u d) := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_supported u d (by simp only [CellScheme.grade, hd, le_refl])
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old]
    exact I.predecessor_supported u x

theorem source_bound_all (u : U) (d : Cell I.carrier) : I.source u d ≤ I.ceiling := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_bound u d (by simp only [CellScheme.grade, hd, le_refl])
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old]
    exact I.predecessor_bound u x

/-- Literal original rows survive both layers, on the composed actual domains. -/
theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    I.rows.E (I.old (RelativeLadderLayer.old D I.one c))
      (SeparatedSourceLayerCarrier.ownerEquiv I.lower (Node (U := U) (V := V))
        2 (by decide) I.height I.separation _
        (RelativeLadderLayer.ownerEquiv D I.one I.proper c d)) = I.sem.E c d := by
  rw [I.inherited_row]
  exact RelativeLadderLayer.inherited_row D I.sem I.one I.field I.fields I.proper c d

end Input
end
end VaughtConjecture.Knight.LadderWeightedSuccessor

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrdinaryFinalCatalogue
section _Consolidated_004

/-! # The ordinary catalogue on the actual final gate layer

Use the finite ordinary catalogue, including its gate-off members, as the
controller inventory of `FinalGateLayer`. Gate visibility, field bounds and
shortness follow from catalogue membership. Predecessor sources and their
whole-coordinate prefix agreement remain inputs to the installer; no scope
recursion or bountifulness is asserted here.

The actual donor/private vector has a catalogue representative with one faithful
decoder, including literal tops and an active gate. This is a field-level
selected-display producer, not yet lawfulness of its physical rendering.

The scalar catalogue is V-C's (`04276e9`, updated to `7a1deef` with the
unprimed APIs preserved). The physical layer uses KVC's weighted installer
and the reviewer's final-gate construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SourcePrefixRows
open PairedSlotComparison SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

abbrev Member := ↥R.Catalogue

instance : Fintype (Member R) := R.catalogue_finite.fintype

theorem member_short (a : Member R) (f : Field P C) : Short N (a.val f) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 f

theorem member_bound (a : Member R) (f : Field P C) :
    a.val f ≤ CanonicalFieldLayer.ceiling N (Field P C) := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem member_gate_visible (a : Member R) : SelfVis N (a.val .gate) := by
  obtain ⟨st, -, -, hg, he⟩ := a.property.2
  rw [← he]
  rw [st.sourceProfile_of_present (f := .gate) R.one_le_N]
  exact hg

include R in
theorem req_grade_le (d : Cell P.scheme) : P.scheme.grade d ≤ N :=
  (Ref.gradeP_le d).trans (R.arity_lt).le

include R in
theorem field_grade_le (f : Field P C) : f.grade ≤ N := by
  cases f with
  | req d => exact req_grade_le R d
  | priv d => exact gradeC_le d
  | gate => exact R.one_le_N

/-- No future fields remain when the acquired context has arity `N`. -/
theorem profile_present (st : R.State N) (f : Field P C) :
    st.sourceProfile f = st.numeric f (field_grade_le R f) :=
  st.sourceProfile_of_present (field_grade_le R f)

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- Install the catalogue with the common canonical grid. Only predecessor
semantics and source-section data are supplied; all new rows are constructed. -/
def install (sem : Semantics D) (hA : N ≤ A.card)
    (hsep : ∀ d : Cell D, ¬ GradedLe (A, N) (D.cell d))
    (lower : Member R → Cell D → ExtOrd)
    (hlaw : ∀ a, RespectsSemanticsBelow sem (A, N) (fun d => lower a d.1))
    (hbound : ∀ a d, D.grade d ≤ N →
      lower a d ≤ CanonicalFieldLayer.ceiling N (Field P C))
    (hprefix : ∀ a b h, h ∈ sourceGrid N (Fintype.card (Field P C)) →
      Agree a.val b.val h → ∀ d, D.grade d ≤ N →
        min (lower a d) h = min (lower b d) h) :
    FinalGateLayer.Input D N (Field P C) (Member R) where
  sem := sem
  positive := R.one_le_N
  height := hA
  separated := hsep
  fields a := a.val
  gate := .gate
  grid := sourceGrid N (Fintype.card (Field P C))
  bot_mem := sourceGrid_bot _ _
  ceiling := CanonicalFieldLayer.ceiling N (Field P C)
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound N (Field P C) hh
  grid_visible _ hh := sourceGrid_visible hh
  lower := lower
  lower_lawful := hlaw
  lower_bound := hbound
  lower_prefix := hprefix
  gate_visible := member_gate_visible R
  gate_bound a := member_bound R a .gate

/-- One catalogue member and one decoder recover the actual complete field
vector. The gate is literally top after decoding, not merely positive. -/
theorem exists_actual_member_reflecting :
    ∃ (a : Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      (∀ d : Cell P.scheme, δ (a.val (.req d)) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (a.val (.priv d)) = R.vact d) ∧
      δ (a.val .gate) = ⊤ ∧
      ∀ f, δ (a.val f) = ⊥ ↔ a.val f = ⊥ := by
  let st := resync (R.actualState N)
  have hadm : R.Admitted st.sourceProfile :=
    ⟨st, (R.actual_admissible N).resync, resync_synchronized (R.actual_admissible N),
      TopSupport.selfVis_top_ext N, rfl⟩
  obtain ⟨b, -, -, hprefix, -, hb, hcan, δ, hδ, hr⟩ := hadm.exists_terminal 0
  refine ⟨⟨PairedSlotEncoding.normalize N b, hcan, hb⟩, δ, hδ, ?_, ?_, ?_, ?_⟩
  · intro d
    exact (hr (.req d)).trans (profile_present R st (.req d))
  · intro d
    exact (hr (.priv d)).trans (profile_present R st (.priv d))
  · exact (hr .gate).trans (profile_present R st .gate)
  · intro f
    rw [hr, PairedSlotEncoding.normalize_bot_iff]
    exact (bottom_pattern_of_cap_agreement (ofOrd_ne_bot 0) hprefix f).symm

/-- The field-level exact display, without its finite reflection receipt. -/
theorem exists_actual_member :
    ∃ (a : Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      (∀ d : Cell P.scheme, δ (a.val (.req d)) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (a.val (.priv d)) = R.vact d) ∧
      δ (a.val .gate) = ⊤ := by
  obtain ⟨a, δ, hw, hP, hC, hg, -⟩ := exists_actual_member_reflecting R
  exact ⟨a, δ, hw, hP, hC, hg⟩

end
end VaughtConjecture.Knight.OrdinaryFinalCatalogue

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FinalGateCompletion
section _Consolidated_005

/-! # Coding and completeness of the actual final gate layer

New weighted rows are coded because every master reading is supported by the
coded original field vector and grid. Old rows remain literal. Completeness
through the final active grade only needs the predecessor's missing-index
ledger, and does not assume that the predecessor is already complete there.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (F : Input D N X Q)

theorem node_row (a : Q) (marked : Bool)
    (d : F.carrier.below (F.carrier.cell (F.added a marked))) :
    F.rows.E (F.added a marked) d = min (F.source a d.1) (F.nodeWeight (a, marked)) := by
  have hm : WeightedSourcePrefixLayer.master F.data F.weight (F.controller (a, marked)) d.1 =
      F.source a d.1 := by
    simp only [source, WeightedSourcePrefixLayer.master, ScopedSourcePrefixLayer.Data.profile,
      data, member_controller]
  exact (WeightedSourcePrefixLayer.row_new F.data F.weight F.weight_visible
    (F.controller (a, marked)) d).trans (by
      rw [hm]
      simp only [weight, member_controller])

theorem grade_bound (hD : ∀ d : Cell D, D.grade d ≤ N) :
    ∀ d : Cell F.carrier, F.carrier.grade d ≤ N := by
  intro d
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D (Node (Q := Q)) N
    F.positive F.height).surjective d
  change (F.carrier.cell (SourceLayerCarrier.toCell D (Node (Q := Q)) N
    F.positive F.height x)).2 ≤ N
  rw [SourceLayerCarrier.cell_toCell]
  cases x with
  | inl c => exact hD c
  | inr a => exact le_rfl

theorem coded (hc : F.sem.IsCoded)
    (hfields : ∀ a f, IsCodedLabel N (F.fields a f))
    (hgrid : ∀ z ∈ F.grid, IsCodedLabel N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d)) :
    F.rows.IsCoded := by
  apply CanonicalCodingSupport.layer D (Node (Q := Q)) N F.positive F.height F.separated
    F.sem F.rows hc F.inherited_row
  rintro ⟨a, marked⟩ d
  rw [F.node_row]
  have hs : IsCodedLabel N (F.source a d.1) := CanonicalCodingSupport.supported
    hgrid (hfields a) (F.source_supported hsupport a d.1 (by
      simpa only [CellScheme.grade, F.added_index] using d.2.2))
  have hw : IsCodedLabel N (F.nodeWeight (a, marked)) := by
    unfold nodeWeight
    split
    · exact hfields a F.gate
    · exact hgrid _ F.ceiling_mem
  rcases le_total (F.source a d.1) (F.nodeWeight (a, marked)) with he | he
  · rwa [min_eq_left he]
  · rwa [min_eq_right he]

/-- Fill the unique missing full active index by an actual ceiling leaf. -/
theorem complete_through (seed : Q)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N → J ≠ (A, N) → ∃ d, D.cell d = J) :
    ∀ J ∈ Plan.gradedPlan F.carrier.plan, J.2 ≤ N → ∃ d, F.carrier.cell d = J := by
  intro J hJ hJN
  by_cases he : J = (A, N)
  · exact ⟨F.added seed false, (F.added_index seed false).trans he.symm⟩
  · obtain ⟨d, hd⟩ := hc J hJ hJN he
    exact ⟨F.old d, (F.old_index d).trans hd⟩

end
end VaughtConjecture.Knight.FinalGateLayer.Input

namespace VaughtConjecture.Knight.OrdinaryFinalCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref PairedSlotComparison
noncomputable section
variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

theorem member_coded (a : Member R) (f : Field P C) : IsCodedLabel N (a.val f) := by
  rcases mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded (Field P C) N a.property.1 f)
    with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩

end
end VaughtConjecture.Knight.OrdinaryFinalCatalogue

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.FinalGateApex
section _Consolidated_006

/-! # A mute apex above the final active gate layer

The only new occurrence has grade N+1 on a scope of size N+1. Every final-gate
row and occurrence remains literal; all proper faces are unchanged. A lawful
grade-N display extends by bottom and retains its stage bound. Consistency,
coding and completeness are constructed from the explicit predecessor
receipts. Bountifulness consumes the final-gate pair theorem, separately.

This uses the mute base of `MaximalFullLayer`, not its active-apex operation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateApex
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ}
variable (F : FinalGateLayer.Input D N X Q)
variable (hD : ∀ d : Cell D, D.grade d ≤ N) (hcard : A.card = N + 1)

abbrev scheme := MaximalFullLayer.scheme F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev old := MaximalFullLayer.old F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev apex := MaximalFullLayer.apex F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev rows := MaximalFullLayer.base F.carrier F.rows N (N + 1) (F.grade_bound hD)
  (Nat.lt_succ_self N) hcard.ge
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv F.carrier N (N + 1) (F.grade_bound hD)
  (Nat.lt_succ_self N) hcard.ge

theorem old_index (d : Cell F.carrier) : (scheme F hcard).cell (old F hcard d) =
    F.carrier.cell d := MaximalFullLayer.old_index _ _ _ _ _ _

theorem apex_index : (scheme F hcard).cell (apex F hcard) = (A, N + 1) :=
  MaximalFullLayer.apex_index _ _ _ _ _

theorem old_order : StrictMono (old F hcard) := SourceLayerCarrier.old_order _ _ _ _ _

theorem old_row (c : Cell F.carrier) (d : F.carrier.below (F.carrier.cell c)) :
    (rows F hD hcard).E (old F hcard c) (ownerEquiv F hD hcard c d) = F.rows.E c d :=
  MaximalFullLayer.inherited_row _ _ _ _ _ _ _ c d

theorem complete (seed : Q)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N → J ≠ (A, N) → ∃ d, D.cell d = J) :
    (scheme F hcard).IsComplete := by
  apply MaximalFullLayer.complete F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
  intro J hJ hne
  apply F.complete_through seed hc J hJ
  obtain ⟨hmem, _, hj⟩ := Plan.mem_gradedPlan.mp hJ
  have hs := F.carrier.isPlan.subset_of_mem hmem
  have hc' := Finset.card_le_card hs
  by_contra hn
  have hsz : J.1.card = A.card := by rw [hcard] at hc' ⊢; omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hs hsz.ge
  apply hne
  apply Prod.ext he
  rw [hcard] at hc'
  omega

theorem consistent (hc : F.sem.IsConsistent) : (rows F hD hcard).IsConsistent :=
  MaximalFullLayer.consistent _ _ _ _ _ _ _ (F.consistent hc)

theorem coded (hc : F.rows.IsCoded) : (rows F hD hcard).IsCoded :=
  MaximalFullLayer.coded _ _ _ _ _ _ _ hc

/-- The final-layer pair theorem is consumed here, not assumed in a scope
operator or hidden in the selected display. -/
theorem bountiful (hb : F.rows.IsBountiful) : (rows F hD hcard).IsBountiful :=
  MaximalFullLayer.bountiful _ _ _ _ _ _ _ F.positive hb

abbrev lowerEquiv : F.carrier.below (A, N) ≃ (scheme F hcard).below (A, N) :=
  HighLayerBountiful.equiv F.carrier Unit (N + 1) (by omega) hcard.ge (A, N)
    (fun h => (Nat.not_succ_le_self N) h.2)

def display (p : F.carrier.below (A, N) → ExtOrd) : Cell (scheme F hcard) → ExtOrd :=
  CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm)

theorem display_old (p : F.carrier.below (A, N) → ExtOrd) (d : F.carrier.below (A, N)) :
    display F hcard p (old F hcard d.1) = p d := by
  change CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm)
    ((lowerEquiv F hcard) d).1 = p d
  rw [CellScheme.zeroAbove_low]
  exact congrArg p ((lowerEquiv F hcard).symm_apply_apply d)

theorem display_apex (p : F.carrier.below (A, N) → ExtOrd) :
    display F hcard p (apex F hcard) = ⊥ := by
  apply CellScheme.zeroAbove_high
  change ¬ ((scheme F hcard).cell (apex F hcard)).2 ≤ N
  rw [apex_index]
  exact Nat.not_succ_le_self N

theorem display_lawful {p : F.carrier.below (A, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (A, N) p) :
    RespectsSemantics (rows F hD hcard) (display F hcard p) := by
  apply RespectsSemanticsBelow.zeroAbove
  exact (HighLayerBountiful.respects_iff F.carrier Unit (N + 1) (by omega) hcard.ge N
    (F.grade_bound hD) (Nat.lt_succ_self N) F.rows (rows F hD hcard)
    (old_row F hD hcard) (A, N) (fun h => (Nat.not_succ_le_self N) h.2) p).mp hp

/-- Any lawful whole section restricts to the actual final active layer.
This applies to arbitrary ambients, not only constructed displays. -/
theorem restrict_lawful {q : Cell (scheme F hcard) → ExtOrd}
    (hq : RespectsSemantics (rows F hD hcard) q) :
    RespectsSemanticsBelow F.rows (A, N) (fun d => q (old F hcard d.1)) := by
  exact HighLayerBountiful.pullback_respects F.carrier Unit (N + 1) (by omega) hcard.ge N
    (F.grade_bound hD) (Nat.lt_succ_self N) F.rows (rows F hD hcard)
    (old_row F hD hcard) (fun h => (Nat.not_succ_le_self N) h.2) (hq.toBelow (A, N))

theorem display_bound {α : Ordinal.{0}} {p : F.carrier.below (A, N) → ExtOrd}
    (hp : ∀ d, p d < ofOrd α ∨ p d = ⊤) :
    ∀ d, display F hcard p d < ofOrd α ∨ display F hcard p d = ⊤ := by
  intro d
  by_cases hd : (scheme F hcard).grade d ≤ N
  · let d' : (scheme F hcard).below (A, N) :=
      ⟨d, (scheme F hcard).isPlan.subset_of_mem ((scheme F hcard).scope_mem_plan d), hd⟩
    change CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm) d'.1 < ofOrd α ∨
      CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm) d'.1 = ⊤
    rw [CellScheme.zeroAbove_low]
    exact hp ((lowerEquiv F hcard).symm d')
  · rw [display, CellScheme.zeroAbove_high _ hd]
    exact Or.inl (bot_lt_ofOrd _)

/-- Any proper original face survives the apex with every row and occurrence. -/
def properFace {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : ¬ A ⊆ S) (E : ExactSemanticFace sem₀ F.rows) :
    ExactSemanticFace sem₀ (rows F hD hcard) where
  map := ⟨old F hcard ∘ E.map, (old_order F hcard).injective.comp E.map.injective⟩
  index d := (old_index F hcard _).trans (E.index d)
  exhaustive z hz := by
    have hn : (scheme F hcard).cell z ≠ (A, N + 1) := fun he => hS (by
      change ((scheme F hcard).cell z).1 ⊆ S at hz
      simpa only [he] using hz)
    obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence F.carrier Unit (N + 1)
      (by omega) hcard.ge z hn
    have hs : F.carrier.scope x ⊆ S := by
      change ((scheme F hcard).cell z).1 ⊆ S at hz
      rw [hx, old_index] at hz
      exact hz
    obtain ⟨d, hd⟩ := E.exhaustive x hs
    exact ⟨d, (congrArg (old F hcard) hd).trans hx.symm⟩
  row c d := (old_row F hD hcard (E.map c) (E.belowMap c d)).trans (E.row c d)

theorem properFace_order {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : ¬ A ⊆ S) (E : ExactSemanticFace sem₀ F.rows) (hE : StrictMono E.map) :
    StrictMono (properFace F hD hcard hS E).map := (old_order F hcard).comp hE

end
end VaughtConjecture.Knight.FinalGateApex

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.OrdinaryFinalDisplay
section _Consolidated_007

/-! # A selected physical display for the ordinary final layer

Construct a terminal catalogue member and its decoder from the actual ordinary
state. Decode every physical coordinate. Old long rows are handled by finite
bottom reflection on their original fields; new rows by own-grade shortness.
In particular **decoded predecessor lawfulness is derived**, not an input.

The remaining predecessor premises are explicit: original field readback,
original-field orbit support, common-grid source agreement (in `Input`), and
the ownerwise short-or-original classification. They are the scope-construction
contract, not a bountifulness assumption. This display, with both original
vectors literal and a top marked gate, does not establish unrestricted lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalDisplay
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- Decode the selected complete source on the **actual** installed carrier.
The long-row alternative only concerns values at its real arguments. -/
theorem exists_actual_display
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d)) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (δ : ExtOrd → ExtOrd),
      Witness (gTop N) δ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => δ (F.source a d.1)) ∧
      (∀ d : Cell P.scheme, δ (F.source a (F.old (req d))) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (F.source a (F.old (priv d))) = R.vact d) ∧
      δ (F.source a (F.added a true)) = ⊤ ∧
      δ (F.source a (F.added a false)) = ⊤ := by
  obtain ⟨a, δ, hδ, hP, hC, hg, hreflect⟩ := exists_actual_member_reflecting R
  have hlower : RespectsSemanticsBelow F.sem (A, N) (fun d => δ (F.lower a d.1)) := by
    apply map_respects_of_short_or_reflecting (F.lower_lawful a) (fun d => d.2.2) hδ
    intro c
    rcases howners a c with hs | ho
    · exact Or.inl hs
    · refine Or.inr ?_
      intro d
      obtain ⟨f, hf⟩ := ho d
      change δ (F.lower a d.1) = ⊥ ↔ F.lower a d.1 = ⊥
      rw [hf]
      exact hreflect f
  have hshort : ∀ b f, Short N (F.fields b f) := by
    intro b f
    rw [hfields]
    exact member_short R b f
  refine ⟨a, δ, hδ, F.decoded_respects hsupport hshort hgrid a hδ hlower, ?_, ?_, ?_, ?_⟩
  · intro d
    rw [F.source_old, hreq]
    exact hP d
  · intro d
    rw [F.source_old, hpriv]
    exact hC d
  · rw [F.source_own_marked, hgate, hfields]
    exact hg
  · rw [F.source_own_leaf]
    apply top_le_iff.mp
    have hb := hδ.mono (F.gate_bound a)
    rw [hgate, hfields, hg] at hb
    exact hb

end
end VaughtConjecture.Knight.OrdinaryFinalDisplay

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.OrdinaryFinalReadback
section _Consolidated_008

/-! # Capped readback from arbitrary lawful final-layer sections

Availability at the retained private cap chooses an actual installed ceiling
leaf. Its locality gives the whole-coordinate chart; one positive marked node
forces the chosen source's gate positive. Literal private retention then supplies
every cap and representative receipt in V-C's one-chart readback theorem.

Only the **chosen catalogue member** is admitted. The arbitrary physical section
is not assumed synchronized, decoded, or admitted. No LOW clause, anchor,
protected flexibility, or literal-top readback is used. The predecessor's
original occurrence maps and literal source equations remain explicit inputs;
this file does not build the predecessor or prove final-layer bountifulness.

`CappedDonorCappedReadback` is ported unchanged from V-C's `04276e9`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalReadback
open Transform Value ExtOrd CappedDonor CappedDonor.Ref OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- An inherited occurrence in the final active lower set. -/
abbrev oldAt (d : Cell D) (hd : D.grade d ≤ N) : F.carrier.below (A, N) :=
  ⟨F.old d, by
    rw [F.old_index]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩⟩

variable (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
variable (hreqGrade : ∀ d, D.grade (req d) = P.scheme.grade d)
variable (hprivGrade : ∀ d, D.grade (priv d) = C.scheme.grade d)

abbrev reqAt (d : Cell P.scheme) : F.carrier.below (A, N) :=
  oldAt R F (req d) ((hreqGrade d).trans_le (req_grade_le R d))

abbrev privAt (d : Cell C.scheme) : F.carrier.below (A, N) :=
  oldAt R F (priv d) ((hprivGrade d).trans_le (gradeC_le d))

/-- Capped correctness on **all** donor occurrences follows from the installed
rows, literal private retention, and a single positive physical gate occurrence. -/
theorem capped_readback
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    {v : F.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow F.rows (A, N) v)
    (hretain : ∀ d, v (privAt R F priv hprivGrade d) = R.vact d)
    (b : OrdinaryFinalCatalogue.Member R) (hpositive : v (F.addedAt b true) ≠ ⊥)
    (d : Cell P.scheme) :
    min (v (reqAt R F req hreqGrade d)) (R.cut R.vactL) =
      min (R.p d) (R.cut R.vactL) := by
  let c := privAt R F priv hprivGrade R.cap
  have hc : F.carrier.grade c.1 = N :=
    (congrArg Prod.snd (F.old_index (priv R.cap))).trans
      ((hprivGrade R.cap).trans (congrArg Prod.snd R.cap_cell))
  have hpos : v c ≠ ⊥ := by
    rw [hretain]
    exact ne_bot_of_gt R.cap_pos
  obtain ⟨a, hca, hga, τ, hτ, -, hr⟩ := F.exists_active_chart hv c hc hpos b hpositive
  have hm : R.vact R.cap ≤ v (F.addedAt a false) := by
    simpa only [c, hretain] using hca
  obtain ⟨st, hst, -, -, hp⟩ := a.property.2
  have hsu (e : P.scheme.below (effP nP N)) : a.val (.req e.1) = st.u e :=
    (congrFun hp (.req e.1)).symm.trans (profile_present R st (.req e.1))
  have hsv (e : C.scheme.below (effC N N)) : a.val (.priv e.1) = st.v e :=
    (congrFun hp (.priv e.1)).symm.trans (profile_present R st (.priv e.1))
  have hg : st.gate ≠ ⊥ := by
    rw [hgate, hfields] at hga
    have he : a.val .gate = st.gate :=
      (congrFun hp .gate).symm.trans (profile_present R st .gate)
    exact he ▸ hga
  have hu (e : P.scheme.below (effP nP N)) :
      τ (st.u e) = min (v (reqAt R F req hreqGrade e.1)) (v (F.addedAt a false)) := by
    have he := hr (reqAt R F req hreqGrade e.1)
    simpa only [reqAt, oldAt, F.source_old, hreq, hsu] using he
  have hread (e : C.scheme.below (effC N N)) (he : R.vact e.1 ≤ R.vact R.cap) :
      τ (st.v e) = R.vact e.1 := by
    have hr' := hr (privAt R F priv hprivGrade e.1)
    simpa only [privAt, oldAt, F.source_old, hpriv, hsv, hretain,
      min_eq_left (he.trans hm)] using hr'
  exact Ref.capped_readback le_rfl hst le_rfl hτ hm hu
    (hread (R.capC le_rfl) le_rfl)
    (fun i => hread (CellScheme.below.mono (R.capLe le_rfl) (R.lowRef i))
      (R.ref_lt_cap i).le) hg (CappedDonor.Ref.reqCell d (req_grade_le R d))

end
end VaughtConjecture.Knight.OrdinaryFinalReadback

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.OrdinaryFinalRepair
section _Consolidated_009

/-! # Ordinary catalogue repair on every installed final-layer coordinate

V-C's scalar package (`414cb17`, ported unchanged) constructs the repaired
catalogue member and supported inverse. The actual source-prefix theorem then
gives a lawful physical image preserving every source-cut coordinate, including
all fixed marked columns and unused predecessor auxiliaries. The proper private
prescription is read literally. No physical completion or decoder is an input.

The source cut is not the original external cap. Owner alignment and outgoing
decoding are connected separately; this result alone is not arbitrary-input
lifting. The explicit predecessor support/section contract is unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SourcePrefixRows
open OrdinaryFinalCatalogue CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- A proper private repair is installed in the fixed physical inventory with
lawfulness and the entire source-cut vector constructed. -/
theorem exists_source_repair
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (priv : Cell C.scheme ↪ Cell D)
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    (a : OrdinaryFinalCatalogue.Member R)
    {v : C.scheme.below (effC N N) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC N N) v) (hproper : ∀ d, v d ≠ ⊤)
    {B : ℕ} (hB : grid N B ∈ F.grid)
    (hag : ∀ d, min (v d) (grid N B) = min (a.val (.priv d.1)) (grid N B)) :
    ∃ (b : OrdinaryFinalCatalogue.Member R) (κ : ExtOrd → ExtOrd),
      Witness (gTop N) κ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => κ (F.source b d.1)) ∧
      (∀ d : F.carrier.below (A, N),
        min (κ (F.source b d.1)) (grid N B) = min (F.source a d.1) (grid N B)) ∧
      (∀ d : C.scheme.below (effC N N), κ (F.source b (F.old (priv d.1))) = v d) := by
  obtain ⟨b₀, -, -, hprivate, hprefix, hcat, hnorm, κ, hκ, hread, hfix, hreach, -⟩ :=
    positive_cap_repair a.property hv hproper hag
  let b : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N b₀, hcat⟩
  have hfixFields : ∀ f, F.fields a f < grid N B → κ (F.fields a f) = F.fields a f := by
    intro f hf
    rw [hfields] at hf ⊢
    calc
      κ (a.val f) = κ (PairedSlotEncoding.normalize N b₀ f) :=
        congrArg κ (PairedSlotEncoding.eq_of_cap_eq_lt (hnorm f).symm hf)
      _ = b₀ f := hread f
      _ = a.val f := (PairedSlotEncoding.eq_of_cap_eq_lt (hprefix f).symm hf).symm
  have hfixGrid : ∀ z ∈ F.grid, z < grid N B → κ z = z := by
    rw [hgrid]
    exact fix_sourceGrid hκ.bot hfix _
  have hag' : Agree (F.fields b) (F.fields a) (grid N B) := by
    intro f
    simpa only [hfields] using hnorm f
  obtain ⟨hlaw, hcaps⟩ := F.decode_source_prefix hsupport a b hB (ofOrd_ne_bot _)
    hag' hκ hreach hfixGrid hfixFields
  refine ⟨b, κ, hκ, hlaw, hcaps, ?_⟩
  intro d
  rw [F.source_old, hpriv]
  exact (hread (.priv d.1)).trans (hprivate d)

end
end VaughtConjecture.Knight.OrdinaryFinalRepair

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.OrdinaryFinalBottom
section _Consolidated_010

/-! # Independent private bottom-cap supply on the ordinary final layer

The ordinary private fibre supplies a gate-off admitted vector for an arbitrary
lawful private prescription. Terminal insertion gives a catalogue member and
decoder with finite original-field bottom reflection. Mixed-row decoding proves
lawfulness on the actual physical carrier; no positive external cap, ambient
completion, or output bountifulness is used. Literal tops are allowed.

The scope predecessor's short-new/original-long classification is explicit,
as in the actual-display construction. Every marked gate, not just the selected
one, is bottom in the constructed section.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalBottom
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- Arbitrary private data, including literal top, has a lawful physical
extension with every marked gate off. No ambient or positive cap is required. -/
theorem exists_private_display
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (priv : Cell C.scheme ↪ Cell D)
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p) :
    ∃ (b : OrdinaryFinalCatalogue.Member R) (δ : ExtOrd → ExtOrd),
      Witness (gTop N) δ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => δ (F.source b d.1)) ∧
      (∀ d : C.scheme.below (effC N N), δ (F.source b (F.old (priv d.1))) = p d) ∧
      ∀ a : OrdinaryFinalCatalogue.Member R, δ (F.source b (F.added a true)) = ⊥ := by
  obtain ⟨a, ha, hprivate, hgateOff, -⟩ := bottom_supply (R := R) hp
  obtain ⟨b₀, _, _, hprefix, _, hadm, hcan, δ, hδ, hread⟩ := ha.exists_terminal 0
  let b : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N b₀, hcan, hadm⟩
  have hreflect (f : Field P C) : δ (b.val f) = ⊥ ↔ b.val f = ⊥ := by
    change δ (PairedSlotEncoding.normalize N b₀ f) = ⊥ ↔ _
    rw [hread, PairedSlotEncoding.normalize_bot_iff]
    exact (bottom_pattern_of_cap_agreement (ofOrd_ne_bot 0) hprefix f).symm
  have hlower : RespectsSemanticsBelow F.sem (A, N) (fun d => δ (F.lower b d.1)) := by
    apply map_respects_of_short_or_reflecting (F.lower_lawful b) (fun d => d.2.2) hδ
    intro c
    rcases howners b c with hs | ho
    · exact Or.inl hs
    · refine Or.inr ?_
      intro d
      obtain ⟨f, hf⟩ := ho d
      change δ (F.lower b d.1) = ⊥ ↔ F.lower b d.1 = ⊥
      rw [hf]
      exact hreflect f
  have hshort : ∀ a f, Short N (F.fields a f) := by
    intro a f
    rw [hfields]
    exact member_short R a f
  refine ⟨b, δ, hδ, F.decoded_respects hsupport hshort hgrid b hδ hlower, ?_, ?_⟩
  · intro d
    rw [F.source_old, hpriv]
    exact (hread (.priv d.1)).trans (hprivate d)
  · intro a'
    apply le_bot_iff.mp
    have hh := hδ.mono (F.source_marked_le b a')
    rw [hgate, hfields, hread, hgateOff] at hh
    exact hh

end
end VaughtConjecture.Knight.OrdinaryFinalBottom

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.OrdinaryFinalStage
section _Consolidated_011

/-! # Stage-correct physical displays for ordinary receiving

V-C's supported terminal decoder (`7a1deef`, ported unchanged) controls every
output, including unused grid values. Here its original vector is identified
with the actual donor/private labels and the top gate. Consequently the stage
bound on the actual inputs bounds every physical auxiliary after decoding.
No bound on an unspecified private-fibre output is inferred.

The predecessor's support and short-new/original-long classification remain
the same as in `OrdinaryFinalDisplay`. No legality or model occurrence is
asserted for an unfinished scope predecessor.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalStage
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

/-- The actual complete field vector, not a repair chosen by a fibre. -/
def actualFields : Field P C → ExtOrd
  | .req d => R.p d
  | .priv d => R.vact d
  | .gate => ⊤

theorem actual_profile : (resync (R.actualState N)).sourceProfile = actualFields R := by
  funext f
  rw [profile_present R]
  cases f <;> rfl

/-- The actual vector has a reflecting decoder whose every output is
supported by the original labels, with only bottom and top added. -/
theorem exists_actual_member_supported :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      (∀ f, δ (a.val f) = actualFields R f) ∧
      (∀ f, δ (a.val f) = ⊥ ↔ a.val f = ⊥) ∧
      ∀ x, OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) (actualFields R) (δ x) := by
  let st := resync (R.actualState N)
  have hadm : R.Admitted st.sourceProfile :=
    ⟨st, (R.actual_admissible N).resync, resync_synchronized (R.actual_admissible N),
      TopSupport.selfVis_top_ext N, rfl⟩
  obtain ⟨b, -, -, hprefix, -, hb, hcan, δ, hδ, hr, hsupp⟩ := hadm.exists_terminal' 0
  refine ⟨⟨PairedSlotEncoding.normalize N b, hcan, hb⟩, δ, hδ, ?_, ?_, ?_⟩
  · intro f
    exact (hr f).trans (congrFun (actual_profile R) f)
  · intro f
    rw [hr, PairedSlotEncoding.normalize_bot_iff]
    exact (bottom_pattern_of_cap_agreement (ofOrd_ne_bot 0) hprefix f).symm
  · intro x
    simpa only [st, actual_profile] using hsupp x

theorem actualFields_bound {α : Ordinal.{0}}
    (hP : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α)
    (hC : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α) :
    ∀ f, actualFields R f ≠ ⊤ → actualFields R f < ofOrd α := by
  intro f hf
  cases f with
  | req d => exact hP d hf
  | priv d => exact hC d hf
  | gate => exact (hf rfl).elim

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- A stage-bounded lawful display on the actual final active domain.
Every physical label is controlled, not merely the represented fields. -/
theorem exists_actual_display_at_stage (α : LimitStage)
    (hP : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hC : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1)
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d)) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (δ : ExtOrd → ExtOrd), Witness (gTop N) δ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => δ (F.source a d.1)) ∧
      (∀ d : Cell P.scheme, δ (F.source a (F.old (req d))) = R.p d) ∧
      (∀ d : Cell C.scheme, δ (F.source a (F.old (priv d))) = R.vact d) ∧
      δ (F.source a (F.added a true)) = ⊤ ∧
      δ (F.source a (F.added a false)) = ⊤ ∧
      ∀ d : Cell F.carrier, δ (F.source a d) < ofOrd α.1 ∨ δ (F.source a d) = ⊤ := by
  obtain ⟨a, δ, hδ, hread, hreflect, hsupp⟩ := exists_actual_member_supported R
  have hlower : RespectsSemanticsBelow F.sem (A, N) (fun d => δ (F.lower a d.1)) := by
    apply map_respects_of_short_or_reflecting (F.lower_lawful a) (fun d => d.2.2) hδ
    intro c
    rcases howners a c with hs | ho
    · exact Or.inl hs
    · refine Or.inr ?_
      intro d
      obtain ⟨f, hf⟩ := ho d
      change δ (F.lower a d.1) = ⊥ ↔ F.lower a d.1 = ⊥
      rw [hf]
      exact hreflect f
  have hshort : ∀ b f, Short N (F.fields b f) := by
    intro b f
    rw [hfields]
    exact member_short R b f
  have hg : δ (F.fields a F.gate) = ⊤ := by rw [hgate, hfields]; exact hread .gate
  refine ⟨a, δ, hδ, F.decoded_respects hsupport hshort hgrid a hδ hlower,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro d
    rw [F.source_old, hreq]
    exact hread (.req d)
  · intro d
    rw [F.source_old, hpriv]
    exact hread (.priv d)
  · rw [F.source_own_marked]
    exact hg
  · rw [F.source_own_leaf]
    exact top_le_iff.mp (hg ▸ hδ.mono (F.gate_bound a))
  · intro d
    by_cases ht : δ (F.source a d) = ⊤
    · exact Or.inr ht
    · exact Or.inl (supported_top_lt_limit
        (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))
        (actualFields_bound R hP hC) (hsupp _) ht)

end
end VaughtConjecture.Knight.OrdinaryFinalStage

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.OrdinaryOwnerFactorization
section _Consolidated_012

/-! # Actual private-owner factorization for the ordinary catalogue

Restrict a canonical admitted source to the original private scheme. At any
active grade-N private owner, its full scope is derived from the private arity.
KVC's owner-local factorization then constructs the reaching cut, a lawful
proper replacement, and an outgoing witness reading the prescription capped
at that owner. All N-short source readings retain their original external cap,
including unused grid/orbit values. No alignment or completion is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryOwnerFactorization
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

abbrev privateCell (c : Cell C.scheme) : C.scheme.below (effC N N) :=
  CappedDonor.Ref.privCell c (gradeC_le c)

theorem owner_index (c : Cell C.scheme) (hc : C.scheme.grade c = N) :
    C.scheme.cell c = effC N N := by
  have hs : C.scheme.scope c = Finset.univ := by
    apply Finset.eq_univ_of_card
    have hh := C.scheme.grade_le_card_scope c
    rw [hc] at hh
    exact le_antisymm (Finset.card_le_univ _) (by simpa using hh)
  exact Prod.ext hs (hc.trans (min_self N).symm)

/-- The source-grid cut and private factorization are constructed from actual
lawful inputs. The prescribed owner may be proper or literal top. -/
theorem exists_factorization (c : Cell C.scheme) (hc : C.scheme.grade c = N)
    (a : OrdinaryFinalCatalogue.Member R)
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd} (hσ : Witness (gTop N) σ)
    (hγ : SelfVis N γ) (hpos : ⊥ < γ) (hpc : γ < p (privateCell c))
    (hag : ∀ d, min (σ (a.val (.priv d.1))) γ = min (p d) γ) :
    ∃ B : ℕ, grid N B ∈ PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)) ∧
      ∃ (f : C.scheme.below (effC N N) → ExtOrd) (ν : ExtOrd → ExtOrd),
        RespectsSemanticsBelow C.rows (effC N N) f ∧ (∀ d, f d ≠ ⊤) ∧
        (∀ d, min (f d) (grid N B) = min (a.val (.priv d.1)) (grid N B)) ∧
        Witness (gTop N) ν ∧ (∀ x, ν x ≤ p (privateCell c)) ∧
        (∀ d, ν (f d) = min (p d) (p (privateCell c))) ∧
        γ ≤ ν (grid N B) ∧
        ∀ x, Short N x → min (ν x) γ = min (σ x) γ := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := C.scheme)
    (show GradedLe (C.scheme.cell c) (effC N N) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := C.scheme)
    (show GradedLe (effC N N) (C.scheme.cell c) from hi ▸ GradedLe.refl _)
  obtain ⟨st, hst, -, -, hprofile⟩ := a.property.2
  let s := st.v ∘ toEff
  let p' := p ∘ toEff
  have hs : RespectsSemanticsBelow C.rows (C.scheme.cell c) s := hst.v_respects.mono _
  have hp' : RespectsSemanticsBelow C.rows (C.scheme.cell c) p' := hp.mono _
  have hsource (e : C.scheme.below (C.scheme.cell c)) : s e = a.val (.priv e.1) :=
    (profile_present R st (.priv e.1)).symm.trans (congrFun hprofile (.priv e.1))
  obtain ⟨δ, hδ, hδpos, -, -, ⟨fac⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (Field P C)) hs hp'
      (fun e => by
        rw [hsource, hc]
        exact CanonicalPairedProfiles.inventory_coded _ _ a.property.1 _)
      (fun e => by rw [hsource, hc]; exact member_short R a _)
      (by simpa only [hc] using hσ) (by simpa only [hc] using hγ) hpos hpc
      (fun e => by rw [hsource]; exact hag (toEff e))
  rw [hc] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hm
  · exact (not_lt_of_ge (le_of_eq hz) hδpos).elim
  obtain ⟨B, hB, he⟩ := Finset.mem_image.mp hm
  change grid N B = δ at he
  subst δ
  refine ⟨B, Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hB, rfl⟩),
    fac.source ∘ fromEff, fac.outgoing, fac.lawful.mono _,
    (fun d => fac.proper (fromEff d)), ?_, ?_, fac.bounded, ?_, fac.reaches, ?_⟩
  · intro d
    exact (fac.prefix_eq (fromEff d)).trans (congrArg (fun x => min x (grid N B)) (hsource _))
  · simpa only [hc] using fac.witness
  · intro d
    exact fac.readback (fromEff d)
  · simpa only [hc] using fac.caps

end
end VaughtConjecture.Knight.OrdinaryOwnerFactorization

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.OrdinaryFinalOwnerLift
section _Consolidated_013

/-! # Original-cap owner lifting on the ordinary final physical layer

From arbitrary lawful private prescriptions and target-local ambients, actual
availability/locality select the serving chart. Private-owner factorization,
ordinary catalogue repair, and supported inversion construct a new physical
section. Every installed coordinate retains the original external cap, and the
private prescription is read back capped at its active owner.

The cap identity is proved before lawfulness of the composite image. Only
bounded commutation is used for the composite; unrestricted faithful witness
composition is not asserted. Literal restoration above a proper owner remains
a separate predecessor-lifting step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalOwnerLift
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue OrdinaryFinalReadback OrdinaryOwnerFactorization
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))
variable (priv : Cell C.scheme ↪ Cell D)
variable (hprivGrade : ∀ d, D.grade (priv d) = C.scheme.grade d)

private theorem cap_of_prefix {ν : ExtOrd → ExtOrd} (hν : Monotone ν)
    {δ γ x y : ExtOrd} (hr : γ ≤ ν δ) (he : min y δ = min x δ) :
    min (ν y) γ = min (ν x) γ := by
  have h (z) : min (ν (min z δ)) γ = min (ν z) γ := by
    rw [hν.map_min, min_assoc, min_eq_right hr]
  exact (h y).symm.trans ((congrArg (fun z => min (ν z) γ) he).trans (h x))

/-- All original auxiliary caps are retained against an arbitrary lawful
ambient. The output reads the prescription capped at the chosen active owner. -/
theorem exists_owner_capped_lift
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    (c : Cell C.scheme) (hc : C.scheme.grade c = N)
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hpos : ⊥ < γ)
    (hpc : γ < p (privateCell c))
    (hag : ∀ d, min (q (privAt R F priv hprivGrade d.1)) γ = min (p d) γ) :
    ∃ w : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) w ∧
      (∀ d : C.scheme.below (effC N N),
        w (privAt R F priv hprivGrade d.1) = min (p d) (p (privateCell c))) ∧
      (∀ d, min (w d) γ = min (q d) γ) ∧
      ∀ d, w d ≤ p (privateCell c) := by
  let c' := privAt R F priv hprivGrade c
  have hc' : F.carrier.grade c'.1 = N :=
    (congrArg Prod.snd (F.old_index (priv c))).trans ((hprivGrade c).trans hc)
  have hreach : γ ≤ q c' := min_eq_right_iff.mp
    ((hag (privateCell c)).trans (min_eq_right hpc.le))
  let seed : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N (fun _ => ⊥),
    (CappedDonor.Ref.Admitted.zero R).normalize_mem_catalogue (fun _ => bot_ne_top)⟩
  obtain ⟨a, σ, hσ, hb, hchart⟩ := F.exists_cap_chart hq c' hc' seed hγ hreach
  have hread (d : C.scheme.below (effC N N)) :
      σ (a.val (.priv d.1)) = min (q (privAt R F priv hprivGrade d.1)) γ := by
    simpa only [privAt, oldAt, F.source_old, hpriv] using
      hchart (privAt R F priv hprivGrade d.1)
  obtain ⟨B, hB, f, ν, hf, hproper, hprefix, hν, hbound, hprivate, hνreach, hνcaps⟩ :=
    OrdinaryOwnerFactorization.exists_factorization R c hc a hp hσ hγ hpos hpc
      (fun d => by rw [min_eq_left (hb _), hread d]; exact hag d)
  have hBF : CanonicalPairedInverse.grid N B ∈ F.grid := hgrid ▸ hB
  obtain ⟨b, κ, hκ, -, hsource, hfread⟩ :=
    OrdinaryFinalRepair.exists_source_repair R F hfields hgrid hsupport priv hpriv
      a hf hproper hBF hprefix
  have hfieldShort : ∀ b f, Short N (F.fields b f) := by
    intro b f
    rw [hfields]
    exact member_short R b f
  have hgridShort : ∀ z ∈ F.grid, Short N z := by
    rw [hgrid]
    exact fun _ hz => CanonicalFieldLayer.grid_short N (Field P C) hz
  let w := fun d : F.carrier.below (A, N) => ν (κ (F.source b d.1))
  have hcaps (d : F.carrier.below (A, N)) : min (w d) γ = min (q d) γ := by
    exact (cap_of_prefix hν.mono hνreach (hsource d)).trans
      ((hνcaps _ (F.source_short hsupport hfieldShort hgridShort a d.1 d.2.2)).trans
        (by rw [hchart d, min_assoc, min_self]))
  refine ⟨w, ?_, ?_, hcaps, fun _ => hbound _⟩
  · exact map_respects_of_positive_cap_agreement (F.source_lawful b) hq
      (fun d => d.2.2) (bounded_comp hκ hν le_rfl) hpos.ne' hcaps
  · intro d
    change ν (κ (F.source b (F.old (priv d.1)))) = _
    rw [hfread]
    exact hprivate d

end
end VaughtConjecture.Knight.OrdinaryFinalOwnerLift

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.OrdinaryFinalPrivateLift
section _Consolidated_014

/-! # Literal private-face lifting on the ordinary final physical layer

The private original face is identified occurrence by occurrence. An active
maximal prescribed owner supplies the capped physical repair; the predecessor's
lower-grade lift restores every remaining private value literally, including
distinct invisible values and top. Inactive owners and bottom caps are handled
separately. Every auxiliary retains the original external cap.

This proves the one private-face lifting clause under explicit predecessor
source, face, and lower-lifting hypotheses. It does not construct the global
scope predecessor or assert bountifulness for the whole request plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalPrivateLift
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CoatomBoundaryExtension
open OrdinaryFinalCatalogue OrdinaryFinalReadback OrdinaryOwnerFactorization
open SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A S : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))
variable (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
variable (hSA : S ⊆ A) (hne : S ≠ A)
variable (E : ExactSemanticFace (PointImageSemantics.rows C.scheme place hS C.rows) F.sem)

abbrev privateGrade (d : Cell C.scheme) : D.grade (E.map d) = C.scheme.grade d :=
  congrArg Prod.snd (E.index d)

abbrev privateEquiv : C.scheme.below (effC N N) ≃ F.carrier.below (S, N) :=
  NativePrivateFace.fullEquiv C place hS (F.inheritedFace hSA hne E)

theorem privateEquiv_mono (d : C.scheme.below (effC N N)) :
    CellScheme.below.mono (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩)
      (privateEquiv R F place hS hSA hne E d) =
      privAt R F E.map (privateGrade R F place hS E) d.1 := rfl

include hne

/-- Positive-cap lifting on the actual private lower set. The maximal owner
and the lower literal restoration are constructed, not extra assumptions. -/
theorem exists_positive_lift
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (hpriv : ∀ a d, F.lower a (E.map d) = a.val (.priv d))
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hSA, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hpos : ⊥ < γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) e)) γ = min (p e) γ) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) e) = p e := by
  classical
  by_cases hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ γ
  · exact F.lift_inactive hSA hlift hp hq hγ hag hhigh
  push Not at hhigh
  obtain ⟨e₀, he₀, hpe₀⟩ := hhigh
  let e := privateEquiv R F place hS hSA hne E
  let pn := p ∘ e
  have hpn : RespectsSemanticsBelow C.rows (effC N N) pn :=
    (NativePrivateFace.respects_iff C place hS (F.inheritedFace hSA hne E) p).mp hp
  have hg (d : C.scheme.below (effC N N)) :
      F.carrier.grade (e d).1 = C.scheme.grade d.1 :=
    NativePrivateFace.fullEquiv_grade C place hS (F.inheritedFace hSA hne E) d
  let : Fintype (Cell C.scheme) := Fintype.ofFinite _
  let s := Finset.univ.filter (fun c : Cell C.scheme => C.scheme.grade c = N)
  have hs : (e.symm e₀).1 ∈ s := Finset.mem_filter.mpr ⟨Finset.mem_univ _, by
    rw [← hg, e.apply_symm_apply, he₀]⟩
  obtain ⟨c, hc, hm⟩ := Finset.exists_max_image s (fun c => pn (privateCell c))
    ⟨(e.symm e₀).1, hs⟩
  have hpc : γ < pn (privateCell c) := by
    have he : pn (privateCell (e.symm e₀).1) = p e₀ := by
      change p (e (e.symm e₀)) = p e₀
      rw [e.apply_symm_apply]
    exact hpe₀.trans_le (he ▸ hm (e.symm e₀).1 hs)
  have hcn : C.scheme.grade c = N := (Finset.mem_filter.mp hc).2
  have hmax (d : C.scheme.below (effC N N)) (hd : C.scheme.grade d.1 = N) :
      pn d ≤ pn (privateCell c) :=
    hm d.1 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)
  obtain ⟨u, hu, hread, hcaps, -⟩ := OrdinaryFinalOwnerLift.exists_owner_capped_lift
    R F E.map (privateGrade R F place hS E) hfields hgrid hsupport hpriv c hcn
    hpn hq hγ hpos hpc (fun d => hag (e d))
  have hread' (d : F.carrier.below (S, N)) :
      u (CellScheme.below.mono (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) d) =
        min (p d) (pn (privateCell c)) := by
    obtain ⟨b, rfl⟩ := e.surjective d
    exact hread b
  have hhigh' (d : F.carrier.below (S, N)) (hd : F.carrier.grade d.1 = N) :
      p d ≤ pn (privateCell c) := by
    obtain ⟨b, rfl⟩ := e.surjective d
    exact hmax b ((hg b).symm.trans hd)
  have hM : SelfVis N (pn (privateCell c)) := by
    have hh : SelfVis (C.scheme.grade c) (pn (privateCell c)) :=
      (hpn.orderly (privateCell c)).symm
    rwa [hcn] at hh
  obtain ⟨r, hr, hprivate, hcap, -⟩ := F.restore hSA hlift hp hu hM hread' hhigh'
  exact ⟨r, hr, fun d => (GradeTailRestoration.cap_below (hcap d) hpc.le).trans
    (hcaps d), hprivate⟩

/-- All-cap private-face lifting, including independent bottom supply and
literal top. The only lifting premise belongs to the predecessor below N. -/
theorem private_lift
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (hpriv : ∀ a d, F.lower a (E.map d) = a.val (.priv d))
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hSA, le_rfl⟩)) :
    CappedLift F.rows (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  by_cases hbot : γ = ⊥
  · let e := privateEquiv R F place hS hSA hne E
    have hpn := (NativePrivateFace.respects_iff C place hS
      (F.inheritedFace hSA hne E) p).mp hp
    have hgridShort : ∀ z ∈ F.grid, Short N z := by
      rw [hgrid]
      exact fun _ hz => CanonicalFieldLayer.grid_short N (Field P C) hz
    obtain ⟨b, δ, -, hv, hread, -⟩ := OrdinaryFinalBottom.exists_private_display R F
      hfields hgate hgridShort hsupport howners E.map hpriv hpn
    refine ⟨fun d => δ (F.source b d.1), hv, ?_, ?_⟩
    · intro d
      simp only [hbot, min_eq_right bot_le]
    · intro d
      obtain ⟨x, rfl⟩ := e.surjective d
      exact hread x
  · exact exists_positive_lift R F place hS hSA hne E hfields hgrid hsupport hpriv
      hlift hp hq hγ (bot_lt_iff_ne_bot.mpr hbot) hag

end
end VaughtConjecture.Knight.OrdinaryFinalPrivateLift

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.OrdinaryFinalBountiful
section _Consolidated_015

/-! # Bountifulness of the ordinary final rows

The graded-pair reduction on the reviewer's physical final-grade layer (`FinalGateLayer.Input`,
integration `44aa548`): every literal graded pair of the installed carrier lifts, from

* the predecessor's lifting on every pair whose target excludes the added index `(A, N)`
  (proper targets and every target below grade `N`), carried explicitly;
* the all-cap private-face lift `OrdinaryFinalPrivateLift.private_lift`;
* the coatom geometry `|A| = N + 1` (the private face `S` has `N` points, the carrier one more);
* mute diagonals at every non-private proper grade-`N` owner of the predecessor.

`EffectiveGradeLifting.bountiful_of_same_grade` reduces everything to same-grade pairs
`(C, i) ≤ (B, i)`, which exhaust as follows: equal indices are `lift_refl`; a target excluding the
added index transports the predecessor's lift (`inherited_lift`, which covers every target below
grade `N`); a target containing it is `(A, N)` itself, whose proper sources have grade exactly `N`
(a proper subset of `A` has at most `N` points), and are either the private face
(`private_lift`) or a scope not containing `S` — whose grade-`N` owners are all mute, so every
lawful prescription is bottom at grade `N` and `lift_inactive` applies.  Nominal grades above the
carrier's ceiling only occur at `(A, N + 1)` with source `(A, N + 1)`, an equal index.

No bountifulness of the predecessor at the final full index is assumed; apex installation and
ordered packaging are left to the integration lane.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.OrdinaryFinalBountiful

open Transform Value ExtOrd CappedDonor CappedDonor.Ref CoatomBoundaryExtension
  AmalgamationPlan SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A S : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))
variable (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
variable (E : ExactSemanticFace (PointImageSemantics.rows C.scheme place hS C.rows) F.sem)

omit [Fintype I] in
/-- The private face has exactly `N` points. -/
theorem card_S (place : Fin N ↪ ι) (hS : Finset.univ.image place = S) : S.card = N := by
  rw [← hS, Finset.card_image_of_injective _ place.injective, Finset.card_univ, Fintype.card_fin]

omit [Fintype I] in
/-- With one point beyond the private face, a proper subset of `A` containing `S` is `S`. -/
theorem eq_S_of_subset (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
    (hcard : A.card = N + 1) {B : Finset ι} (hBA : B ⊆ A) (hBne : B ≠ A) (hSB : S ⊆ B) :
    B = S := by
  have hlt : B.card < A.card := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hBA, hBne⟩)
  have hle : B.card ≤ S.card := by rw [card_S place hS]; omega
  exact (Finset.eq_of_subset_of_card_le hSB hle).symm

/-- A lawful section of the installed rows is bottom at every grade-`N` owner of a proper scope
not containing the private face: those owners are old, and their diagonals are mute. -/
theorem bot_of_mute (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
    (hcard : A.card = N + 1)
    (hmute : ∀ x : Cell D, D.grade x = N → D.scope x ≠ S →
      F.sem.E x ⟨x, GradedLe.refl _⟩ = ⊥)
    {B : Finset ι} (hBA : B ⊆ A) (hBne : B ≠ A) (hBS : B ≠ S)
    {p : F.carrier.below (B, N) → ExtOrd} (hp : RespectsSemanticsBelow F.rows (B, N) p)
    (e : F.carrier.below (B, N)) (he : F.carrier.grade e.1 = N) : p e = ⊥ := by
  obtain ⟨x, hx⟩ := F.proper_occurrence hBA hBne e
  have hxg : D.grade x.1 = N := by
    have h := congrArg Prod.snd (F.old_index x.1)
    change F.carrier.grade (F.old x.1) = D.grade x.1 at h
    rw [← hx, he] at h
    exact h.symm
  have hxS : D.scope x.1 ≠ S := by
    intro hxs
    exact hBS (eq_S_of_subset place hS hcard hBA hBne (hxs ▸ x.2.1))
  have hdiag : F.rows.E e.1 ⟨e.1, GradedLe.refl _⟩ = ⊥ := by
    rcases e with ⟨e, hE⟩
    change e = F.old x.1 at hx
    subst hx
    have h := F.inherited_row x.1 ⟨x.1, GradedLe.refl _⟩
    rw [hmute x.1 hxg hxS] at h
    exact h
  exact hp.eq_bot_of_diagonal e hdiag

/-- **Bountifulness of the ordinary final rows**, from the predecessor's lifting on every pair
whose target excludes the added index, the all-cap private-face lift, the coatom geometry and the
mute diagonals at non-private proper grade-`N` owners. -/
theorem bountiful
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (hpriv : ∀ a d, F.lower a (E.map d) = a.val (.priv d))
    (hcard : A.card = N + 1)
    (hmute : ∀ x : Cell D, D.grade x = N → D.scope x ≠ S →
      F.sem.E x ⟨x, GradedLe.refl _⟩ = ⊥)
    (hpred : ∀ (I J : Finset ι × ℕ), I ∈ Plan.gradedPlan D.plan → J ∈ Plan.gradedPlan D.plan →
      (h : GradedLe I J) → ¬ GradedLe (A, N) J → CappedLift F.sem h) :
    F.rows.IsBountiful := by
  have hN : 2 ≤ N := by have := R.arity_lt; omega
  apply EffectiveGradeLifting.bountiful_of_same_grade
  intro B B' i hB hB' hsub
  by_cases hBB : B = B'
  · subst hBB
    exact lift_refl
  by_cases hJ : GradedLe (A, N) (B', i)
  · -- the target is the added index
    have hB'A : A = B' := (Finset.Subset.antisymm (D.isPlan.subset_of_mem
      (Plan.mem_gradedPlan.mp hB').1) hJ.1).symm
    subst hB'A
    have hBcard : B.card ≤ N := by
      have := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hBB⟩)
      omega
    have hiN : N = i := (le_antisymm ((Plan.mem_gradedPlan.mp hB).2.2.trans hBcard) hJ.2).symm
    subst hiN
    -- the predecessor lifts the face one grade below
    have hlift : CappedLift F.sem (show GradedLe (B, N - 1) (A, N - 1) from ⟨hsub, le_rfl⟩) :=
      hpred (B, N - 1) (A, N - 1)
        (Plan.mem_gradedPlan.mpr ⟨(Plan.mem_gradedPlan.mp hB).1, by omega,
          (Nat.sub_le _ _).trans (Plan.mem_gradedPlan.mp hB).2.2⟩)
        (Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, show 0 < N - 1 by omega,
          show N - 1 ≤ A.card by omega⟩)
        ⟨hsub, le_rfl⟩ (fun h => by have := h.2; omega)
    by_cases hBS : S = B
    · subst hBS
      exact OrdinaryFinalPrivateLift.private_lift R F place hS hsub hBB E hfields hgate hgrid
        hsupport howners hpriv hlift
    · intro p q γ hp hq hγ hag
      exact F.lift_inactive hsub hlift hp hq hγ hag
        (fun e he => by
          rw [bot_of_mute R F place hS hcard hmute hsub hBB (Ne.symm hBS) hp e he]
          exact bot_le)
  · exact F.inherited_lift (I := (B, i)) (J := (B', i)) ⟨hsub, le_rfl⟩ hJ
      (hpred (B, i) (B', i) hB hB' ⟨hsub, le_rfl⟩ hJ)

end
end VaughtConjecture.Knight.OrdinaryFinalBountiful

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.WholeDonorBoundary
section _Consolidated_016

/-! # The ordered inherited boundary from literal legal input faces

Generalizes `SemSchemeBoundaryInput` beyond coatom geometry, reusing its
restriction-derived face maps. The inputs give actual schemes, a common literal
face, point placements and a common support plan. Shared rows, exact semantic
faces, consistency, coding and lawful pasting are outputs, not hypotheses.

This constructs no mixed owners and does not claim bountifulness of the union.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.WholeDonorBoundary

open AmalgamationPlan Transform Value ExtOrd
open AmalgamatedBoundary (Overlap pointImage pointImage_complete)
open SemSchemeBoundaryInput (faceMap faceMap_index faceMap_exhaustive faceMap_total)
noncomputable section

variable {ι : Type*} [DecidableEq ι] (A B C : Finset ι)
variable (R : Finset (Finset ι))

/-- Two legal inputs on arbitrary faces with one literal common face.
Only point placements, plan restrictions, and input equalities are fields;
output consistency, row compatibility, and lower-domain transport are derived. -/
structure Input (m nL nR : ℕ) where
  isPlan : Plan.IsPlan A R
  left : SemScheme nL
  right : SemScheme nR
  common : SemScheme m
  placeLeft : Fin nL ↪ ι
  placeRight : Fin nR ↪ ι
  imageLeft : Finset.univ.image placeLeft = B
  imageRight : Finset.univ.image placeRight = C
  commonLeft : Fin m ↪ Fin nL
  commonRight : Fin m ↪ Fin nR
  visibleLeft : Finset.univ.image commonLeft ∈ left.scheme.plan
  visibleRight : Finset.univ.image commonRight ∈ right.scheme.plan
  faceLeft : left.restrictFace commonLeft visibleLeft = common
  faceRight : right.restrictFace commonRight visibleRight = common
  commute : commonLeft.trans placeLeft = commonRight.trans placeRight
  intersection : (Finset.univ.image commonLeft).image placeLeft =
    B ∩ C
  planLeft : Plan.restrictPlan R B = left.scheme.plan.image (Finset.image placeLeft)
  planRight : Plan.restrictPlan R C = right.scheme.plan.image (Finset.image placeRight)

namespace Input

variable {A B C R} {m nL nR : ℕ} (I : Input A B C R m nL nR)

abbrev leftScheme := pointImage I.left.scheme I.placeLeft I.imageLeft
abbrev rightScheme := pointImage I.right.scheme I.placeRight I.imageRight
abbrev leftRows := PointImageSemantics.rows I.left.scheme I.placeLeft I.imageLeft I.left.rows
abbrev rightRows := PointImageSemantics.rows I.right.scheme I.placeRight I.imageRight I.right.rows

private theorem common_image_right :
    (Finset.univ.image I.commonRight).image I.placeRight =
      B ∩ C := by
  rw [Finset.image_image, ← I.intersection, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => Finset.univ.image e) I.commute.symm

private theorem image_common (T : Finset (Fin m)) :
    (T.image I.commonLeft).image I.placeLeft =
      (T.image I.commonRight).image I.placeRight := by
  rw [Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => T.image e) I.commute

/-- The overlap is derived from the actual restricted occurrence enumerations. -/
def shared : Overlap I.leftScheme I.rightScheme I.common.scheme.card where
  f := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).toEmbedding
  g := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).toEmbedding
  f_mono := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).strictMono
  g_mono := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).strictMono
  shared d := by
    change ((I.left.scheme.cell
        (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).1.image I.placeLeft,
        (I.left.scheme.cell
          (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).2) =
      ((I.right.scheme.cell
        (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).1.image I.placeRight,
        (I.right.scheme.cell
          (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).2)
    rw [faceMap_index I.left I.common I.commonLeft I.visibleLeft I.faceLeft d,
      faceMap_index I.right I.common I.commonRight I.visibleRight I.faceRight d]
    exact Prod.ext (image_common I _) rfl
  left_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeLeft.injective).mp
    rw [I.intersection]
    exact Finset.subset_inter
      ((Finset.image_subset_image (Finset.subset_univ _)).trans
        (Finset.subset_of_eq I.imageLeft)) hd
  right_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeRight.injective).mp
    rw [common_image_right I]
    exact Finset.subset_inter hd
      ((Finset.image_subset_image (Finset.subset_univ _)).trans
        (Finset.subset_of_eq I.imageRight))

theorem compatible : OrderedFaceBoundaryRows.Compatible I.leftScheme I.rightScheme
    I.shared I.leftRows I.rightRows := by
  intro c d
  exact (PointImageSemantics.total_eq I.left.scheme I.placeLeft I.imageLeft I.left.rows
    (I.shared.f c) (I.shared.f d)).trans
    (((faceMap_total I.left I.common I.commonLeft I.visibleLeft I.faceLeft c d).trans
      (faceMap_total I.right I.common I.commonRight I.visibleRight I.faceRight c d).symm).trans
      (PointImageSemantics.total_eq I.right.scheme I.placeRight I.imageRight I.right.rows
        (I.shared.g c) (I.shared.g d)).symm)

theorem leftPlan_le : I.leftScheme.plan ⊆ R := by
  intro S hS
  change S ∈ I.left.scheme.plan.image (Finset.image I.placeLeft) at hS
  rw [← I.planLeft] at hS
  exact (Finset.mem_inter.mp hS).1

theorem rightPlan_le : I.rightScheme.plan ⊆ R := by
  intro S hS
  change S ∈ I.right.scheme.plan.image (Finset.image I.placeRight) at hS
  rw [← I.planRight] at hS
  exact (Finset.mem_inter.mp hS).1

abbrev boundary := OrderedFaceBoundary.scheme I.leftScheme I.rightScheme I.shared
  R I.isPlan I.leftPlan_le I.rightPlan_le
abbrev rows := OrderedFaceBoundaryRows.rows I.leftScheme I.rightScheme I.shared
  R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

def leftFace : ExactSemanticFace I.leftRows I.rows :=
  OrderedFaceBoundarySemantics.leftFace I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

def rightFace : ExactSemanticFace I.rightRows I.rows :=
  OrderedFaceBoundarySemantics.rightFace I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

theorem consistent : I.rows.IsConsistent :=
  OrderedFaceBoundarySemantics.consistent I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible
    (PointImageSemantics.consistent _ _ _ _ I.left.consistent)
    (PointImageSemantics.consistent _ _ _ _ I.right.consistent)

theorem coded : I.rows.IsCoded :=
  OrderedFaceBoundarySemantics.coded I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible
    (PointImageSemantics.coded _ _ _ _ I.left.rows_coded)
    (PointImageSemantics.coded _ _ _ _ I.right.rows_coded)

theorem left_order : StrictMono I.leftFace.map :=
  OrderedFaceBoundary.left_order I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le

theorem right_order : StrictMono I.rightFace.map :=
  OrderedFaceBoundary.right_order I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le

theorem shared_cell (d : Cell I.common.scheme) :
    I.leftFace.map (I.shared.f d) = I.rightFace.map (I.shared.g d) :=
  OrderedFaceBoundaryRows.shared_cell I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le d

/-- A complete target vector is lawful precisely when both literal inputs are. -/
theorem respects_iff (p : Cell I.boundary → ExtOrd) :
    RespectsSemantics I.rows p ↔
      RespectsSemantics I.left.rows (p ∘ I.leftFace.map) ∧
      RespectsSemantics I.right.rows (p ∘ I.rightFace.map) := by
  rw [OrderedFaceBoundarySemantics.respects_iff]
  exact and_congr
    (PointImageSemantics.respects_iff _ _ _ _ _)
    (PointImageSemantics.respects_iff _ _ _ _ _)

def paste (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd) :
    Cell I.boundary → ExtOrd :=
  OrderedFaceBoundarySemantics.paste I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q

theorem paste_left (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd)
    (d : Cell I.left.scheme) : I.paste p q (I.leftFace.map d) = p d :=
  OrderedFaceBoundarySemantics.paste_left I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q d

theorem paste_right (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) (d : Cell I.right.scheme) :
    I.paste p q (I.rightFace.map d) = q d :=
  OrderedFaceBoundarySemantics.paste_right I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q h d

/-- The selected inherited display needs agreement only on the literal common face. -/
theorem paste_respects {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    RespectsSemantics I.rows (I.paste p q) := by
  apply (I.respects_iff _).mpr
  constructor
  · have he : I.paste p q ∘ I.leftFace.map = p := funext (I.paste_left p q)
    exact he.symm ▸ hp
  · have he : I.paste p q ∘ I.rightFace.map = q := funext (I.paste_right p q h)
    exact he.symm ▸ hq

/-- No selected source inventory is needed to paste arbitrary compatible lawful inputs. -/
theorem exists_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ t, RespectsSemantics I.rows t ∧
      (∀ d, t (I.leftFace.map d) = p d) ∧ ∀ d, t (I.rightFace.map d) = q d :=
  ⟨I.paste p q, I.paste_respects hp hq h, I.paste_left p q, I.paste_right p q h⟩

theorem left_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hB : J.1 ⊆ B) :
    J ∈ Plan.gradedPlan I.leftScheme.plan := by
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hJ
  refine Plan.mem_gradedPlan.mpr ⟨?_, hp, hc⟩
  change J.1 ∈ I.left.scheme.plan.image (Finset.image I.placeLeft)
  rw [← I.planLeft]
  exact Finset.mem_inter.mpr ⟨hm, Finset.mem_powerset.mpr hB⟩

theorem right_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hC : J.1 ⊆ C) :
    J ∈ Plan.gradedPlan I.rightScheme.plan := by
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hJ
  refine Plan.mem_gradedPlan.mpr ⟨?_, hp, hc⟩
  change J.1 ∈ I.right.scheme.plan.image (Finset.image I.placeRight)
  rw [← I.planRight]
  exact Finset.mem_inter.mpr ⟨hm, Finset.mem_powerset.mpr hC⟩

/-- Exactly the old point scopes are occupied; no mixed owner is hidden in this boundary. -/
theorem occupied_iff {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) :
    (∃ d, I.boundary.cell d = J) ↔ J.1 ⊆ B ∨ J.1 ⊆ C := by
  constructor
  · rintro ⟨d, rfl⟩
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared
      R I.isPlan I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
    · exact Or.inl (by
        rw [OrderedFaceBoundary.left_index]
        exact I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d))
    · exact Or.inr (by
        rw [OrderedFaceBoundary.right_index]
        exact I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d))
  · intro h
    apply OrderedFaceBoundary.complete_on_input I.leftScheme I.rightScheme I.shared
      R I.isPlan I.leftPlan_le I.rightPlan_le
      (pointImage_complete _ _ _ I.left.complete)
      (pointImage_complete _ _ _ I.right.complete)
    exact h.imp (I.left_mem hJ) (I.right_mem hJ)

/-- Every lifting problem whose upper scope stays inside either original face
is inherited at the original cap, for arbitrary lawful target-local ambients. -/
theorem inherited_lift {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hne : CI ≠ BJ) (hscope : BJ.1 ⊆ B ∨ BJ.1 ⊆ C)
    (p : I.boundary.below CI → ExtOrd) (q : I.boundary.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow I.rows CI p) (hq : RespectsSemanticsBelow I.rows BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow I.rows BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d := by
  rcases hscope with hl | hr
  · exact I.leftFace.lift hl (I.left_mem hCI (h.1.trans hl)) (I.left_mem hBJ hl) h hne
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
      p q γ hp hq hγ ha
  · exact I.rightFace.lift hr (I.right_mem hCI (h.1.trans hr)) (I.right_mem hBJ hr) h hne
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)
      p q γ hp hq hγ ha

end Input
end
end VaughtConjecture.Knight.WholeDonorBoundary

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.GrowthOrderedBase
section _Consolidated_017

/-! # The growth catalogue on the actual ordered padded boundary

The donor and private arities may differ. Only grade-one original occurrences
are read by the new rows; all future fields remain in the anchor's complete
rank table. Boundary lawfulness is derived from the literal root attachment.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth RelativeLadderLayer
noncomputable section

private theorem faceMap_eq {m n : ℕ} (D : SemScheme n) (F : SemScheme m)
    (f : Fin m ↪ Fin n) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (hf : D.restrictFace f hv = F) (d : Cell F.scheme) :
    SemSchemeBoundaryInput.faceMap D F f hv hf d =
      CellScheme.restrictFace.toCell D.scheme f hv (SemScheme.castCell hf.symm d) := by
  subst F
  rfl

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)

def field (d : Cell I.boundary) : Field I.right.scheme I.left.scheme :=
  match (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d with
  | .inl c => .inr c
  | .inr c => .inl c.1

theorem field_read (S : State I.right.scheme I.left.scheme) (d : Cell I.boundary) :
    S.profile (field I d) = I.paste S.donorValues S.privateValues d := by
  unfold field WholeDonorBoundary.Input.paste OrderedFaceBoundarySemantics.paste
  change S.profile (match (OrderedFaceBoundary.enumeration
      I.leftScheme I.rightScheme I.shared).symm d with
    | .inl c => .inr c | .inr c => .inl c.1) =
    ProfileFaceUnion.paste I.shared.g S.donorValues S.privateValues
      ((OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d)
  cases (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d <;> rfl

include T in
theorem shared {j : ℕ} {S : State I.right.scheme I.left.scheme} (hs : Admitted X j S)
    (d : Cell I.common.scheme) :
    S.donorValues (I.shared.f d) = S.privateValues (I.shared.g d) := by
  let d' : I.common.scheme.below (Finset.univ, m) :=
    ⟨d, Finset.subset_univ _, by
      have hd := I.common.scheme.grade_le_card_scope d
      have hc := Finset.card_le_univ (I.common.scheme.scope d)
      have hc' : (I.common.scheme.scope d).card ≤ m := by simpa using hc
      exact hd.trans hc'⟩
  let a : I.left.scheme.below (Finset.univ.image I.commonLeft, m) :=
    CappedDonor.bP I.commonLeft I.visibleLeft m
      (CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) d')
  have ha : a.1 = I.shared.f d := by
    change CellScheme.restrictFace.toCell _ _ _
      (CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) _).1 = _
    erw [CappedDonor.castBelow_val]
    exact (faceMap_eq _ _ _ _ _ d).symm
  have hb : (rootMap I.common I.commonLeft I.visibleLeft I.faceLeft
      I.commonRight I.visibleRight I.faceRight m a).1 = I.shared.g d := by
    erw [CappedDonor.commonFace_apply]
    have he : (CappedDonor.bP I.commonLeft I.visibleLeft m).symm a =
        CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) d' :=
      Equiv.symm_apply_apply _ _
    rw [he, CappedDonor.castBelow_castBelow_symm]
    change CellScheme.restrictFace.toCell _ _ _
      (CappedDonor.castBelow I.faceRight.symm (Finset.univ, m) _).1 = _
    erw [CappedDonor.castBelow_val]
    exact (faceMap_eq _ _ _ _ _ d).symm
  have he := hs.shared (T.full a)
  change S.donorValues a.1 = S.privateValues (X.κ (T.full a)).1 at he
  rw [← T.at_occurrence a, ha, hb] at he
  exact he

theorem field_donor (S : State I.right.scheme I.left.scheme) (d : Cell I.left.scheme) :
    S.profile (field I (I.leftFace.map d)) = S.donorValues d :=
  (field_read I S _).trans (I.paste_left _ _ d)

include T in
theorem field_private {j : ℕ} {S : State I.right.scheme I.left.scheme}
    (hs : Admitted X j S) (d : Cell I.right.scheme) :
    S.profile (field I (I.rightFace.map d)) = S.privateValues d :=
  (field_read I S _).trans (I.paste_right _ _ (shared I X T hs) d)

theorem proper (hB : B ⊂ A) (hC : C ⊂ A) (d : Cell I.boundary) :
    I.boundary.scope d ≠ A := by
  rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
      I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · have hs := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d)
    change I.boundary.scope (I.leftFace.map d) ≠ A
    rw [show I.boundary.scope (I.leftFace.map d) = I.leftScheme.scope d from
      congrArg Prod.fst (I.leftFace.index d)]
    exact fun he => hB.not_ge (he ▸ hs)
  · have hs := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d)
    change I.boundary.scope (I.rightFace.map d) ≠ A
    rw [show I.boundary.scope (I.rightFace.map d) = I.rightScheme.scope d from
      congrArg Prod.fst (I.rightFace.index d)]
    exact fun he => hC.not_ge (he ▸ hs)

include T in
theorem boundary_lawful {S : State I.right.scheme I.left.scheme} (hs : Admitted X 1 S) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (fun d : I.left.scheme.below (Finset.univ, 1) => S.donorValues d.1)
  let v := CellScheme.zeroAbove
    (fun d : I.right.scheme.below (Finset.univ, 1) => S.privateValues d.1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ 1
    · have he : I.right.scheme.grade (I.shared.g i) ≤ 1 := hg ▸ hd
      rw [show u (I.shared.f i) = S.donorValues (I.shared.f i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.privateValues (I.shared.g i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, he⟩]
      exact shared I X T hs i
    · exact (CellScheme.zeroAbove_high _ hd).trans
        (CellScheme.zeroAbove_high _ (hg ▸ hd)).symm
  have hl := (I.paste_respects hs.donor_lawful.zeroAbove
    hs.private_lawful.zeroAbove hshared).toBelow (A, 1)
  have he : (fun d : I.boundary.below (A, 1) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ 1 := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.leftFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_left _ _ c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.left.scheme.below (Finset.univ, 1) => S.donorValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ 1 := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.rightFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_right _ _ (shared I X T hs) c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.right.scheme.below (Finset.univ, 1) => S.privateValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

instance : Fintype (Catalogue X 1) := Fintype.ofFinite _
abbrev fields (a : Catalogue X 1) := a.val

include T in
theorem anchor_lawful (a : Catalogue X 1) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => a.val (field I d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  rw [← he]
  exact boundary_lawful I X T hs

include T in
theorem consistent (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)).IsConsistent :=
  RelativeLadderLayer.consistent _ _ _ _ _ _ I.consistent (anchor_lawful I X T)

theorem coded (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)).IsCoded :=
  RelativeLadderLayer.coded _ _ _ _ _ _ I.coded

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.GrowthBaseSupply
section _Consolidated_018

/-! # Independent physical supply on the growth padded base

As in `LowOnlyGradeOneSupply`, terminal insertion retains complete field ranks,
then the actual numerical table is rendered on the installed anchor. Long-row
lawfulness is proved directly, not by positive-cap transport at bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd CappedDonor.Ref CanonicalPairedInverse
open LadderScalarRendering ReceivingCatalogueRanks
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem exists_rank_anchor {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hs : Admitted X j S) :
    ∃ a : Catalogue X j, ∀ d, fieldRank a.val d = fieldRank S.profile d := by
  let l := S.freshFloor 0
  have hl : limitPart l = l := S.freshFloor_limit 0
  let β : ExtOrd := ofOrd (l + j)
  have hv : SelfVis j β := by
    rw [selfVis_ofOrd_iff]
    have h := finitePart_limitPart_add_nat l j
    rw [hl] at h
    exact h.ge
  have hb : β ≠ ⊥ := ofOrd_ne_bot _
  let S₀ := S.map (fun x => min x β)
  have hs₀ : Admitted X j S₀ :=
    hs.map X (capWitness hv hb) hj (capWitness_reflects_bottom hb)
  have hp : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun h => ofOrd_ne_top _ (min_eq_top.mp h).2
  have hi (d) : collapseBlock l (min (S.profile d) β) = S.profile d :=
    collapseBlock_min (ofOrd_le_ofOrd.mpr le_self_add) (S.profile_lt_freshFloor 0 d)
  have hc := collapseBlock_witness j hl
  have hr (d) : fieldRank S₀.profile d = fieldRank S.profile d := by
    have he : S₀.profile = fun d => min (S.profile d) β := funext (State.profile_map _ S)
    rw [he]
    exact fieldRank_of_leftInverse S.profile (fun _ _ h => min_le_min_right _ h)
      hc.mono (min_bot_left _) hc.bot hi d
  let U := S₀.normalize j
  refine ⟨⟨U.profile, normalize_inventory j hp, U, normalize_admitted X hj hs₀, rfl⟩, ?_⟩
  intro d
  have he : U.profile = PairedSlotEncoding.normalize j S₀.profile :=
    funext (State.profile_normalize j S₀)
  exact (congrArg (fun p => fieldRank p d) he).trans
    ((fieldRank_normalize j S₀.profile hp d).trans (hr d))

end
end VaughtConjecture.Knight.Growth

namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev scheme := carrier I.boundary hA
  (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)
abbrev semantics := rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)

def privateIncl (d : I.right.scheme.below (Finset.univ, 1)) : I.boundary.below (A, 1) :=
  ⟨I.rightFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2⟩

def donorIncl (d : I.left.scheme.below (Finset.univ, 1)) : I.boundary.below (A, 1) :=
  ⟨I.leftFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2⟩

def oldAt (d : I.boundary.below (A, 1)) : (scheme I X hA).below (A, 1) :=
  ⟨old I.boundary hA d.1, by rw [old_index]; exact d.2⟩
abbrev privateAt (d : I.right.scheme.below (Finset.univ, 1)) := oldAt I X hA (privateIncl I d)
abbrev donorAt (d : I.left.scheme.below (Finset.univ, 1)) := oldAt I X hA (donorIncl I d)

/-- Even inherited owners above grade one keep their entire original row. -/
theorem inherited_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (semantics I X hA hB hC).E (old I.boundary hA c)
      (ownerEquiv I.boundary hA (proper I hB hC) c d) = I.rows.E c d :=
  RelativeLadderLayer.inherited_row _ _ _ _ _ _ c d

def renderingAnchor (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S) :
    Catalogue X 1 := (exists_rank_anchor X (by decide : 1 ≤ 1) hs).choose

theorem renderingAnchor_rank (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (f : Field I.right.scheme I.left.scheme) :
    LadderScalarRendering.fieldRank (renderingAnchor I X S hs).val f =
      LadderScalarRendering.fieldRank S.profile f :=
  (exists_rank_anchor X (by decide : 1 ≤ 1) hs).choose_spec f

/-- The ceiling-filled complete table, including spare and foreign rungs. -/
def render (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S) (β : ExtOrd) :
    Cell (scheme I X hA) → ExtOrd :=
  renderWith I.boundary hA (field I) (fields I X) (renderingAnchor I X S hs) S.profile β

theorem render_old (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (β : ExtOrd) (d : Cell I.boundary) :
    render I X hA S hs β (old I.boundary hA d) = S.profile (field I d) :=
  renderWith_old _ _ _ _ _ _ _ (renderingAnchor_rank I X S hs) d

include T in
theorem render_lawful (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    {β : ExtOrd} (hβ : ∀ f, S.profile f ≤ β) (hv : SelfVis 1 β) :
    RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1)
      (fun d => render I X hA S hs β d.1) :=
  renderWith_respects _ _ _ _ _ _ _ _ (renderingAnchor_rank I X S hs)
    hβ hs.visible hv (boundary_lawful I X T hs)

theorem render_bound (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    {β : ExtOrd} (hβ : ∀ f, S.profile f ≤ β) (d : Cell (scheme I X hA)) :
    render I X hA S hs β d ≤ β := renderWith_bound _ _ _ _ _ _ hβ d

theorem render_supported (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (β : ExtOrd) (d : Cell (scheme I X hA)) :
    render I X hA S hs β d = ⊥ ∨
      (∃ f, render I X hA S hs β d = S.profile f) ∨ render I X hA S hs β d = β :=
  renderWith_supported _ _ _ _ _ _ _ d

/-- Agreement is at fixed outer ceiling and every physical coordinate. No
cross-grade exact restriction or upward admission is asserted. -/
theorem render_prefix {S U : State I.right.scheme I.left.scheme}
    (hs : Admitted X 1 S) (hu : Admitted X 1 U) {β γ : ExtOrd}
    (hS : ∀ f, S.profile f ≤ β) (hU : ∀ f, U.profile f ≤ β) (hγ : γ ≤ β)
    (hag : ∀ f, min (S.profile f) γ = min (U.profile f) γ)
    (d : Cell (scheme I X hA)) :
    min (render I X hA S hs β d) γ = min (render I X hA U hu β d) γ :=
  renderWith_agreement _ _ _ _ (renderingAnchor_rank I X S hs)
    (renderingAnchor_rank I X U hu) hS hU hγ hag d

include T in
theorem exists_physical_section {S : State I.right.scheme I.left.scheme}
    (hs : Admitted X 1 S) :
    ∃ w : (scheme I X hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d : I.boundary.below (A, 1), w (oldAt I X hA d) = S.profile (field I d.1) := by
  obtain ⟨a, ha⟩ := exists_rank_anchor X (by decide : 1 ≤ 1) hs
  refine ⟨fun d => renderWith I.boundary hA (field I) (fields I X) a S.profile ⊤ d.1,
    renderWith_respects I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)
      a S.profile ha (fun _ => le_top) hs.visible (extVisibilityReplace_top 1 1)
      (boundary_lawful I X T hs), ?_⟩
  intro d
  exact renderWith_old I.boundary hA (field I) (fields I X) a S.profile ⊤ ha d.1

include T in
theorem private_bottom_supply {p : I.right.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 1) p) :
    ∃ w, RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d, w (privateAt I X hA d) = p d := by
  obtain ⟨S, hs, he, _, _, _⟩ := T.private_all (zero_admitted X 1) hp
    (selfVis_bot 1) (fun _ => by simp)
  obtain ⟨w, hw, hr⟩ := exists_physical_section I X T hA hB hC hs
  exact ⟨w, hw, fun d => (hr (privateIncl I d)).trans
    ((field_private I X T hs d.1).trans (he d))⟩

include T in
theorem donor_bottom_supply (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p) :
    ∃ w, RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d, w (donorAt I X hA d) = p d := by
  obtain ⟨S, hs, he, _, _, _⟩ := T.donor_before hN (zero_admitted X 1) hp
    (selfVis_bot 1) (fun _ => by simp)
  obtain ⟨w, hw, hr⟩ := exists_physical_section I X T hA hB hC hs
  exact ⟨w, hw, fun d => (hr (donorIncl I d)).trans
    ((field_donor I S d.1).trans (he d))⟩

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.GrowthGradeOneLift
section _Consolidated_019

/-! # All-cap original-face lifting on the growth padded base

The rank-table endgame of `LowOnlyGradeOneLift` is reused on the growth
catalogue. Both public endpoints construct their source repair from the
arbitrary physical query; the donor endpoint uses the pre-activation fibre.
Caps are proved at every occurrence before positive-cap transport is applied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "L" => scheme I X hA
local notation "E" => semantics I X hA hB hC
local notation "H" => rungs (X := Field I.right.scheme I.left.scheme)

def source (a : Catalogue X 1) (d : Cell L) : ExtOrd :=
  image I.boundary hA (field I) (fields I X) a (SupportLadderRows.source H) d

theorem source_eq (a : Catalogue X 1) (d : Cell L) :
    source I X hA a d = ladderRow I.boundary hA (field I) (fields I X)
      (SupportLadderRows.leaf (Nat.succ_pos _) a) d := rfl

include T in
theorem source_lawful (a : Catalogue X 1) :
    RespectsSemanticsBelow E (A, 1) (fun d => source I X hA a d.1) := by
  simp only [source_eq]
  exact ladder_respects I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)
    (anchor_lawful I X T) _

section Face
variable {s : ℕ} (O : SemScheme s)
  (incl : O.scheme.below (Finset.univ, 1) → I.boundary.below (A, 1))
  (pick : Cell O.scheme → Field I.right.scheme I.left.scheme)
  (hfield : ∀ a : Catalogue X 1, ∀ d, a.val (field I (incl d).1) = a.val (pick d.1))

local instance : Fintype (O.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include hfield in
theorem source_face (a : Catalogue X 1) (d : O.scheme.below (Finset.univ, 1)) :
    source I X hA a (oldAt I X hA (incl d)).1 =
      SupportLadderRows.source H (fieldRank a.val (pick d.1)) := by
  simp only [source, oldAt, image, rankIndex_old, ranks, fieldRank, fields, hfield a d]

include T hfield in
private theorem face_active_lift
    (repair : ∀ (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}, Witness (gTop 1) σ →
      ∀ {p : O.scheme.below (Finset.univ, 1) → ExtOrd},
      RespectsSemanticsBelow O.rows (Finset.univ, 1) p →
      ∀ {γ : ExtOrd}, SelfVis 1 γ → ⊥ < γ →
      (∀ d, min (σ (SupportLadderRows.source H (fieldRank a.val (pick d.1)))) γ = min (p d) γ) →
      ∀ c, γ < p c →
      ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
        BoundedMap 1 ν ∧
        (∀ f, a.val f < grid 1 B ↔ σ (SupportLadderRows.source H (fieldRank a.val f)) < γ) ∧
        (∀ d, ν (b.val (pick d.1)) = p d) ∧
        ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B))
    {p : O.scheme.below (Finset.univ, 1) → ExtOrd} {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow O.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (oldAt I X hA (incl d))) γ = min (p d) γ)
    (c : O.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ w : (L).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (oldAt I X hA (incl d)) = p d) ∧ ∀ d, min (w d) γ = min (q d) γ := by
  classical
  let Z := (zero : State I.right.scheme I.left.scheme).normalize 1
  have hz := normalize_admitted X (by decide : 1 ≤ 1) (zero_admitted X 1)
  have hzc : Z.profile ∈ CanonicalPairedProfiles.inventory
      (Field I.right.scheme I.left.scheme) 1 :=
    normalize_inventory 1 (fun d => by cases d <;> exact bot_ne_top)
  let seed : Catalogue X 1 := ⟨Z.profile, hzc, Z, hz, rfl⟩
  obtain ⟨a, σ, hσ, _, hread⟩ :=
    exists_capped_leaf_chart I.boundary I.rows hA (field I) (fields I X) (proper I hB hC) seed hq hγ
  have hread' (d) : σ (source I X hA a d.1) = min (q d) γ := by
    rw [source_eq]; exact hread d
  have hpr (d) : min (σ (SupportLadderRows.source H (fieldRank a.val (pick d.1)))) γ =
      min (p d) γ := by
    rw [← source_face I X hA O incl pick hfield a d,
      hread', min_assoc, min_self]
    exact hag d
  obtain ⟨b, ν, B, hν, hcut, hνread, hpref⟩ :=
    repair a hσ hp hγ hpos hpr c hactive
  let δ := grid 1 B
  let k := next (values a.val) δ
  let f : ℕ → ExtOrd := fun i => σ (SupportLadderRows.source H i)
  have hf : Monotone f := hσ.mono.comp (SupportLadderRows.source_mono H)
  have hf0 : f 0 = ⊥ := by simp only [f, SupportLadderRows.source_zero, hσ.bot]
  have hfv (i) : SelfVis 1 (f i) :=
    CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have hfieldc : δ ≤ a.val (pick c.1) := by
    apply not_lt.mp
    intro hh
    have hl := (hcut (pick c.1)).mp hh
    have he := hpr c
    rw [min_eq_left hl.le, min_eq_right hactive.le] at he
    exact hl.ne he
  have hcmem : a.val (pick c.1) ∈ values a.val :=
    mem_values.mpr ⟨ne_of_gt ((bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le hfieldc), _, rfl⟩
  have hkc : k ≤ (values a.val).card := by
    apply le_trans _ (rank_le_card _ (a.val (pick c.1)))
    apply not_lt.mp
    intro h
    exact ((rank_lt_next hcmem).mp h).not_ge hfieldc
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ H := hkc.trans ((values_card_le a.val).trans (Nat.le_succ _))
  have hab : FiniteProfileControllers.Agree (fieldRank a.val) (fieldRank b.val) k :=
    fieldRank_agreement (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) hpref
  have hlow (i) (hi : i < k) : f i < γ := by
    by_cases hz : i = 0
    · rw [hz, hf0]; exact hpos
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val
      (Nat.pos_of_ne_zero hz) (hi.le.trans hkc)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      exact hz (hd.symm.trans hr)
    have hr : fieldRank a.val d < next (values a.val) δ := hd ▸ hi
    have hl := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mp hr
    simpa only [hd] using (hcut d).mp hl
  have hreach : γ ≤ f k := by
    obtain ⟨d, hd⟩ := ReceivingRankLift.exists_field_rank a.val hkpos hkc
    apply not_lt.mp
    intro hl
    have hlt : a.val d < δ := (hcut d).mpr (by simpa only [hd] using hl)
    have hdb : a.val d ≠ ⊥ := by
      intro he
      have hr : fieldRank a.val d = 0 := by simp only [fieldRank, he, rank_bot (bot_not_values _)]
      have := hd.symm.trans hr
      omega
    have hr := (rank_lt_next (mem_values.mpr ⟨hdb, d, rfl⟩)).mpr hlt
    change fieldRank a.val d < k at hr
    rw [show fieldRank a.val d = k from hd] at hr
    exact (lt_irrefl k) hr
  have hpvis (d : O.scheme.below (Finset.univ, 1)) : SelfVis 1 (p d) := by
    have hg : O.scheme.grade d.1 = 1 :=
      le_antisymm d.2.2 (O.scheme.grade_pos d.1)
    exact hg ▸ (hp.orderly d).symm
  have horder (d e : O.scheme.below (Finset.univ, 1))
      (h : fieldRank b.val (pick d.1) ≤ fieldRank b.val (pick e.1)) : p d ≤ p e := by
    rw [← hνread d, ← hνread e]
    apply hν.mono
    by_contra hn
    have hh := not_le.mp hn
    have hm : b.val (pick d.1) ∈ values b.val :=
      mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hh), _, rfl⟩
    exact (rank_strict hm hh).not_ge h
  obtain ⟨g, hg, hg0, hgv, hglow, hgreach, hgread⟩ := ReceivingRankLift.exists_table
    (fun d : O.scheme.below (Finset.univ, 1) => fieldRank a.val (pick d.1))
    (fun d : O.scheme.below (Finset.univ, 1) => fieldRank b.val (pick d.1)) p f
    hkpos hf hf0 hfv hpvis hγ hlow hreach (fun d => hab (pick d.1)) hpr horder
  obtain ⟨τ, hτ, hτread⟩ := ReceivingRankLift.exists_rank_decoder H g hg hg0 hgv
  have hcaps (d : (L).below (A, 1)) :
      min (τ (source I X hA b d.1)) γ = min (q d) γ := by
    change min (τ (SupportLadderRows.source H
      (rankIndex I.boundary hA (field I) (fields I X) b d.1))) γ = _
    rw [hτread _ (rankIndex_bound I.boundary hA (field I) (fields I X) b d.1), ← hread' d]
    change min (g _) γ = f _
    have hc := FiniteProfileControllers.le_cut hkbound hab
    have hh := rankIndex_agreement I.boundary hA (field I) (fields I X) a b d.1
    change min (rankIndex I.boundary hA (field I) (fields I X) a d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) =
      min (rankIndex I.boundary hA (field I) (fields I X) b d.1)
      (FiniteProfileControllers.cut H (fieldRank a.val) (fieldRank b.val)) at hh
    by_cases hia : rankIndex I.boundary hA (field I) (fields I X) a d.1 < k
    · have he : rankIndex I.boundary hA (field I) (fields I X) b d.1 =
          rankIndex I.boundary hA (field I) (fields I X) a d.1 := by omega
      rw [he, hglow _ hia, min_eq_left (hlow _ hia).le]
    · have hib : k ≤ rankIndex I.boundary hA (field I) (fields I X) b d.1 := by omega
      rw [min_eq_right (hgreach.trans (hg hib))]
      have hle : γ ≤ f (rankIndex I.boundary hA (field I) (fields I X) a d.1) :=
        hreach.trans (hf (not_lt.mp hia))
      have hbound : f (rankIndex I.boundary hA (field I) (fields I X) a d.1) ≤ γ := by
        change σ (source I X hA a d.1) ≤ γ
        rw [hread']; exact min_le_right _ _
      exact le_antisymm hle hbound
  refine ⟨fun d => τ (source I X hA b d.1),
    map_respects_of_positive_cap_agreement
      (source_lawful I X T hA hB hC b) hq
      (fun d => d.2.2) hτ (ne_of_gt hpos) hcaps, ?_, hcaps⟩
  intro d
  exact (congrArg τ (source_face I X hA O incl pick hfield b d)).trans
    ((hτread _ (Nat.le_succ_of_le (fieldRank_le _ _))).trans (hgread d))

end Face

include T in
theorem private_lift
    {p : I.right.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (privateAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (privateAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := private_bottom_supply I X T hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases hi : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hi d)),
      fun _ => by rw [min_assoc, min_self]⟩
  obtain ⟨c, hc⟩ := not_forall.mp hi
  apply face_active_lift I X T hA hB hC I.right (privateIncl I) Sum.inl
    (fun a d => ?_) (exists_private_rank_repair X T) hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) hag c (not_le.mp hc)
  obtain ⟨S, hs, he⟩ := a.property.2
  rw [← he]
  exact field_private I X T hs d.1

include T in
theorem donor_lift (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (donorAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := donor_bottom_supply I X T hA hB hC hN hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases hi : ∀ d, p d ≤ γ
  · exact ⟨fun d => min (q d) γ, hq.cap hγ,
      fun d => (hag d).trans (min_eq_left (hi d)),
      fun _ => by rw [min_assoc, min_self]⟩
  obtain ⟨c, hc⟩ := not_forall.mp hi
  apply face_active_lift I X T hA hB hC I.left (donorIncl I) Sum.inr
    (fun a d => ?_) (exists_donor_rank_repair X T hN) hp hq hγ
    (bot_lt_iff_ne_bot.mpr hz) hag c (not_le.mp hc)
  obtain ⟨S, _, he⟩ := a.property.2
  rw [← he]
  exact field_donor I S d.1

include T in
/-- The intended strict donor-arity geometry discharges pre-activation. -/
theorem donor_lift_of_arity (hsmall : n + 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    {q : (L).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p)
    (hq : RespectsSemanticsBelow E (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (donorAt I X hA d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow E (A, 1) w ∧
      (∀ d, w (donorAt I X hA d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  donor_lift I X T hA hB hC ((Nat.succ_le_succ (Nat.zero_le n)).trans_lt hsmall)
    hp hq hγ hag

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.GrowthHigherSources
section _Consolidated_020

/-! # Lawful growth boundary sources at every present cutoff

Extend the grade-one boundary argument to the whole currently present original
boundary. Only the proof's temporary zero tails are discarded: all future
fields remain in the actual catalogue vector. Normalization is used downward,
never to admit a source at a higher cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherSources
open Transform Value ExtOrd Growth GrowthOrderedBase
noncomputable section

section Catalogue
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

instance (j : ℕ) : Fintype (Catalogue X j) := Fintype.ofFinite _

abbrev fields (j : ℕ) (a : Catalogue X j) : Field DA DQ → ExtOrd := a.val

theorem anchor_proper {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    fields X j a f ≠ ⊤ := a.property.1.2 f

theorem anchor_bound {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    fields X j a f ≤ CanonicalFieldLayer.ceiling j (Field DA DQ) := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem anchor_short {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    SharpWitnessComposition.Short j (fields X j a f) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 f

theorem anchor_visible_one {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    SelfVis 1 (fields X j a f) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change SelfVis 1 (a.val f)
  rw [← he]
  exact hs.visible f

/-- The state is admitted at its own cutoff. No upward admission is used. -/
def state {j : ℕ} (a : Catalogue X j) : State DA DQ := State.ofProfile a.val

theorem state_eq_chosen {j : ℕ} (a : Catalogue X j) :
    state X a = a.property.2.choose := by
  apply State.profile_injective
  exact (State.profile_ofProfile a.val).trans a.property.2.choose_spec.2.symm

theorem state_admitted {j : ℕ} (a : Catalogue X j) :
    Admitted X j (state X a) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  have hs : state X a = S := State.profile_injective
    ((State.profile_ofProfile a.val).trans he.symm)
  exact hs.symm ▸ hS

theorem state_profile {j : ℕ} (a : Catalogue X j) :
    (state X a).profile = fields X j a := State.profile_ofProfile a.val

theorem state_proper {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    (state X a).profile f ≠ ⊤ := by
  rw [state_profile]
  exact anchor_proper X a f

def normalized {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    (S : State DA DQ) (hs : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) :
    Catalogue X i := normalizedMember X hi (hs.down X hij) hp

theorem normalized_fields {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    (S : State DA DQ) (hs : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) :
    fields X i (normalized X hi hij S hs hp) = PairedSlotEncoding.normalize i S.profile :=
  funext (State.profile_normalize i S)

end Catalogue

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)

include T in
theorem boundary_lawful_at {j : ℕ} {S : State I.right.scheme I.left.scheme} (hs : Admitted X j S) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (fun d : I.left.scheme.below (Finset.univ, j) => S.donorValues d.1)
  let v := CellScheme.zeroAbove
    (fun d : I.right.scheme.below (Finset.univ, j) => S.privateValues d.1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ j
    · have he : I.right.scheme.grade (I.shared.g i) ≤ j := hg ▸ hd
      rw [show u (I.shared.f i) = S.donorValues (I.shared.f i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.privateValues (I.shared.g i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, he⟩]
      exact shared I X T hs i
    · exact (CellScheme.zeroAbove_high _ hd).trans
        (CellScheme.zeroAbove_high _ (hg ▸ hd)).symm
  have hl := (I.paste_respects hs.donor_lawful.zeroAbove
    hs.private_lawful.zeroAbove hshared).toBelow (A, j)
  have he : (fun d : I.boundary.below (A, j) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ j := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.leftFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_left _ _ c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.left.scheme.below (Finset.univ, j) => S.donorValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ j := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.rightFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_right _ _ (shared I X T hs) c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.right.scheme.below (Finset.univ, j) => S.privateValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

include T in
theorem anchor_lawful_at {j : ℕ} (a : Catalogue X j) :
    RespectsSemanticsBelow I.rows (A, j)
      (fun d => fields X j a (field I d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change RespectsSemanticsBelow I.rows (A, j) (fun d => a.val (field I d.1))
  rw [← he]
  exact boundary_lawful_at I X T hs

end
end VaughtConjecture.Knight.GrowthHigherSources

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.GrowthPaddedSuccessor
section _Consolidated_021

/-! # The installed second growth layer over the checked padded base

Specialize the existing weighted installer to ceiling leaves indexed by the
complete grade-two growth catalogue. Downward normalization supplies the
birth anchor, while the numerical source remains the original grade-two
vector. Original-owner lawfulness and whole-coordinate agreement are derived
from the actual boundary and rank renderer.

The construction follows the checked LOW initializer, without changing LOW,
the growth relation, or the padded base. This is consistency and selected
source lawfulness at one scope, not bountifulness or mixed-scope iteration.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedSuccessor
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open SourcePrefixRows PairedSlotComparison
noncomputable section

section Anchors
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

def baseAnchor (a : Catalogue X 2) : Catalogue X 1 :=
  normalized X (by decide) (by decide : 1 ≤ 2)
    (state X a) (state_admitted X a) (state_proper X a)

theorem baseAnchor_fields (a : Catalogue X 2) :
    fields X 1 (baseAnchor X a) = PairedSlotEncoding.normalize 1 (fields X 2 a) := by
  rw [baseAnchor, normalized_fields, state_profile]

theorem baseAnchor_ranks (a : Catalogue X 2) (d : Field DA DQ) :
    RelativeLadderLayer.ranks (fields X 1) (baseAnchor X a) d =
      LadderScalarRendering.fieldRank (fields X 2 a) d := by
  change LadderScalarRendering.fieldRank (fields X 1 (baseAnchor X a)) d = _
  rw [baseAnchor_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize 1 a.val a.property.1.2 d

end Anchors

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def input : LadderWeightedSuccessor.Input
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1) (U := Catalogue X 2) (V := Empty)
    I.boundary where
  sem := I.rows
  proper := proper I hB hC
  height := hA
  field := field I
  fields := fields X 1
  birth := GrowthOrderedBase.anchor_lawful I X T
  anchor := baseAnchor X
  upper := fields X 2
  rank_match := baseAnchor_ranks X
  incoming := anchor_lawful_at I X T
  visible := anchor_visible_one X
  grid := RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2
  bot_mem := sourceGrid_bot _ _
  ceiling := RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hz := CanonicalFieldLayer.grid_bound _ _ hz
  grid_visible _ hz := sourceGrid_visible hz
  bounded := anchor_bound X
  nodeField v := Empty.elim v
  node_visible _ v := Empty.elim v

abbrev carrier := (input I X T hA hB hC).carrier
abbrev rows := (input I X T hA hB hC).rows
abbrev source := (input I X T hA hB hC).source
abbrev old := (input I X T hA hB hC).old
abbrev leaf (a : Catalogue X 2) := (input I X T hA hB hC).added (a, none)
abbrev original (d : Cell I.boundary) := old I X T hA hB hC
  (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

/-- The entire checked padded semantics is the literal predecessor. -/
theorem lower_rows_literal : (input I X T hA hB hC).lowerRows =
    RelativeLadderLayer.rows I.boundary I.rows (by omega : 0 < A.card)
      (field I) (fields X 1) (proper I hB hC) := rfl

/-- The predecessor is KVC's checked growth base, not an equivalent new carrier. -/
theorem lower_eq_checked_base : (input I X T hA hB hC).lower =
    GrowthOrderedBase.scheme I X (by omega : 0 < A.card) := rfl

theorem lower_rows_eq_checked_base : (input I X T hA hB hC).lowerRows =
    GrowthOrderedBase.semantics I X (by omega : 0 < A.card) hB hC := rfl

/-- Every new occurrence is a ceiling leaf, not a weighted node. -/
theorem cell_cases (d : Cell (carrier I X T hA hB hC)) :
    (∃ x, d = old I X T hA hB hC x) ∨
      ∃ a, d = leaf I X T hA hB hC a := by
  let J := input I X T hA hB hC
  obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA).surjective d
  change SourceLayerCarrier.toCell _ _ _ _ _ x = d at hx
  rcases x with x | ⟨a, v⟩
  · exact Or.inl ⟨x, hx.symm⟩
  · cases v with
    | none => exact Or.inr ⟨a, hx.symm⟩
    | some v => exact Empty.elim v

theorem leaf_index (a : Catalogue X 2) :
    (carrier I X T hA hB hC).cell (leaf I X T hA hB hC a) = (A, 2) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem original_index (d : Cell I.boundary) :
    (carrier I X T hA hB hC).cell (original I X T hA hB hC d) =
      I.boundary.cell d := by
  rw [SourceLayerCarrier.cell_toCell]
  exact RelativeLadderLayer.old_index _ _ d

theorem consistent : (rows I X T hA hB hC).IsConsistent :=
  (input I X T hA hB hC).consistent I.consistent

theorem source_lawful (a : Catalogue X 2) :
    RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2)
      (fun d => source I X T hA hB hC a d.1) :=
  (input I X T hA hB hC).source_lawful a

/-- Every retained rung, shadow, and proper original owner keeps its own row. -/
theorem inherited_row (c : Cell (input I X T hA hB hC).lower)
    (d : (input I X T hA hB hC).lower.below
      ((input I X T hA hB hC).lower.cell c)) :
    (rows I X T hA hB hC).E (old I X T hA hB hC c)
      (SeparatedSourceLayerCarrier.ownerEquiv (input I X T hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (input I X T hA hB hC).separation c d) =
      (input I X T hA hB hC).lowerRows.E c d :=
  (input I X T hA hB hC).inherited_row c d

theorem original_readback (a : Catalogue X 2) (d : Cell I.boundary) :
    source I X T hA hB hC a (original I X T hA hB hC d) =
      fields X 2 a (field I d) :=
  (input I X T hA hB hC).source_original a d

theorem source_ceiling (a : Catalogue X 2) :
    source I X T hA hB hC a (leaf I X T hA hB hC a) =
      RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2 :=
  (input I X T hA hB hC).source_parent a

theorem source_prefix (a b : Catalogue X 2) {h : ExtOrd}
    (hh : h ∈ RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2)
    (hab : Agree (fields X 2 a) (fields X 2 b) h)
    (d : Cell (carrier I X T hA hB hC)) :
    min (source I X T hA hB hC a d) h = min (source I X T hA hB hC b d) h :=
  (input I X T hA hB hC).source_prefix_all a b hh hab d

theorem source_supported (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    OrbitPrefixSupport.Supported 2
      (RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2 : Set ExtOrd)
      (fields X 2 a) (source I X T hA hB hC a d) :=
  (input I X T hA hB hC).source_supported_all a d

theorem source_bound (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    source I X T hA hB hC a d ≤
      RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2 :=
  (input I X T hA hB hC).source_bound_all a d

/-- Each new row is the full selected source, with no residual weight cap. -/
theorem leaf_row (a : Catalogue X 2)
    (d : (carrier I X T hA hB hC).below
      ((carrier I X T hA hB hC).cell (leaf I X T hA hB hC a))) :
    (rows I X T hA hB hC).E (leaf I X T hA hB hC a) d =
      source I X T hA hB hC a d.1 := by
  let J := input I X T hA hB hC
  have he := WeightedSourcePrefixLayer.row_new J.data J.weight J.weight_visible
    (J.controller (a, none)) d
  have hw : J.weight (J.controller (a, none)) = J.ceiling := by
    simp only [LadderWeightedSuccessor.Input.weight,
      LadderWeightedSuccessor.Input.member_controller,
      LadderWeightedSuccessor.Input.nodeWeight]
  exact he.trans ((congrArg (min (J.source a d.1)) hw).trans
    (min_eq_left (J.source_bound_all a d.1)))

theorem source_leaf (a b : Catalogue X 2) :
    source I X T hA hB hC a (leaf I X T hA hB hC b) =
      cut (RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2)
        (fields X 2 a) (fields X 2 b) := by
  let J := input I X T hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data,
    LadderWeightedSuccessor.Input.member_controller,
    LadderWeightedSuccessor.Input.weight, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (cut_le J.grid_bound _ _)

end
end VaughtConjecture.Knight.GrowthPaddedSuccessor

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.GrowthLeafRecognition
section _Consolidated_022

/-! # Complete-field recognition from the maximal leaf chart on the growth successor rows

On the actual one-scope grade-two growth rows (`GrowthPaddedSuccessor`), an **arbitrary** lawful
section `p` below `(A, 2)` is recognized by the chart of its maximal ceiling leaf.  No admission,
selected display, bottom-pattern class or hidden-original completion of `p` is assumed, and no
probe interface is introduced: the chart is extracted from lawfulness alone
(`AmbientGradeCharts.exists_chart`), and its owner is necessarily a leaf.

Write `B_p f` for the finite maximum of `p` over the shadows of the complete field `f`
(`shadowSup`), `M₂ p` for its maximum over the ceiling leaves (`leafSup`) and `M₁ p` for its
maximum over the spare rungs (`spareSup`).  With `a` the maximal leaf and `σ` its chart:

* **Complete-field recognition** (`recognition`): `σ (a f) = min (B_p f) (M₂ p)` for **every**
  complete field `f`, present, hidden or future — the shadows of every field are installed —
  because the native row reads the field as the finite maximum of its shadow columns
  (`source_shadow_sup`) and a monotone bottom-preserving chart commutes with finite maxima.
* **Finite bottom reflection** (`bottom_reflection`): when `M₂ p ≠ ⊥`, `σ (a f) = ⊥` forces
  `a f = ⊥`, on the ladder's tracked values only (`SupportLadderRows.bottom_reflection_image`
  on the actual ladder restriction of `p`, whose lawfulness is derived in `ladder_lawful`, with
  the spare rung reading the ceiling).  Nothing global about `σ` is asserted.
* **The reconstructed complete vector is admitted** (`exists_admitted`): the transported
  state `(state a).map σ` is `Growth.Admitted X 2` by `Admitted.map_on_profile`, and its
  profile is `f ↦ min (B_p f) (M₂ p)`; at `M₂ p = ⊥` it is the zero state.
* **Readouts** (`present_readback`, `present_readback_of_grade_two`, `leafSup_le_spareSup`):
  every present original cell reads `min (B_p (field d)) (M₂ p)` below `M₂ p`, exactly so at
  grade two, and `M₂ p ≤ M₁ p` through the maximal leaf's birth spare.

Grade one (the uncapped values `B_p f` themselves and the grade-one original vector) needs the
maximal spare chart of the checked base and is not treated here.  Mixed scopes are not treated
here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthLeafRecognition

open Transform Value ExtOrd Growth GrowthHigherSources GrowthPaddedSuccessor
open SupportLadderRows LadderScalarRendering SharpWitnessComposition

noncomputable section

theorem card_pos {ι : Type*} {A : Finset ι} (h : 2 ≤ A.card) : 0 < A.card := by omega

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
local notation "src" => source I X T hA hB hC
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "ceil" => RecursiveRungRendering.ceiling Fld 2
local notation "lowerΩ" => LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)

theorem rungs_pos : 0 < rungs := Nat.succ_pos _

/-! ## Occurrences below `(A, 2)` -/

theorem cell_old (x : Cell lowerΩ) :
    cellΩ (GrowthPaddedSuccessor.old I X T hA hB hC x) = CellScheme.cell lowerΩ x :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem cell_added (v : Pt) :
    cellΩ (GrowthPaddedSuccessor.old I X T hA hB hC
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = (A, 1) := by
  rw [cell_old]
  exact RelativeLadderLayer.added_index I.boundary (card_pos hA) v

/-- A padded point of the checked base as an occurrence of the successor. -/
def ladderAt (v : Pt) : Occ :=
  ⟨GrowthPaddedSuccessor.old I X T hA hB hC (RelativeLadderLayer.added I.boundary (card_pos hA) v),
    by rw [cell_added]; exact ⟨Finset.Subset.refl _, Nat.le_succ 1⟩⟩

/-- A ceiling leaf as an occurrence of the successor. -/
def leafAt (a : Catalogue X 2) : Occ :=
  ⟨GrowthPaddedSuccessor.leaf I X T hA hB hC a, by
    rw [GrowthPaddedSuccessor.leaf_index]; exact GradedLe.refl _⟩

/-- A present original cell as an occurrence of the successor. -/
def originalAt (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)) : Occ :=
  ⟨GrowthPaddedSuccessor.original I X T hA hB hC d, by
    rw [GrowthPaddedSuccessor.original_index]; exact hd⟩

theorem cell_ladderAt (v : Pt) : cellΩ (ladderAt I X T hA hB hC v).1 = (A, 1) :=
  cell_added I X T hA hB hC v

theorem grade_ladderAt (v : Pt) : gradeΩ (ladderAt I X T hA hB hC v).1 = 1 :=
  congrArg Prod.snd (cell_ladderAt I X T hA hB hC v)

theorem grade_leafAt (a : Catalogue X 2) : gradeΩ (leafAt I X T hA hB hC a).1 = 2 :=
  congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)

/-- Every occurrence of index `(A, 2)` is a ceiling leaf: the inherited cells are separated. -/
theorem eq_leaf_of_index (c : Cell Ωc) (hc : cellΩ c = (A, 2)) :
    ∃ a : Catalogue X 2, c = GrowthPaddedSuccessor.leaf I X T hA hB hC a := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨x, hx⟩ | ⟨a, ha⟩
  · exfalso
    apply LadderWeightedSuccessor.Input.separation (input I X T hA hB hC) x
    rw [← cell_old I X T hA hB hC x, ← hx, hc]
    exact GradedLe.refl _
  · exact ⟨a, ha⟩

/-! ## The finite maxima -/

variable (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd)

/-- The maximum of `p` over the shadows of a complete field. -/
def shadowSup (f : Fld) : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b => p (ladderAt I X T hA hB hC (shadow b f))

/-- The maximum of `p` over the spare rungs. -/
def spareSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b))

/-- The maximum of `p` over the ceiling leaves. -/
def leafSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 2)).sup fun a => p (leafAt I X T hA hB hC a)

theorem le_leafSup (a : Catalogue X 2) :
    p (leafAt I X T hA hB hC a) ≤ leafSup I X T hA hB hC p :=
  Finset.le_sup (f := fun a => p (leafAt I X T hA hB hC a)) (Finset.mem_univ a)

theorem le_spareSup (b : Catalogue X 1) :
    p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b)) ≤
      spareSup I X T hA hB hC p :=
  Finset.le_sup
    (f := fun b => p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b)))
    (Finset.mem_univ b)

/-- Finite maxima commute with capping. -/
theorem cap_sup {Y : Type*} [Fintype Y] (g : Y → ExtOrd) (h : ExtOrd) :
    min (Finset.univ.sup g) h = Finset.univ.sup fun y => min (g y) h :=
  Finset.apply_sup_eq_sup_comp_of_linearOrder (fun x => min x h)
    (fun _ _ hxy => min_le_min_right _ hxy) (min_bot_left _)

/-! ## The native rows on the padded base -/

theorem rank_le_rungs (a : Catalogue X 1) (f : Fld) : ranks₁ a f ≤ rungs :=
  (RelativeLadderLayer.rank_bound (fields X 1) a f).le

/-- The retained padded source of a leaf is the ceiling-filled table on its birth anchor. -/
theorem source_ladder (a : Catalogue X 2) (v : Pt) :
    src a (ladderAt I X T hA hB hC v).1 =
      SupportLadderRows.image ranks₁ (baseAnchor X a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil) v := by
  change (input I X T hA hB hC).source a ((input I X T hA hB hC).old
    (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [LadderWeightedSuccessor.Input.source_old]
  change RelativeLadderLayer.image I.boundary (card_pos hA) (GrowthOrderedBase.field I)
    (fields X 1) (baseAnchor X a)
    (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil)
    (RelativeLadderLayer.added I.boundary (card_pos hA) v) = _
  rw [RelativeLadderLayer.image, RelativeLadderLayer.rankIndex_added]
  rfl

/-- The birth anchor's own shadow of `f` is indexed by the rank of `f`. -/
theorem index_shadow_self (a : Catalogue X 1) (f : Fld) :
    SupportLadderRows.index (H := rungs) ranks₁ a (shadow a f) = ranks₁ a f := by
  change min (FiniteProfileControllers.cut rungs (ranks₁ a) (ranks₁ a)) (ranks₁ a f) = _
  rw [FiniteProfileControllers.cut_refl]
  exact min_eq_right (rank_le_rungs I X a f)

/-- The complete-field readback of a leaf's row through its own birth shadow. -/
theorem source_shadow_birth (a : Catalogue X 2) (f : Fld) :
    src a (ladderAt I X T hA hB hC (shadow (baseAnchor X a) f)).1 = fields X 2 a f := by
  rw [source_ladder, SupportLadderRows.image, index_shadow_self, baseAnchor_ranks,
    field_readback]

/-- **Shadow recognition of the native row**: the finite maximum of a leaf's source over the
shadows of `f` is its original `f`-column. -/
theorem source_shadow_sup (a : Catalogue X 2) (f : Fld) :
    ((Finset.univ : Finset (Catalogue X 1)).sup fun b =>
      src a (ladderAt I X T hA hB hC (shadow b f)).1) = fields X 2 a f := by
  have he := SupportLadderRows.readout_image (H := rungs) (rank_le_rungs I X) (baseAnchor X a)
    (level_mono (values_bound (anchor_bound X a))) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  simp only [source_ladder]
  rw [he, baseAnchor_ranks, field_readback]

/-- The birth spare of a leaf reads the ceiling. -/
theorem source_spare (a : Catalogue X 2) :
    src a (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) (baseAnchor X a))).1 =
      ceil := by
  rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
    FiniteProfileControllers.cut_refl, LadderScalarRendering.level]
  apply ite_eq_left
  exact lt_of_le_of_lt (values_card_le (fields X 2 a)) (Nat.lt_succ_self _)

/-! ## The ladder restriction of an arbitrary lawful section -/

variable {p}

/-- The row of an occurrence known to be a leaf. -/
theorem row_of_eq_leaf {c : Cell Ωc} (a : Catalogue X 2)
    (hc : c = GrowthPaddedSuccessor.leaf I X T hA hB hC a) (d : CellScheme.below Ωc (cellΩ c)) :
    Eρ c d = src a d.1 := by
  subst hc
  exact GrowthPaddedSuccessor.leaf_row I X T hA hB hC a d

/-- A padded point below a padded owner. -/
def ladderBelow (c v : Pt) : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) :=
  ⟨(ladderAt I X T hA hB hC v).1, by
    rw [cell_ladderAt, cell_ladderAt]
    exact GradedLe.refl _⟩

/-- A padded point of the checked base below a padded owner of the checked base. -/
def lowerBelow (c v : Pt) : CellScheme.below lowerΩ
    (CellScheme.cell lowerΩ (RelativeLadderLayer.added I.boundary (card_pos hA) c)) :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) v, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell
      (RelativeLadderLayer.added I.boundary (card_pos hA) v))
      ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell
        (RelativeLadderLayer.added I.boundary (card_pos hA) c))
    rw [RelativeLadderLayer.added_index, RelativeLadderLayer.added_index]
    exact GradedLe.refl _⟩

/-- The checked base's row of a padded owner at a padded argument is the actual ladder row. -/
theorem lower_row_ladder (c v : Pt) :
    Semantics.E (input I X T hA hB hC).lowerRows
      (RelativeLadderLayer.added I.boundary (card_pos hA) c) (lowerBelow I X T hA hB hC c v) =
      SupportLadderRows.row ranks₁ c v := by
  rw [GrowthPaddedSuccessor.lower_rows_literal, RelativeLadderLayer.row_added]
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ c)
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent c)
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [RelativeLadderLayer.rankIndex_added]
  rfl

/-- The inherited row of a padded owner at a padded argument is the actual ladder row. -/
theorem row_ladder (c v : Pt) :
    Eρ (ladderAt I X T hA hB hC c).1 (ladderBelow I X T hA hB hC c v) =
      SupportLadderRows.row ranks₁ c v := by
  have h1 := GrowthPaddedSuccessor.inherited_row I X T hA hB hC
    (RelativeLadderLayer.added I.boundary (card_pos hA) c) (lowerBelow I X T hA hB hC c v)
  exact h1.trans (lower_row_ladder I X T hA hB hC c v)

/-- **The ladder restriction of an arbitrary lawful section is a lawful ladder table.**  No
whole-ambient extension, synchronization or normalization assumption is used. -/
theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC v)
    change p _ = extVisibilityReplace (p _) (gradeΩ (ladderAt I X T hA hB hC v).1)
      (gradeΩ (ladderAt I X T hA hB hC v).1) at hv
    rw [grade_ladderAt] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC c)).reindex (ladderBelow I X T hA hB hC c)
    have hr : Eρ (ladderAt I X T hA hB hC c).1 ∘ ladderBelow I X T hA hB hC c =
        SupportLadderRows.row ranks₁ c := funext fun v => row_ladder I X T hA hB hC c v
    have hg : ((fun d : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) =>
        gradeΩ d.1) ∘ ladderBelow I X T hA hB hC c) = fun _ => 1 :=
      funext fun v => grade_ladderAt I X T hA hB hC v
    have hq : ((fun d : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) =>
        min (p (CellScheme.below.incl (ladderAt I X T hA hB hC c) d))
          (p (ladderAt I X T hA hB hC c))) ∘ ladderBelow I X T hA hB hC c) =
        fun v => min (p (ladderAt I X T hA hB hC v)) (p (ladderAt I X T hA hB hC c)) :=
      funext fun v => rfl
    rw [hr, hg, hq] at ht
    exact ht

/-! ## The maximal leaf chart -/

/-- The catalogue is nonempty: the zero state is admitted and canonical. -/
def zeroMember (j : ℕ) (hj : 1 ≤ j) : Catalogue X j :=
  Growth.zeroMember X j hj

/-- **The maximal leaf chart of an arbitrary lawful section**: a ceiling leaf attaining `M₂ p`,
whose chart through grade two is bounded by `M₂ p` and reads every occurrence below `(A, 2)`
capped at `M₂ p`.  Extracted from lawfulness alone. -/
theorem exists_leaf_chart (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p ∧
      (∀ x, σ x ≤ leafSup I X T hA hB hC p) ∧
      ∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p) := by
  obtain ⟨Ch⟩ := AmbientGradeCharts.exists_chart hp
    ⟨leafAt I X T hA hB hC (zeroMember I X 2 (by decide)), leaf_index I X T hA hB hC _⟩
  obtain ⟨a, ha⟩ := eq_leaf_of_index I X T hA hB hC Ch.owner.1 Ch.index
  have howner : Ch.owner = leafAt I X T hA hB hC a := Subtype.ext ha
  have hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p := by
    apply le_antisymm (le_leafSup I X T hA hB hC p a)
    apply Finset.sup_le
    intro b _
    rw [← howner]
    exact Ch.dominates _ (grade_leafAt I X T hA hB hC b)
  refine ⟨a, Ch.shift, Ch.witness, hmax, fun x => (Ch.bounded x).trans_eq (by rw [howner, hmax]),
    fun z => ?_⟩
  have hz : GradedLe (cellΩ z.1) (cellΩ Ch.owner.1) := by rw [Ch.index]; exact z.2
  have hr := Ch.read ⟨z.1, hz⟩
  have e := row_of_eq_leaf I X T hA hB hC a ha ⟨z.1, hz⟩
  have hr' : Ch.shift (src a z.1) =
      min (p (CellScheme.below.incl Ch.owner ⟨z.1, hz⟩)) (p Ch.owner) := by
    rw [← e]
    exact hr
  have h1 : CellScheme.below.incl Ch.owner ⟨z.1, hz⟩ = z := Subtype.ext rfl
  have h2 : p Ch.owner = leafSup I X T hA hB hC p := by rw [howner]; exact hmax
  rw [hr', h1, h2]

/-! ## Recognition and finite bottom reflection -/

theorem exists_zero_admitted (h : leafSup I X T hA hB hC p = ⊥) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) :=
  ⟨zero, zero_admitted X 2, fun f => by rw [h, min_bot_right]; cases f <;> rfl⟩

section Chart

variable {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
  (hread : ∀ z : CellScheme.below (carrier I X T hA hB hC) (A, 2),
    σ (source I X T hA hB hC a z.1) = min (p z) (leafSup I X T hA hB hC p))

include hσ hread

/-- **Complete-field recognition**: on every complete field — present, hidden or future — the
chart reads the leaf's numerical value as the shadow maximum capped at `M₂ p`. -/
theorem recognition (f : Fld) :
    σ (fields X 2 a f) = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) := by
  rw [← source_shadow_sup I X T hA hB hC a f,
    Finset.apply_sup_eq_sup_comp_of_linearOrder σ hσ.mono hσ.bot, shadowSup, cap_sup]
  congr 1
  funext b
  exact hread _

omit hσ in
/-- The maximal leaf's chart reads the ceiling as `M₂ p`. -/
theorem read_ceiling (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    σ ceil = leafSup I X T hA hB hC p := by
  have h := hread (leafAt I X T hA hB hC a)
  change σ (src a (GrowthPaddedSuccessor.leaf I X T hA hB hC a)) = _ at h
  rw [GrowthPaddedSuccessor.source_ceiling] at h
  rw [h, hmax, min_self]

omit hσ in
/-- `M₂ p ≤ M₁ p`: the maximal leaf's birth spare reads the ceiling. -/
theorem leafSup_le_spareSup (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    leafSup I X T hA hB hC p ≤ spareSup I X T hA hB hC p := by
  have h := hread (ladderAt I X T hA hB hC
    (SupportLadderRows.leaf (rungs_pos I) (baseAnchor X a)))
  rw [source_spare, read_ceiling I X T hA hB hC hread hmax] at h
  exact (min_eq_right_iff.mp h.symm).trans (le_spareSup I X T hA hB hC p _)

/-- Every present original cell reads the recognized value below `M₂ p`. -/
theorem present_readback (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)) :
    min (p (originalAt I X T hA hB hC d hd)) (leafSup I X T hA hB hC p) =
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC p) := by
  rw [← recognition I X T hA hB hC hσ hread, ← hread (originalAt I X T hA hB hC d hd)]
  change σ (src a (GrowthPaddedSuccessor.original I X T hA hB hC d)) = _
  rw [GrowthPaddedSuccessor.original_readback]

/-- **Finite bottom reflection on every complete field**, from the maximal leaf's actual ladder
restriction.  Reflection is asserted only on the leaf's tracked values. -/
theorem bottom_reflection (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p)
    (hne : leafSup I X T hA hB hC p ≠ ⊥) (f : Fld) :
    σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥ := by
  have hCne : ceil ≠ ⊥ := fun hz =>
    hne (by rw [← read_ceiling I X T hA hB hC hread hmax, hz, hσ.bot])
  have : Nonempty (Catalogue X 1) := ⟨zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil 0 =
      ⊥ := level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X a)) hCne hi
  have hspare : σ (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a))
      ceil rungs) = leafSup I X T hA hB hC p := by
    have h := source_spare I X T hA hB hC a
    rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at h
    rw [h]
    exact read_ceiling I X T hA hB hC hread hmax
  have hread' : ∀ v : Pt, σ (SupportLadderRows.image ranks₁ (baseAnchor X a)
      (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil) v) =
      min (p (ladderAt I X T hA hB hC v)) (leafSup I X T hA hB hC p) := fun v => by
    rw [← source_ladder]
    exact hread _
  have hrefl := SupportLadderRows.bottom_reflection_image (rank_le_rungs I X) (rungs_pos I)
    (ladder_lawful I X T hA hB hC hp) (baseAnchor X a) h0 hf hne hread' hspare
    (shadow (baseAnchor X a) f)
  rw [SupportLadderRows.image, index_shadow_self, baseAnchor_ranks, field_readback] at hrefl
  exact hrefl.mp

/-- **The recognized complete vector is admitted at grade two.** -/
theorem exists_admitted (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) := by
  by_cases hne : leafSup I X T hA hB hC p = ⊥
  · exact exists_zero_admitted I X T hA hB hC hne
  refine ⟨(state X a).map σ, ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X a) hσ (by decide) fun f hz => ?_
    rw [state_profile] at hz ⊢
    exact bottom_reflection I X T hA hB hC hσ hread hp hmax hne f hz
  · rw [State.profile_map, state_profile]
    exact recognition I X T hA hB hC hσ hread f

end Chart

/-- Grade-two original cells are read exactly: availability puts them below a leaf. -/
theorem present_readback_of_grade_two (hp : RespectsSemanticsBelow Rows (A, 2) p)
    {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
    (hread : ∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p))
    (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2))
    (hg : I.boundary.grade d = 2) :
    p (originalAt I X T hA hB hC d hd) =
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC p) := by
  rw [← present_readback I X T hA hB hC hσ hread d hd]
  symm
  apply min_eq_left
  have hgrade : gradeΩ (originalAt I X T hA hB hC d hd).1 =
      gradeΩ (leafAt I X T hA hB hC a).1 := by
    rw [grade_leafAt]
    change (cellΩ (GrowthPaddedSuccessor.original I X T hA hB hC d)).2 = 2
    rw [GrowthPaddedSuccessor.original_index]
    exact hg
  obtain ⟨e, he, hle⟩ := hp.availability (originalAt I X T hA hB hC d hd)
    (leafAt I X T hA hB hC a) (by
      change CellScheme.scope Ωc (originalAt I X T hA hB hC d hd).1 ⊆
        (cellΩ (leafAt I X T hA hB hC a).1).1
      rw [leafAt, GrowthPaddedSuccessor.leaf_index]
      exact (originalAt I X T hA hB hC d hd).2.1) hgrade
  obtain ⟨b, hb⟩ := eq_leaf_of_index I X T hA hB hC e.1
    (he.trans (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))
  have heb : e = leafAt I X T hA hB hC b := Subtype.ext hb
  rw [heb] at hle
  exact hle.trans (le_leafSup I X T hA hB hC p b)

/-- **The headline**: an arbitrary lawful section of the one-scope growth successor rows is
recognized by its maximal leaf chart — complete-field recognition on every field, finite bottom
reflection when the leaf maximum is positive, an admitted complete vector, and the readouts. -/
theorem recognize (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p ∧
      (∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p)) ∧
      (∀ f, σ (fields X 2 a f) =
        min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p)) ∧
      (leafSup I X T hA hB hC p ≠ ⊥ → ∀ f, σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥) ∧
      leafSup I X T hA hB hC p ≤ spareSup I X T hA hB hC p := by
  obtain ⟨a, σ, hσ, hmax, -, hread⟩ := exists_leaf_chart I X T hA hB hC hp
  exact ⟨a, σ, hσ, hmax, hread, recognition I X T hA hB hC hσ hread,
    fun hne => bottom_reflection I X T hA hB hC hσ hread hp hmax hne,
    leafSup_le_spareSup I X T hA hB hC hread hmax⟩

end
end VaughtConjecture.Knight.GrowthLeafRecognition

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.GrowthPaddedDecode
section _Consolidated_023

/-! # Protected decoding on the actual padded growth successor

Both physical source sections are constructed lawfully by the successor.
The protected inverse then retains every actual coordinate at the native cut,
including unused rungs and long tips. Its decoded output is lawful without a
shortness assumption on the inherited rows.

The two source-repair corollaries accept a lawful original-face prescription
at this native cut. They are not arbitrary-ambient lifting: constructing that
prescription from an external physical chart, and restoring above an owner,
are separate obligations. Adapted from `LowOnlyPaddedDecode`, consuming the
actual growth fibres rather than substituting LOW.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedDecode
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedSuccessor GrowthOrderedBase
noncomputable section

section Grid
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  {X : RelativeData DA semA DQ semQ} {j b : ℕ}
  {a : Field DA DQ → ExtOrd} {S : State DA DQ}

/-- The replacement indexes the existing fixed catalogue. -/
def repairAnchor (r : ProtectedRepair X a S j b) : Catalogue X j :=
  ⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩

theorem grid_fixed_below (r : ProtectedRepair X a S j b)
    {z : ExtOrd} (hz : z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (Field DA DQ)))
    (hlt : z < grid j b) : r.decoder z = z := by
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact r.witness.bot
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hz
    apply r.grid_fixed
    by_contra hn
    have hi : b ≤ i := Nat.le_of_not_gt hn
    exact (not_le_of_gt hlt) (ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl))

end Grid

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem protected_caps {b : ℕ} {a : Catalogue X 2} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S 2 b)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    (d : Cell (carrier I X T hA hB hC)) :
    min (r.decoder (source I X T hA hB hC (repairAnchor r) d)) (grid 2 b) =
      min (source I X T hA hB hC a d) (grid 2 b) := by
  exact OrbitPrefixSupport.decode_agree r.witness (grid_visible 2 b)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches
    (fun _ hz hlt => grid_fixed_below r hz hlt) r.boundary_fixed
    (source_supported I X T hA hB hC a)
    (source_prefix I X T hA hB hC (repairAnchor r) a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq) d

theorem protected_lawful {b : ℕ} {a : Catalogue X 2} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S 2 b)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1) :
    RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2)
      (fun d => r.decoder (source I X T hA hB hC (repairAnchor r) d.1)) := by
  exact (OrbitPrefixSupport.decode_respects_of_positive_cut r.witness
    (source_lawful I X T hA hB hC a) (source_lawful I X T hA hB hC (repairAnchor r))
    (fun d => d.2.2) (grid_visible 2 b) (ofOrd_ne_bot _) r.reaches
    (fun _ hz hlt => grid_fixed_below r hz hlt) r.boundary_fixed
    (fun d => source_supported I X T hA hB hC a d.1)
    (fun d => source_prefix I X T hA hB hC (repairAnchor r) a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq d.1)).1

theorem original_decode {b : ℕ} {a : Catalogue X 2} {S : State I.right.scheme I.left.scheme}
    (r : ProtectedRepair X a.val S 2 b) (d : Cell I.boundary) :
    r.decoder (source I X T hA hB hC (repairAnchor r) (original I X T hA hB hC d)) =
      S.profile (field I d) := by
  rw [original_readback]
  exact r.readback _

/-- Physical private occurrences in the grade-two target. -/
def privateAt (d : I.right.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).below (A, 2) :=
  ⟨original I X T hA hB hC (I.rightFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    change I.boundary.grade (I.rightFace.map d.1) = I.right.scheme.grade d.1 at hg
    exact hg.le.trans d.2.2⟩

/-- Physical donor occurrences in the same target. -/
def donorAt (d : I.left.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).below (A, 2) :=
  ⟨original I X T hA hB hC (I.leftFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    change I.boundary.grade (I.leftFace.map d.1) = I.left.scheme.grade d.1 at hg
    exact hg.le.trans d.2.2⟩

theorem private_source_repair {b : ℕ} {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X 2 S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    {v : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    (hv : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) v)
    (hag : ∀ d, min (v d) (grid 2 b) = min (S.privateValues d.1) (grid 2 b)) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      (∀ d, w (privateAt I X T hA hB hC d) = v d) ∧
      ∀ d, min (w d) (grid 2 b) =
        min (source I X T hA hB hC ⟨S.profile, hc, S, hS, rfl⟩ d.1) (grid 2 b) := by
  obtain ⟨S', hS', he, _, _, _, ⟨r⟩⟩ := T.private_protected_all (by decide) hS hc hv hag
  refine ⟨_, protected_lawful I X T hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps I X T hA hB hC
      (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source I X T hA hB hC (repairAnchor r)
    (original I X T hA hB hC (I.rightFace.map d.1))) = v d
  exact (original_decode I X T hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r (I.rightFace.map d.1)).trans
    ((field_private I X T hS' d.1).trans
        (he d))

theorem donor_source_repair (hN : 2 < X.req.N) {b : ℕ} {S : State I.right.scheme I.left.scheme}
    (hS : Admitted X 2 S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2)
    (hb : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1)
    {u : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    (hu : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) u)
    (hag : ∀ d, min (u d) (grid 2 b) = min (S.donorValues d.1) (grid 2 b)) :
    ∃ w, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) w ∧
      (∀ d, w (donorAt I X T hA hB hC d) = u d) ∧
      ∀ d, min (w d) (grid 2 b) =
        min (source I X T hA hB hC ⟨S.profile, hc, S, hS, rfl⟩ d.1) (grid 2 b) := by
  obtain ⟨S', hS', he, _, _, _, ⟨r⟩⟩ := T.donor_protected_before (by decide) hN hS hc hu hag
  refine ⟨_, protected_lawful I X T hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps I X T hA hB hC
      (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source I X T hA hB hC (repairAnchor r)
    (original I X T hA hB hC (I.leftFace.map d.1))) = u d
  exact (original_decode I X T hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r (I.leftFace.map d.1)).trans
    ((field_donor I S' d.1).trans (he d))

end
end VaughtConjecture.Knight.GrowthPaddedDecode

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.GrowthPaddedCharts
section _Consolidated_024

/-! # Actual charts and the literal lower domain of the padded successor

No shortness is imposed on inherited rows. The selected native source values
are short at grade two, including their readings at the retained long tips.
Adapted from `LowOnlyPaddedCharts` on the unchanged growth rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedCharts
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

theorem source_short (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    SharpWitnessComposition.Short 2 (source I X T hA hB hC a d) := by
  rcases source_supported I X T hA hB hC a d with hz | hg | ⟨f, i, hi, he⟩
  · exact Or.inl hz
  · rcases Finset.mem_insert.mp hg with hz | hg
    · exact Or.inl hz
    · obtain ⟨b, _, he⟩ := Finset.mem_image.mp hg
      rw [← he]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  · rw [he]
    exact PrivateRowFactorization.short_replace
      (CanonicalPairedProfiles.inventory_short _ _ a.property.1 f) le_rfl hi

/-- An arbitrary lawful ambient supplies an actual installed serving leaf.
The chart reads the complete physical vector, not just the original fields. -/
theorem exists_chart
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q) :
    ∃ a : Catalogue X 2, ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop 2) σ ∧
      (∀ d, (carrier I X T hA hB hC).grade d.1 = 2 → q d ≤ M) ∧
      ∀ d, σ (source I X T hA hB hC a d.1) = min (q d) M := by
  let a₀ := Growth.zeroMember X 2 (by decide)
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨leaf I X T hA hB hC a₀, by rw [leaf_index]; exact GradedLe.refl _⟩,
      leaf_index I X T hA hB hC a₀⟩
  obtain ⟨x, hx⟩ | ⟨a, ha⟩ := GrowthPaddedSuccessor.cell_cases I X T hA hB hC H.owner.1
  · have he := H.index
    rw [hx, SourceLayerCarrier.cell_toCell] at he
    exact False.elim ((input I X T hA hB hC).separation x
      (he.symm ▸ GradedLe.refl _))
  · refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
    intro d
    have hr := H.read_capped d d.2.2
    have he : (rows I X T hA hB hC).E H.owner.1
        (H.occurrence d d.2.2) = source I X T hA hB hC a d.1 := by
      have hr' : ∀ e : (carrier I X T hA hB hC).below
          ((carrier I X T hA hB hC).cell H.owner.1),
          (rows I X T hA hB hC).E H.owner.1 e =
            source I X T hA hB hC a e.1 := by
        rw [ha]
        exact leaf_row I X T hA hB hC a
      exact hr' _
    rwa [he] at hr

/-- Grade one contains precisely the unchanged padded predecessor. -/
def lowerEquiv : (input I X T hA hB hC).lower.below (A, 1) ≃
    (carrier I X T hA hB hC).below (A, 1) :=
  HighLayerBountiful.equiv (input I X T hA hB hC).lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA (A, 1) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : (input I X T hA hB hC).lower.below (A, 1) → ExtOrd) :
    RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) p ↔
      RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1)
        (p ∘ (lowerEquiv I X T hA hB hC).symm) := by
  apply respects_iff_of_equiv (lowerEquiv I X T hA hB hC)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row I X T hA hB hC b.1 d).symm

end
end VaughtConjecture.Knight.GrowthPaddedCharts

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.GrowthPaddedDonorRepair
section _Consolidated_025

/-! # Constructed owner-capped donor repair on the installed growth successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller. The argument reuses
`LowOnlyPaddedDonorRepair` with the pre-activation growth donor repair producer.
No symmetry of the admission predicate is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedDonorRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem donor_grade (d : I.left.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).grade (donorAt I X T hA hB hC d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I X T hA hB hC
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped (hN : 2 < X.req.N)
    (c : I.left.scheme.below (Finset.univ, 2))
    (hc : I.left.scheme.cell c.1 = (Finset.univ, 2)) (hg : I.left.scheme.grade c.1 = 2)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u ∧
      (∀ d, u (donorAt I X T hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedCharts.exists_chart I X T hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade I X T hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I X T hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X 2) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (Finset.univ, 2)) :
      source I X T hA hB hC a (donorAt I X T hA hB hC d).1 = S.donorValues d.1 := by
    change source I X T hA hB hC a
      (original I X T hA hB hC (I.leftFace.map d.1)) = _
    rw [original_readback]
    change a.val (GrowthOrderedBase.field I (I.leftFace.map d.1)) = S.donorValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (Finset.univ, 2) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, 2) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.left.scheme.below (Finset.univ, 2) => S.donorValues d.1) ∘ toEff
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
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair I X T hA hB hC hN hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source I X T hA hB hC a d.1) := by
      simpa only [hg] using source_short I X T hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedDonorRepair

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.GrowthPaddedDonorLift
section _Consolidated_026

/-! # Active positive-cap donor lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedDonorLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts GrowthPaddedDonorRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire donor lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {u : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hu : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (donorAt I X T hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I X T hA hB hC
  let inc := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I X T hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.left.scheme.below (Finset.univ, 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (GrowthOrderedBase.donorAt I X (by omega) d)) =
      donorAt I X T hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := GrowthOrderedBase.donor_lift I X T
    (by omega) hB hC hN (hp.mono (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I X T hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.left.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I X T hA hB hC).grade
        (donorAt I X T hA hB hC d).1 ≤ 1 :=
      (donor_grade I X T hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.left.scheme.below (Finset.univ, 1) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(donorAt I X T hA hB hC d).1,
        (donorAt I X T hA hB hC d).2.1, hd'⟩ :
        (carrier I X T hA hB hC).below (A, 1)) =
        e (GrowthOrderedBase.donorAt I X (by omega) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [donor_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.left.scheme.grade d.1 ≤ 2 := d.2.2
    omega

/-- Arbitrary lawful donor prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_donor_lift (hN : 2 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ n + 1 := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (Finset.univ, 2)
    (Plan.mem_gradedPlan.mpr ⟨I.left.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.left.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = (Finset.univ, 2) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I X T hA hB hC hN c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I X T hA hB hC (by omega) hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.GrowthPaddedDonorLift

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.GrowthPaddedFaces
section _Consolidated_027

/-! # Actual inherited faces of the padded growth successor

Both source layers retain each proper semantic face, including every inherited
owner domain. No bound on the grades of the old schemes is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedFaces
open Transform Value ExtOrd Growth GrowthHigherSources AmalgamationPlan CoatomBoundaryExtension
open GrowthPaddedSuccessor
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (rows I X attach hA hB hC) := by
  let J := input I X attach hA hB hC
  let lowerFace := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (GrowthOrderedBase.proper I hB hC)) I.rows J.lowerRows
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC)) G hT
  exact SeparatedLayerFace.face J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty)) 2
    (by decide) hA J.separation J.lowerRows J.rows J.inherited_row lowerFace hT

def donorFace : ExactSemanticFace I.leftRows (rows I X attach hA hB hC) :=
  face I X attach hA hB hC I.leftFace hB.not_ge

def privateFace : ExactSemanticFace I.rightRows (rows I X attach hA hB hC) :=
  face I X attach hA hB hC I.rightFace hC.not_ge

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace I X attach hA hB hC).map d = original I X attach hA hB hC (I.leftFace.map d) := rfl

theorem private_map (d : Cell I.right.scheme) :
    (privateFace I X attach hA hB hC).map d =
      original I X attach hA hB hC (I.rightFace.map d) := rfl

/-- All caps, all inherited target grades, and equal indices. -/
theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (rows I X attach hA hB hC) h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I X attach hA hB hC).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I X attach hA hB hC).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.GrowthPaddedFaces

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.GrowthPaddedPrivateRepair
section _Consolidated_028

/-! # Constructed owner-capped private repair on the installed growth successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller. The argument reuses
`LowOnlyPaddedPrivateRepair` with the actual growth private repair producer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedPrivateRepair
open Transform Value ExtOrd CappedDonor Growth CanonicalPairedInverse
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_grade (d : I.right.scheme.below (Finset.univ, 2)) :
    (carrier I X T hA hB hC).grade (privateAt I X T hA hB hC d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I X T hA hB hC
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (Finset.univ, 2))
    (hc : I.right.scheme.cell c.1 = (Finset.univ, 2)) (hg : I.right.scheme.grade c.1 = 2)
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u ∧
      (∀ d, u (privateAt I X T hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := GrowthPaddedCharts.exists_chart I X T hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade I X T hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I X T hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈
      CanonicalPairedProfiles.inventory (Field I.right.scheme I.left.scheme) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : Catalogue X 2) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (Finset.univ, 2)) :
      source I X T hA hB hC a (privateAt I X T hA hB hC d).1 = S.privateValues d.1 := by
    change source I X T hA hB hC a
      (original I X T hA hB hC (I.rightFace.map d.1)) = _
    rw [original_readback]
    change a.val (GrowthOrderedBase.field I (I.rightFace.map d.1)) = S.privateValues d.1
    rw [← he]
    exact GrowthOrderedBase.field_private I X T hS d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (Finset.univ, 2) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, 2) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := (fun d : I.right.scheme.below (Finset.univ, 2) => S.privateValues d.1) ∘ toEff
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
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.right.scheme I.left.scheme) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair I X T hA hB hC hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source I X T hA hB hC a d.1) := by
      simpa only [hg] using source_short I X T hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.GrowthPaddedPrivateRepair

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.GrowthPaddedPrivateLift
section _Consolidated_029

/-! # Active positive-cap private lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.
Adapted from `LowOnlyPaddedPrivateLift`; the predecessor lift and source fibre
are growth theorems, not LOW-family substitutions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedPrivateLift
open Transform Value ExtOrd CappedDonor Growth
open GrowthPaddedSuccessor GrowthPaddedDecode GrowthPaddedCharts GrowthPaddedPrivateRepair
open GradeTailRestoration AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire private lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {u : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hu : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (privateAt I X T hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I X T hA hB hC
  let inc := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I X T hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I X T hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.right.scheme.below (Finset.univ, 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (GrowthOrderedBase.privateAt I X (by omega) d)) =
      privateAt I X T hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := GrowthOrderedBase.private_lift I X T
    (by omega) hB hC (hp.mono (show GradedLe (Finset.univ, 1) (Finset.univ, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I X T hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.right.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I X T hA hB hC).grade
        (privateAt I X T hA hB hC d).1 ≤ 1 :=
      (private_grade I X T hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.right.scheme.below (Finset.univ, 1) :=
      ⟨d.1, Finset.subset_univ _, hd⟩
    have he : (⟨(privateAt I X T hA hB hC d).1,
        (privateAt I X T hA hB hC d).2.1, hd'⟩ :
        (carrier I X T hA hB hC).below (A, 1)) =
        e (GrowthOrderedBase.privateAt I X (by omega) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [private_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.right.scheme.grade d.1 ≤ 2 := d.2.2
    omega

/-- Arbitrary lawful private prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_private_lift
    {p : I.right.scheme.below (Finset.univ, 2) → ExtOrd}
    {q : (carrier I X T hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 2) p)
    (hq : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt I X T hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I X T hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ J := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (Finset.univ, 2)
    (Plan.mem_gradedPlan.mpr ⟨I.right.scheme.isPlan.domain_mem, by omega,
      by simpa only [Finset.card_univ, Fintype.card_fin] using hn⟩)
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      hc₀⟩
  have hg : I.right.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = (Finset.univ, 2) := hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I X T hA hB hC c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I X T hA hB hC hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.GrowthPaddedPrivateLift

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.GrowthPaddedRendering
section _Consolidated_030

/-! # Rendering on the actual second growth layer

An admitted proper vector at any later cutoff is normalized downward into the
fixed grade-two catalogue. Its installed source is decoded once. Exact whole-
base table decoding handles long rung rows and original owners; only higher
auxiliary rows use short-source composition.

This recovers lawfulness at every present original grade, whole-coordinate
fixed-parameter agreement, support, and actual grade-one/two ceilings. It does
not identify independently rendered grades or supply arbitrary-ambient lifts.
The proof follows the checked padded LOW renderer on the growth catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedRendering
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedSuccessor SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Native upper sources are short through two, even though the retained
grade-one semantic rows include long tips. -/
theorem source_short (a : Catalogue X 2) (d : Cell (carrier I X attach hA hB hC)) :
    Short 2 (source I X attach hA hB hC a d) := by
  let J := input I X attach hA hB hC
  rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC d with ⟨x, rfl⟩ | ⟨b, rfl⟩
  · change Short 2 (J.source a (J.old x))
    rw [J.source_old]
    rcases RelativeLadderLayer.renderWith_supported I.boundary J.one (field I)
        (fields X 1) (baseAnchor X a) (fields X 2 a) J.ceiling x with hz | ⟨f, hf⟩ | hh
    · exact Or.inl hz
    · exact (congrArg (Short 2) hf).mpr (anchor_short X a f)
    · exact (congrArg (Short 2) hh).mpr
        (CanonicalFieldLayer.grid_short 2 (Field I.right.scheme I.left.scheme)
          (sourceGrid_endpoint le_rfl))
  · rw [source_leaf]
    exact CanonicalFieldLayer.grid_short 2 (Field I.right.scheme I.left.scheme)
      (cut_mem (sourceGrid_bot _ _) _ _)

variable {j : ℕ} (hj : 2 ≤ j) (S : State I.right.scheme I.left.scheme)
  (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤)

def anchor : Catalogue X 2 :=
  GrowthHigherSources.normalized X (by decide) hj S hS hp

theorem anchor_fields : fields X 2 (anchor I X hj S hS hp) =
    PairedSlotEncoding.normalize 2 S.profile :=
  GrowthHigherSources.normalized_fields X (by decide) hj S hS hp

theorem birth_ranks (d : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (baseAnchor X (anchor I X hj S hS hp)) d =
      LadderScalarRendering.fieldRank S.profile d := by
  rw [baseAnchor_ranks, anchor_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize 2 S.profile hp d

def render (G : Finset ExtOrd) (H : ExtOrd) (d : Cell (carrier I X attach hA hB hC)) : ExtOrd :=
  PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (source I X attach hA hB hC (anchor I X hj S hS hp) d)

def baseRender (H : ExtOrd) : Cell (input I X attach hA hB hC).lower → ExtOrd :=
  RelativeLadderLayer.renderWith I.boundary (input I X attach hA hB hC).one
    (field I) (fields X 1) (baseAnchor X (anchor I X hj S hS hp)) S.profile H

variable {G : Finset ExtOrd} {H : ExtOrd}

theorem render_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (d : Cell (input I X attach hA hB hC).lower) :
    render I X attach hA hB hC hj S hS hp G H (old I X attach hA hB hC d) =
      baseRender I X attach hA hB hC hj S hS hp H d := by
  let J := input I X attach hA hB hC
  have he := congrArg (PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H)
    (J.source_old (anchor I X hj S hS hp) d)
  refine he.trans ?_
  change PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (RelativeLadderLayer.renderWith I.boundary J.one (field I) (fields X 1)
      (baseAnchor X (anchor I X hj S hS hp)) (fields X 2 (anchor I X hj S hS hp)) J.ceiling d) = _
  rw [anchor_fields]
  exact RelativeLadderLayer.renderWith_decode_normalized I.boundary J.one
    (field I) (fields X 1) 2 _ S.profile hp hG hH (decode_reserved_ceiling hH hb) d

theorem render_original (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (d : Cell I.boundary) :
    render I X attach hA hB hC hj S hS hp G H (original I X attach hA hB hC d) =
      S.profile (field I d) := by
  unfold render
  rw [original_readback, anchor_fields]
  exact PairedSlotDecoder.decode_normalize hG hH hp _

theorem baseRender_lawful (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (input I X attach hA hB hC).lowerRows (A, j)
      (fun d => baseRender I X attach hA hB hC hj S hS hp H d.1) :=
  RelativeLadderLayer.renderWith_respects I.boundary I.rows
    (input I X attach hA hB hC).one (field I) (fields X 1) (proper I hB hC)
    _ _ (birth_ranks I X hj S hS hp) hb
    (hS.visible)
    (hH.mono (by decide)) (boundary_lawful_at I X attach hS)

theorem render_below_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (c : Cell (input I X attach hA hB hC).lower)
    (hc : GradedLe ((input I X attach hA hB hC).lower.cell c) (A, j)) :
    RespectsSemanticsBelow (rows I X attach hA hB hC)
      ((carrier I X attach hA hB hC).cell (old I X attach hA hB hC c))
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  let J := input I X attach hA hB hC
  apply (WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)).mpr
  apply (SeparatedSourceLayerCarrier.base_respects_iff J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows c _).mpr
  have hl := (baseRender_lawful I X attach hA hB hC hj S hS hp hH hb).mono hc
  simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
    render_old I X attach hA hB hC hj S hS hp hG hH hb, CellScheme.below.mono] using hl

theorem render_lawful_two (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I X attach hA hB hC) (A, 2)
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  let J := input I X attach hA hB hC
  let a := anchor I X hj S hS hp
  have hr := source_lawful I X attach hA hB hC a
  have hν := PairedSlotDecoder.decode_witness (S := PairedSlotEncoding.values S.profile) hG hH
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hd : (carrier I X attach hA hB hC).grade d.1 ≤ 2 := d.2.2
    have he := hν.clause5 (source I X attach hA hB hC a d.1)
      ((carrier I X attach hA hB hC).grade d.1)
      (le_top.trans_eq (gTop_of_le hd).symm)
      ((carrier I X attach hA hB hC).grade d.1) le_rfl
    exact (congrArg (PairedSlotDecoder.decode 2
      (PairedSlotEncoding.values S.profile) G H) (hr.orderly d)).trans he
  · intro c
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c.1 with
      ⟨x, hx⟩ | ⟨b, hc⟩
    · have hxc : GradedLe (J.lower.cell x) (A, j) := by
        have hg : J.lower.grade x ≤ 2 := by
          simpa only [hx, CellScheme.grade, SourceLayerCarrier.cell_toCell,
            SourceLayerCarrier.index] using c.2.2
        exact ⟨J.lower.isPlan.subset_of_mem (J.lower.scope_mem_plan x), hg.trans hj⟩
      have hl := render_below_old I X attach hA hB hC hj S hS hp hG hH hb x hxc
      rcases c with ⟨c, h⟩
      dsimp only at hx
      subst c
      exact hl.locality ⟨old I X attach hA hB hC x, GradedLe.refl _⟩
    · rcases c with ⟨c, h⟩
      dsimp only at hc
      subst c
      exact map_capped_locality
        (grade := fun d : (carrier I X attach hA hB hC).below
          ((carrier I X attach hA hB hC).cell (leaf I X attach hA hB hC b)) =>
          (carrier I X attach hA hB hC).grade d.1)
        (E := (rows I X attach hA hB hC).E (leaf I X attach hA hB hC b))
        (c := (⟨leaf I X attach hA hB hC b, GradedLe.refl _⟩ :
          (carrier I X attach hA hB hC).below
            ((carrier I X attach hA hB hC).cell (leaf I X attach hA hB hC b))))
        (p := fun d => source I X attach hA hB hC a d.1)
        (fun d => d.2.2)
        (by simp only [CellScheme.grade, leaf_index, le_refl])
        (fun d => by
          simpa only [CellScheme.grade, leaf_index] using
            (congrArg (Short 2) (leaf_row I X attach hA hB hC b d)).mpr
              (source_short I X attach hA hB hC b d.1))
        (hr.orderly ⟨leaf I X attach hA hB hC b, h⟩).symm
        (hr.locality ⟨leaf I X attach hA hB hC b, h⟩) hν
  · intro c t hs hg
    obtain ⟨w, hw, hle⟩ := hr.availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

/-- The original owners above grade two are read literally and use their own
lawful domains. No upper-grade commutation of the grade-two decoder is needed. -/
theorem render_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I X attach hA hB hC) (A, j)
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c.1 with
    ⟨x, hx⟩ | ⟨a, ha⟩
  · have hxc : GradedLe ((input I X attach hA hB hC).lower.cell x) (A, j) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact render_below_old I X attach hA hB hC hj S hS hp hG hH hb x hxc
  · have he : (carrier I X attach hA hB hC).cell c.1 = (A, 2) :=
      (congrArg (carrier I X attach hA hB hC).cell ha).trans (leaf_index I X attach hA hB hC a)
    exact GradeCutLayerRows.cast_respects _ _ he.symm
      (render_lawful_two I X attach hA hB hC hj S hS hp hG hH hb)

theorem render_bound (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell (carrier I X attach hA hB hC)) :
    render I X attach hA hB hC hj S hS hp G H d ≤ H := by
  apply PairedSlotDecoder.decode_le hH
  intro v hv
  obtain ⟨x, hx⟩ := PairedSlotEncoding.mem_values.mp hv
  simpa only [hx] using hb x

theorem render_supported {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (d : Cell (carrier I X attach hA hB hC)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile
      (render I X attach hA hB hC hj S hS hp G H d) :=
  PairedSlotDecoder.decode_supported hl hH _

/-- At a later native catalogue grade, short fields and the native grid make
the entire rendered vector short. This does not change the retained long rows. -/
theorem render_short {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (hG : ∀ z ∈ G, Short l z) (hs : ∀ d, Short l (S.profile d))
    (d : Cell (carrier I X attach hA hB hC)) :
    Short l (render I X attach hA hB hC hj S hS hp G H d) :=
  PairedCoupledSections.supported_short hG hs
    (render_supported I X attach hA hB hC hj S hS hp hl hH d)

/-- Whole-coordinate agreement at fixed outer parameters, not equality of
independently rendered sections at different construction grades. -/
theorem render_prefix {T : State I.right.scheme I.left.scheme} (hT : Admitted X j T)
    (ht : ∀ d, T.profile d ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hh : h ∈ G) (hhH : h ≤ H) (hag : Agree S.profile T.profile h) :
    Agree (render I X attach hA hB hC hj S hS hp G H)
      (render I X attach hA hB hC hj T hT ht G H) h := by
  obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ :=
    exists_common_cut hG hH hH hh hhH hhH hp ht hag
  have he' : Agree (fields X 2 (anchor I X hj S hS hp))
      (fields X 2 (anchor I X hj T hT ht)) e := by
    rw [anchor_fields, anchor_fields]
    exact he
  have hs := source_prefix I X attach hA hB hC
    (anchor I X hj S hS hp) (anchor I X hj T hT ht) heG he'
  exact Agree.decode hs (PairedSlotDecoder.decode_witness hG hH).mono
    (PairedSlotDecoder.decode_witness hG hH).mono hpe hqe (fun _ _ => hcompare _)

theorem render_ceiling (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    render I X attach hA hB hC hj S hS hp G H
      (leaf I X attach hA hB hC (anchor I X hj S hS hp)) = H := by
  unfold render
  rw [source_ceiling]
  exact decode_reserved_ceiling hH hb

/-- The retained padded base has its own actual full-scope ceiling occurrence. -/
theorem render_base_ceiling (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    ∃ c : Cell (carrier I X attach hA hB hC),
      (carrier I X attach hA hB hC).cell c = (A, 1) ∧
      render I X attach hA hB hC hj S hS hp G H c = H := by
  let J := input I X attach hA hB hC
  let a := baseAnchor X (anchor I X hj S hS hp)
  let v := SupportLadderRows.leaf
    (H := RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme))
    (X := Field I.right.scheme I.left.scheme) (by unfold RelativeLadderLayer.rungs; omega) a
  let c := RelativeLadderLayer.added I.boundary J.one v
  refine ⟨old I X attach hA hB hC c, ?_, ?_⟩
  · exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans
      (RelativeLadderLayer.added_index I.boundary J.one v)
  · rw [render_old I X attach hA hB hC hj S hS hp hG hH hb]
    change LadderScalarRendering.level (LadderScalarRendering.values S.profile) H
      (RelativeLadderLayer.rankIndex I.boundary J.one (field I) (fields X 1) a c) = H
    rw [RelativeLadderLayer.rankIndex_added, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl]
    exact ite_eq_left (by
      have := LadderScalarRendering.values_card_le S.profile
      unfold RelativeLadderLayer.rungs
      omega)

end
end VaughtConjecture.Knight.GrowthPaddedRendering

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.GrowthPaddedContract
section _Consolidated_031

/-! # The retained-padded growth row-and-rendering invariant

The base rows stay literal, including long grade-one tips and proper original
owners of arbitrary grade. Only higher full-scope rows are required short at
their own grade. This is an invariant of a constructed semantic layer, not a
lifting or bountifulness hypothesis. The contract and its constructed seed
follow the checked LOW renderer, instantiated here with growth admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedContract
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase GrowthHigherSources
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev base := (GrowthPaddedSuccessor.input I X attach hA hB hC).lower
abbrev baseRows := (GrowthPaddedSuccessor.input I X attach hA hB hC).lowerRows

theorem base_full_grade (c : Cell (base I X attach hA hB hC))
    (hc : (base I X attach hA hB hC).scope c = A) :
    (base I X attach hA hB hC).grade c = 1 := by
  rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) c with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · exact False.elim (proper I hB hC d
      ((congrArg Prod.fst (RelativeLadderLayer.old_index I.boundary (by omega) d)).symm.trans hc))
  · exact congrArg Prod.snd (RelativeLadderLayer.added_index I.boundary (by omega) v)

structure Layer (k : ℕ) where
  carrier : CellScheme A
  rows : Semantics carrier
  consistent : rows.IsConsistent
  baseMap : Cell (base I X attach hA hB hC) → Cell carrier
  base_mono : StrictMono baseMap
  base_index : ∀ c, carrier.cell (baseMap c) = (base I X attach hA hB hC).cell c
  base_row : ∀ c (d : (base I X attach hA hB hC).below
      ((base I X attach hA hB hC).cell c)),
    rows.E (baseMap c) ⟨baseMap d.1, by simpa only [base_index] using d.2⟩ =
      (baseRows I X attach hA hB hC).E c d
  base_respects : ∀ c (p : Cell carrier → ExtOrd),
    RespectsSemanticsBelow rows (carrier.cell (baseMap c)) (fun d => p d.1) ↔
      RespectsSemanticsBelow (baseRows I X attach hA hB hC)
        ((base I X attach hA hB hC).cell c) (fun d => p (baseMap d.1))
  cases : ∀ d, (∃ c, d = baseMap c) ∨
    carrier.scope d = A ∧ 2 ≤ carrier.grade d ∧ carrier.grade d ≤ k
  higher_short : ∀ c, carrier.scope c = A → 2 ≤ carrier.grade c →
    ∀ d : carrier.below (carrier.cell c), Short (carrier.grade c) (rows.E c d)
  render : ∀ {j : ℕ}, k ≤ j → ∀ S : State I.right.scheme I.left.scheme,
    Admitted X j S → (∀ d, S.profile d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell carrier → ExtOrd
  birth : ∀ {j : ℕ} (_hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (_hS : Admitted X j S) (_hp : ∀ d, S.profile d ≠ ⊤), Catalogue X 1
  birth_ranks : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) d,
    RelativeLadderLayer.ranks (fields X 1) (birth hj S hS hp) d =
      LadderScalarRendering.fieldRank S.profile d
  render_base : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d,
    render hj S hS hp G H (baseMap d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (birth hj S hS hp) S.profile H d
  lawful : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
      RespectsSemanticsBelow rows (A, j) (fun d => render hj S hS hp G H d.1)
  bound : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d, render hj S hS hp G H d ≤ H
  supported : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G : Finset ExtOrd} {H : ExtOrd} {l : ℕ},
    k ≤ l → H ∈ G → ∀ d,
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile (render hj S hS hp G H d)
  agreement : ∀ {j} (hj : k ≤ j) (S T) (hS) (hT) (hp) (ht) {G H h},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → h ∈ G → h ≤ H →
    Agree S.profile T.profile h → Agree (render hj S hS hp G H) (render hj T hT ht G H) h
  ceiling_at : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
    ∀ i, 1 ≤ i → i ≤ k → ∃ c, carrier.cell c = (A, i) ∧ render hj S hS hp G H c = H

namespace Layer
variable {k : ℕ} (P : Layer I X attach hA hB hC k)

theorem full_grade (hk : 1 ≤ k) (d : Cell P.carrier) (hd : P.carrier.scope d = A) :
    P.carrier.grade d ≤ k := by
  rcases P.cases d with ⟨c, rfl⟩ | ⟨_, _, hg⟩
  · have hs : (base I X attach hA hB hC).scope c = A :=
      (congrArg Prod.fst (P.base_index c)).symm.trans hd
    exact (congrArg Prod.snd (P.base_index c)).le.trans
      ((base_full_grade I X attach hA hB hC c hs).le.trans hk)
  · exact hg

theorem separated (hk : 1 ≤ k) (d : Cell P.carrier) :
    ¬ GradedLe (A, k + 1) (P.carrier.cell d) := by
  intro hd
  have hs := Finset.Subset.antisymm
    (P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan d)) hd.1
  have hg := P.full_grade I X attach hA hB hC hk d hs
  have hk' : k + 1 ≤ P.carrier.grade d := hd.2
  omega

theorem original_readback {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤) {G H}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell I.boundary) :
    P.render hj S hS hp G H (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d)) =
      S.profile (field I d) := by
  rw [P.render_base hj S hS hp hG hH hb]
  exact RelativeLadderLayer.renderWith_old I.boundary (by omega) (field I) (fields X 1)
    _ _ _ (P.birth_ranks hj S hS hp) d
end Layer

/-- The existing actual first successor supplies the invariant without changing its rows. -/
def initial : Layer I X attach hA hB hC 2 where
  carrier := GrowthPaddedSuccessor.carrier I X attach hA hB hC
  rows := GrowthPaddedSuccessor.rows I X attach hA hB hC
  consistent := GrowthPaddedSuccessor.consistent I X attach hA hB hC
  baseMap := GrowthPaddedSuccessor.old I X attach hA hB hC
  base_mono := SourceLayerCarrier.old_order _ _ _ _ _
  base_index c := SourceLayerCarrier.cell_toCell _ _ _ _ _ _
  base_row := GrowthPaddedSuccessor.inherited_row I X attach hA hB hC
  base_respects c p := by
    let J := GrowthPaddedSuccessor.input I X attach hA hB hC
    rw [WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
      (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)]
    exact SeparatedSourceLayerCarrier.base_respects_iff J.lower
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
      2 (by decide) hA J.separation J.lowerRows c _
  cases d := by
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC d with h | ⟨a, rfl⟩
    · exact Or.inl h
    · exact Or.inr ⟨congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a),
        (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a)).ge,
        (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a)).le⟩
  higher_short c hc hg d := by
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · have hi := SourceLayerCarrier.cell_toCell
        (base I X attach hA hB hC)
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (.inl b)
      have hb := base_full_grade I X attach hA hB hC b
        ((congrArg Prod.fst hi).symm.trans hc)
      have he := (congrArg Prod.snd hi).trans hb
      have he' : (GrowthPaddedSuccessor.carrier I X attach hA hB hC).grade
          (GrowthPaddedSuccessor.old I X attach hA hB hC b) = 1 := he
      exact False.elim (by omega)
    · simpa only [CellScheme.grade, GrowthPaddedSuccessor.leaf_index,
        GrowthPaddedSuccessor.leaf_row] using
        GrowthPaddedRendering.source_short I X attach hA hB hC a d.1
  render := GrowthPaddedRendering.render I X attach hA hB hC
  birth {j} hj S hS hp := GrowthPaddedSuccessor.baseAnchor X
    (GrowthPaddedRendering.anchor I X hj S hS hp)
  birth_ranks := GrowthPaddedRendering.birth_ranks I X
  render_base := GrowthPaddedRendering.render_old I X attach hA hB hC
  lawful := GrowthPaddedRendering.render_lawful I X attach hA hB hC
  bound := GrowthPaddedRendering.render_bound I X attach hA hB hC
  supported := GrowthPaddedRendering.render_supported I X attach hA hB hC
  agreement {j} hj S T hS hT hp ht :=
    GrowthPaddedRendering.render_prefix I X attach hA hB hC hj S hS hp hT ht
  ceiling_at {j} hj S hS hp {G H} hG hH hb i hi hik := by
    have he : i = 1 ∨ i = 2 := by omega
    rcases he with rfl | rfl
    · exact GrowthPaddedRendering.render_base_ceiling I X attach hA hB hC
        hj S hS hp hG hH hb
    · exact ⟨_, GrowthPaddedSuccessor.leaf_index I X attach hA hB hC _,
        GrowthPaddedRendering.render_ceiling I X attach hA hB hC hj S hS hp hH hb⟩

end
end VaughtConjecture.Knight.GrowthPaddedContract

end

end _Consolidated_031
