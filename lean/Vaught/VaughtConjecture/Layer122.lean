/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer091
public import VaughtConjecture.Layer092
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer112
public import VaughtConjecture.Layer113
public import VaughtConjecture.Layer114

/-!
# `VaughtConjecture.Layer122`

DAG-level consolidated bundle of 14 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalOwnerBoundary
section _Consolidated_001

/-! # Canonical owner alignment and ordinary old-boundary completion

The complete field inventory supplies shortness, properness and the tail budget.
V-C's endpoint is a grid endpoint in that inventory, proved from the actual
owner observations. Two old lifting clauses construct the lawful old-boundary
completion. No prospective new controller or new-domain lifting is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalOwnerBoundary
open Transform Value ExtOrd SharpWitnessComposition OwnerLocalEndpoint
open CanonicalPairedProfiles CoatomBoundaryExtension
noncomputable section

theorem endpoint_grid {X : Type*} [Fintype X] {j : ℕ} {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (d : X) (hd : a d ≠ ⊥) :
    ∃ b : ℕ, b ≤ 2 * Fintype.card X ∧
      endpoint j (a d) = CanonicalPairedInverse.grid j b := by
  rcases mem_codedAlphabet_iff.mp (inventory_coded X j ha d) with hb | ⟨b, n, hb, _, he⟩
  · exact (hd hb).elim
  have hn : n ≤ j := by
    rcases inventory_short X j ha d with hz | ht | ⟨v, hv, hshort⟩
    · exact (hd hz).elim
    · exact (ha.2 d ht).elim
    · have heq := ofOrd_inj.mp (he.symm.trans hv)
      simpa only [← heq, finitePart_mul_add] using hshort
  refine ⟨b, hb, ?_⟩
  rcases lt_or_eq_of_le hn with hn | hn
  · rw [endpoint, he, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rwa [finitePart_mul_add]), ordinalReplace, limitPart_mul_add]
    rfl
  · rw [endpoint, he, hn, extVisibilityReplace_of_le_finitePart
      (by simp only [finitePart_mul_add, le_refl])]
    rfl

theorem local_endpoint_grid {X Y : Type*} [Fintype X] {j : ℕ} {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (occ : Y → X)
    {τ : ExtOrd → ExtOrd} {γ h : ExtOrd}
    (H : IsEndpoint j (a ∘ occ) τ γ h) (hpos : ⊥ < h) :
    ∃ b : ℕ, b ≤ 2 * Fintype.card X ∧ h = CanonicalPairedInverse.grid j b := by
  obtain ⟨d, _, hd⟩ := H.exists_witness
  have hbot : a (occ d) ≠ ⊥ := by
    intro hb
    have he : h = ⊥ := hd.symm.trans (by rw [Function.comp_apply, hb]; rfl)
    exact hpos.ne he.symm
  obtain ⟨b, hb, he⟩ := endpoint_grid ha (occ d) hbot
  exact ⟨b, hb, hd.symm.trans he⟩

/-- An ordinary matching-face completion with all old coordinate caps retained.
The only lifting inputs are two actual old graded-pair clauses. They can be
obtained from the respective old faces by `lift_of_restrictFace`; no new
full-scope bountifulness is an input. -/
theorem exists_completion
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {X : Type*} [Fintype X]
    (c : Cell D) [Fintype (D.below (D.cell c))]
    {a : X → ExtOrd} (ha : a ∈ CanonicalPairedProfiles.inventory X (D.grade c))
    (occ : Cell D → X) (hs : RespectsSemantics sem (a ∘ occ))
    {p : D.below (D.cell c) → ExtOrd} (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ D.grade c) (hV : V.2 ≤ D.grade c)
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e : D.below (D.cell c), τ (a (occ e.1)) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd) (r : Cell D → ExtOrd),
      ⊥ < h ∧ SelfVis (D.grade c) h ∧
      (∃ b : ℕ, b ≤ 2 * Fintype.card X ∧ h = CanonicalPairedInverse.grid (D.grade c) b) ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧ RespectsSemantics sem r ∧
      (∀ d, min (r d) h = min (a (occ d)) h) ∧
      (∀ e : D.below (D.cell c), r e.1 = AlignedCutEncoding.encode
        (fun e => a (occ e.1)) (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * Fintype.card X + 1) h δ e) ∧
      (∀ e : D.below (D.cell c), PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * Fintype.card X + 1) ρ δ (r e.1) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (a (occ e.1))) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  obtain ⟨h, ρ, δ, f, H, hhpos, hvis, _, _, hρ, hγδ, hδM, hδvis,
      hρh, hf, hfcap, hfeq, hfread, hread, hcap⟩ :=
    OwnerLocalAlignment.exists_coded_face c (hs.toBelow (D.cell c)) hp
      (fun e => ha.2 (occ e.1)) (fun e => inventory_short X (D.grade c) ha (occ e.1))
      (Fintype.card X) (inventory_bound X (D.grade c) ha (occ c))
      hτ hγ hpos hτbound hface hpc
  have hgrid := local_endpoint_grid ha (fun e : D.below (D.cell c) => occ e.1) H hhpos
  let old : Section sem U V := {
    onLeft := fun d => a (occ d.1)
    onRight := fun d => a (occ d.1)
    left_lawful := hs.toBelow U
    right_lawful := hs.toBelow V
    overlap := fun _ _ _ => rfl }
  obtain ⟨r, hr, hrcap, hrread⟩ := extend_boundary hcover hcU hOU hOV hinter hleft hright
    old f h hf (selfVis_mono hvis hU) (selfVis_mono hvis hV) (fun d => (hfcap d).symm)
  refine ⟨h, ρ, δ, r, hhpos, hvis, hgrid, hρ, hγδ, hδM, hδvis, hρh, hr,
    ?_, ?_, ?_, hread, hcap⟩
  · intro d
    have hold : old.whole hcover d = a (occ d) := by
      rcases hcover d with hu | hv
      · exact old.whole_left hcover ⟨d, hu⟩
      · exact old.whole_right hcover ⟨d, hv⟩
    exact (hrcap d).trans (congrArg (fun z => min z h) hold)
  · intro e
    rw [hrread, hfeq]
    rfl
  · intro e
    rw [hrread]
    exact hfread e

end
end VaughtConjecture.Knight.CanonicalOwnerBoundary

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalFieldOwnerLift
section _Consolidated_002

/-! # Arbitrary-ambient owner lifting on the complete-field lower catalogue

Only the two old faces supply lifting. Unrepresented fields are retained by
`CanonicalFieldPrefix`, so every lower controller's cap survives. The result
initially reads the prescription capped at its owner; grade one will choose
a maximal prescribed owner to obtain literal readback.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalFieldOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CanonicalFieldLayer
open CoatomBoundaryExtension SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X] (occ : Cell D → X)
variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)

abbrev target := (scheme sem j X occ hj hA).below (A, j)

abbrev oldTarget (d : Cell D) : target sem j X occ hj hA :=
  SourcePrefixAmbient.occurrence (data sem j X occ hj hA hproper hg)
    (old sem j X occ hj hA d)

theorem oldTarget_grade (d : Cell D) :
    (scheme sem j X occ hj hA).grade (oldTarget sem j X occ hj hA hproper hg d).1 =
      D.grade d := by
  simp only [oldTarget, SourcePrefixAmbient.occurrence, old, CellScheme.grade,
    SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem source_short (a : Profile sem j X occ)
    (d : Cell (scheme sem j X occ hj hA)) :
    Short j (source sem j X occ hj hA hproper hg a d) := by
  let F := data sem j X occ hj hA hproper hg
  by_cases he : (scheme sem j X occ hj hA).cell d = (A, j)
  · have hh : source sem j X occ hj hA hproper hg a d ∈ F.grid := by
      change F.profile (controller sem j X occ hj hA a) d ∈ F.grid
      rw [show d = (⟨d, he⟩ : SourcePrefixLayer.Controller _ j).1 from rfl, F.profile_new]
      exact cut_mem F.bot_mem _ _
    exact grid_short j X hh
  · obtain ⟨e, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ)
      j hj hA d he
    rw [source_old]
    exact profile_short sem j X occ a (occ e)

private def seed : Profile sem j X occ := encode sem j X occ hg
  (p := fun _ => ⊥) (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

theorem exists_capped_source {q : target sem j X occ hj hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) q)
    (d : target sem j X occ hj hA) (hd : (scheme sem j X occ hj hA).grade d.1 = j)
    {γ : ExtOrd} (hγ : SelfVis j γ) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem j X occ) (τ : ExtOrd → ExtOrd),
      Witness (gTop j) τ ∧ (∀ x, τ x ≤ γ) ∧
      ∀ x : target sem j X occ hj hA,
        τ (source sem j X occ hj hA hproper hg a x.1) = min (q x) γ := by
  let F := data sem j X occ hj hA hproper hg
  obtain ⟨c, τ, _, hτ, hb, _, hr⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem j X occ hj hA (seed sem j X occ hg)) hq d hd hγ hactive
  let a := member sem j X occ hj hA hproper c
  have ha : controller sem j X occ hj hA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv D (Profile sem j X occ) j hj hA
      (SeparatedSourceLayerCarrier.separated_of_proper D j hproper)).apply_symm_apply c
  refine ⟨a, τ, hτ, hb, ?_⟩
  intro x
  change τ (F.profile (controller sem j X occ hj hA a) x.1) = _
  rw [ha]
  exact hr x

