/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer042
public import VaughtConjecture.Layer101
public import VaughtConjecture.Layer115
public import VaughtConjecture.Layer116

/-!
# `VaughtConjecture.Layer121`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.HollowGrowthAdmission
section _Consolidated_001

/-! # Constructed hollow-growth input, admission and stage-bounded decoding

The relative template is acquired from the model. Its root attachment is
literal, its bottom class is actual, and its original actual pair is admitted
at every cutoff. The supported decoder is defined at all ordinal arguments;
this is not yet a lawful physical display or a receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace Transform
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (q : S α.1 (n + 1)) {Nmin : ℕ}
  (D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin)

/-- Receipts of the constructed scalar input, not a physical-probe interface. -/
structure Input where
  donor_type : typeMap Fin.castSuccEmb q = some p
  hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan
  hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme
  hvC : Finset.univ.image D.face ∈ D.context.type.scheme.scheme.plan
  hC : D.context.type.scheme.restrictFace D.face hvC = p.scheme
  relative : RelativeData D.context.type.scheme.scheme D.context.type.scheme.rows
    q.scheme.scheme q.scheme.rows
  req_eq : relative.req = requests q D
  top_eq : relative.top = (Finset.univ, n + 1)
  attachment : Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP D.face hvC hC relative
  class_eq : HEq relative.ZA {d : D.context.type.scheme.scheme.below
    (D.context.type.scheme.scheme.cell D.cap) | D.context.type.label d.1 = ⊥}

theorem exists_input (hn : 0 < n) (hq : IsCoface p q) : Nonempty (Input q D) := by
  obtain ⟨hvP, hP, hvC, hC, X, hreq, htop, ⟨R⟩, hclass⟩ := exists_template q D hn hq
  exact ⟨⟨hq, hvP, hP, hvC, hC, X, hreq, htop, R, hclass⟩⟩

/-- A model supplies every scalar input; no reference or template existence
assumption is left. Positive root arity remains explicit. -/
theorem acquire (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    (hn : 0 < n) (hp : W.eval t = some p) (hq : IsCoface p q) (floor : ℕ) :
    ∃ D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) floor,
      Nonempty (Input q D) := by
  obtain ⟨D⟩ := HollowGrowthReference.exists_data hM hg hh t p hp
    (donorRequests q) (donorRequests_ok q) (n + 1) floor
  exact ⟨D, exists_input q D hn hq⟩

def actual : Growth.State D.context.type.scheme.scheme q.scheme.scheme :=
  ⟨D.context.type.label, q.label⟩

namespace Input
variable {q D} (I : Input q D)

private theorem inClass_iff_of_heq {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {DA : CellScheme A} {B C : Finset ι × ℕ} (hBC : B = C)
    {ZA : Set (DA.below B)} {ZC : Set (DA.below C)} (hZ : HEq ZA ZC)
    (u : Cell DA → ExtOrd) : InClass ZA u ↔ InClass ZC u := by
  subst C
  rw [eq_of_heq hZ]

/-- The relation is tested on the entire actual private bottom class below
the cap, not a selected or synchronized subclass. -/
theorem inClass_iff (u : Cell D.context.type.scheme.scheme → ExtOrd) :
    InClass I.relative.ZA u ↔ ∀ d : D.context.type.scheme.scheme.below
      (D.context.type.scheme.scheme.cell D.cap),
      u d.1 = ⊥ ↔ D.context.type.label d.1 = ⊥ :=
  inClass_iff_of_heq (congrArg (fun r => D.context.type.scheme.scheme.cell r.C) I.req_eq)
    I.class_eq u

theorem actual_inClass : InClass I.relative.ZA D.context.type.label :=
  (I.inClass_iff _).mpr (fun _ => Iff.rfl)

theorem donor_arity_lt : n + 1 < I.relative.req.N := by
  rw [I.req_eq]
  exact (requests q D).R_lt_N

theorem threshold_above_floor : Nmin < I.relative.req.N := by
  rw [I.req_eq]
  exact (le_max_right _ _).trans_lt D.large

/-- The complete actual pair, including both future vectors, is admitted at
every nominal cutoff. No upward-admission lemma is used. -/
theorem actual_admitted (j : ℕ) : Growth.Admitted I.relative j (actual q D) where
  private_lawful := D.context.type.respects.toBelow _
  donor_lawful := q.respects.toBelow _
  visible f := by
    cases f with
    | inl d =>
      have hv : SelfVis (D.context.type.scheme.scheme.grade d) (D.context.type.label d) :=
        (D.context.type.respects.orderly d).symm
      exact hv.mono (D.context.type.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  shared a := by
    change q.label a.1 = D.context.type.label (I.relative.κ a).1
    let b : q.scheme.scheme.below (Finset.univ.image Fin.castSuccEmb, n) :=
      ⟨a.1, I.attachment.root_eq ▸ a.2⟩
    have hP' : q.restrictFace Fin.castSuccEmb I.hvP = p :=
      restrictFace_eq_of_typeMap_eq_some I.donor_type
    have hC' : D.context.type.restrictFace D.face I.hvC = p :=
      restrictFace_eq_of_typeMap_eq_some D.face_type
    have hface := (congrArg D.context.type.label
      (commonFace_val Fin.castSuccEmb I.hvP I.hP D.face I.hvC I.hC n b)).trans
      ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ b))))
    exact hface.symm.trans (congrArg D.context.type.label (I.attachment.occurrence a)).symm
  correct _ _ := by
    change I.relative.req.Correct (I.relative.req.sec D.context.type.label) q.label
    exact I.req_eq.symm ▸ actual_correct q D

theorem actual_proper_bound (f : Growth.Field D.context.type.scheme.scheme q.scheme.scheme)
    (hf : (actual q D).profile f ≠ ⊤) : (actual q D).profile f < ofOrd α.1 := by
  cases f with
  | inl d => exact (D.context.type.label_bound d).resolve_right hf
  | inr d => exact (q.label_bound d).resolve_right hf

/-- Correctness, if extracted from the eventual physical rows over this actual
private face, reads the entire donor literally. It is not assumed extracted. -/
theorem exact_of_correct {v : Cell q.scheme.scheme → ExtOrd}
    (h : I.relative.req.Correct (I.relative.req.sec D.context.type.label) v) : v = q.label := by
  rw [I.req_eq] at h
  exact (correct_iff_eq_actual q D v).mp h

/-- Canonical insertion for the actual complete state, with an exact decoder
whose every proper output lies below the original stage. This includes unused
decoder inputs, but does not assert lawfulness on any newly installed rows. -/
theorem exists_bounded_decoder {j : ℕ} (hj : 1 ≤ j) :
    ∃ a : Growth.Catalogue I.relative j, ∃ δ : ExtOrd → ExtOrd,
      Witness (gTop j) δ ∧
      (∀ f, δ (a.1 f) = (actual q D).profile f) ∧
      (∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) (actual q D).profile (δ x)) ∧
      ∀ x, δ x ≠ ⊤ → δ x < ofOrd α.1 := by
  obtain ⟨S, hS, hcan, δ, hw, hread, _, hsupp⟩ :=
    Growth.exists_supported_decoder I.relative hj (I.actual_admitted j)
  refine ⟨⟨S.profile, hcan, S, hS, rfl⟩, δ, hw, hread, hsupp, ?_⟩
  intro x hx
  exact CappedDonor.Ref.supported_top_lt_limit
    (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))
    (actual_proper_bound (q := q) (D := D)) (hsupp x) hx

end Input
end
end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OrdinaryFinalDisplay
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OrdinaryFinalStage
section _Consolidated_003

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

end _Consolidated_003