theorem exists_owner_capped_lift (hinj : Function.Injective occ)
    (c : Cell D) (hc : D.grade c = j)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {q : target sem j X occ hj hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j X occ hj hA hproper hg e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ j) (hV : V.2 ≤ j) :
    ∃ r : target sem j X occ hj hA → ExtOrd,
      RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) r ∧
      (∀ e : D.below (D.cell c), r (oldTarget sem j X occ hj hA hproper hg e.1) =
        min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c))
  subst j
  let F := data sem (D.grade c) X occ hj hA hproper hg
  let M := p ⟨c, GradedLe.refl _⟩
  let pp : D.below (D.cell c) → ExtOrd := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem (D.grade c) X occ hj hA hproper hg c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, hτ, hb, ha⟩ := exists_capped_source sem (D.grade c) X occ hj hA hproper hg
    hq (oldTarget sem (D.grade c) X occ hj hA hproper hg c)
    (oldTarget_grade sem (D.grade c) X occ hj hA hproper hg c) hγ hactive
  have hface (e : D.below (D.cell c)) : τ (a.val (occ e.1)) = min (p e) γ := by
    have he := ha (oldTarget sem (D.grade c) X occ hj hA hproper hg e.1)
    change τ (source sem (D.grade c) X occ hj hA hproper hg a
      (old sem (D.grade c) X occ hj hA e.1)) = _ at he
    rw [source_old] at he
    exact he.trans (hag e).symm
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ :=
    CanonicalOwnerBoundary.exists_completion c a.property.2 occ a.property.1 hp
      hcover hcU hOU hOV hinter hleft hright hU hV hτ hγ
      (bot_lt_iff_ne_bot.mpr hγb) hb hface hpc
  let tail := 2 * Fintype.card X + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := ofOrd (Ordinal.omega0 * (T + 1 : ℕ) + D.grade c)
  have hC : SelfVis (D.grade c) C := CanonicalPairedInverse.grid_visible _ _
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : D.below (D.cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occ e.1)) pp
      (D.grade c) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (D.grade c) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell D → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics sem v :=
    ((hu.toBelow (A, D.grade c)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell D) : min (v d) h = min (a.val (occ d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalFieldPrefix.exists_boundary_section
    sem (D.grade c) X occ hj hA hproper hg hinj a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h =
      min (source sem (D.grade c) X occ hj hA hproper hg a d) h := by
    rw [hBeq]; exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem (D.grade c) X occ hj hA hproper hg a d.1)
    pp (fun e => oldTarget sem (D.grade c) X occ hj hA hproper hg e.1)
    ((F.profile_respects (controller sem (D.grade c) X occ hj hA a)).toBelow _)
    (hw.toBelow _) hq (fun d => F.max_grade d.1) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem (D.grade c) X occ hj hA hproper hg a d.1)).trans
      ((min_eq_left (hb _)).trans (ha d))
  · intro e
    change min (pp e) δ = min (ρ (source sem (D.grade c) X occ hj hA hproper hg a
      (old sem (D.grade c) X occ hj hA e.1))) δ
    rw [source_old]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem (D.grade c) X occ hj hA hproper hg a d.1) ∘
        fun e : D.below (D.cell c) => oldTarget sem (D.grade c) X occ hj hA hproper hg e.1) =
        fun e => a.val (occ e.1) := by
      funext e
      exact source_old sem (D.grade c) X occ hj hA hproper hg a e.1
    rw [hs]
    change w (old sem (D.grade c) X occ hj hA e.1) = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalFieldOwnerLift

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalGradeOneLift
section _Consolidated_003

/-! # Literal grade-one lifting on the canonical complete-field catalogue

The maximizing owner is constructed from actual prescribed availability.
Arbitrary distinct prescribed values and literal top are allowed. Every new
controller's original cap is retained, including controllers distinguished by
fields outside the physical grade-one boundary.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalGradeOneLift
open Transform Value ExtOrd CanonicalFieldLayer CanonicalFieldOwnerLift
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (X : Type*) [Fintype X] (occ : Cell D → X)
variable (hA : 1 ≤ A.card) (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hg : ∀ d : Cell D, D.grade d ≤ 1) (hinj : Function.Injective occ)

include hinj

/-- Positive original-cap lifting from an actual proper grade-one face. The
ambient is arbitrary on the actual full grade-one target; only OLD face
lifting clauses are consumed. The inactive branch also covers literal top cap. -/
theorem exists_positive_lift {C : Finset ι}
    (hfull : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : target sem 1 X occ (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem 1 X occ (by decide) hA hproper hg) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 1), min (p e) γ =
      min (q (oldTarget sem 1 X occ (by decide) hA hproper hg e.1)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : target sem 1 X occ (by decide) hA → ExtOrd,
      RespectsSemanticsBelow (rows sem 1 X occ (by decide) hA hproper hg) (A, 1) r ∧
      (∀ e : D.below (C, 1), r (oldTarget sem 1 X occ (by decide) hA hproper hg e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp hfull
  have hdom (e : D.below (C, 1)) : p e ≤ p c :=
    hmax e (Nat.le_antisymm (hg e.1) (D.grade_pos e.1))
  by_cases hactive : γ < p c
  · have hc : D.grade c.1 = 1 := congrArg Prod.snd hci
    have hcle : GradedLe (D.cell c.1) (C, 1) := by rw [hci]; exact GradedLe.refl _
    let pc : D.below (D.cell c.1) → ExtOrd := fun e => p ⟨e.1, e.2.trans hcle⟩
    have hpc : RespectsSemanticsBelow sem (D.cell c.1) pc := hp.mono hcle
    have hcU : GradedLe (D.cell c.1) U := hcle.trans hCU
    have hleftc : CappedLift sem hcU := by simpa only [hci] using hleft
    obtain ⟨r, hr, hread, hcap⟩ := exists_owner_capped_lift sem 1 X occ (by decide) hA
      hproper hg hinj c.1 hc hpc hq hγ hγb (fun e => hag ⟨e.1, e.2.trans hcle⟩)
      hactive hcover hcU hOU hOV hinter hleftc hright hU hV
    refine ⟨r, hr, ?_, hcap⟩
    intro e
    have he : GradedLe (D.cell e.1) (D.cell c.1) := by rw [hci]; exact e.2
    exact (hread ⟨e.1, he⟩).trans (min_eq_left (hdom e))
  · refine ⟨fun d => min (q d) γ, hq.cap hγ, ?_, ?_⟩
    · intro e
      exact (hag e).symm.trans (min_eq_left ((hdom e).trans (not_lt.mp hactive)))
    · intro d
      rw [min_assoc, min_self]

end
end VaughtConjecture.Knight.CanonicalGradeOneLift

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalLowerLift
section _Consolidated_004

/-! # Grade-one lifting inside the actual canonical two-grade output

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The old graded-pair clause transports exactly to the grade cut, retaining
every old occurrence and its original cap. -/
theorem cut_lift {sem : Semantics D} {I U : Finset ι × ℕ} {j : ℕ}
    (h : GradedLe I U) (hU : U.2 ≤ j) (hlift : CappedLift sem h) :
    CappedLift (GradeCutBoundary.rows D j sem) h := by
  intro p q γ hp hq hγ hag
  let eI := GradeCutBoundary.belowEquiv D j I (h.2.trans hU)
  let eU := GradeCutBoundary.belowEquiv D j U hU
  have hp' := (GradeCutBoundary.respects_iff D j sem I (h.2.trans hU) p).mp hp
  have hq' := (GradeCutBoundary.respects_iff D j sem U hU q).mp hq
  have hm (d : (GradeCutBoundary.scheme D j).below I) :
      eU (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  have hms (d : D.below I) :
      eU.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
    apply eU.injective
    rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
  obtain ⟨r, hr, hcap, hread⟩ := hlift (p ∘ eI.symm) (q ∘ eU.symm) γ hp' hq' hγ
    (fun d => by simpa only [Function.comp_apply, hms] using hag (eI.symm d))
  refine ⟨r ∘ eU, GradeCutBoundary.pullback_respects D j sem hU hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hcap (eU d)
  · intro d
    simpa only [Function.comp_apply, hm, Equiv.symm_apply_apply] using hread (eI d)

variable (sem : Semantics D) (hA : 1 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (h1k : 1 < k)

def oldLow (d : Cell D) (hd : D.grade d ≤ 1) :
    (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) :=
  ⟨oldCell sem 1 (by decide) hA k hk hkA (lowerOld sem 1 (by decide) hA d), by
    simpa only [oldCell, lowerOld, CanonicalGradeCutSections.old,
      SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using
      (show GradedLe (D.cell d) (A, 1) from
        ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩)⟩

theorem equiv_old (d : Cell (GradeCutBoundary.scheme D 1)) :
    CanonicalLowerDomain.equiv sem 1 (by decide) hA k hk hkA h1k (A, 1) le_rfl
      (CanonicalFieldOwnerLift.oldTarget (GradeCutBoundary.rows D 1 sem) 1 (Cell D)
        (GradeCutBoundary.toCell D 1) (by decide) hA (GradeCutBoundary.proper D 1 hproper)
        (GradeCutBoundary.grade_bound D 1) d) =
      oldLow sem hA k hk hkA (GradeCutBoundary.toCell D 1 d)
        (GradeCutBoundary.grade_bound D 1 d) := by
  apply Subtype.ext
  change oldCell sem 1 (by decide) hA k hk hkA
    (GradeCutLayerCarrier.embed D (CanonicalGradeCutSections.Profiles sem 1) 1 (by decide) hA
      (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D 1)
        (CanonicalGradeCutSections.Profiles sem 1) 1 (by decide) hA (.inl d))) = _
  rw [GradeCutLayerCarrier.embed_toCell]
  rfl

/-- The actual lower-layer lift, from arbitrary lawful local inputs. It
restores distinct values and top, with no bound by an upper-grade owner.
The only section-supply inputs are the two OLD face lifting clauses. -/
theorem exists_positive_lift {C : Finset ι}
    (hfull : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem 1 (by decide) hA hproper k hg hk hkA h1k) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 1),
      min (p e) γ = min (q (oldLow sem hA k hk hkA e.1 e.2.2)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (rows sem 1 (by decide) hA hproper k hg hk hkA h1k) (A, 1) r ∧
      (∀ e : D.below (C, 1), r (oldLow sem hA k hk hkA e.1 e.2.2) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let eC := GradeCutBoundary.belowEquiv D 1 (C, 1) le_rfl
  let eA := CanonicalLowerDomain.equiv sem 1 (by decide) hA k hk hkA h1k (A, 1) le_rfl
  have hp' := GradeCutBoundary.pullback_respects D 1 sem le_rfl hp
  have hq' := CanonicalLowerDomain.pullback_respects sem 1 (by decide) hA hproper k hg hk hkA
    h1k le_rfl hq
  have hf : ∃ c : (GradeCutBoundary.scheme D 1).below (C, 1),
      (GradeCutBoundary.scheme D 1).cell c.1 = (C, 1) := by
    obtain ⟨c, hc⟩ := hfull
    refine ⟨eC.symm c, ?_⟩
    have he := congrArg (fun z : D.below (C, 1) => D.cell z.1) (eC.apply_symm_apply c)
    exact he.trans hc
  have hmap (e : (GradeCutBoundary.scheme D 1).below (C, 1)) :
      eA (CanonicalFieldOwnerLift.oldTarget (GradeCutBoundary.rows D 1 sem) 1 (Cell D)
        (GradeCutBoundary.toCell D 1) (by decide) hA (GradeCutBoundary.proper D 1 hproper)
        (GradeCutBoundary.grade_bound D 1) e.1) =
      oldLow sem hA k hk hkA (eC e).1 (eC e).2.2 :=
    equiv_old sem hA hproper k hk hkA h1k e.1
  obtain ⟨r, hr, hread, hcap⟩ := CanonicalGradeOneLift.exists_positive_lift
    (GradeCutBoundary.rows D 1 sem) (Cell D) (GradeCutBoundary.toCell D 1) hA
    (GradeCutBoundary.proper D 1 hproper) (GradeCutBoundary.grade_bound D 1)
    (GradeCutBoundary.toCell D 1).injective hf hp' hq' hγ hγb
    (fun e => by
      change min (p (eC e)) γ = min (q (eA _)) γ
      rw [hmap]
      exact hag (eC e))
    (fun d => hcover (GradeCutBoundary.toCell D 1 d) (GradeCutBoundary.grade_bound D 1 d))
    hCU hOU hOV (fun d => hinter (GradeCutBoundary.toCell D 1 d))
    (cut_lift hCU hU hleft) (cut_lift hOV hV hright) hU hV
  refine ⟨r ∘ eA.symm,
    (CanonicalLowerDomain.respects_iff sem 1 (by decide) hA hproper k hg hk hkA h1k
      (A, 1) le_rfl r).mp hr, ?_, ?_⟩
  · intro e
    have he := hread (eC.symm e)
    have hm := hmap (eC.symm e)
    rw [eC.apply_symm_apply] at hm
    rw [← hm, Function.comp_apply, eA.symm_apply_apply, he]
    exact congrArg p (eC.apply_symm_apply e)
  · intro d
    have he := hcap (eA.symm d)
    change min (r (eA.symm d)) γ = min (q (eA (eA.symm d))) γ at he
    simpa only [Function.comp_apply, eA.apply_symm_apply] using he

end
end VaughtConjecture.Knight.CanonicalLowerLift

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalMixedOwnerLift
section _Consolidated_005

/-! # An arbitrary-ambient active-owner lift on the canonical carrier

Availability constructs the ambient source; owner locality constructs alignment;
the two old faces construct a boundary completion. A finite clipping ceiling
makes that coded boundary proper without changing its prescription or source
caps. The canonical supported-prefix operator extends it over BOTH controller
layers, then retuned decoding preserves every original ambient cap.

The conclusion reads the prescribed face capped at its owner. Literal readback
therefore follows when that owner dominates the face. Larger prescribed lower-
grade values remain a separate restoration obligation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalMixedOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CanonicalMixedGradeLayers
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

abbrev oldTarget (d : Cell D) : CanonicalMixedAmbient.target sem j hj hjA k hk hkA :=
  SourcePrefixAmbient.occurrence (data sem j hj hjA hproper k hg hk hkA hjk)
    (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d))

theorem oldTarget_grade (d : Cell D) :
    (scheme sem j hj hjA k hk hkA).grade
      (oldTarget sem j hj hjA hproper k hg hk hkA hjk d).1 = D.grade d := by
  change (SourceLayerCarrier.scheme _ _ _ _ _).grade
    (SourceLayerCarrier.toCell _ _ _ _ _ (.inl
      (SourceLayerCarrier.toCell _ _ _ _ _ (.inl d)))) = _
  simp only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem exists_owner_capped_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {q : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c))
  subst k
  let F := data sem j hj hjA hproper (D.grade c) hg hk hkA hjk
  let M := p ⟨c, GradedLe.refl _⟩
  let pp : D.below (D.cell c) → ExtOrd := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalMixedAmbient.exists_capped_source sem j hj hjA hproper (D.grade c) hg hk hkA
      hjk hq (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk c)
      (oldTarget_grade sem j hj hjA hproper (D.grade c) hg hk hkA hjk c) hγ hγb hactive
  have hface (e : D.below (D.cell c)) : τ (a.val e.1) = min (p e) γ := by
    have he := hambient (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk e.1)
    change τ (source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a
      (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  obtain ⟨h, ρ, δ, u, hhpos, hvis, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ :=
    CanonicalOwnerBoundary.exists_completion c a.property.2 id a.property.1 hp
      hcover hcU hOU hOV hinter hleft hright hU hV hτ hγ
      (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := ofOrd (Ordinal.omega0 * (T + 1 : ℕ) + D.grade c)
  have hC : SelfVis (D.grade c) C := CanonicalPairedInverse.grid_visible _ _
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : D.below (D.cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val e.1) pp (D.grade c) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (D.grade c) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell D → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics sem v :=
    ((hu.toBelow (A, D.grade c)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell D) : min (v d) h = min (a.val d) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalMixedPrefix.exists_section sem j hj hjA hproper
    (D.grade c) hg hk hkA hjk a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem j hj hjA hproper
      (D.grade c) hg hk hkA hjk a d) h := by rw [hBeq]; exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1)
    pp (fun e => oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk e.1)
    ((F.profile_respects (controller sem j hj hjA (D.grade c) hk hkA a)).toBelow _)
    (hw.toBelow _) hq (fun d => F.max_grade d.1) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a
      (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1) ∘
        fun e : D.below (D.cell c) => oldTarget sem j hj hjA hproper
          (D.grade c) hg hk hkA hjk e.1) = fun e => a.val e.1 := by
      funext e
      exact source_boundary sem j hj hjA hproper (D.grade c) hg hk hkA hjk a e.1
    rw [hs]
    change w (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1)) = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]
    rfl

/-- A genuine original-cap lift for arbitrary lawful ambients, when the
prescribed owner dominates its face. The domination is explicit, not claimed
to follow from arbitrary lower-grade legality. No alignment or completion is
an input. Literal top on the prescribed face is allowed. -/
theorem exists_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hdom : ∀ e, p e ≤ p ⟨c, GradedLe.refl _⟩)
    {q : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := exists_owner_capped_lift sem j hj hjA hproper k hg hk hkA
    hjk c hc hp hq hγ hγb hag hpc hcover hcU hOU hOV hinter hleft hright hU hV
  exact ⟨r, hr, fun e => (hread e).trans (min_eq_left (hdom e)), hcap⟩

end
end VaughtConjecture.Knight.CanonicalMixedOwnerLift

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalProperDomain
section _Consolidated_006

/-! # Exact proper-domain transport through both canonical layers

Neither new layer adds an occurrence to a proper scope. The equivalences below
transport all rows and lawful target-local ambients, not only chosen sections.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperDomain
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

def equiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (scheme sem j hj hjA k hk hkA).below BJ :=
  (GradeCutLayerCarrier.properEquiv D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA BJ hB).trans
    (GradeCutLayerCarrier.properEquiv (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA BJ hB)

theorem equiv_cell (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (d : D.below BJ) :
    (scheme sem j hj hjA k hk hkA).cell (equiv sem j hj hjA k hk hkA BJ hB d).1 =
      D.cell d.1 := by
  change (SourceLayerCarrier.scheme _ _ _ _ _).cell
    (SourceLayerCarrier.toCell _ _ _ _ _ (.inl
      (SourceLayerCarrier.toCell _ _ _ _ _ (.inl d.1)))) = _
  simp only [SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem respects_iff (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (p : D.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (equiv sem j hj hjA k hk hkA BJ hB).symm) := by
  apply respects_iff_of_equiv (equiv sem j hj hjA k hk hkA BJ hB)
    (fun d => ?_) (fun d e => ?_) (fun b d _ => ?_) p
  · exact (congrArg Prod.snd (equiv_cell sem j hj hjA k hk hkA BJ hB d)).symm
  · change (D.cell d.1).1 ⊆ (D.cell e.1).1 ↔ _
    simp only [CellScheme.scope, equiv_cell]
  · exact (original_row sem j hj hjA hproper k hg hk hkA hjk b.1 d).symm

theorem pullback_respects {BJ : Finset ι × ℕ} (hB : ¬ A ⊆ BJ.1)
    {q : (scheme sem j hj hjA k hk hkA).below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ q) :
    RespectsSemanticsBelow sem BJ (q ∘ equiv sem j hj hjA k hk hkA BJ hB) := by
  apply (respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hB _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

/-- Every proper-target lifting clause is exactly an old clause. -/
theorem lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hB : ¬ A ⊆ J.1)
    (hlift : CappedLift sem h) :
    CappedLift (rows sem j hj hjA hproper k hg hk hkA hjk) h := by
  intro p q γ hp hq hγ hag
  have hC : ¬ A ⊆ I.1 := fun hc => hB (hc.trans h.1)
  let eI := equiv sem j hj hjA k hk hkA I hC
  let eJ := equiv sem j hj hjA k hk hkA J hB
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hlift (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects sem j hj hjA hproper k hg hk hkA hjk hC hp)
    (pullback_respects sem j hj hjA hproper k hg hk hkA hjk hB hq) hγ
    (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem j hj hjA hproper k hg hk hkA hjk J hB r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.CanonicalProperDomain

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalSections
section _Consolidated_007

/-! # Independent section supply on the canonical two-layer carrier

First glue the two old faces at bottom cap. Normalize the resulting lawful
boundary with a bottom-reflecting finite encoder, construct its proper-profile
section, and decode. Literal top is restored by the outer decoder; it is not
inserted into the fixed proper-profile catalogue. No output lift is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSections
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

/-- Every lawful whole OLD boundary extends, with arbitrary proper values
and literal top. This supplies sections, not agreement with an ambient. -/
theorem exists_whole {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      ∀ d, r (oldTarget sem j hj hjA hproper k hg hk hkA hjk d) = p d := by
  classical
  let all (d : Cell D) : D.below (A, k) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hp.toBelow (A, k)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, k))))
  let v : Cell D → ExtOrd := fun d => u (all d)
  have hv : RespectsSemantics sem v := hu.toRespects (fun d => (all d).2)
  have ht (d : Cell D) : v d ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  let s := sectionOf sem j hj hjA hproper k hg hk hkA hjk hv ht ∅ ⊤
  have hs : RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s :=
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hv ht
      (by simp) (extVisibilityReplace_top k k)
  have hsread := section_boundary sem j hj hjA hproper k hg hk hkA hjk hv ht
    (G := ∅) (by simp) (extVisibilityReplace_top k k)
  refine ⟨fun d => canonicalDecoder S k (s d.1),
    (hs.toBelow (A, k)).decoded S (fun d => d.2.2), ?_⟩
  intro d
  exact (congrArg (canonicalDecoder S k) (hsread d)).trans (hdecode (all d))

/-- Bottom-cap supply from a proper prescribed face uses only the two old
face clauses. Empty prescribed domains require no owner or positive label. -/
theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hp : RespectsSemanticsBelow sem I p) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      ∀ d : D.below I, r (oldTarget sem j hj hjA hproper k hg hk hkA hjk d.1) = p d := by
  obtain ⟨b, hread⟩ := section_left hIU hOU hOV hinter hleft hright p hp
  obtain ⟨r, hr, hold⟩ := exists_whole sem j hj hjA hproper k hg hk hkA hjk
    (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalSections

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CanonicalLowerAllCaps
section _Consolidated_008

/-! # Original grade-one faces: bottom and positive caps on the actual lower target

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerAllCaps
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

theorem exists_lift {C : Finset ι}
    (hfull : C.Nonempty → ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ e : D.below (C, 1), min (p e) γ =
      min (q (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    {U₁ V₁ O₁ : Finset ι × ℕ}
    (hcover₁ : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U₁ ∨ GradedLe (D.cell d) V₁)
    (hCU₁ : GradedLe (C, 1) U₁) (hOU₁ : GradedLe O₁ U₁) (hOV₁ : GradedLe O₁ V₁)
    (hinter₁ : ∀ d : Cell D, GradedLe (D.cell d) U₁ → GradedLe (D.cell d) V₁ →
      GradedLe (D.cell d) O₁)
    (hleft₁ : CappedLift sem hCU₁) (hright₁ : CappedLift sem hOV₁)
    (hU₁ : U₁.2 ≤ 1) (hV₁ : V₁.2 ≤ 1) :
    ∃ r : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) r ∧
      (∀ e : D.below (C, 1),
        r (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hne : C.Nonempty
  swap
  · refine ⟨q, hq, ?_, fun _ => rfl⟩
    intro e
    exact (hne (Finset.card_pos.mp ((D.grade_pos e.1).trans_le
      ((D.grade_le_card_scope e.1).trans (Finset.card_le_card e.2.1))))).elim
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := CanonicalSections.exists_section sem 1 (by decide) (by omega)
      hproper 2 hg (by decide) hA (by decide) hcover hCU hOU hOV hinter hleft hright hp
    let h12 : GradedLe (A, 1) (A, 2) := ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩
    exact ⟨fun d => r (CellScheme.below.mono h12 d), hr.mono h12,
      hread, fun _ => by simp only [hγb, min_bot_right]⟩
  · exact CanonicalLowerLift.exists_positive_lift sem (by omega) hproper 2 hg (by decide)
      hA (by decide) (hfull hne) hp hq hγ hγb hag hcover₁ hCU₁ hOU₁ hOV₁ hinter₁
      hleft₁ hright₁ hU₁ hV₁

end
end VaughtConjecture.Knight.CanonicalLowerAllCaps

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CanonicalPairBoundary
section _Consolidated_009

/-! # Two canonical lower layers retaining higher proper owners

Construct the canonical pair on the grade-k boundary cut, then retain every
higher proper owner with its literal original row and label. The selected
operator is lawful, orbit supported, and agrees on every lower auxiliary at
fixed outer parameters. The old boundary need not have grade at most k.

This constructs lower rows for the proper-grade-three problem; it does not
claim arbitrary cap-preserving extension of a joint boundary/controller history.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairBoundary
open Transform Value ExtOrd PairedSlotEncoding PairedSlotComparison SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j k : ℕ)
variable (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j < k)

abbrev boundary := GradeCutBoundary.scheme D k
abbrev boundaryRows := GradeCutBoundary.rows D k sem
abbrev firstProfiles := CanonicalGradeCutSections.Profiles (boundaryRows sem k) j
abbrev secondProfiles :=
  CanonicalFieldLayer.Profile (boundaryRows sem k) k (Cell (boundary (D := D) k)) id
abbrev lower := CanonicalMixedGradeLayers.scheme (boundaryRows sem k) j hj hjA k hk hkA
abbrev lowerRows := CanonicalMixedGradeLayers.rows (boundaryRows sem k) j hj hjA
  (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
abbrev scheme := GradeCutPairCarrier.enlarged D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev old := GradeCutPairCarrier.old D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev embed := GradeCutPairCarrier.embed D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev rows := GradeCutPairRows.rows D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA hp hjk.le sem (lowerRows sem j k hj hjA hk hkA hp hjk)

theorem overlap (c : Cell (boundary (D := D) k))
    (d : (boundary (D := D) k).below ((boundary (D := D) k).cell c)) :
    (lowerRows sem j k hj hjA hk hkA hp hjk).E
      (GradeCutPairCarrier.old (boundary (D := D) k) (firstProfiles sem j k)
        (secondProfiles sem k) j k hj hjA hk hkA c)
      ⟨GradeCutPairCarrier.old (boundary (D := D) k) (firstProfiles sem j k)
        (secondProfiles sem k) j k hj hjA hk hkA d.1, by
          simpa only [GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
            GradeCutPairCarrier.idx] using d.2⟩ = (boundaryRows sem k).E c d :=
  CanonicalMixedGradeLayers.original_row (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j k hj hjA hk hkA hp hjk).IsConsistent :=
  GradeCutPairRows.consistent D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) hs
    (CanonicalMixedGradeLayers.consistent (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.consistent D k sem hs))

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j k hj hjA hk hkA hp hjk).E (old sem j k hj hjA hk hkA c)
      ⟨old sem j k hj hjA hk hkA d.1, by
        simpa only [old, GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
          GradeCutPairCarrier.idx] using d.2⟩ = sem.E c d :=
  GradeCutPairRows.old_row D _ _ j k hj hjA hk hkA hp hjk.le sem _ c d

theorem lower_row (c : Cell (lower sem j k hj hjA hk hkA))
    (d : (lower sem j k hj hjA hk hkA).below ((lower sem j k hj hjA hk hkA).cell c)) :
    (rows sem j k hj hjA hk hkA hp hjk).E (embed sem j k hj hjA hk hkA c)
      ⟨embed sem j k hj hjA hk hkA d.1, by
        simpa only [embed, GradeCutPairCarrier.embed_index] using d.2⟩ =
      (lowerRows sem j k hj hjA hk hkA hp hjk).E c d :=
  GradeCutPairRows.embedded_row D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) c d

variable {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j k hj hjA hk hkA) → ExtOrd :=
  CanonicalMixedGradeLayers.sectionOf (boundaryRows sem k) j hj hjA (GradeCutBoundary.proper D k hp)
    k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
    (fun d => ht (GradeCutBoundary.toCell D k d)) G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd :=
  GradeCutPairRows.glue D _ _ j k hj hjA hk hkA p
    (lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_old (d : Cell D) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C (old sem j k hj hjA hk hkA d) = p d :=
  GradeCutPairRows.glue_old D _ _ j k hj hjA hk hkA p _ d

theorem section_lower (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C)
    (d : Cell (lower sem j k hj hjA hk hkA)) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C (embed sem j k hj hjA hk hkA d) =
      lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C d :=
  GradeCutPairRows.glue_embed D _ _ j k hj hjA hk hkA p _
    (CanonicalMixedGradeLayers.section_boundary (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk)
      (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C) :=
  GradeCutPairRows.glue_respects D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) hpr
    (CanonicalMixedGradeLayers.section_lawful (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC)
    (CanonicalMixedGradeLayers.section_boundary (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC)

theorem section_bound (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j k hj hjA hk hkA)) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C d ≤ C := by
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | q) | q
  · exact hb a
  all_goals
    exact CanonicalMixedGradeLayers.section_bound (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hC
      (fun a => hb (GradeCutBoundary.toCell D k a)) _

theorem section_supported {K : ℕ} (hkK : k ≤ K)
    (hCG : C ∈ G) (d : Cell (scheme sem j k hj hjA hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C d) := by
  have hl (a : Cell (lower sem j k hj hjA hk hkA)) :
      OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
        (lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C a) := by
    rcases CanonicalMixedGradeLayers.section_supported (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      hkK hCG (GradeCutBoundary.restrict_respects D k sem hpr)
      (fun d => ht (GradeCutBoundary.toCell D k d)) a with hb | hm | ⟨e, i, hi, he⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inl hm)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D k e, i, hi, he⟩)
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | q) | q
  · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (p a)
    rcases ExtOrd.cases (p a) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨a, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < K
      · exact Or.inr (Or.inr ⟨a, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨a, K, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · exact hl _
  · exact hl _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemantics sem q) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C)
      (sectionOf sem j k hj hjA hk hkA hp hjk hqr htq G C) h := by
  have hl := CanonicalMixedGradeLayers.section_agreement (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
    (GradeCutBoundary.restrict_respects D k sem hqr)
    (fun d => ht (GradeCutBoundary.toCell D k d)) (fun d => htq (GradeCutBoundary.toCell D k d))
    hG hC hh hhC (fun d => hag (GradeCutBoundary.toCell D k d))
  intro d
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | r) | r
  · exact hag a
  · exact hl _
  · exact hl _

/-- Ordinary whole-boundary sections also allow literal top, independently
of the proper-profile selected operator. There is no ambient-cap conclusion. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk) r ∧
      ∀ d, r (old sem j k hj hjA hk hkA d) = p d := by
  obtain ⟨u, hu, hread⟩ := CanonicalSections.exists_whole (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
  let all (d : Cell (lower sem j k hj hjA hk hkA)) :
      (lower sem j k hj hjA hk hkA).below (A, k) :=
    ⟨d, (lower sem j k hj hjA hk hkA).isPlan.subset_of_mem
        ((lower sem j k hj hjA hk hkA).scope_mem_plan d),
      GradeCutPairCarrier.small_grade D _ _ j k hj hjA hk hkA hjk.le d⟩
  let v := fun d => u (all d)
  have hv : RespectsSemantics (lowerRows sem j k hj hjA hk hkA hp hjk) v :=
    hu.toRespects (fun d => (all d).2)
  refine ⟨GradeCutPairRows.glue D _ _ j k hj hjA hk hkA p v,
    GradeCutPairRows.glue_respects D _ _ j k hj hjA hk hkA hp hjk.le sem _
      (overlap sem j k hj hjA hk hkA hp hjk) hpr hv ?_,
    GradeCutPairRows.glue_old D _ _ j k hj hjA hk hkA p v⟩
  exact hread

/-- Bottom-cap supply from one original proper face. Both boundary extension
calls are on the OLD semantics. In particular an active prescribed higher owner
is retained literally, not clipped away to make the lower completion possible. -/
theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CoatomBoundaryExtension.CappedLift sem hIU)
    (hright : CoatomBoundaryExtension.CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hpr : RespectsSemanticsBelow sem I p) :
    ∃ r : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk) r ∧
      ∀ d : D.below I, r (old sem j k hj hjA hk hkA d.1) = p d := by
  obtain ⟨b, hread⟩ := CoatomBoundaryExtension.section_left hIU hOU hOV hinter hleft hright p hpr
  obtain ⟨r, hr, hold⟩ := exists_whole sem j k hj hjA hk hkA hp hjk (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalPairBoundary

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CanonicalPairLocalSections
section _Consolidated_010

/-! # Selected seed sections from actual current-domain lawfulness

The old profile need not be lawful at future higher proper owners. Their values
remain literal, but only owners through `K` are used in the current source row.
Both seed controller layers retain their existing rows and catalogues.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairLocalSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalPairBoundary
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev one_le := (by decide : 1 ≤ 2).trans hA
abbrev carrier := scheme sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev semantics := rows sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)
abbrev original := old sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev small := lower sem 1 2 (by decide) (one_le hA) (by decide) hA
abbrev smallRows := lowerRows sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)

variable {K : ℕ} (hK : 2 ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

include hK hpr in
theorem cut_lawful : RespectsSemantics (GradeCutBoundary.rows D 2 sem)
    (fun d => p (GradeCutBoundary.toCell D 2 d)) := by
  have hr := GradeCutBoundary.pullback_respects D 2 sem le_rfl
    (hpr.mono (show GradedLe (A, 2) (A, K) from ⟨Finset.Subset.refl _, hK⟩))
  exact hr.toRespects (fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D 2 d⟩)

def smallSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (small sem hA) → ExtOrd :=
  CanonicalMixedGradeLayers.sectionOf (GradeCutBoundary.rows D 2 sem) 1 (by decide)
    (one_le hA) (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (cut_lawful sem hK hpr)
    (fun d => ht (GradeCutBoundary.toCell D 2 d)) G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (carrier sem hA) → ExtOrd :=
  GradeCutPairRows.glue D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p
    (smallSection sem hA hp hK hpr ht G C)

theorem section_old {G : Finset ExtOrd} {C : ExtOrd} (d : Cell D) :
    sectionOf sem hA hp hK hpr ht G C (original sem hA d) = p d :=
  GradeCutPairRows.glue_old D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p _ d

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem small_readback (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (d : Cell (GradeCutBoundary.scheme D 2)) :
    smallSection sem hA hp hK hpr ht G C
      (GradeCutPairCarrier.old (GradeCutBoundary.scheme D 2) _ _ 1 2
        (by decide) (one_le hA) (by decide) hA d) = p (GradeCutBoundary.toCell D 2 d) :=
  CanonicalMixedGradeLayers.section_boundary (GradeCutBoundary.rows D 2 sem) 1 (by decide)
    (one_le hA) (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (cut_lawful sem hK hpr) _ hG hC d

theorem section_embedded (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (d : Cell (small sem hA)) :
    sectionOf sem hA hp hK hpr ht G C
      (embed sem 1 2 (by decide) (one_le hA) (by decide) hA d) =
      smallSection sem hA hp hK hpr ht G C d :=
  GradeCutPairRows.glue_embed D _ _ 1 2 (by decide) (one_le hA) (by decide) hA p _
    (small_readback sem hA hp hK hpr ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C) :
    RespectsSemanticsBelow (semantics sem hA hp) (A, K)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  obtain ⟨x, hx⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).surjective c.1
  have hc := c.2
  rw [← hx] at hc ⊢
  change RespectsSemanticsBelow (semantics sem hA hp)
    ((carrier sem hA).cell (GradeCutPairCarrier.cell D _ _ 1 2
      (by decide) (one_le hA) (by decide) hA x))
    (fun d => sectionOf sem hA hp hK hpr ht G C d.1)
  have hlow (J : Finset ι × ℕ) (hJ : J.2 ≤ 2) :
      RespectsSemanticsBelow (semantics sem hA hp) J
        (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    have hr := CanonicalMixedGradeLayers.section_lawful (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
      (cut_lawful sem hK hpr) (fun d => ht (GradeCutBoundary.toCell D 2 d)) hG hC
    have hs := (GradeCutPairRows.lower_respects_iff D _ _ 1 2 (by decide)
      (one_le hA) (by decide) hA hp (by decide) sem (smallRows sem hA hp)
      (overlap sem 1 2 (by decide) (one_le hA) (by decide) hA hp (by decide)) J hJ _).mp
      (hr.toBelow J)
    convert hs using 1
    funext d
    let e := GradeCutPairCarrier.belowEquiv D (firstProfiles sem 1 2) (secondProfiles sem 2)
      1 2 (by decide) (one_le hA) (by decide) hA J hJ
    exact (congrArg (sectionOf sem hA hp hK hpr ht G C)
      (congrArg Subtype.val (e.apply_symm_apply d))).symm.trans
      (section_embedded sem hA hp hK hpr ht hG hC _)
  rcases x with (a | q) | q
  · have ha : GradedLe (D.cell a) (A, K) := by
      change GradedLe ((carrier sem hA).cell (GradeCutPairCarrier.cell D _ _ 1 2
        (by decide) (one_le hA) (by decide) hA (.inl (.inl a)))) (A, K) at hc
      simpa only [GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx] using hc
    let e := GradeCutPairRows.ownerEquiv D (firstProfiles sem 1 2) (secondProfiles sem 2)
      1 2 (by decide)
      (one_le hA) (by decide) hA hp a
    have hr := (GradeCutPairRows.proper_respects_iff D _ _ 1 2 (by decide)
      (one_le hA) (by decide) hA hp (by decide) sem (smallRows sem hA hp)
      (D.cell a) (GradeCutLayerRows.proper_scope D hp a) _).mp (hpr.mono ha)
    have hs := GradeCutLayerRows.cast_respects _ _
      (GradeCutPairCarrier.cell_idx D (firstProfiles sem 1 2) (secondProfiles sem 2)
        1 2 (by decide) (one_le hA)
        (by decide) hA (.inl (.inl a))).symm hr
    change RespectsSemanticsBelow (semantics sem hA hp) _ _ at hs
    convert hs using 1
    funext d
    let d' : (carrier sem hA).below (D.cell a) := ⟨d.1, by
      simpa only [GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx] using d.2⟩
    exact (congrArg (sectionOf sem hA hp hK hpr ht G C)
      (congrArg Subtype.val (e.apply_symm_apply d'))).symm.trans
      (section_old sem hA hp hK hpr ht (e.symm d').1)
  · exact hlow _ (by rw [GradeCutPairCarrier.cell_idx]; exact (by decide : 1 ≤ 2))
  · exact hlow _ (by rw [GradeCutPairCarrier.cell_idx]; exact le_rfl)

theorem section_bound (hC : SelfVis 2 C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem hA)) : sectionOf sem hA hp hK hpr ht G C d ≤ C := by
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | q) | q
  · exact hb a
  all_goals
    exact CanonicalMixedGradeLayers.section_bound (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
      (cut_lawful sem hK hpr) _ hC (fun a => hb (GradeCutBoundary.toCell D 2 a)) _

theorem section_supported {L : ℕ} (hL : 2 ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem hA hp hK hpr ht G C d) := by
  have hl (a : Cell (small sem hA)) : OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (smallSection sem hA hp hK hpr ht G C a) := by
    rcases CanonicalMixedGradeLayers.section_supported (GradeCutBoundary.rows D 2 sem)
      1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
      (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide) hL hCG
      (cut_lawful sem hK hpr) (fun d => ht (GradeCutBoundary.toCell D 2 d)) a with
      hb | hm | ⟨e, i, hi, he⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inl hm)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D 2 e, i, hi, he⟩)
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | q) | q
  · change OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (p a)
    rcases ExtOrd.cases (p a) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨a, L, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < L
      · exact Or.inr (Or.inr ⟨a, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨a, L, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · exact hl _
  · exact hl _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis 2 z) (hC : SelfVis 2 C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem hA hp hK hpr ht G C) (sectionOf sem hA hp hK hqr htq G C) h := by
  have hl := CanonicalMixedGradeLayers.section_agreement (GradeCutBoundary.rows D 2 sem)
    1 (by decide) (one_le hA) (GradeCutBoundary.proper D 2 hp) 2
    (GradeCutBoundary.grade_bound D 2) (by decide) hA (by decide)
    (cut_lawful sem hK hpr) (cut_lawful sem hK hqr)
    (fun d => ht (GradeCutBoundary.toCell D 2 d))
    (fun d => htq (GradeCutBoundary.toCell D 2 d)) hG hC hh hhC
    (fun d => hag (GradeCutBoundary.toCell D 2 d))
  intro d
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le hA) (by decide) hA).symm d with (a | r) | r
  · exact hag a
  · exact hl _
  · exact hl _

end
end VaughtConjecture.Knight.CanonicalPairLocalSections

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CanonicalRecursiveInventory
section _Consolidated_011

/-! # Canonical catalogues on a genuinely recursive occurrence inventory

The first two catalogues are exactly the checked seed pair. Higher catalogues
use the entire original field inventory, including future proper-boundary
fields. Lawfulness is checked on the grade actually present.
No completed output is passed back as a proper boundary. Row coupling and
successor bountifulness remain separate from this constructed geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveInventory
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

abbrev UpperProfile (j : ℕ) := CanonicalFieldLayer.Profile (GradeCutBoundary.rows D j sem)
  j (Cell D) (GradeCutBoundary.toCell D j)

def Profile : ℕ → Type 1
  | 0 => PUnit
  | 1 => CanonicalPairBoundary.firstProfiles sem 1 2
  | 2 => CanonicalPairBoundary.secondProfiles sem 2
  | n + 3 => UpperProfile sem (n + 3)

instance (j : ℕ) : Fintype (Profile sem j) := by
  rcases j with _ | _ | _ | j <;> dsimp only [Profile] <;> infer_instance

abbrev scheme (n : ℕ) (hn : n ≤ A.card) := RecursiveSourceCarrier.scheme D (Profile sem) n hn
abbrev boundary (n : ℕ) (hn : n ≤ A.card) :=
  RecursiveSourceCarrier.boundary D (Profile sem) n hn
abbrev step (n : ℕ) (hn : n + 1 ≤ A.card) :=
  RecursiveSourceCarrier.step D (Profile sem) n hn

/-- The recursion starts with the actual checked pair, without enlarging or
renormalizing its two controller inventories. -/
theorem seed_pair (hA : 2 ≤ A.card) :
    scheme sem 2 hA = CanonicalPairBoundary.scheme sem 1 2 (by decide)
      ((by decide : 1 ≤ 2).trans hA) (by decide) hA := rfl

theorem boundary_cell (n : ℕ) (hn : n ≤ A.card) (d : Cell D) :
    (scheme sem n hn).cell (boundary sem n hn d) = D.cell d :=
  RecursiveSourceCarrier.boundary_cell D (Profile sem) n hn d

theorem step_cell (n : ℕ) (hn : n + 1 ≤ A.card)
    (d : Cell (scheme sem n (Nat.le_of_succ_le hn))) :
    (scheme sem (n + 1) hn).cell (step sem n hn d) =
      (scheme sem n (Nat.le_of_succ_le hn)).cell d :=
  RecursiveSourceCarrier.step_cell D (Profile sem) n hn d

/-- Normalize from the actual current old lower domain; future fields are
retained in the vector but are not required to be lawful at absent owners. -/
def encode (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤) :
    Profile sem (n + 3) := by
  let j := n + 3
  have hr := GradeCutBoundary.pullback_respects D j sem le_rfl hp
  apply CanonicalFieldLayer.encode (GradeCutBoundary.rows D j sem) j (Cell D)
    (GradeCutBoundary.toCell D j) (GradeCutBoundary.grade_bound D j) _ ht
  exact hr.toRespects (fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D j d⟩)

theorem encode_val (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤) :
    (encode sem n hp ht).val = normalize (n + 3) p := rfl

theorem decoded_fields (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {G : Finset ExtOrd} {C : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 3) z)
    (hC : SelfVis (n + 3) C)
    (d : Cell D) :
    PairedSlotDecoder.decode (n + 3) (values p) G C ((encode sem n hp ht).val d) = p d :=
  PairedSlotDecoder.decode_normalize hG hC ht d

theorem separated (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme sem n hn)) :
    ¬ GradedLe (A, n + 1) ((scheme sem n hn).cell d) :=
  RecursiveSourceCarrier.separated D (Profile sem) hp n hn d

/-- The recursive grade-four inventory contains every grade-three controller
unchanged, rather than appending grade four directly to a grade-one/two pair. -/
theorem grade_three_retained_at_four (hA : 4 ≤ A.card) (q : Profile sem 3) :
    (scheme sem 4 hA).cell (RecursiveSourceCarrier.retained D (Profile sem) 2 1 hA q) =
      (A, 3) :=
  RecursiveSourceCarrier.retained_cell D (Profile sem) 2 1 hA q

theorem proper_four_retained (hA : 4 ≤ A.card) (d : Cell D) (hd : D.grade d = 4) :
    (scheme sem 4 hA).grade (boundary sem 4 hA d) = 4 :=
  (congrArg Prod.snd (boundary_cell sem 4 hA d)).trans hd

theorem all_four_layers (hA : 4 ≤ A.card) (i : Fin 4) (q : Profile sem (i.val + 1)) :
    ∃ c : Cell (scheme sem 4 hA), (scheme sem 4 hA).cell c = (A, i.val + 1) := by
  have hi : i.val + 1 + (3 - i.val) = 4 := by have := i.isLt; omega
  have h := RecursiveSourceCarrier.retained_cell D (Profile sem)
    i.val (3 - i.val) (by omega : i.val + 1 + (3 - i.val) ≤ A.card) q
  have hex : ∃ c : Cell (scheme sem (i.val + 1 + (3 - i.val)) (by omega)),
      (scheme sem (i.val + 1 + (3 - i.val)) (by omega)).cell c = (A, i.val + 1) :=
    ⟨RecursiveSourceCarrier.retained D (Profile sem) i.val (3 - i.val) (by omega) q, h⟩
  have transport (m : ℕ) (hm : m ≤ A.card) (he : m = 4)
      (hx : ∃ c : Cell (scheme sem m hm),
        (scheme sem m hm).cell c = (A, i.val + 1)) :
      ∃ c : Cell (scheme sem 4 hA), (scheme sem 4 hA).cell c = (A, i.val + 1) := by
    subst m
    exact hx
  exact transport _ _ hi hex

end
end VaughtConjecture.Knight.CanonicalRecursiveInventory

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSeedRows
section _Consolidated_012

/-! # Actual rows for the recursive third catalogue

This is the semantic bridge from the banked seed pair to the recursive
inventory, including retained higher proper owners. New-controller locality,
availability and consistency are constructed from current-domain sections.
No whole-boundary completion or future-owner lawfulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSeedRows
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev two_le := (by decide : 2 ≤ 3).trans hA
abbrev predecessor := CanonicalPairLocalSections.carrier sem (two_le hA)
abbrev predecessorRows := CanonicalPairLocalSections.semantics sem (two_le hA) hp
abbrev Profile := CanonicalRecursiveInventory.Profile sem 3
abbrev carrier := SourceLayerCarrier.scheme (predecessor sem hA) (Profile sem) 3 (by decide) hA
abbrev old (d : Cell (predecessor sem hA)) :=
  SourceLayerCarrier.toCell (predecessor sem hA) (Profile sem) 3 (by decide) hA (.inl d)
abbrev controller := SourceLayerCarrier.controller (predecessor sem hA) (Profile sem)
  3 (by decide) hA
include hp in
theorem separation (d : Cell (predecessor sem hA)) :
    ¬ GradedLe (A, 3) ((predecessor sem hA).cell d) :=
  CanonicalRecursiveInventory.separated sem hp 2 (two_le hA) d
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv (predecessor sem hA)
  (Profile sem) 3 (by decide) hA (separation sem hA hp)
abbrev controllerEquiv := SeparatedSourceLayerCarrier.controllerEquiv (predecessor sem hA)
  (Profile sem) 3 (by decide) hA (separation sem hA hp)
abbrev member := (controllerEquiv sem hA hp).symm
theorem member_controller (q : Profile sem) :
    member sem hA hp (controller sem hA q) = q :=
  (controllerEquiv sem hA hp).symm_apply_apply q
abbrev grid := sourceGrid 3 (Fintype.card (Cell D))
abbrev ceiling := CanonicalFieldLayer.ceiling 3 (Cell D)

theorem carrier_eq_recursive : carrier sem hA = CanonicalRecursiveInventory.scheme sem 3 hA := rfl

theorem old_eq_recursive (d : Cell (predecessor sem hA)) :
    old sem hA d = CanonicalRecursiveInventory.step sem 2 hA d := rfl

theorem profile_lawful (q : Profile sem) :
    RespectsSemanticsBelow sem (A, 3) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    (q.property.1.toBelow (A, 3))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl).apply_symm_apply d))).symm

theorem profile_proper (q : Profile sem) (d : Cell D) : q.val d ≠ ⊤ := q.property.2.2 d

abbrev selected (q : Profile sem) := CanonicalPairLocalSections.sectionOf sem (two_le hA) hp
  (by decide : 2 ≤ 3) (profile_lawful sem q) (profile_proper sem q)
  (grid (D := D)) (ceiling (D := D))

theorem selected_lawful (q : Profile sem) :
    RespectsSemanticsBelow (predecessorRows sem hA hp) (A, 3)
      (fun d => selected sem hA hp q d.1) :=
  CanonicalPairLocalSections.section_lawful sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by decide : 2 ≤ 3))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))

theorem selected_bound (q : Profile sem) (d : Cell (predecessor sem hA)) :
    selected sem hA hp q d ≤ ceiling (D := D) :=
  CanonicalPairLocalSections.section_bound sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D 3 sem) 3
      (Cell D) (GradeCutBoundary.toCell D 3) q) d

theorem selected_agreement (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (selected sem hA hp p) (selected sem hA hp q) h :=
  CanonicalPairLocalSections.section_agreement sem (two_le hA) hp (by decide)
    (profile_lawful sem p) (profile_proper sem p) (profile_lawful sem q) (profile_proper sem q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by decide : 2 ≤ 3))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by decide : 2 ≤ 3))
    hh (CanonicalFieldLayer.grid_bound 3 (Cell D) hh) hag

theorem selected_supported (q : Profile sem) (d : Cell (predecessor sem hA)) :
    OrbitPrefixSupport.Supported 3 (grid (D := D) : Set ExtOrd) q.val
      (selected sem hA hp q d) :=
  CanonicalPairLocalSections.section_supported sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q) (by decide)
    (sourceGrid_endpoint le_rfl) d

def lower (q : Profile sem) (d : Cell (carrier sem hA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (predecessor sem hA) (Profile sem) 3 (by decide) hA d with
  | .inl x => selected sem hA hp q x
  | .inr _ => ⊥

theorem lower_old (q : Profile sem) (d : Cell (predecessor sem hA)) :
    lower sem hA hp q (old sem hA d) = selected sem hA hp q d := by
  change lower sem hA hp q
    (SourceLayerCarrier.toCell (predecessor sem hA) (Profile sem) 3 (by decide) hA (.inl d)) = _
  simp only [lower, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data (carrier sem hA) 3 (Cell D) where
  base := SeparatedSourceLayerCarrier.base (predecessor sem hA) (Profile sem) 3
    (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp)
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact separation sem hA hp x
  grid := grid (D := D)
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling (D := D)
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound 3 (Cell D) hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem hA hp c).val
  lower c := lower sem hA hp (member sem hA hp c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    rw [lower_old]
    exact selected_bound sem hA hp _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem hA)
      (Profile sem) 3 (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp) x _).mpr
    change RespectsSemanticsBelow (predecessorRows sem hA hp) _
      (fun d => lower sem hA hp _ (old sem hA d.1))
    have hx : GradedLe ((predecessor sem hA).cell x) (A, 3) :=
      ⟨(predecessor sem hA).isPlan.subset_of_mem ((predecessor sem hA).scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]
          using hg⟩
    simpa only [lower_old, CellScheme.below.mono] using
      (selected_lawful sem hA hp _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    simpa only [lower_old] using selected_agreement sem hA hp _ _ hh hag x

abbrev rows := (data sem hA hp).rows
abbrev source (q : Profile sem) := (data sem hA hp).profile (controller sem hA q)
abbrev boundary (d : Cell D) := old sem hA (CanonicalPairLocalSections.original sem (two_le hA) d)

theorem source_old (q : Profile sem) (d : Cell (predecessor sem hA)) :
    source sem hA hp q (old sem hA d) = selected sem hA hp q d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem hA hp) d)]
  change lower sem hA hp (member sem hA hp (controller sem hA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : Profile sem) (d : Cell D) :
    source sem hA hp q (boundary sem hA d) = q.val d := by
  rw [source_old]
  exact CanonicalPairLocalSections.section_old sem (two_le hA) hp (by decide)
    (profile_lawful sem q) (profile_proper sem q) d

theorem source_supported (q : Profile sem) (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported 3 (grid (D := D) : Set ExtOrd) q.val
      (source sem hA hp q d) := by
  by_cases hd : (carrier sem hA).cell d = (A, 3)
  · exact Or.inr (Or.inl (by
      change (data sem hA hp).profile _ d ∈ _
      rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ 3).1 from rfl,
        ScopedSourcePrefixLayer.Data.profile_new]
      exact cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    rw [source_old]
    exact selected_supported sem hA hp q x

theorem source_short (q : Profile sem) (d : Cell (carrier sem hA)) :
    SharpWitnessComposition.Short 3 (source sem hA hp q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short 3 (Cell D) hh)
    (CanonicalFieldLayer.profile_short (GradeCutBoundary.rows D 3 sem) 3
      (Cell D) (GradeCutBoundary.toCell D 3) q) (source_supported sem hA hp q d)

theorem source_agreement_all (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (source sem hA hp p) (source sem hA hp q) h := by
  intro d
  by_cases hd : (carrier sem hA).cell d = (A, 3)
  · have hb : GradedLe ((carrier sem hA).cell d) (A, 3) := by
      rw [hd]; exact GradedLe.refl _
    exact (data sem hA hp).profile_prefix hh
      (by simpa only [data, member_controller] using hag) ⟨d, hb⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA d hd
    simpa only [source_old] using selected_agreement sem hA hp p q hh hag x

theorem inherited_row (c : Cell (predecessor sem hA))
    (d : (predecessor sem hA).below ((predecessor sem hA).cell c)) :
    (rows sem hA hp).E (old sem hA c) (ownerEquiv sem hA hp c d) =
      (predecessorRows sem hA hp).E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem hA hp) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem source_lawful (q : Profile sem) :
    RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => source sem hA hp q d.1) :=
  (data sem hA hp).profile_respects _

theorem source_agreement (p q : Profile sem) {h : ExtOrd}
    (hh : h ∈ grid (D := D)) (hag : Agree p.val q.val h) :
    Agree (fun d : (carrier sem hA).below (A, 3) => source sem hA hp p d.1)
      (fun d : (carrier sem hA).below (A, 3) => source sem hA hp q d.1) h := by
  apply (data sem hA hp).profile_prefix hh
  change Agree (member sem hA hp (controller sem hA p)).val
    (member sem hA hp (controller sem hA q)).val h
  simpa only [member_controller] using hag

theorem consistent (hs : sem.IsConsistent) : (rows sem hA hp).IsConsistent := by
  apply ScopedSourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
    (Profile sem) 3 (by decide) hA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem hA)
    (Profile sem) 3 (by decide) hA (separation sem hA hp) (predecessorRows sem hA hp) x _).mpr
  have he : (data sem hA hp).base.E (old sem hA x) ∘ ownerEquiv sem hA hp x =
      (predecessorRows sem hA hp).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact CanonicalPairBoundary.consistent sem 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (two_le hA)) (by decide) (two_le hA) hp (by decide) hs x

end
end VaughtConjecture.Knight.CanonicalRecursiveSeedRows

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CanonicalTwoGradeLift
section _Consolidated_013

/-! # Literal restoration without lower-value domination

Choose a maximal prescribed grade-two owner, construct the owner-capped lift,
clip its upper tail, lift the actual grade-one prescription at the owner cap,
then splice. Every lower value is restored, including distinct invisible
values and top. Only old-face lifting is supplied, never output bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalTwoGradeLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- The active grade-two branch with arbitrary literal lower prescription.
Both pairs of lifting inputs concern the two OLD boundary faces. Their grade
one clauses are used at the newly chosen owner cap, not the external cap.
The low owner incidence is explicit and follows from old-face completeness.
No domination, lower output lift, alignment, or completed ambient is assumed. -/
theorem exists_lift {C : Finset ι}
    (hfull₂ : ∃ c : D.below (C, 2), D.cell c.1 = (C, 2))
    (hfull₁ : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 2) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 2) p)
    {q : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 2), min (p e) γ =
      min (q (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) γ)
    (hactive : ∃ d : D.below (C, 2), D.grade d.1 = 2 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 2) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 2) (hV : V.2 ≤ 2)
    {U₁ V₁ O₁ : Finset ι × ℕ}
    (hcover₁ : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U₁ ∨ GradedLe (D.cell d) V₁)
    (hCU₁ : GradedLe (C, 1) U₁) (hOU₁ : GradedLe O₁ U₁) (hOV₁ : GradedLe O₁ V₁)
    (hinter₁ : ∀ d : Cell D, GradedLe (D.cell d) U₁ → GradedLe (D.cell d) V₁ →
      GradedLe (D.cell d) O₁)
    (hleft₁ : CappedLift sem hCU₁) (hright₁ : CappedLift sem hOV₁)
    (hU₁ : U₁.2 ≤ 1) (hV₁ : V₁.2 ≤ 1) :
    ∃ r : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) r ∧
      (∀ e : D.below (C, 2), r (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp hfull₂
  let M := p c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    exact hpd.trans_le (hmax d hd)
  have hc : D.grade c.1 = 2 := congrArg Prod.snd hci
  have hM : SelfVis 2 M := by simpa only [hc] using (hp.orderly c).symm
  have hMb : M ≠ ⊥ := (bot_le.trans_lt hpc).ne.symm
  have hcle : GradedLe (D.cell c.1) (C, 2) := by rw [hci]; exact GradedLe.refl _
  let pc : D.below (D.cell c.1) → ExtOrd := fun e => p ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow sem (D.cell c.1) pc := hp.mono hcle
  have hcU : GradedLe (D.cell c.1) U := hcle.trans hCU
  have hleftc : CappedLift sem hcU := by simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := exists_owner_capped_lift sem 1 (by decide) (by omega)
    hproper 2 hg (by decide) hA (by decide) c.1 hc hpcLaw hq hγ hγb
    (fun e => hag ⟨e.1, e.2.trans hcle⟩) hpc hcover hcU hOU hOV hinter hleftc hright hU hV
  have huold (e : D.below (C, 2)) :
      u (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = min (p e) M := by
    have he : GradedLe (D.cell e.1) (D.cell c.1) := by rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  let v := fun d => min (u d) M
  have hv : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) v :=
    hu.cap hM
  let p₁ : D.below (C, 1) → ExtOrd := fun e =>
    p ⟨e.1, e.2.1, e.2.2.trans (by decide : 1 ≤ 2)⟩
  have hp₁ : RespectsSemanticsBelow sem (C, 1) p₁ :=
    hp.mono (show GradedLe (C, 1) (C, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  let q₁ := fun d => v (lowerIncl (by decide : 1 ≤ 2) d)
  have hq₁ : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q₁ :=
    hv.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  have hag₁ (e : D.below (C, 1)) : min (p₁ e) M =
      min (q₁ (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) M := by
    change min (p₁ e) M = min (min (u (oldTarget sem 1 (by decide) (by omega) hproper
      2 hg (by decide) hA (by decide) e.1)) M) M
    rw [huold ⟨e.1, e.2.1, e.2.2.trans (by decide : 1 ≤ 2)⟩,
      min_assoc, min_self, min_assoc, min_self]
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalLowerLift.exists_positive_lift sem (by omega)
    hproper 2 hg (by decide) hA (by decide) hfull₁ hp₁ hq₁ (hM.mono (by decide)) hMb hag₁
    hcover₁ hCU₁ hOU₁ hOV₁ hinter₁ hleft₁ hright₁ hU₁ hV₁
  have hrest := splice_respects (by decide : 1 ≤ 2) hv hw
    (fun d _ => min_le_right _ _) hwcap
  refine ⟨splice v w, hrest, ?_, ?_⟩
  · intro e
    by_cases he : D.grade e.1 ≤ 1
    · rw [splice_low v w _ (by rw [oldTarget_grade]; exact he)]
      exact hwold ⟨e.1, e.2.1, he⟩
    · rw [splice_high v w _ (by rw [oldTarget_grade]; exact he)]
      change min (u (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) M = p e
      have he₂ : D.grade e.1 = 2 := by have := hg e.1; omega
      rw [huold, min_assoc, min_self, min_eq_left (hmax e he₂)]
  · intro d
    have he := cap_below (splice_cap (by decide : 1 ≤ 2) (u := v) (v := w) hwcap d) hpc.le
    exact he.trans (by
      change min (min (u d) M) γ = min (q d) γ
      rw [min_assoc, min_eq_right hpc.le]
      exact hcap d)

end
end VaughtConjecture.Knight.CanonicalTwoGradeLift

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.CanonicalInactiveLift
section _Consolidated_014

/-! # Inactive upper prescriptions at the original positive cap

The ambient is clipped at the external cap, its lower layer is lifted at that
same cap, and the results are spliced. No prescribed grade-two owner is needed.
In particular a grade-one face may retain arbitrary distinct values and top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalInactiveLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- The inactive branch includes grade-one sources, empty lower domains,
and grade-two prescriptions with no active owner. Only old grade-one face
lifts are consumed; the ambient need not extend outside its actual target. -/
theorem exists_lift {C : Finset ι} {n : ℕ} (hn : 1 ≤ n)
    (hfull₁ : IsEmpty (D.below (C, 1)) ∨ ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, n) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, n) p)
    {q : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, n), min (p e) γ =
      min (q (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) γ)
    (hinactive : ∀ e : D.below (C, n), D.grade e.1 = 2 → p e ≤ γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) r ∧
      (∀ e : D.below (C, n), r (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let v := fun d => min (q d) γ
  have hv : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) v :=
    hq.cap hγ
  let p₁ : D.below (C, 1) → ExtOrd := fun e => p ⟨e.1, e.2.1, e.2.2.trans hn⟩
  have hp₁ : RespectsSemanticsBelow sem (C, 1) p₁ :=
    hp.mono (show GradedLe (C, 1) (C, n) from ⟨Finset.Subset.refl _, hn⟩)
  let q₁ := fun d => v (lowerIncl (by decide : 1 ≤ 2) d)
  have hq₁ : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q₁ :=
    hv.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  have hag₁ (e : D.below (C, 1)) : min (p₁ e) γ =
      min (q₁ (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) γ := by
    change min (p₁ e) γ = min (min (q (oldTarget sem 1 (by decide) (by omega) hproper
      2 hg (by decide) hA (by decide) e.1)) γ) γ
    rw [min_assoc, min_self]
    exact hag ⟨e.1, e.2.1, e.2.2.trans hn⟩
  have hex : ∃ w : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) w ∧
      (∀ e : D.below (C, 1),
        w (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2) = p₁ e) ∧
      ∀ d, min (w d) γ = min (q₁ d) γ := by
    rcases hfull₁ with he | hf
    · let := he
      exact ⟨q₁, hq₁, fun e => isEmptyElim e, fun _ => rfl⟩
    · exact CanonicalLowerLift.exists_positive_lift sem (by omega) hproper 2 hg
        (by decide) hA (by decide) hf hp₁ hq₁ (hγ.mono (by decide)) hγb hag₁
        hcover hCU hOU hOV hinter hleft hright hU hV
  obtain ⟨w, hw, hwread, hwcap⟩ := hex
  refine ⟨splice v w, splice_respects (by decide : 1 ≤ 2) hv hw
    (fun _ _ => min_le_right _ _) hwcap, ?_, ?_⟩
  · intro e
    by_cases he : D.grade e.1 ≤ 1
    · rw [splice_low v w _ (by rw [oldTarget_grade]; exact he)]
      exact hwread ⟨e.1, e.2.1, he⟩
    · rw [splice_high v w _ (by rw [oldTarget_grade]; exact he)]
      have he₂ : D.grade e.1 = 2 := by have := hg e.1; omega
      exact (hag e).symm.trans (min_eq_left (hinactive e he₂))
  · intro d
    exact (splice_cap (by decide : 1 ≤ 2) hwcap d).trans
      (show min (min (q d) γ) γ = min (q d) γ by rw [min_assoc, min_self])

end
end VaughtConjecture.Knight.CanonicalInactiveLift

end

end _Consolidated_014
