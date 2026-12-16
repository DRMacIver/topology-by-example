/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Lattice
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part09

/-!
# `VaughtConjecture.Knight.Part10`

Consolidated from 23 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.PartialSections
section _Consolidated_001

/-! # Pullbacks along retractions with partial sections; transport along bijections

`Semantics.pullback_isConsistent` and `RespectsSemanticsBelow.pullback_of_sect` demand a section
over **every** graded index.  Two different faces glued along a shared pair have no total section
(a face carries only its own level-three cells).  Availability is trivial when the request already
has the index of the larger cell (`Xi := Sig`), so sections are needed only for pairs of
**distinct** graded indices — `PartialSections` — and both theorems go through
(`Semantics.pullback_isConsistent'`, `RespectsSemanticsBelow.pullback_of_sect'`).  A labelling of
the extension that is constant on the fibres of the retraction (rigidity) descends along a
section to a respecting labelling of the base (`RespectsSemanticsBelow.descend`).

Respect and bountifulness transport along a bijection of lower sets preserving scopes and grades
with agreeing rows (`RespectsSemanticsBelow.of_equiv`, `respects_iff_of_equiv`,
`bountiful_of_equiv`).  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section RefinedPullback
variable {ι ι' : Type*} [DecidableEq ι] [DecidableEq ι'] {A : Finset ι} {A' : Finset ι'}
  {D : CellScheme A} {D' : CellScheme A'} {sem : Semantics D} {ret : Cell D' → Cell D}
  {mute : Cell D' → Prop} [DecidablePred mute]
  {hgrade : ∀ x, ¬ mute x → D'.grade x = D.grade (ret x)}
  {hscope : ∀ x y, ¬ mute x → ¬ mute y → D'.scope x ⊆ D'.scope y →
    D.scope (ret x) ⊆ D.scope (ret y)}
  {hmute_below : ∀ x d, ¬ mute x → GradedLe (D'.cell d) (D'.cell x) → ¬ mute d}

/-- **Partial sections**: a lift of every old cell at the index of the larger cell, for pairs of
distinct graded indices only. -/
def PartialSections (ret : Cell D' → Cell D) (mute : Cell D' → Prop) : Prop :=
  ∀ (Sig Xi₀ : Cell D') (Xi' : Cell D), ¬ mute Sig → ¬ mute Xi₀ →
    D'.scope Sig ⊆ D'.scope Xi₀ → D'.grade Sig = D'.grade Xi₀ → D'.cell Sig ≠ D'.cell Xi₀ →
    D.cell Xi' = D.cell (ret Xi₀) → ∃ Xi : Cell D', D'.cell Xi = D'.cell Xi₀ ∧ ret Xi = Xi'

omit [DecidablePred mute] in
include hgrade hscope in
/-- The retraction respects graded indices of non-mute cells. -/
theorem cell_ret_eq {x y : Cell D'} (hx : ¬ mute x) (hy : ¬ mute y) (h : D'.cell x = D'.cell y) :
    D.cell (ret x) = D.cell (ret y) := by
  refine Prod.ext (Finset.Subset.antisymm ?_ ?_) ?_
  · exact hscope x y hx hy (subset_of_eq (congrArg Prod.fst h))
  · exact hscope y x hy hx (subset_of_eq (congrArg Prod.fst h.symm))
  · change D.grade (ret x) = D.grade (ret y)
    rw [← hgrade x hx, ← hgrade y hy]; exact congrArg Prod.snd h

/-- **Consistency pulls back along a retraction with partial sections.** -/
theorem Semantics.pullback_isConsistent' (hcons : sem.IsConsistent)
    (hsect : PartialSections ret mute) :
    (sem.pullback ret mute hgrade hscope hmute_below).IsConsistent := by
  intro x
  by_cases hx : mute x
  · refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [Semantics.pullback_E_of_mute hx (CellScheme.below.incl Sig d),
        Semantics.pullback_E_of_mute hx Sig, min_self]
    · intro Sig Xi₀ _ _
      exact ⟨Xi₀, rfl, by rw [Semantics.pullback_E_of_mute hx, Semantics.pullback_E_of_mute hx]⟩
  · have hold := hcons (ret x)
    refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have key := (hold.locality (retBelow ret mute hgrade hscope hmute_below hx Sig)).reindex
        (retBelow ret mute hgrade hscope hmute_below hSig)
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d; exact (hgrade d.1 (hmute_below Sig.1 d.1 hSig d.2)).symm
      · funext d; exact (Semantics.pullback_E_of_not_mute hSig d).symm
      · funext d
        rw [Semantics.pullback_E_of_not_mute hx, Semantics.pullback_E_of_not_mute hx]
        rfl
    · intro Sig Xi₀ hs hg
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have hXi₀ : ¬ mute Xi₀.1 := hmute_below x Xi₀.1 hx Xi₀.2
      by_cases hc : D'.cell Sig.1 = D'.cell Xi₀.1
      · exact ⟨Sig, hc, le_rfl⟩
      obtain ⟨Xi', hcell, hle⟩ := hold.availability
        (retBelow ret mute hgrade hscope hmute_below hx Sig)
        (retBelow ret mute hgrade hscope hmute_below hx Xi₀) (hscope _ _ hSig hXi₀ hs)
        (by
          change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
      obtain ⟨Xi, hXi, hret⟩ := hsect Sig.1 Xi₀.1 Xi'.1 hSig hXi₀ hs hg hc hcell
      set XiB : D'.below (D'.cell x) := ⟨Xi, by rw [hXi]; exact Xi₀.2⟩ with hXiB
      refine ⟨XiB, hXi, ?_⟩
      rw [Semantics.pullback_E_of_not_mute hx Sig, Semantics.pullback_E_of_not_mute hx XiB]
      have e : retBelow ret mute hgrade hscope hmute_below hx XiB = Xi' := Subtype.ext hret
      rw [e]
      exact hle

/-- **Respect pulls back along a retraction with partial sections.** -/
theorem RespectsSemanticsBelow.pullback_of_sect' {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (hretB : ∀ a : D'.below BJ, GradedLe (D.cell (ret a.1)) BJ')
    (hsect : PartialSections ret mute)
    {r' : D.below BJ' → ExtOrd} (h : RespectsSemanticsBelow sem BJ' r') :
    RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ
      (fun a => r' ⟨ret a.1, hretB a⟩) where
  orderly a := by
    have := h.orderly ⟨ret a.1, hretB a⟩
    dsimp only at this ⊢
    rw [← hgrade _ (hnm a)] at this
    exact this
  locality Sig := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have key := (h.locality ⟨ret Sig.1, hretB Sig⟩).reindex
      (retBelow ret mute hgrade hscope hmute_below hSig)
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade _ (hmute_below Sig.1 d.1 hSig d.2)).symm
    · funext d
      exact (Semantics.pullback_E_of_not_mute hSig d).symm
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have hXi₀ : ¬ mute Xi₀.1 := hnm Xi₀
    by_cases hc : D'.cell Sig.1 = D'.cell Xi₀.1
    · exact ⟨Sig, hc, le_rfl⟩
    obtain ⟨Xi', hcell, hle⟩ := h.availability ⟨ret Sig.1, hretB Sig⟩ ⟨ret Xi₀.1, hretB Xi₀⟩
      (hscope _ _ hSig hXi₀ hs)
      (by change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
    obtain ⟨Xi, hXi, hret⟩ := hsect Sig.1 Xi₀.1 Xi'.1 hSig hXi₀ hs hg hc hcell
    refine ⟨⟨Xi, by rw [hXi]; exact Xi₀.2⟩, hXi, ?_⟩
    have e : (⟨ret Xi, hretB ⟨Xi, by rw [hXi]; exact Xi₀.2⟩⟩ : D.below BJ') = Xi' :=
      Subtype.ext hret
    dsimp only
    rw [e]
    exact hle

/-- **Descent**: a labelling of the extension that is constant on the fibres of the retraction
(rigidity) descends along a section to a respecting labelling of the base. -/
theorem RespectsSemanticsBelow.descend {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    {q : D'.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ q)
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (hretB : ∀ a : D'.below BJ, GradedLe (D.cell (ret a.1)) BJ')
    (hrig : ∀ x y : D'.below BJ, ret x.1 = ret y.1 → q x = q y)
    (sec : D.below BJ' → D'.below BJ) (hsec_ret : ∀ d, ret (sec d).1 = d.1)
    (hsec_le : ∀ d Sig : D.below BJ', GradedLe (D.cell d.1) (D.cell Sig.1) →
      GradedLe (D'.cell (sec d).1) (D'.cell (sec Sig).1))
    (hsec_scope : ∀ d Sig : D.below BJ', D.scope d.1 ⊆ D.scope Sig.1 →
      D'.scope (sec d).1 ⊆ D'.scope (sec Sig).1) :
    RespectsSemanticsBelow sem BJ' (fun d => q (sec d)) where
  orderly d := by
    have := hq.orderly (sec d)
    dsimp only at this ⊢
    rw [hgrade _ (hnm _), hsec_ret] at this
    exact this
  locality Sig := by
    let φ : D.below (D.cell Sig.1) → D'.below (D'.cell (sec Sig).1) := fun d =>
      ⟨(sec ⟨d.1, d.2.trans Sig.2⟩).1, hsec_le ⟨d.1, d.2.trans Sig.2⟩ Sig d.2⟩
    have key := (hq.locality (sec Sig)).reindex φ
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      change D'.grade (sec ⟨d.1, d.2.trans Sig.2⟩).1 = D.grade d.1
      rw [hgrade _ (hnm _)]
      exact congrArg D.grade (hsec_ret _)
    · funext d
      change (sem.pullback ret mute hgrade hscope hmute_below).E (sec Sig).1 (φ d) = sem.E Sig.1 d
      rw [Semantics.pullback_E_of_not_mute (hnm _)]
      exact sem.E_congr (hsec_ret Sig) (hsec_ret ⟨d.1, d.2.trans Sig.2⟩)
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hcell, hle⟩ := hq.availability (sec Sig) (sec Xi₀) (hsec_scope Sig Xi₀ hs)
      (by
        rw [hgrade _ (hnm _), hgrade _ (hnm _), hsec_ret, hsec_ret]; exact hg)
    refine ⟨⟨ret Xi.1, hretB Xi⟩, ?_, ?_⟩
    · change D.cell (ret Xi.1) = D.cell Xi₀.1
      rw [cell_ret_eq (hgrade := hgrade) (hscope := hscope) (hnm Xi) (hnm (sec Xi₀)) hcell]
      exact congrArg D.cell (hsec_ret Xi₀)
    · rw [hrig (sec ⟨ret Xi.1, hretB Xi⟩) Xi (hsec_ret _)]
      exact hle

end RefinedPullback

section Transport
variable {ι ι' : Type*} [DecidableEq ι] [DecidableEq ι'] {A : Finset ι} {A' : Finset ι'}
  {D : CellScheme A} {D' : CellScheme A'} {sem : Semantics D} {sem' : Semantics D'}

/-- The graded order is reflected and preserved by a bijection preserving scopes and grades. -/
theorem gradedLe_iff_of_equiv {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (e : D'.below BJ ≃ D.below BJ') (hgrade : ∀ a, D'.grade a.1 = D.grade (e a).1)
    (hscope : ∀ a b, D'.scope a.1 ⊆ D'.scope b.1 ↔ D.scope (e a).1 ⊆ D.scope (e b).1)
    (a b : D'.below BJ) :
    GradedLe (D'.cell a.1) (D'.cell b.1) ↔ GradedLe (D.cell (e a).1) (D.cell (e b).1) := by
  constructor
  · rintro ⟨hs, hg⟩
    refine ⟨(hscope a b).mp hs, ?_⟩
    change D.grade (e a).1 ≤ D.grade (e b).1
    rw [← hgrade, ← hgrade]; exact hg
  · rintro ⟨hs, hg⟩
    refine ⟨(hscope a b).mpr hs, ?_⟩
    change D'.grade a.1 ≤ D'.grade b.1
    rw [hgrade, hgrade]; exact hg

/-- **Respect transports along a bijection of lower sets with agreeing rows.** -/
theorem RespectsSemanticsBelow.of_equiv {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (e : D'.below BJ ≃ D.below BJ') (hgrade : ∀ a, D'.grade a.1 = D.grade (e a).1)
    (hscope : ∀ a b, D'.scope a.1 ⊆ D'.scope b.1 ↔ D.scope (e a).1 ⊆ D.scope (e b).1)
    (hrows : ∀ (Sig : D'.below BJ) (d : D'.below (D'.cell Sig.1))
      (hd : GradedLe (D.cell (e ⟨d.1, d.2.trans Sig.2⟩).1) (D.cell (e Sig).1)),
      sem'.E Sig.1 d = sem.E (e Sig).1 ⟨(e ⟨d.1, d.2.trans Sig.2⟩).1, hd⟩)
    {q : D.below BJ' → ExtOrd} (hq : RespectsSemanticsBelow sem BJ' q) :
    RespectsSemanticsBelow sem' BJ (fun a => q (e a)) where
  orderly a := by
    have := hq.orderly (e a)
    dsimp only at this ⊢
    rw [hgrade]; exact this
  locality Sig := by
    let φ : D'.below (D'.cell Sig.1) → D.below (D.cell (e Sig).1) := fun d =>
      ⟨(e ⟨d.1, d.2.trans Sig.2⟩).1, (gradedLe_iff_of_equiv e hgrade hscope _ _).mp d.2⟩
    have key := (hq.locality (e Sig)).reindex φ
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade ⟨d.1, d.2.trans Sig.2⟩).symm
    · funext d
      exact (hrows Sig d _).symm
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hcell, hle⟩ := hq.availability (e Sig) (e Xi₀) ((hscope _ _).mp hs)
      (by rw [← hgrade, ← hgrade]; exact hg)
    refine ⟨e.symm Xi, ?_, ?_⟩
    · apply GradedLe.antisymm'
      · rw [gradedLe_iff_of_equiv e hgrade hscope, e.apply_symm_apply, hcell]
        exact ⟨Finset.Subset.refl _, le_rfl⟩
      · rw [gradedLe_iff_of_equiv e hgrade hscope, e.apply_symm_apply, hcell]
        exact ⟨Finset.Subset.refl _, le_rfl⟩
    · rw [e.apply_symm_apply]; exact hle

/-- **Bountifulness transports along compatible bijections of the two lower sets.** -/
theorem bountiful_of_equiv {CI BJ : Finset ι' × ℕ} {CI' BJ' : Finset ι × ℕ}
    (h : GradedLe CI BJ) (h' : GradedLe CI' BJ')
    (eB : D'.below BJ ≃ D.below BJ') (eC : D'.below CI ≃ D.below CI')
    (hmonoE : ∀ d : D'.below CI, eB (CellScheme.below.mono h d) = CellScheme.below.mono h' (eC d))
    (hRB : ∀ q : D'.below BJ → ExtOrd,
      RespectsSemanticsBelow sem' BJ q ↔ RespectsSemanticsBelow sem BJ' (q ∘ eB.symm))
    (hRC : ∀ p : D'.below CI → ExtOrd,
      RespectsSemanticsBelow sem' CI p ↔ RespectsSemanticsBelow sem CI' (p ∘ eC.symm))
    (hb : ∀ (p : D.below CI' → ExtOrd) (q : D.below BJ' → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow sem CI' p → RespectsSemanticsBelow sem BJ' q →
      extVisibilityReplace γ BJ'.2 BJ'.2 = γ →
      (∀ d : D.below CI', min (q (CellScheme.below.mono h' d)) γ = min (p d) γ) →
      ∃ q' : D.below BJ' → ExtOrd, RespectsSemanticsBelow sem BJ' q' ∧
        (∀ d : D.below BJ', min (q' d) γ = min (q d) γ) ∧
        (∀ d : D.below CI', q' (CellScheme.below.mono h' d) = p d))
    (hgradeBJ : BJ.2 = BJ'.2)
    (p : D'.below CI → ExtOrd) (q : D'.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem' CI p) (hq : RespectsSemanticsBelow sem' BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D'.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D'.below BJ → ExtOrd, RespectsSemanticsBelow sem' BJ q' ∧
      (∀ d : D'.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D'.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨q₀, hq₀, hq₀γ, hq₀p⟩ := hb (p ∘ eC.symm) (q ∘ eB.symm) γ ((hRC p).mp hp) ((hRB q).mp hq)
    (by rw [← hgradeBJ]; exact hγ)
    (by
      intro d'
      have e1 : CellScheme.below.mono h' d' = eB (CellScheme.below.mono h (eC.symm d')) := by
        rw [hmonoE, eC.apply_symm_apply]
      change min (q (eB.symm (CellScheme.below.mono h' d'))) γ = min (p (eC.symm d')) γ
      rw [e1, eB.symm_apply_apply]
      exact hagree (eC.symm d'))
  refine ⟨q₀ ∘ eB, ?_, ?_, ?_⟩
  · rw [hRB]
    have : (q₀ ∘ eB) ∘ eB.symm = q₀ := by funext d; simp
    rw [this]; exact hq₀
  · intro d
    have := hq₀γ (eB d)
    change min (q₀ (eB d)) γ = min (q (eB.symm (eB d))) γ at this
    rw [eB.symm_apply_apply] at this
    exact this
  · intro d
    have := hq₀p (eC d)
    change q₀ (CellScheme.below.mono h' (eC d)) = p (eC.symm (eC d)) at this
    rw [eC.symm_apply_apply] at this
    change q₀ (eB (CellScheme.below.mono h d)) = p d
    rw [hmonoE]; exact this

end Transport

theorem Semantics.E_congr' {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) {x y : Cell D} (h : x = y) {d : D.below (D.cell x)}
    {d' : D.below (D.cell y)} (hd : d.1 = d'.1) : sem.E x d = sem.E y d' := by
  subst h
  rw [Subtype.ext hd]

section Transport2
variable {ι ι' : Type*} [DecidableEq ι] [DecidableEq ι'] {A : Finset ι} {A' : Finset ι'}
  {D : CellScheme A} {D' : CellScheme A'} {sem : Semantics D} {sem' : Semantics D'}

/-- **Respect transports both ways** along a bijection with agreeing rows. -/
theorem respects_iff_of_equiv {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (e : D'.below BJ ≃ D.below BJ') (hgrade : ∀ a, D'.grade a.1 = D.grade (e a).1)
    (hscope : ∀ a b, D'.scope a.1 ⊆ D'.scope b.1 ↔ D.scope (e a).1 ⊆ D.scope (e b).1)
    (hrows : ∀ (Sig : D'.below BJ) (d : D'.below (D'.cell Sig.1))
      (hd : GradedLe (D.cell (e ⟨d.1, d.2.trans Sig.2⟩).1) (D.cell (e Sig).1)),
      sem'.E Sig.1 d = sem.E (e Sig).1 ⟨(e ⟨d.1, d.2.trans Sig.2⟩).1, hd⟩)
    (q : D'.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem' BJ q ↔ RespectsSemanticsBelow sem BJ' (q ∘ e.symm) := by
  constructor
  · intro hq
    refine RespectsSemanticsBelow.of_equiv (sem := sem') (sem' := sem) e.symm
      (fun b => by rw [hgrade (e.symm b), e.apply_symm_apply])
      (fun a b => by rw [hscope (e.symm a) (e.symm b), e.apply_symm_apply, e.apply_symm_apply])
      ?_ hq
    intro Sig d hd
    have hv1 : (e (e.symm ⟨d.1, d.2.trans Sig.2⟩)).1 = d.1 :=
      congrArg Subtype.val (e.apply_symm_apply ⟨d.1, d.2.trans Sig.2⟩)
    have hv2 : (e (e.symm Sig)).1 = Sig.1 := congrArg Subtype.val (e.apply_symm_apply Sig)
    have hd0 : GradedLe (D.cell (e (e.symm ⟨d.1, d.2.trans Sig.2⟩)).1)
        (D.cell (e (e.symm Sig)).1) := by
      rw [hv1, hv2]; exact d.2
    have h1 := hrows (e.symm Sig) ⟨(e.symm ⟨d.1, d.2.trans Sig.2⟩).1, hd⟩ hd0
    have h2 : sem.E Sig.1 d =
        sem.E (e (e.symm Sig)).1 ⟨(e (e.symm ⟨d.1, d.2.trans Sig.2⟩)).1, hd0⟩ :=
      sem.E_congr' hv2.symm hv1.symm
    exact h2.trans h1.symm
  · intro hq
    have := RespectsSemanticsBelow.of_equiv e hgrade hscope hrows hq
    convert this using 1
    funext a
    change q a = q (e.symm (e a))
    rw [e.symm_apply_apply]

end Transport2

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ExactSemanticFace
section _Consolidated_002

/-! # Transport along an occurrence-exact semantic face

An exact face copies graded indices and source rows, and exhausts all cells
inside its point scope. Arbitrary lawful local labellings and original-cap
lifts transport along its actual lower-domain equivalences.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {B A : Finset ι}
variable {D : CellScheme B} {K : CellScheme A}
variable (semD : Semantics D) (semK : Semantics K)

/-- Literal inherited semantics with no foreign cells inside the face. -/
structure ExactSemanticFace where
  map : Cell D ↪ Cell K
  index : ∀ d, K.cell (map d) = D.cell d
  exhaustive : ∀ z, K.scope z ⊆ B → ∃ d, map d = z
  row : ∀ (c : Cell D) (d : D.below (D.cell c)),
    semK.E (map c) ⟨map d.1, by rw [index, index]; exact d.2⟩ = semD.E c d

namespace ExactSemanticFace

variable {semD semK} (F : ExactSemanticFace semD semK)

def belowMap (c : Cell D) (d : D.below (D.cell c)) : K.below (K.cell (F.map c)) :=
  ⟨F.map d.1, by rw [F.index, F.index]; exact d.2⟩

noncomputable def belowEquiv (BJ : Finset ι × ℕ) (hB : BJ.1 ⊆ B) :
    D.below BJ ≃ K.below BJ :=
  Equiv.ofBijective (fun d => ⟨F.map d.1, by rw [F.index]; exact d.2⟩) ⟨by
    intro d e h
    exact Subtype.ext (F.map.injective (congrArg Subtype.val h)), by
    intro z
    obtain ⟨d, hd⟩ := F.exhaustive z.1 (z.2.1.trans hB)
    have hh : GradedLe (D.cell d) BJ := by rw [← F.index, hd]; exact z.2
    exact ⟨⟨d, hh⟩, Subtype.ext hd⟩⟩

theorem respects_below_iff (BJ : Finset ι × ℕ) (hB : BJ.1 ⊆ B)
    (q : K.below BJ → ExtOrd) :
    RespectsSemanticsBelow semK BJ q ↔
      RespectsSemanticsBelow semD BJ (q ∘ F.belowEquiv BJ hB) := by
  have h := respects_iff_of_equiv (sem' := semD) (sem := semK)
    (F.belowEquiv BJ hB) (fun d => (congrArg Prod.snd (F.index d.1)).symm)
    (fun d e => ?_) (fun c d hd => ?_) (q ∘ F.belowEquiv BJ hB)
  · have he : (q ∘ F.belowEquiv BJ hB) ∘ (F.belowEquiv BJ hB).symm = q := by
      funext d
      simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔ (K.cell (F.map d.1)).1 ⊆ (K.cell (F.map e.1)).1
    rw [F.index, F.index]
    rfl
  · exact (F.row c.1 d).symm

/-- Restriction includes arbitrary whole ambient labellings. -/
theorem restrict {q : Cell K → ExtOrd} (hq : RespectsSemantics semK q) :
    RespectsSemantics semD (q ∘ F.map) where
  orderly d := by
    change q (F.map d) = extVisibilityReplace (q (F.map d)) (D.cell d).2 (D.cell d).2
    have h := hq.orderly (F.map d)
    change q (F.map d) = extVisibilityReplace (q (F.map d))
      (K.cell (F.map d)).2 (K.cell (F.map d)).2 at h
    simpa only [F.index] using h
  locality c := by
    have h := (hq.locality (F.map c)).reindex (F.belowMap c)
    refine transformsTo_congr ?_ ?_ rfl h
    · funext d
      exact congrArg Prod.snd (F.index d.1)
    · funext d
      exact F.row c d
  availability c e hs hg := by
    obtain ⟨z, hz, hle⟩ := hq.availability (F.map c) (F.map e)
      (by change (K.cell _).1 ⊆ (K.cell _).1; rwa [F.index, F.index])
      (by change (K.cell _).2 = (K.cell _).2; rwa [F.index, F.index])
    have hzb : K.scope z ⊆ B := by
      change (K.cell z).1 ⊆ B
      rw [hz, F.index]
      exact D.isPlan.subset_of_mem (D.scope_mem_plan e)
    obtain ⟨d, rfl⟩ := F.exhaustive z hzb
    refine ⟨d, ?_, hle⟩
    simpa only [F.index] using hz

noncomputable def ownerEquiv (c : Cell D) :
    D.below (D.cell c) ≃ K.below (K.cell (F.map c)) :=
    Equiv.ofBijective (F.belowMap c) ⟨by
      intro d e h
      exact Subtype.ext (F.map.injective (congrArg Subtype.val h)), by
      intro z
      have hzb : K.scope z.1 ⊆ B := z.2.1.trans (by
        rw [F.index]
        exact D.isPlan.subset_of_mem (D.scope_mem_plan c))
      obtain ⟨d, hd⟩ := F.exhaustive z.1 hzb
      have hh : GradedLe (D.cell d) (D.cell c) := by
        have hh := z.2
        rw [← hd, F.index, F.index] at hh
        exact hh
      exact ⟨⟨d, hh⟩, Subtype.ext hd⟩⟩

/-- Old locality is also sufficient at the copied owner, on its whole
actual lower domain rather than only on named occurrences. -/
theorem locality_of_restrict {q : Cell K → ExtOrd}
    (hq : RespectsSemantics semD (q ∘ F.map)) (c : Cell D) :
    TransformsTo (fun d : K.below (K.cell (F.map c)) => K.grade d.1)
      (semK.E (F.map c)) (fun d => min (q d.1) (q (F.map c))) := by
  exact TransformsTo.of_equiv (F.ownerEquiv c)
    (fun d => congrArg Prod.snd (F.index d.1))
    (fun d => F.row c d) (fun _ => rfl) (hq.locality c)

/-- Consistency at an inherited owner is exactly old consistency transported
through the occurrence equivalence. -/
theorem consistent_at (hc : semD.IsConsistent) (c : Cell D) :
    RespectsSemanticsBelow semK (K.cell (F.map c)) (semK.E (F.map c)) := by
  have h := respects_iff_of_equiv (sem' := semD) (sem := semK)
    (F.ownerEquiv c) (fun d => (congrArg Prod.snd (F.index d.1)).symm)
    (fun d e => ?_) (fun c d hd => ?_) (semD.E c)
  · have he : semD.E c ∘ (F.ownerEquiv c).symm = semK.E (F.map c) := by
      funext d
      obtain ⟨e, rfl⟩ := (F.ownerEquiv c).surjective d
      simp only [Function.comp_apply, Equiv.symm_apply_apply]
      exact (F.row c e).symm
    rw [he] at h
    exact h.mp (hc c)
  · change D.scope d.1 ⊆ D.scope e.1 ↔ (K.cell (F.map d.1)).1 ⊆ (K.cell (F.map e.1)).1
    rw [F.index, F.index]
    rfl
  · exact (F.row c.1 d).symm

theorem coded_at (hc : semD.IsCoded) (c : Cell D)
    (d : K.below (K.cell (F.map c))) :
    IsCodedLabel (K.grade (F.map c)) (semK.E (F.map c) d) := by
  obtain ⟨e, rfl⟩ := (F.ownerEquiv c).surjective d
  change IsCodedLabel (K.cell (F.map c)).2
    (semK.E (F.map c) (F.belowMap c e))
  have hr : semK.E (F.map c) (F.belowMap c e) = semD.E c e := F.row c e
  rw [F.index, hr]
  exact hc c e

/-- Availability toward an inherited index is supplied inside that same
face; no witness from outside the target face is used. -/
theorem availability_at {q : Cell K → ExtOrd}
    (hq : RespectsSemantics semD (q ∘ F.map)) (z : Cell K) (c : Cell D)
    (hs : K.scope z ⊆ K.scope (F.map c)) (hg : K.grade z = K.grade (F.map c)) :
    ∃ d, K.cell d = K.cell (F.map c) ∧ q z ≤ q d := by
  have hzb : K.scope z ⊆ B := hs.trans (by
    change (K.cell (F.map c)).1 ⊆ B
    rw [F.index]
    exact D.isPlan.subset_of_mem (D.scope_mem_plan c))
  obtain ⟨e, rfl⟩ := F.exhaustive z hzb
  have hes : D.scope e ⊆ D.scope c := by
    change (D.cell e).1 ⊆ (D.cell c).1
    change (K.cell (F.map e)).1 ⊆ (K.cell (F.map c)).1 at hs
    simpa only [F.index] using hs
  have heg : D.grade e = D.grade c := by
    change (D.cell e).2 = (D.cell c).2
    change (K.cell (F.map e)).2 = (K.cell (F.map c)).2 at hg
    simpa only [F.index] using hg
  obtain ⟨d, hd, hle⟩ := hq.availability e c hes heg
  exact ⟨F.map d, (F.index d).trans (hd.trans (F.index c).symm), hle⟩

include F in
/-- Every proper-target lifting clause transfers at the original cap. -/
theorem lift {CI BJ : Finset ι × ℕ} (hB : BJ.1 ⊆ B)
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan)
    (h : GradedLe CI BJ) (hne : CI ≠ BJ) (hb : semD.IsBountiful)
    (p : K.below CI → ExtOrd) (q : K.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow semK CI p) (hq : RespectsSemanticsBelow semK BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hc : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow semK BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d := by
  let eB := F.belowEquiv BJ hB
  let eC := F.belowEquiv CI (h.1.trans hB)
  apply bountiful_of_equiv (sem' := semK) (sem := semD) h h eB.symm eC.symm
    ?_ ?_ ?_ (hb CI BJ hCI hBJ h hne) rfl p q γ hp hq hγ hc
  · intro d
    apply eB.injective
    rw [Equiv.apply_symm_apply]
    apply Subtype.ext
    exact (congrArg Subtype.val (eC.apply_symm_apply d)).symm
  · intro q
    exact F.respects_below_iff BJ hB q
  · intro p
    exact F.respects_below_iff CI (h.1.trans hB) p

end ExactSemanticFace

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SameScopeBountiful
section _Consolidated_003

/-! # Same-scope grade extension: compatibility import

The general theorem `bountiful_same_scope` now lives with its full-scope
specialization in `FullScopeBountiful`. Both are derived from the common
bounded-tail splice; this path preserves all previous imports.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedLiftComposition
section _Consolidated_004

/-! # Composition of literal original-cap lifting clauses

The intermediate ambient is an actual restriction of the target-local input.
No whole ambient extension or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomBoundaryExtension
open Transform Value ExtOrd
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {I J K : Finset ι × ℕ}

/-- Raise only the target grade after a proved same-grade scope lift. -/
theorem CappedLift.raise_target {B C : Finset ι} {i j : ℕ}
    {h : B ⊆ C} (hl : CappedLift sem (show GradedLe (B, i) (C, i) from ⟨h, le_rfl⟩))
    (hij : i ≤ j) : CappedLift sem (show GradedLe (B, i) (C, j) from ⟨h, hij⟩) :=
  hl.comp (hJK := show GradedLe (C, i) (C, j) from ⟨Finset.Subset.refl _, hij⟩)
    (bountiful_same_scope sem (B := C) (i := i) (j := j) ⟨Finset.Subset.refl _, hij⟩)

end VaughtConjecture.Knight.CoatomBoundaryExtension

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.EffectiveGradeLifting
section _Consolidated_005

/-! # Exhaustive lifting reduction at the actual grade ceiling

Clamping a nominal grade loses no occurrence when all actual grades are
bounded. The original cap is retained, using visibility only downwards.
Same-scope grade changes then reduce the ledger to same-grade pairs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.EffectiveGradeLifting
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {K : ℕ} (hK : ∀ d : Cell D, D.grade d ≤ K)

def cut (J : Finset ι × ℕ) : Finset ι × ℕ := (J.1, min J.2 K)

def equiv (J : Finset ι × ℕ) : D.below (cut (K := K) J) ≃ D.below J where
  toFun d := ⟨d.1, d.2.1, (le_min_iff.mp d.2.2).1⟩
  invFun d := ⟨d.1, d.2.1, le_min d.2.2 (hK d.1)⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem respects_iff (J : Finset ι × ℕ) (p : D.below (cut (K := K) J) → ExtOrd) :
    RespectsSemanticsBelow sem (cut (K := K) J) p ↔
      RespectsSemanticsBelow sem J (p ∘ (equiv hK J).symm) :=
  respects_iff_of_equiv (equiv hK J) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

theorem pullback_respects {J : Finset ι × ℕ} {q : D.below J → ExtOrd}
    (hq : RespectsSemanticsBelow sem J q) :
    RespectsSemanticsBelow sem (cut (K := K) J) (q ∘ equiv hK J) := by
  apply (respects_iff hK J _).mpr
  exact hq

omit [DecidableEq ι] in
theorem cut_le {I J : Finset ι × ℕ} (h : GradedLe I J) :
    GradedLe (cut (K := K) I) (cut (K := K) J) :=
  ⟨h.1, min_le_min_right K h.2⟩

include hK in
/-- Transfer the actual capped lift, not just section existence. -/
theorem lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hl : CappedLift sem (cut_le (K := K) h)) : CappedLift sem h := by
  apply CappedLift.of_equiv (equiv hK I) (equiv hK J) (fun _ => rfl)
    (min_le_left _ _) (fun _ hp => pullback_respects hK hp) _ hl
  intro q
  exact ⟨fun hq => pullback_respects hK hq, fun hq => by
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using (respects_iff hK J _).mp hq⟩

/-- Every literal graded pair follows from same-grade pairs, without
completeness or a hypothesis about an already extended ambient. -/
theorem bountiful_of_same_grade
    (hsame : ∀ (C B : Finset ι) (i : ℕ), (C, i) ∈ Plan.gradedPlan D.plan →
      (B, i) ∈ Plan.gradedPlan D.plan → (h : C ⊆ B) →
      CappedLift sem (show GradedLe (C, i) (B, i) from ⟨h, le_rfl⟩)) :
    sem.IsBountiful := by
  rintro ⟨C, i⟩ ⟨B, j⟩ hCI hBJ h _
  have hBi : (B, i) ∈ Plan.gradedPlan D.plan := Plan.mem_gradedPlan.mpr
    ⟨(Plan.mem_gradedPlan.mp hBJ).1, (Plan.mem_gradedPlan.mp hCI).2.1,
      h.2.trans (Plan.mem_gradedPlan.mp hBJ).2.2⟩
  let hi : GradedLe (C, i) (B, i) := ⟨h.1, le_rfl⟩
  let hj : GradedLe (B, i) (B, j) := ⟨Finset.Subset.refl _, h.2⟩
  exact CappedLift.comp (hIJ := hi) (hJK := hj) (hsame C B i hCI hBi h.1)
    (bountiful_same_scope sem hj)

include hK in
/-- Only the nonempty effective grades need separate lifting proofs. -/
theorem bountiful_of_bounded_same_grade (hpos : 0 < K)
    (hsame : ∀ (C B : Finset ι) (i : ℕ), (C, i) ∈ Plan.gradedPlan D.plan →
      (B, i) ∈ Plan.gradedPlan D.plan → i ≤ K → (h : C ⊆ B) →
      CappedLift sem (show GradedLe (C, i) (B, i) from ⟨h, le_rfl⟩)) :
    sem.IsBountiful := by
  apply bountiful_of_same_grade
  intro C B i hC hB h
  apply lift hK
  have mem (S : Finset ι) (hm : (S, i) ∈ Plan.gradedPlan D.plan) :
      (S, min i K) ∈ Plan.gradedPlan D.plan := by
    obtain ⟨hs, hi, hc⟩ := Plan.mem_gradedPlan.mp hm
    exact Plan.mem_gradedPlan.mpr ⟨hs, lt_min hi hpos, (min_le_left _ _).trans hc⟩
  exact hsame C B (min i K) (mem C hC) (mem B hB) (min_le_right _ _) h

end VaughtConjecture.Knight.EffectiveGradeLifting

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SharpWitnessComposition
section _Consolidated_006

/-! # Faithful composition on grade-short source rows

A monotone, bottom-preserving map commuting with replacements through grade `m`
can fail the bottom guard at higher grades. Flattening each source block after
offset `m` repairs that guard. It leaves every source of finite part at most `m`
literal. Consequently normalized witnesses compose on such source rows without
bottom reflection, although their literal function composite need not be faithful.

The source condition is stronger than `IsCodedLabel m`, which permits offset
`m + 1`. No unrestricted transitivity or closure for arbitrary coded rows is
asserted. Bottom and top are fixed by the source flattening.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- Flatten the unused finite tail, without moving a source to another block. -/
noncomputable def trim (m : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => ofOrd (limitPart a + (min (finitePart a) m : ℕ))

@[simp] theorem trim_bot (m : ℕ) : trim m ⊥ = ⊥ := rfl
@[simp] theorem trim_top (m : ℕ) : trim m ⊤ = ⊤ := rfl
@[simp] theorem trim_ofOrd (m : ℕ) (a : Ordinal.{0}) :
    trim m (ofOrd a) = ofOrd (limitPart a + (min (finitePart a) m : ℕ)) := rfl

theorem trim_eq {m : ℕ} {a : Ordinal.{0}} (ha : finitePart a ≤ m) :
    trim m (ofOrd a) = ofOrd a := by
  rw [trim_ofOrd, min_eq_left ha, decomposition]

theorem trim_mono (m : ℕ) : Monotone (trim m) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact le_top
    · rw [trim_ofOrd, trim_ofOrd, ofOrd_le_ofOrd]
      have hab := ofOrd_le_ofOrd.mp hxy
      rcases (limitPart_mono hab).eq_or_lt with he | hl
      · rw [he]
        exact add_le_add_right (Nat.cast_le.mpr
          (min_le_min_right m (finitePart_le_of_le he hab))) _
      · exact ((add_lt_add_right (Ordinal.natCast_lt_omega0 _) _).le.trans
          (limitPart_add_omega0_le hl)).trans le_self_add

/-- Bounded replacements commute with source flattening. -/
theorem trim_evr (m : ℕ) (x : ExtOrd) {k i : ℕ} (hk : k ≤ m) (hi : i ≤ k) :
    trim m (extVisibilityReplace x k i) = extVisibilityReplace (trim m x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · by_cases ha : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt ha, trim_ofOrd,
        finitePart_limitPart_add_nat, limitPart_limitPart_add_nat,
        min_eq_left (hi.trans hk), trim_ofOrd,
        extVisibilityReplace_of_finitePart_lt (by
          rw [finitePart_limitPart_add_nat]; exact (min_le_left _ _).trans_lt ha),
        limitPart_limitPart_add_nat]
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha), trim_ofOrd,
        extVisibilityReplace_of_le_finitePart (by
          rw [finitePart_limitPart_add_nat]; exact le_min (not_lt.mp ha) hk)]

/-- The weak data needed before repairing the higher-grade bottom guard. -/
structure BoundedMap (m : ℕ) (f : ExtOrd → ExtOrd) : Prop where
  bot : f ⊥ = ⊥
  mono : Monotone f
  comm : ∀ x k i, k ≤ m → i ≤ k →
    f (extVisibilityReplace x k i) = extVisibilityReplace (f x) k i

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- If the repaired map kills one point of a block, it kills the entire block. -/
theorem trim_bot_block {a b : Ordinal.{0}} (hab : limitPart a = limitPart b)
    (ha : f (trim m (ofOrd a)) = ⊥) : f (trim m (ofOrd b)) = ⊥ := by
  have hfloor : f (ofOrd (limitPart a)) = ⊥ := by
    apply le_bot_iff.mp
    exact (hf.mono (ofOrd_le_ofOrd.mpr le_self_add)).trans_eq ha
  by_cases hm : m = 0
  · simpa [trim_ofOrd, hm, ← hab] using hfloor
  have he : extVisibilityReplace (ofOrd (limitPart a)) m (min (finitePart b) m) =
      trim m (ofOrd b) := by
    rw [extVisibilityReplace_of_finitePart_lt (by
      rw [finitePart_limitPart]; exact Nat.pos_of_ne_zero hm), limitPart_idem,
      trim_ofOrd, hab]
  rw [← he, hf.comm _ _ _ le_rfl (min_le_right _ _), hfloor,
    extVisibilityReplace_bot]

/-- The repaired function is a full faithful witness at every threshold. -/
theorem witness : Witness (gTop m) (f ∘ trim m) where
  anti := (witness_id m).anti
  vis := (witness_id m).vis
  bot := hf.bot
  mono := hf.mono.comp (trim_mono m)
  clause5 := by
    intro x k hact i hi
    change f (trim m (extVisibilityReplace x k i)) =
      extVisibilityReplace (f (trim m x)) k i
    by_cases hk : k ≤ m
    · rw [trim_evr m x hk hi, hf.comm _ _ _ hk hi]
    · have hz : f (trim m x) = ⊥ := by
        simpa only [Function.comp_apply, gTop_of_gt (not_le.mp hk), le_bot_iff] using hact
      rw [hz, extVisibilityReplace_bot]
      rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
      · exact hf.bot
      · exact hz
      · rw [extVisibilityReplace_ofOrd]
        apply hf.trim_bot_block _ hz
        unfold visibilityReplace
        split_ifs
        · exact (limitPart_limitPart_add_nat _ _).symm
        · rfl

end BoundedMap

/-- Only the low source offsets are used; literal top is also harmless. -/
def Short (m : ℕ) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x = ⊤ ∨ ∃ a : Ordinal.{0}, x = ofOrd a ∧ finitePart a ≤ m

theorem trim_of_short {m : ℕ} {x : ExtOrd} (hx : Short m x) : trim m x = x := by
  rcases hx with rfl | rfl | ⟨a, rfl, ha⟩
  · rfl
  · rfl
  · exact trim_eq ha

/-- The function composite has bounded commutation, even without bottom reflection. -/
theorem bounded_comp {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K) :
    BoundedMap m (ν ∘ σ) where
  bot := by simp only [Function.comp_apply, hσ.bot, hν.bot]
  mono := hν.mono.comp hσ.mono
  comm := by
    intro x k i hk hi
    simp only [Function.comp_apply]
    rw [hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hν.clause5 (σ x) k (by rw [gTop_of_le (hk.trans hmK)]; exact le_top) i hi]

/-- Repair the composite off the row. Every grade-short source is unchanged. -/
theorem comp_read {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      ∀ x, Short m x → τ x = ν (σ x) := by
  refine ⟨(ν ∘ σ) ∘ trim m, (bounded_comp hσ hν hmK).witness, ?_⟩
  intro x hx
  simp only [Function.comp_apply, trim_of_short hx]

/-- A source-short controller locality survives any normalized outer shifter of
at least its grade. The witness is repaired, not the semantic source row. -/
theorem map_capped_locality
    {X : Type*} {grade : X → ℕ} {E p : X → ExtOrd} {c : X}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c) (hcK : grade c ≤ K)
    (hshort : ∀ d, Short (grade c) (E d))
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hν : Witness (gTop K) ν) :
    TransformsTo grade E (fun d => min (ν (p d)) (ν (p c))) := by
  obtain ⟨σ, hσ, _, hread⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  obtain ⟨τ, hτ, hτread⟩ := comp_read hσ hν hcK
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (hmax d), min_top_right, hτread _ (hshort d), hread,
    hν.mono.map_min]

/-- On a source-short scheme, bottom reflection is unnecessary for transport of
respect. This is a structural source hypothesis, not ordinary codedness. -/
theorem map_respects_of_short
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hshort : ∀ c : D.below BJ, ∀ d : D.below (D.cell c.1),
      Short (D.grade c.1) (sem.E c.1 d))
    (hν : Witness (gTop K) ν) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := map_capped_locality
    (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
    (p := fun d => r (CellScheme.below.incl c d))
    (fun d => d.2.2) (hK c) (hshort c)
    (hr.orderly c).symm (hr.locality c) hν
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.FiniteCompositionRepair
section _Consolidated_007

/-! # Finite floor checks for composition repair

Bounded commutation plus a finite block-floor condition constructs a full faithful
witness on any finite source inventory. The witness is the lower envelope of the
completed strip table. This includes source offsets above the controller grade,
where grade-short composition does not apply.

The floor condition is sufficient for this particular table, not a necessary
condition for every possible interpolating witness. Failing it is not a semantic
impossibility certificate. No respect or existence of an extension is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- A killed block floor already forces every low strip slot to bottom. -/
theorem bot_on_strip {a : Ordinal.{0}} (ha : f (ofOrd (limitPart a)) = ⊥)
    {i : ℕ} (hi : i ≤ m) : f (ofOrd (limitPart a + i)) = ⊥ := by
  by_cases hm : m = 0
  · have hi0 : i = 0 := Nat.eq_zero_of_le_zero (hm ▸ hi)
    simpa only [hi0, Nat.cast_zero, add_zero] using ha
  have he := hf.comm (ofOrd (limitPart a)) m i le_rfl hi
  rw [extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_limitPart]; exact Nat.pos_of_ne_zero hm), limitPart_idem,
    ha, extVisibilityReplace_bot] at he
  exact he

/-- Only the original sources need testing: added low strip slots are automatic. -/
theorem floor_check_on_strip (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ s, f (blockFloor x) = ⊥ → f x = ⊥) :
    ∀ x ∈ stripDomain m s, f (blockFloor x) = ⊥ → f x = ⊥ := by
  intro x hx hb
  rcases Finset.mem_union.mp hx with hx | hx
  · exact hfloor x hx hb
  · obtain ⟨y, _, hy⟩ := Finset.mem_biUnion.mp hx
    rcases ExtOrd.cases y with rfl | rfl | ⟨a, rfl⟩
    · simp at hy
    · simp at hy
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hy
      rw [blockFloor_ofOrd, limitPart_limitPart_add_nat] at hb
      exact hf.bot_on_strip hb (by have := Finset.mem_range.mp hi; omega)

/-- On a finite full-strip table, the floor-support check is the missing
higher-threshold obligation. The existing bridge builds the witness explicitly. -/
theorem finite_witness (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ stripDomain m s, f (blockFloor x) = ⊥ → f x = ⊥) :
    Witness (gTop m) (finiteLowerEnvelope (stripDomain m s) f) := by
  let t := stripDomain m s
  have hmono : ∀ a ∈ t, ∀ b ∈ t, a ≤ b → f a ≤ f b :=
    fun _ _ _ _ h => hf.mono h
  have hsupport : FloorSupport t f := by
    intro z hz _ hzb
    exact ⟨blockFloor z, stripDomain_floor_mem hz, le_rfl,
      fun h => hzb (hfloor z hz h)⟩
  have horbit : FiniteShifterWeakOrbit t f (gTop m) := by
    intro x hx k i hi hact
    by_cases hk : k ≤ m
    · exact Or.inr ⟨stripDomain_closed hx hk hi, hf.comm x k i hk hi⟩
    · exact Or.inl (le_bot_iff.mp (hact.trans_eq (gTop_of_gt (not_le.mp hk))))
  have hbridge : FiniteShifterBlockBridge t f (gTop m) := by
    intro x k hact i hi z hz hzx
    by_cases hk : k ≤ m
    · exact Or.inr (fullStrip_bridge m t f
        (fun a ha i hi => stripDomain_fullStrips ha hi) hmono
        (fun a _ k i hk hi => hf.comm a k i hk hi)
        (fun a ha k i hk hi => stripDomain_closed ha hk hi) x hk hi hz hzx)
    · exact bridge_tail_of_floorSupport t f (gTop m) m
        (fun k hk => gTop_of_gt hk) hsupport x k (not_le.mp hk) hact i z hz hzx
  exact ⟨(witness_id m).anti, (witness_id m).vis,
    finiteLowerEnvelope_bot t f (fun y _ hy => hy ▸ hf.bot),
    finiteLowerEnvelope_mono t f,
    fun x k hact i hi => finiteLowerEnvelope_visibility_eq t f (gTop m)
      horbit hbridge x k i hi hact⟩

/-- Every original table value is retained, not just its value below some cap. -/
theorem finite_read (s : Finset ExtOrd) {x : ExtOrd} (hx : x ∈ s) :
    finiteLowerEnvelope (stripDomain m s) f x = f x :=
  finiteLowerEnvelope_source _ _ (fun _ _ _ _ h => hf.mono h) (subset_stripDomain m s hx)

end BoundedMap

/-- Composition on a finite source inventory needs only its completed-table floor
check; no global bottom-reflection hypothesis is needed. -/
theorem comp_read_finite {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd)
    (hfloor : ∀ x ∈ s,
      ν (σ (blockFloor x)) = ⊥ → ν (σ x) = ⊥) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      ∀ x ∈ s, τ x = ν (σ x) := by
  let hf := bounded_comp hσ hν hmK
  exact ⟨finiteLowerEnvelope (stripDomain m s) (ν ∘ σ),
    hf.finite_witness s (hf.floor_check_on_strip s hfloor), fun _ hx => hf.finite_read s hx⟩

/-- Consumer form: an actual normalized controller witness plus the finite
source-floor check gives the transformed locality, at every occurrence. -/
theorem map_capped_read_finite {X : Type*} {grade : X → ℕ}
    {E p : X → ExtOrd} {c : X} {K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c) (hcK : grade c ≤ K)
    (hσ : Witness (gTop (grade c)) σ) (hν : Witness (gTop K) ν)
    (hread : ∀ d, σ (E d) = min (p d) (p c))
    (s : Finset ExtOrd) (hs : ∀ d, E d ∈ s)
    (hfloor : ∀ x ∈ s, ν (σ (blockFloor x)) = ⊥ → ν (σ x) = ⊥) :
    TransformsTo grade E (fun d => min (ν (p d)) (ν (p c))) := by
  obtain ⟨τ, hτ, hr⟩ := comp_read_finite hσ hν hcK s hfloor
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (hmax d), min_top_right, hr _ (hs d), hread, hν.mono.map_min]

section Scheme

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}

/-- Actual normalized local witnesses of an already respecting labelling. The
source-floor values are auxiliary witness data, not new semantic occurrences. -/
structure LocalCharts (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) where
  shift : D.below BJ → ExtOrd → ExtOrd
  witness : ∀ c, Witness (gTop (D.grade c.1)) (shift c)
  read : ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    shift c (sem.E c.1 d) = min (r (CellScheme.below.incl c d)) (r c)

/-- Existence is extracted from the old localities; it is not a new producer assumption. -/
theorem exists_localCharts (hr : RespectsSemanticsBelow sem BJ r) :
    Nonempty (LocalCharts sem BJ r) := by
  have h (c : D.below BJ) : ∃ σ, Witness (gTop (D.grade c.1)) σ ∧
      ∀ d : D.below (D.cell c.1),
        σ (sem.E c.1 d) = min (r (CellScheme.below.incl c d)) (r c) := by
    obtain ⟨σ, hw, _, he⟩ := exists_bounded_exact_capped_witness
      (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
      (p := fun d => r (CellScheme.below.incl c d))
      (fun d => d.2.2) (hr.orderly c).symm (hr.locality c)
    exact ⟨σ, hw, he⟩
  choose σ hw he using h
  exact ⟨⟨σ, hw, he⟩⟩

/-- One implication per actual source occurrence. The repeated source occurrences
remain separately indexed; only the witness construction forms an image set. -/
def LocalCharts.FloorChecks (C : LocalCharts sem BJ r) (ν : ExtOrd → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    ν (C.shift c (blockFloor (sem.E c.1 d))) = ⊥ → ν (C.shift c (sem.E c.1 d)) = ⊥

/-- The finite checks close all locality obligations. Orderliness and the old
availability witnesses transport through monotonicity; rows stay literal. -/
theorem LocalCharts.map_respects (C : LocalCharts sem BJ r)
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hfloor : C.FloorChecks ν) : RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    classical
    let _ := Fintype.ofFinite (D.below (D.cell c.1))
    let s := Finset.univ.image (sem.E c.1)
    apply map_capped_read_finite
      (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
      (p := fun d => r (CellScheme.below.incl c d))
      (fun d => d.2.2) (hK c) (C.witness c) hν (C.read c) s
    · intro d
      exact Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩
    · intro x hx
      obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
      exact hfloor c d
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end Scheme

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.OwnerwiseDecoding
section _Consolidated_008

/-! # Decoding with exceptional owner localities

Orderliness and availability transport uniformly through a bounded witness.
At each owner, a short row admits repaired composition; an exceptional long
row instead supplies its own mapped locality. This does not assume lawfulness
of the whole decoded section, bottom reflection, or a particular catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- Decode uniformly at short owners; consume a separately proved decoded
locality only at exceptional owners. No full decoded lawfulness, global bottom
reflection, or shortness of the inherited long rows is assumed. -/
theorem map_respects_of_short_or_local
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hc : ∀ c : D.below BJ,
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (sem.E c.1 d)) ∨
      TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1)
        (sem.E c.1)
        (fun d => min (ν (r (CellScheme.below.incl c d))) (ν (r c)))) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    rcases hc c with hs | hl
    · exact map_capped_locality
        (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
        (p := fun d => r (CellScheme.below.incl c d))
        (fun d => d.2.2) (hK c) hs (hr.orderly c).symm (hr.locality c) hν
    · exact hl
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.SourceBlockPadding
section _Consolidated_009

/-! # Reserving an initial source block

Left addition by omega shifts finite coded sources by one block. Both the shift
and its partial inverse commute with replacement at every threshold, including
thresholds above the owner's grade. Thus source precomposition uses an actual
witness, not an unrestricted composition principle. Only a construction-owned
row is changed; the semantic rows it respects remain fixed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace SourceBlockPadding

noncomputable def pad : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some α) => ofOrd (Ordinal.omega0 + α)

@[simp] theorem pad_bot : pad ⊥ = ⊥ := rfl
@[simp] theorem pad_top : pad ⊤ = ⊤ := rfl
@[simp] theorem pad_ofOrd (α : Ordinal.{0}) : pad (ofOrd α) = ofOrd (Ordinal.omega0 + α) := rfl

theorem pad_mono : Monotone pad := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact le_top
    · exact ofOrd_le_ofOrd.mpr (add_le_add_right (ofOrd_le_ofOrd.mp hxy) _)

theorem pad_reflects_bottom (x : ExtOrd) (hx : pad x = ⊥) : x = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · exact False.elim (top_ne_bot hx)
  · exact False.elim (ofOrd_ne_bot _ hx)

theorem pad_decomposition (α : Ordinal.{0}) :
    Ordinal.omega0 + α =
      Ordinal.omega0 * (1 + α / Ordinal.omega0) + (finitePart α : ℕ) := by
  rw [mul_add, mul_one, add_assoc]
  exact congrArg (fun z => Ordinal.omega0 + z) (decomposition α).symm

theorem finitePart_pad (α : Ordinal.{0}) : finitePart (Ordinal.omega0 + α) = finitePart α := by
  rw [pad_decomposition, finitePart_code]

theorem limitPart_pad (α : Ordinal.{0}) :
    limitPart (Ordinal.omega0 + α) = Ordinal.omega0 + limitPart α := by
  rw [pad_decomposition, limitPart_code, mul_add, mul_one]
  rfl

/-- Padding commutes with every replacement, with no threshold bound. -/
theorem pad_comm (x : ExtOrd) (k i : ℕ) :
    pad (extVisibilityReplace x k i) = extVisibilityReplace (pad x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · rfl
  · rw [pad_ofOrd, extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd,
      visibilityReplace, visibilityReplace, finitePart_pad]
    split_ifs
    · rw [ordinalReplace, ordinalReplace, pad_ofOrd, limitPart_pad, add_assoc]
    · rfl

theorem pad_step (K : ℕ) : IsStepShifter K pad where
  map_bot := rfl
  mono := pad_mono
  selfVis x k _ hx := by rw [← pad_comm, hx]
  blockwise ξ := by
    refine Or.inl ⟨Ordinal.omega0 + limitPart ξ, ?_, fun i _ => ?_⟩
    · rw [finitePart_pad, finitePart_limitPart]
    · rw [pad_ofOrd, add_assoc]
  bot_blocks ξ ζ _ hx := False.elim (ofOrd_ne_bot _ hx)

open Classical in
noncomputable def unpad : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some α) => if Ordinal.omega0 ≤ α then ofOrd (α - Ordinal.omega0) else ⊥

@[simp] theorem unpad_bot : unpad ⊥ = ⊥ := rfl
@[simp] theorem unpad_top : unpad ⊤ = ⊤ := rfl

open Classical in
theorem unpad_ofOrd (α : Ordinal.{0}) :
    unpad (ofOrd α) = if Ordinal.omega0 ≤ α then ofOrd (α - Ordinal.omega0) else ⊥ := rfl

theorem unpad_pad (x : ExtOrd) : unpad (pad x) = x := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · rfl
  · rw [pad_ofOrd, unpad_ofOrd, ite_eq_left le_self_add, Ordinal.add_sub_cancel]

theorem unpad_mono : Monotone unpad := by
  classical
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact le_top
    · rw [unpad_ofOrd, unpad_ofOrd]
      by_cases hα : Ordinal.omega0 ≤ α
      · have hβ := hα.trans (ofOrd_le_ofOrd.mp hxy)
        rw [ite_eq_left hα, ite_eq_left hβ]
        exact ofOrd_le_ofOrd.mpr (Ordinal.sub_le.mpr
          ((ofOrd_le_ofOrd.mp hxy).trans_eq (Ordinal.add_sub_cancel_of_le hβ).symm))
      · rw [ite_eq_right hα]; exact bot_le

/-- The erased first block is a whole block, so the inverse also commutes at
thresholds above the eventual owner grade. -/
theorem unpad_comm (x : ExtOrd) (k i : ℕ) :
    unpad (extVisibilityReplace x k i) = extVisibilityReplace (unpad x) k i := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · rfl
  · by_cases hα : Ordinal.omega0 ≤ α
    · have hrep : ofOrd α = pad (ofOrd (α - Ordinal.omega0)) := by
        rw [pad_ofOrd, Ordinal.add_sub_cancel_of_le hα]
      rw [hrep, ← pad_comm, unpad_pad, unpad_pad]
    · have hlt := not_le.mp hα
      obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hlt
      have hf := finitePart_natCast n
      have hl := limitPart_natCast n
      rw [unpad_ofOrd, ite_eq_right hα, extVisibilityReplace_bot,
        extVisibilityReplace_ofOrd, visibilityReplace]
      split_ifs
      · rw [ordinalReplace, hl, zero_add, unpad_ofOrd,
          ite_eq_right (not_le.mpr (Ordinal.natCast_lt_omega0 i))]
      · rw [unpad_ofOrd, ite_eq_right hα]

/-- A direct source change for an arbitrary faithful witness; no composition
closure assumption and no restriction on the suppressor are needed. -/
theorem witness_precompose_unpad {g : ℕ → ExtOrd} {τ : ExtOrd → ExtOrd}
    (hτ : Witness g τ) : Witness g (fun x => τ (unpad x)) where
  anti := hτ.anti
  vis := hτ.vis
  bot := hτ.bot
  mono := hτ.mono.comp unpad_mono
  clause5 x k hx i hi := by rw [unpad_comm]; exact hτ.clause5 _ k hx i hi

theorem transforms_padded_source {D : Type*} {grade : D → ℕ} {E q : D → ExtOrd}
    (h : TransformsTo grade E q) : TransformsTo grade (fun d => pad (E d)) q := by
  obtain ⟨g, τ, ha, hv, hb, hm, hc, he⟩ := h
  apply (witness_precompose_unpad (⟨ha, hv, hb, hm, hc⟩ : Witness g τ)).transformsTo
  intro d
  simpa only [unpad_pad] using he d

/-- Precomposition in the opposite direction also uses unguarded commutation,
so padding neither gains nor loses faithful target labellings. -/
theorem transforms_padded_source_iff {D : Type*} {grade : D → ℕ} {E q : D → ExtOrd} :
    TransformsTo grade (fun d => pad (E d)) q ↔ TransformsTo grade E q := by
  refine ⟨?_, transforms_padded_source⟩
  rintro ⟨g, τ, ha, hv, hb, hm, hc, he⟩
  refine ⟨g, fun x => τ (pad x), ha, hv, hb, hm.comp pad_mono, ?_, he⟩
  intro x k hx i hi
  change τ (pad (extVisibilityReplace x k i)) = extVisibilityReplace (τ (pad x)) k i
  rw [pad_comm]
  exact hc _ k hx i hi

/-- Padding one respecting row preserves its incoming localities and availability,
with the underlying semantics unchanged. -/
theorem pad_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd} {K : ℕ}
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) :
    RespectsSemanticsBelow sem BJ (fun d => pad (r d)) :=
  hr.map_bottom_reflecting hK (pad_step K) pad_reflects_bottom

/-- Finite coded blocks move by exactly one; offsets and owner-grade coding stay fixed. -/
theorem pad_code (b j : ℕ) : pad (ofOrd (Ordinal.omega0 * b + j)) =
    ofOrd (Ordinal.omega0 * (b + 1 : ℕ) + j) := by
  rw [pad_ofOrd, ← add_assoc]
  congr 2
  rw [show b + 1 = 1 + b by omega, Nat.cast_add, Nat.cast_one, mul_add, mul_one]

theorem pad_coded {K : ℕ} {x : ExtOrd} (hx : IsCodedLabel K x) : IsCodedLabel K (pad x) := by
  rcases hx with rfl | ⟨b, j, hj, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨b + 1, j, hj, pad_code b j⟩

end SourceBlockPadding

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.SourceCode
section _Consolidated_010

/-! # A shared finite source code at arbitrary bounded grades

Every lawful finite profile has a coded profile respecting the unchanged
semantics, with exact decoding and a direct outgoing faithful witness.
The codebook may contain additional values, so different profiles and
their restrictions can share it. Literal top receives a proper cap code.

Incoming locality uses `coded_locality_S` and the Cap Lemma, never general
transitivity. This constructs source profiles over existing lower domains,
not new controllers or the cross-localities between added rows. Decoding
an arbitrary lawful coded labelling is not asserted to preserve respect.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SourceCode

open AmalgamationPlan Transform Value ExtOrd

/-- All proper values that must decode exactly are listed in the codebook. -/
def Supported (S : Finset Ordinal.{0}) (x : ExtOrd) : Prop :=
  ∀ v, x = ofOrd v → v ∈ S

theorem supported_bot (S : Finset Ordinal.{0}) : Supported S ⊥ := by
  intro v h
  exact False.elim ((ofOrd_ne_bot v) h.symm)

theorem supported_top (S : Finset Ordinal.{0}) : Supported S ⊤ := by
  intro v h
  exact False.elim ((ofOrd_ne_top v) h.symm)

theorem Supported.min {S : Finset Ordinal.{0}} {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) : Supported S (min x y) := by
  rcases le_total x y with h | h
  · rwa [min_eq_left h]
  · rwa [min_eq_right h]

theorem Supported.keyed {S : Finset Ordinal.{0}} {x : ExtOrd}
    (h : Supported S x) (K : ℕ) : Keyed K S x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact keyed_bot _ _
  · exact keyed_top _ _
  · exact keyed_of_mem _ _ (h v rfl)

theorem supported_primRange {X : Type*} [Fintype X] (p : X → ExtOrd) (d : X) :
    Supported (primRange p) (p d) := fun _ hv => mem_primRange_of_eq hv

/-- One common codebook and grade bound; top is coded in the fresh cap block. -/
noncomputable def encode (K : ℕ) (S : Finset Ordinal.{0}) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (capCode K S)
  | some (some v) => ofOrd (code K S v)

theorem encode_eq_cap (K : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) :
    encode K S x = min (encT K S x) (ofOrd (capCode K S)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (min_eq_left bot_le).symm
  · exact (min_eq_right le_top).symm
  · exact (min_eq_left (ofOrd_le_ofOrd.mpr (code_le_capCode K S v))).symm

theorem encode_coded (K : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) :
    IsCodedLabel K (encode K S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact Or.inl rfl
  · exact capCode_isCoded _ _
  · exact code_isCoded _ _ _

theorem encode_selfVis (K : ℕ) (S : Finset Ordinal.{0}) {k : ℕ} (hk : k ≤ K)
    {x : ExtOrd} (hx : SelfVis k x) : SelfVis k (encode K S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact selfVis_bot _
  · exact (capCode_selfVis _ _).mono hk
  · exact code_selfVis _ _ (selfVis_ofOrd_iff.mp hx) hk

theorem encode_le (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) (hxy : x ≤ y) :
    encode K S x ≤ encode K S y := by
  rw [encode_eq_cap, encode_eq_cap]
  exact min_le_min (encT_le_keyed _ _ (hx.keyed K) (hy.keyed K) hxy) le_rfl

theorem encode_min (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) :
    encode K S (min x y) = min (encode K S x) (encode K S y) := by
  rw [encode_eq_cap, encode_eq_cap, encode_eq_cap,
    encT_min_keyed _ _ (hx.keyed K) (hy.keyed K), min_min_min_comm, min_self]

/-- The decoder reads every supported label literally, including top. -/
theorem decode_encode (K : ℕ) (S : Finset Ordinal.{0}) {x : ExtOrd}
    (hx : Supported S x) : shift K S ⊤ (encode K S x) = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact shift_bot _ _ _
  · exact shift_capCode _ _ _
  · exact shift_code _ _ _ (hx v rfl)

theorem encode_eq_iff (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) : encode K S x = encode K S y ↔ x = y := by
  constructor
  · intro h
    have he := congrArg (shift K S ⊤) h
    rwa [decode_encode K S hx, decode_encode K S hy] at he
  · exact congrArg (encode K S)

/-- Cap agreement is transported in both directions when the same codebook
contains the input values and the cap; no cap visibility is needed here. -/
theorem cap_agreement_iff (K : ℕ) (S : Finset Ordinal.{0}) {x y γ : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) (hγ : Supported S γ) :
    min (encode K S x) (encode K S γ) = min (encode K S y) (encode K S γ) ↔
      min x γ = min y γ := by
  rw [← encode_min K S hx hγ, ← encode_min K S hy hγ]
  exact encode_eq_iff K S (hx.min hγ) (hy.min hγ)

/-- A direct outgoing witness for the whole coded profile. This does not
compose an incoming witness with a decoder. -/
theorem outgoing {X : Type*} (grade : X → ℕ) (p : X → ExtOrd) (K : ℕ)
    (S : Finset Ordinal.{0}) (hK : ∀ d, grade d ≤ K) (hS : ∀ d, Supported S (p d))
    {ρ : ExtOrd} (hρ : SelfVis K ρ) :
    TransformsTo grade (fun d => encode K S (p d)) (fun d => min (p d) ρ) := by
  have h := transformsTo_of_shift K S ⊤ grade (extVisibilityReplace_top _ _)
    (fun _ _ => le_top) (fun d => encode K S (p d)) hρ
  convert h using 1
  funext d
  rw [ite_eq_left (hK d), decode_encode K S (hS d)]

section Semantics

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ} {p : D.below BJ → ExtOrd}

/-- The coded profile respects every unchanged inherited row. The codebook
may contain other profiles' values; only inclusion of this one's is required. -/
theorem respectsBelow (K : ℕ) (S : Finset Ordinal.{0}) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) (hS : ∀ d, Supported S (p d)) :
    RespectsSemanticsBelow sem BJ (fun d => encode K S (p d)) where
  orderly d := (encode_selfVis K S (d.2.2.trans hK) (hp.orderly d).symm).symm
  locality c := by
    let _ : Fintype (D.below (D.cell c.1)) := Fintype.ofFinite _
    have he := coded_locality_S (fun d : D.below (D.cell c.1) => D.grade d.1)
      (sem.E c.1) (fun d => p (CellScheme.below.incl c d)) ⟨c.1, GradedLe.refl _⟩
      (fun d => d.2.2) (fun d => (hp.orderly _).symm) (hp.locality c)
      (c.2.2.trans hK) S
      (fun d => keyed_min _ _ ((hS (CellScheme.below.incl c d)).keyed K) ((hS c).keyed K))
    rw [show CellScheme.below.incl c ⟨c.1, GradedLe.refl _⟩ = c from rfl] at he
    have ht := he.cap (fun d => (d.2.2.trans c.2.2).trans hK) (capCode_selfVis K S)
    convert ht using 1
    funext d
    rw [encode_eq_cap, encode_eq_cap,
      encT_min_keyed _ _ ((hS (CellScheme.below.incl c d)).keyed K) ((hS c).keyed K),
      min_min_min_comm, min_self]
  availability d e hs hg := by
    obtain ⟨f, hf, hle⟩ := hp.availability d e hs hg
    exact ⟨f, hf, encode_le K S (hS d) (hS f) hle⟩

/-- Restriction uses the same global codebook, not a renumbered local one.
The actual lower-domain inclusion keeps every occurrence. -/
theorem restrict_respects (K : ℕ) (S : Finset Ordinal.{0}) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) (hS : ∀ d, Supported S (p d))
    (h : GradedLe CI BJ) :
    RespectsSemanticsBelow sem CI (fun d => encode K S (p (CellScheme.below.mono h d))) :=
  (respectsBelow K S hK hp hS).mono h

/-- A finite source profile exists over every lawful lower-domain labelling.
Incoming respect, finite coding and literal outgoing decoding are
constructed, not fields assumed of a prospective enlargement. -/
theorem exists_source [Fintype (D.below BJ)] (K : ℕ) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ q : D.below BJ → ExtOrd,
      RespectsSemanticsBelow sem BJ q ∧ (∀ d, IsCodedLabel K (q d)) ∧
      (∀ d, shift K (primRange p) ⊤ (q d) = p d) ∧
      ∀ ρ, SelfVis K ρ →
        TransformsTo (fun d : D.below BJ => D.grade d.1) q (fun d => min (p d) ρ) := by
  refine ⟨fun d => encode K (primRange p) (p d),
    respectsBelow K _ hK hp (supported_primRange p), fun d => encode_coded K _ _,
    fun d => decode_encode K _ (supported_primRange p d), ?_⟩
  intro ρ hρ
  exact outgoing _ p K _ (fun d => d.2.2.trans hK) (supported_primRange p) hρ

end Semantics

end VaughtConjecture.Knight.SourceCode

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.HighGradeExtension
section _Consolidated_011

/-! # A full-scope row above an arbitrary retained grade bound

Rows through grade `k` are retained literally. One full-scope cell of a
strictly higher grade receives a lawful source profile on the retained
part and a visible diagonal; every other higher row is mute. The retained
semantics may already contain non-mute higher-grade controllers.

The construction changes rows on an existing carrier. It neither adds a
point nor supplies the missing proper mixed scopes of a point extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

structure Data (D : CellScheme A) (k : ℕ) where
  base : Semantics D
  high : Cell D
  above : k < D.grade high
  full : D.scope high = A
  profile : D.below (A, k) → ExtOrd
  lawful : RespectsSemanticsBelow base (A, k) profile
  diagonal : ExtOrd
  visible : SelfVis (D.grade high) diagonal

namespace Data

variable (F : Data D k) {BJ : Finset ι × ℕ}

def oldCell (d : Cell D) (hd : D.grade d ≤ k) : D.below (A, k) :=
  ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩

def display (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ k then F.profile (oldCell d hd) else
    if d = F.high then F.diagonal else ⊥

theorem display_old (d : Cell D) (hd : D.grade d ≤ k) :
    F.display d = F.profile (oldCell d hd) := by simp only [display, hd, ↓reduceDIte]

theorem display_high : F.display F.high = F.diagonal := by
  simp only [display, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte]

theorem display_other (d : Cell D) (hd : ¬D.grade d ≤ k) (hne : d ≠ F.high) :
    F.display d = ⊥ := by simp only [display, hd, hne, ↓reduceDIte, ↓reduceIte]

theorem display_visible (d : Cell D) : SelfVis (D.grade d) (F.display d) := by
  by_cases hd : D.grade d ≤ k
  · rw [F.display_old d hd]
    exact (F.lawful.orderly _).symm
  · by_cases he : d = F.high
    · subst d
      rw [F.display_high]
      exact F.visible
    · rw [F.display_other d hd he]
      exact selfVis_bot _

def rows : Semantics D where
  E c d := if D.grade c ≤ k then F.base.E c d else
    if c = F.high then F.display d.1 else ⊥
  orderly c d := by
    split_ifs with hc he
    · exact F.base.orderly c d
    · exact (F.display_visible d.1).symm
    · exact (selfVis_bot _).symm

theorem row_old {c : Cell D} (hc : D.grade c ≤ k) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceIte]

theorem row_high (d : D.below (D.cell F.high)) : F.rows.E F.high d = F.display d.1 := by
  simp only [rows, not_le_of_gt F.above, ↓reduceIte]

theorem rows_high : F.rows.E F.high = fun d => F.display d.1 := funext F.row_high

theorem row_mute {c : Cell D} (hc : ¬D.grade c ≤ k) (he : c ≠ F.high)
    (d : D.below (D.cell c)) : F.rows.E c d = ⊥ := by
  simp only [rows, hc, he, ↓reduceIte]

theorem old_respects_iff (hJ : BJ.2 ≤ k) {p : D.below BJ → ExtOrd} :
    RespectsSemanticsBelow F.rows BJ p ↔ RespectsSemanticsBelow F.base BJ p := by
  constructor <;> intro hp <;> refine ⟨hp.orderly, ?_, hp.availability⟩
  · intro c
    simpa only [F.row_old (c.2.2.trans hJ)] using hp.locality c
  · intro c
    rw [F.row_old (c.2.2.trans hJ)]
    exact hp.locality c

theorem high_index {e : Cell D} (hs : D.scope F.high ⊆ D.scope e)
    (hg : D.grade F.high = D.grade e) : D.cell F.high = D.cell e := by
  apply Prod.ext
  · apply Finset.Subset.antisymm hs
    rw [F.full]
    exact D.isPlan.subset_of_mem (D.scope_mem_plan e)
  · exact hg

/-- Every locality and availability of the constructed rows follows from
old consistency and the lawful old profile, including its higher grades. -/
theorem consistent (hb : F.base.IsConsistent) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.grade c ≤ k
  · apply (F.old_respects_iff hc).mpr
    simpa only [F.row_old hc] using hb c
  refine ⟨F.rows.orderly c, ?_, ?_⟩
  · intro d
    by_cases he : c = F.high
    · subst c
      by_cases hd : D.grade d.1 ≤ k
      · have ht := F.lawful.locality (oldCell d.1 hd)
        have hlow (e : D.below (D.cell d.1)) : D.grade e.1 ≤ k := e.2.2.trans hd
        simpa only [F.row_old hd, F.rows_high, F.display_old d.1 hd,
          F.display_old _ (hlow _),
          CellScheme.below.incl, oldCell] using ht
      · by_cases hdhi : d.1 = F.high
        · rcases d with ⟨d, hdle⟩
          dsimp only at hdhi
          subst d
          have ht := (TransformsTo.refl
            (grade := fun e : D.below (D.cell F.high) => D.grade e.1)
            (F.rows.E F.high)).cap (fun e => e.2.2) F.visible
          simpa only [F.rows_high, F.display_high, CellScheme.below.incl] using ht
        · simpa only [F.rows_high, F.display_other d.1 hd hdhi, min_bot_right] using
            (TransformsTo.to_bot (grade := fun e : D.below (D.cell d.1) => D.grade e.1)
              (F.rows.E d.1))
    · simpa only [rows, hc, he, ↓reduceIte, min_bot_right] using
        (TransformsTo.to_bot (grade := fun e : D.below (D.cell d.1) => D.grade e.1)
          (F.rows.E d.1))
  · intro d e hs hg
    by_cases he : c = F.high
    · subst c
      by_cases hd : D.grade d.1 ≤ k
      · have he : D.grade e.1 ≤ k := hg ▸ hd
        obtain ⟨f, hf, hv⟩ := F.lawful.availability
          (oldCell d.1 hd) (oldCell e.1 he) hs hg
        have hfb : GradedLe (D.cell f.1) (D.cell F.high) := by rw [hf]; exact e.2
        refine ⟨⟨f.1, hfb⟩, hf, ?_⟩
        simpa only [F.rows_high, F.display_old d.1 hd, F.display_old f.1 f.2.2,
          show oldCell f.1 f.2.2 = f from Subtype.ext rfl] using hv
      · by_cases hdhi : d.1 = F.high
        · refine ⟨d, ?_, le_rfl⟩
          rw [hdhi]
          exact F.high_index (by simpa only [hdhi] using hs) (by simpa only [hdhi] using hg)
        · refine ⟨e, rfl, ?_⟩
          rw [F.row_high, F.display_other d.1 hd hdhi]
          exact bot_le
    · exact ⟨e, rfl, by simp only [F.row_mute hc he, le_refl]⟩

theorem mute_label {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows BJ p) (c : D.below BJ)
    (hc : ¬D.grade c.1 ≤ k) (hne : c.1 ≠ F.high) : p c = ⊥ := by
  rcases c with ⟨c, hcBJ⟩
  obtain ⟨g, σ, _, _, hbot, _, _, he⟩ := hp.locality ⟨c, hcBJ⟩
  have hh := he ⟨c, GradedLe.refl _⟩
  change min (p ⟨c, hcBJ⟩) (p ⟨c, hcBJ⟩) =
    min (σ (F.rows.E c ⟨c, GradedLe.refl _⟩)) (g (D.grade c)) at hh
  simpa only [rows, hc, hne, ↓reduceIte, hbot, min_bot_left, min_self] using hh

end Data

end VaughtConjecture.Knight.HighGradeExtension

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.HighGradeLifting
section _Consolidated_012

/-! # Unrestricted lifting across a fresh higher grade

Lift the retained part by its bountifulness. At the new controller keep
the prescribed value if present, and otherwise cap its actual ambient
value at the original cap. Its locality follows by the Cap Lemma. No
separated-source, uniqueness, selected-label, or whole-ambient hypothesis
is imposed on the lower-grade semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension.Data

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
  (F : Data D k) {BJ CI : Finset ι × ℕ}

def cut (BJ : Finset ι × ℕ) (k : ℕ) : Finset ι × ℕ := (BJ.1, min BJ.2 k)

omit [DecidableEq ι] in
theorem cut_le : GradedLe (cut BJ k) BJ := ⟨Finset.Subset.refl _, min_le_left _ _⟩

omit [DecidableEq ι] in
theorem cut_mono (h : GradedLe CI BJ) : GradedLe (cut CI k) (cut BJ k) :=
  ⟨h.1, min_le_min h.2 le_rfl⟩

theorem cut_mem (hk : 1 ≤ k) (h : BJ ∈ Plan.gradedPlan D.plan) :
    cut BJ k ∈ Plan.gradedPlan D.plan := by
  obtain ⟨hB, hJ, hcard⟩ := Plan.mem_gradedPlan.mp h
  exact Plan.mem_gradedPlan.mpr ⟨hB, lt_min hJ (Nat.lt_of_lt_of_le (by decide) hk),
    (min_le_left _ _).trans hcard⟩

theorem respects_of {r : D.below (cut BJ k) → ExtOrd} {q : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.base (cut BJ k) r)
    (hread : ∀ d : D.below BJ, ∀ hd : D.grade d.1 ≤ k,
      q d = r ⟨d.1, d.2.1, le_min d.2.2 hd⟩)
    (hvis : ∀ d, SelfVis (D.grade d.1) (q d))
    (hmute : ∀ d, ¬D.grade d.1 ≤ k → d.1 ≠ F.high → q d = ⊥)
    (hhigh : ∀ c : D.below BJ, c.1 = F.high →
      TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1) (F.rows.E c.1)
        (fun d => min (q (CellScheme.below.incl c d)) (q c))) :
    RespectsSemanticsBelow F.rows BJ q where
  orderly d := (hvis d).symm
  locality c := by
    by_cases hc : D.grade c.1 ≤ k
    · rw [F.row_old hc]
      have ht := hr.locality ⟨c.1, c.2.1, le_min c.2.2 hc⟩
      convert ht using 1
      funext d
      rw [hread c hc, hread (CellScheme.below.incl c d) (d.2.2.trans hc)]
      rfl
    · by_cases he : c.1 = F.high
      · exact hhigh c he
      · simpa only [hmute c hc he, min_bot_right] using
          (TransformsTo.to_bot (grade := fun d : D.below (D.cell c.1) => D.grade d.1)
            (F.rows.E c.1))
  availability d e hs hg := by
    by_cases hd : D.grade d.1 ≤ k
    · have he : D.grade e.1 ≤ k := hg ▸ hd
      obtain ⟨f, hf, hv⟩ := hr.availability
        ⟨d.1, d.2.1, le_min d.2.2 hd⟩ ⟨e.1, e.2.1, le_min e.2.2 he⟩ hs hg
      have hfb : GradedLe (D.cell f.1) BJ := f.2.trans cut_le
      have hfk : D.grade f.1 ≤ k := f.2.2.trans (min_le_right _ _)
      refine ⟨⟨f.1, hfb⟩, hf, ?_⟩
      rw [hread d hd, hread ⟨f.1, hfb⟩ hfk]
      exact hv
    · by_cases he : d.1 = F.high
      · refine ⟨d, ?_, le_rfl⟩
        rw [he]
        exact F.high_index (by simpa only [he] using hs) (by simpa only [he] using hg)
      · exact ⟨e, rfl, by rw [hmute d hd he]; exact bot_le⟩

def fill (r : D.below (cut BJ k) → ExtOrd) (η : ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : D.grade d.1 ≤ k then r ⟨d.1, d.2.1, le_min d.2.2 hd⟩ else
    if d.1 = F.high then η else ⊥

theorem fill_old {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (d : D.below BJ) (hd : D.grade d.1 ≤ k) :
    F.fill r η d = r ⟨d.1, d.2.1, le_min d.2.2 hd⟩ := by
  simp only [fill, hd, ↓reduceDIte]

theorem fill_high {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (hc : GradedLe (D.cell F.high) BJ) : F.fill r η ⟨F.high, hc⟩ = η := by
  simp only [fill, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte]

theorem fill_mute {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (d : D.below BJ) (hd : ¬D.grade d.1 ≤ k) (he : d.1 ≠ F.high) :
    F.fill r η d = ⊥ := by simp only [fill, hd, he, ↓reduceDIte, ↓reduceIte]

private theorem base_lift (hb : F.base.IsBountiful)
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan)
    (h : GradedLe CI BJ) (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow F.base CI p) (hq : RespectsSemanticsBelow F.base BJ q)
    (hγ : SelfVis BJ.2 γ)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ out, RespectsSemanticsBelow F.base BJ out ∧
      (∀ d, min (out d) γ = min (q d) γ) ∧
      ∀ d, out (CellScheme.below.mono h d) = p d := by
  by_cases he : CI = BJ
  · subst BJ
    exact ⟨p, hp, fun d => (hag d).symm, fun _ => rfl⟩
  · exact hb CI BJ hCI hBJ h he p q γ hp hq hγ hag

private theorem below_eta (d : D.below BJ) (hd : GradedLe (D.cell d.1) BJ) :
    (⟨d.1, hd⟩ : D.below BJ) = d := Subtype.ext rfl

/-- Whole-scheme bountifulness follows from the old bountifulness. The
new grade is above the retained bound, while its scope is the whole carrier. -/
theorem bountiful (hk : 1 ≤ k) (hb : F.base.IsBountiful) : F.rows.IsBountiful := by
  classical
  intro CI BJ hCI hBJ hle _ p q γ hp hq hγ hag
  let i : GradedLe (cut CI k) CI := cut_le
  let j : GradedLe (cut BJ k) BJ := cut_le
  let ij : GradedLe (cut CI k) (cut BJ k) := cut_mono hle
  have hp1 := (F.old_respects_iff (min_le_right _ _)).mp (hp.mono i)
  have hq1 := (F.old_respects_iff (min_le_right _ _)).mp (hq.mono j)
  have hγJ : SelfVis BJ.2 γ := hγ
  obtain ⟨r, hr, hcap, hpres⟩ := F.base_lift hb (cut_mem hk hCI) (cut_mem hk hBJ) ij
    _ _ γ hp1 hq1 (hγJ.mono (min_le_left _ _))
      (fun d => hag (CellScheme.below.mono i d))
  let η : ExtOrd := if hi : GradedLe (D.cell F.high) CI then p ⟨F.high, hi⟩
    else if hj : GradedLe (D.cell F.high) BJ then min (q ⟨F.high, hj⟩) γ else ⊥
  let out := F.fill r η
  have ηvis : SelfVis (D.grade F.high) η := by
    dsimp only [η]
    split_ifs with hi hj
    · exact (hp.orderly ⟨F.high, hi⟩).symm
    · exact selfVis_min (hq.orderly ⟨F.high, hj⟩).symm (hγJ.mono hj.2)
    · exact selfVis_bot _
  have outcap (d : D.below BJ) : min (out d) γ = min (q d) γ := by
    by_cases hd : D.grade d.1 ≤ k
    · have ht := hcap ⟨d.1, d.2.1, le_min d.2.2 hd⟩
      simpa only [out, fill, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using ht
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdBJ⟩
        dsimp only at he
        subst d
        rw [show out ⟨F.high, hdBJ⟩ = η from F.fill_high hdBJ]
        dsimp only [η]
        by_cases hi : GradedLe (D.cell F.high) CI
        · rw [dite_eq_left hi]
          simpa only [CellScheme.below.mono, below_eta] using (hag ⟨F.high, hi⟩).symm
        · rw [dite_eq_right hi, dite_eq_left hdBJ]
          simp only [min_assoc, min_self]
      · simp only [out, F.fill_mute d hd he, F.mute_label hq d hd he]
  have outpres (d : D.below CI) : out (CellScheme.below.mono hle d) = p d := by
    by_cases hd : D.grade d.1 ≤ k
    · have ht := hpres ⟨d.1, d.2.1, le_min d.2.2 hd⟩
      simpa only [out, fill, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using ht
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdCI⟩
        dsimp only at he
        subst d
        change F.fill r η ⟨F.high, hdCI.trans hle⟩ = _
        rw [F.fill_high]
        exact dite_eq_left hdCI
      · simp only [out, fill, CellScheme.below.mono, hd, he, ↓reduceDIte, ↓reduceIte,
          F.mute_label hp d hd he]
  refine ⟨out, ?_, outcap, outpres⟩
  apply F.respects_of hr (fun d hd => F.fill_old d hd)
  · intro d
    by_cases hd : D.grade d.1 ≤ k
    · simpa only [fill, hd, ↓reduceDIte] using
        (hr.orderly ⟨d.1, d.2.1, le_min d.2.2 hd⟩).symm
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdBJ⟩
        dsimp only at he
        subst d
        simpa only [fill, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte] using ηvis
      · simpa only [fill, hd, he, ↓reduceDIte, ↓reduceIte] using selfVis_bot (D.grade d.1)
  · exact fun d hd he => F.fill_mute d hd he
  · rintro ⟨c, hcBJ⟩ he
    dsimp only at he
    subst c
    by_cases hi : GradedLe (D.cell F.high) CI
    · have read (e : D.below (D.cell F.high)) :
          out ⟨e.1, e.2.trans hcBJ⟩ = p ⟨e.1, e.2.trans hi⟩ := outpres ⟨e.1, e.2.trans hi⟩
      have readc : out ⟨F.high, hcBJ⟩ = p ⟨F.high, hi⟩ := outpres ⟨F.high, hi⟩
      convert hp.locality ⟨F.high, hi⟩ using 1
      funext e
      change min (out ⟨e.1, e.2.trans hcBJ⟩) (out ⟨F.high, hcBJ⟩) = _
      rw [read e, readc]
      rfl
    · have readc : out ⟨F.high, hcBJ⟩ = min (q ⟨F.high, hcBJ⟩) γ := by
        rw [show out ⟨F.high, hcBJ⟩ = η from F.fill_high hcBJ]
        simp only [η, dite_eq_right hi, dite_eq_left hcBJ]
      have ht := (hq.locality ⟨F.high, hcBJ⟩).cap (fun e => e.2.2) (hγJ.mono hcBJ.2)
      convert ht using 1
      funext e
      change min (out ⟨e.1, e.2.trans hcBJ⟩) (out ⟨F.high, hcBJ⟩) = _
      rw [readc]
      calc
        _ = min (min (out ⟨e.1, e.2.trans hcBJ⟩) γ) (q ⟨F.high, hcBJ⟩) := by ac_rfl
        _ = min (min (q ⟨e.1, e.2.trans hcBJ⟩) γ) (q ⟨F.high, hcBJ⟩) :=
          congrArg (fun x => min x (q ⟨F.high, hcBJ⟩)) (outcap ⟨e.1, e.2.trans hcBJ⟩)
        _ = _ := by dsimp only [CellScheme.below.incl]; ac_rfl

end VaughtConjecture.Knight.HighGradeExtension.Data

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.HighGradeSource
section _Consolidated_013

/-! # Choosing a coded higher row for an arbitrary lawful retained labelling

The source is constructed from the retained labels and a separately chosen
self-visible high label. It respects the old rows by fixed-key recoding,
and a direct decoder witnesses the selected section. No general faithful
composition, domination, or equality among the prescribed labels is used.

Together with `Data.bountiful`, this supplies both a selected positive
section and unrestricted bountifulness on the resulting fixed rows. It
does not require arbitrary later capped lifts to keep that positive demand.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
  (base : Semantics D) (h : Cell D) (hh : k < D.grade h) (hfull : D.scope h = A)
  (p : D.below (A, k) → ExtOrd) (hp : RespectsSemanticsBelow base (A, k) p)
  (N : ExtOrd) (hN : SelfVis (D.grade h) N)

noncomputable def sourceValues : Finset Ordinal := by
  let _ : Fintype (D.below (A, k)) := Fintype.ofFinite _
  exact primRange p ∪ primRange (fun _ : Unit => N)

theorem supported_old (d : D.below (A, k)) : SourceCode.Supported (sourceValues p N) (p d) := by
  let _ : Fintype (D.below (A, k)) := Fintype.ofFinite _
  intro v hv
  exact Finset.mem_union_left _ (mem_primRange_of_eq hv)

theorem supported_new : SourceCode.Supported (sourceValues p N) N := by
  intro v hv
  apply Finset.mem_union_right
  exact mem_primRange_of_eq (target := fun _ : Unit => N) (d := ()) hv

/-- The new high row is selected jointly with its selected labelling. -/
noncomputable def adapted : Data D k where
  base := base
  high := h
  above := hh
  full := hfull
  profile d := SourceCode.encode (D.grade h) (sourceValues p N) (p d)
  lawful := SourceCode.respectsBelow (D.grade h) (sourceValues p N) hh.le hp
    (supported_old p N)
  diagonal := SourceCode.encode (D.grade h) (sourceValues p N) N
  visible := SourceCode.encode_selfVis _ _ le_rfl hN

def selected (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ k then p (Data.oldCell d hd) else if d = h then N else ⊥

theorem selected_old (d : Cell D) (hd : D.grade d ≤ k) :
    selected h p N d = p (Data.oldCell d hd) := by simp only [selected, hd, ↓reduceDIte]

include hh in
theorem selected_high : selected h p N h = N := by
  simp only [selected, not_le_of_gt hh, ↓reduceDIte, ↓reduceIte]

theorem selected_other (d : Cell D) (hd : ¬D.grade d ≤ k) (he : d ≠ h) :
    selected h p N d = ⊥ := by simp only [selected, hd, he, ↓reduceDIte, ↓reduceIte]

include hh in
theorem selected_supported (d : Cell D) :
    SourceCode.Supported (sourceValues p N) (selected h p N d) := by
  by_cases hd : D.grade d ≤ k
  · rw [selected_old h p N d hd]
    exact supported_old p N _
  · by_cases he : d = h
    · subst d
      rw [selected_high h hh p N]
      exact supported_new p N
    · rw [selected_other h p N d hd he]
      exact SourceCode.supported_bot _

include hh hp hN in
theorem selected_visible (d : Cell D) : SelfVis (D.grade d) (selected h p N d) := by
  by_cases hd : D.grade d ≤ k
  · rw [selected_old h p N d hd]
    exact (hp.orderly _).symm
  · by_cases he : d = h
    · subst d
      rw [selected_high h hh p N]
      exact hN
    · rw [selected_other h p N d hd he]
      exact selfVis_bot _

theorem source_read (d : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d =
      SourceCode.encode (D.grade h) (sourceValues p N) (selected h p N d.1) := by
  simp only [Data.rows, adapted, not_le_of_gt hh, ↓reduceIte]
  by_cases hd : D.grade d.1 ≤ k
  · simp only [Data.display, selected, hd, ↓reduceDIte]
  · by_cases he : d.1 = h
    · simp only [Data.display, selected, he, not_le_of_gt hh, ↓reduceDIte, ↓reduceIte]
    · simp only [Data.display, selected, hd, he, ↓reduceDIte, ↓reduceIte,
        SourceCode.encode]

/-- The new row has exactly the equalities of the selected labels on its
actual occurrences. In particular, retained positive highs are not muted. -/
theorem source_eq_iff (d e : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d =
        (adapted base h hh hfull p hp N hN).rows.E h e ↔
      selected h p N d.1 = selected h p N e.1 := by
  rw [source_read base h hh hfull p hp N hN d, source_read base h hh hfull p hp N hN e]
  exact SourceCode.encode_eq_iff _ _ (selected_supported h hh p N d.1)
    (selected_supported h hh p N e.1)

theorem source_bot_iff (d : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d = ⊥ ↔ selected h p N d.1 = ⊥ := by
  rw [source_read base h hh hfull p hp N hN d]
  change SourceCode.encode _ _ _ = SourceCode.encode (D.grade h) (sourceValues p N) ⊥ ↔ _
  exact SourceCode.encode_eq_iff _ _ (selected_supported h hh p N d.1)
    (SourceCode.supported_bot _)

/-- All retained labels, including previously active high controllers, are
literal. The new label is any self-visible value, including bottom or top. -/
theorem selected_respects :
    RespectsSemantics (adapted base h hh hfull p hp N hN).rows (selected h p N) where
  orderly d := (selected_visible base h hh p hp N hN d).symm
  locality c := by
    let F := adapted base h hh hfull p hp N hN
    change TransformsTo _ (F.rows.E c) (fun d => min (selected h p N d.1) (selected h p N c))
    by_cases hc : D.grade c ≤ k
    · rw [F.row_old hc]
      have ht := hp.locality (Data.oldCell c hc)
      dsimp only [Data.oldCell, CellScheme.below.incl] at ht
      dsimp only [F, adapted]
      convert ht using 1
      funext d
      rw [selected_old h p N c hc, selected_old h p N d.1 (d.2.2.trans hc)]
      rfl
    · by_cases he : c = h
      · subst c
        have ht := SourceCode.outgoing (fun d : D.below (D.cell h) => D.grade d.1)
          (fun d => selected h p N d.1) (D.grade h) (sourceValues p N)
          (fun d => d.2.2) (fun d => selected_supported h hh p N d.1) hN
        have hs : F.rows.E h = fun d =>
            SourceCode.encode (D.grade h) (sourceValues p N) (selected h p N d.1) :=
          funext (source_read base h hh hfull p hp N hN)
        rw [hs, selected_high h hh p N]
        exact ht
      · simpa only [selected_other h p N c hc he, min_bot_right] using
          (TransformsTo.to_bot (grade := fun d : D.below (D.cell c) => D.grade d.1) (F.rows.E c))
  availability d e hs hg := by
    by_cases hd : D.grade d ≤ k
    · have he : D.grade e ≤ k := hg ▸ hd
      obtain ⟨f, hf, hv⟩ := hp.availability (Data.oldCell d hd) (Data.oldCell e he) hs hg
      refine ⟨f.1, hf, ?_⟩
      simpa only [selected_old h p N d hd, selected_old h p N f.1 f.2.2,
        show Data.oldCell f.1 f.2.2 = f from Subtype.ext rfl] using hv
    · by_cases he : d = h
      · refine ⟨d, ?_, le_rfl⟩
        rw [he]
        exact (adapted base h hh hfull p hp N hN).high_index
          (by simpa only [adapted, he] using hs) (by simpa only [adapted, he] using hg)
      · exact ⟨e, rfl, by rw [selected_other h p N d hd he]; exact bot_le⟩

theorem coded (hb : base.IsCoded) : (adapted base h hh hfull p hp N hN).rows.IsCoded := by
  intro c d
  let F := adapted base h hh hfull p hp N hN
  change IsCodedLabel (D.grade c) (F.rows.E c d)
  by_cases hc : D.grade c ≤ k
  · rw [F.row_old hc]
    exact hb c d
  · by_cases he : c = h
    · subst c
      rw [source_read base h hh hfull p hp N hN]
      exact SourceCode.encode_coded _ _ _
    · exact Or.inl (F.row_mute hc he d)

include hh hfull hp hN in
/-- A genuine existence theorem: the codebook, source row, selected
section, consistency, and all unrestricted lifts are constructed. -/
theorem exists_extension (hk : 1 ≤ k) (hc : base.IsConsistent)
    (hb : base.IsBountiful) (hcode : base.IsCoded) :
    ∃ (rows : Semantics D) (q : Cell D → ExtOrd),
      rows.IsConsistent ∧ rows.IsBountiful ∧ rows.IsCoded ∧ RespectsSemantics rows q ∧
      (∀ c, D.grade c ≤ k → rows.E c = base.E c) ∧
      (∀ d : D.below (A, k), q d.1 = p d) ∧ q h = N := by
  let F := adapted base h hh hfull p hp N hN
  refine ⟨F.rows, selected h p N, F.consistent hc, F.bountiful hk hb,
    coded base h hh hfull p hp N hN hcode, selected_respects base h hh hfull p hp N hN,
    fun c hc => F.row_old hc, ?_, selected_high h hh p N⟩
  intro d
  rw [selected_old h p N d.1 d.2.2]
  exact congrArg p (Subtype.ext rfl)

variable {n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ} {k : ℕ}

/-- Complete carrier packaging. Completeness belongs to the unchanged carrier. -/
noncomputable def domain (base : SemScheme n) (h : Cell base.scheme)
    (hh : k < base.scheme.grade h) (hfull : base.scheme.scope h = Finset.univ)
    (hk : 1 ≤ k) (p : base.scheme.below (Finset.univ, k) → ExtOrd)
    (hp : RespectsSemanticsBelow base.rows (Finset.univ, k) p)
    (N : ExtOrd) (hN : SelfVis (base.scheme.grade h) N) : SemScheme n where
  scheme := base.scheme
  rows := (adapted base.rows h hh hfull p hp N hN).rows
  consistent := (adapted base.rows h hh hfull p hp N hN).consistent base.consistent
  bountiful := (adapted base.rows h hh hfull p hp N hN).bountiful hk base.bountiful
  rows_coded := coded base.rows h hh hfull p hp N hN base.rows_coded
  complete := base.complete

end VaughtConjecture.Knight.HighGradeExtension

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.SourceOnlyCompositionRepair
section _Consolidated_014

/-! # Source-only tests for faithful interpolation

For a bounded-commuting monotone map, a faithful interpolant on a finite source
inventory exists exactly when the forced bounded replacement table has a constant
bottom flag on each source block. Unforced floor readings are not constraints.
This is a normalized-witness interpolation theorem, not unrestricted transitivity.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

open Classical in
/-- Original sources and their replacements at the maximal bounded threshold. -/
noncomputable def forcedSources (m : ℕ) (s : Finset ExtOrd) : Finset ExtOrd :=
  s ∪ (Finset.range (m + 1)).biUnion (fun i => s.image (fun x => extVisibilityReplace x m i))

theorem subset_forcedSources (m : ℕ) (s : Finset ExtOrd) : s ⊆ forcedSources m s :=
  Finset.subset_union_left

theorem replace_mem_forcedSources {m : ℕ} {s : Finset ExtOrd} {x : ExtOrd}
    (hx : x ∈ s) {i : ℕ} (hi : i ≤ m) :
    extVisibilityReplace x m i ∈ forcedSources m s := by
  classical
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_range.mpr (by omega), Finset.mem_image.mpr ⟨x, hx, rfl⟩⟩)

/-- A lower-threshold replacement of an original source is already in the table. -/
theorem bounded_replace_mem {m : ℕ} {s : Finset ExtOrd} {x : ExtOrd}
    (hx : x ∈ s) {k i : ℕ} (hk : k ≤ m) (hi : i ≤ k) :
    extVisibilityReplace x k i ∈ forcedSources m s := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact subset_forcedSources m s hx
  · exact subset_forcedSources m s hx
  · by_cases ha : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt ha]
      have h := replace_mem_forcedSources hx (hi.trans hk)
      rwa [extVisibilityReplace_of_finitePart_lt (ha.trans_le hk)] at h
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]
      exact subset_forcedSources m s hx

/-- No further iterations of replacement add points. -/
theorem forcedSources_closed (m : ℕ) (s : Finset ExtOrd) :
    ∀ x ∈ forcedSources m s, ∀ k i : ℕ, k ≤ m → i ≤ k →
      extVisibilityReplace x k i ∈ forcedSources m s := by
  classical
  intro x hx k i hk hi
  rcases Finset.mem_union.mp hx with hx | hx
  · exact bounded_replace_mem hx hk hi
  · obtain ⟨j, hj, hjx⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hjx
    rcases ExtOrd.cases y with rfl | rfl | ⟨a, rfl⟩
    · exact subset_forcedSources m s hy
    · exact subset_forcedSources m s hy
    · by_cases ha : finitePart a < m
      · rw [extVisibilityReplace_of_finitePart_lt ha]
        by_cases hjk : j < k
        · rw [extVisibilityReplace_of_finitePart_lt (by
            rw [finitePart_limitPart_add_nat]; exact hjk), limitPart_limitPart_add_nat]
          have h := replace_mem_forcedSources hy (hi.trans hk)
          rwa [extVisibilityReplace_of_finitePart_lt ha] at h
        · rw [extVisibilityReplace_of_le_finitePart (by
            rw [finitePart_limitPart_add_nat]; exact not_lt.mp hjk)]
          have h := replace_mem_forcedSources (m := m) (i := j) hy
            (by have := Finset.mem_range.mp hj; omega)
          rwa [extVisibilityReplace_of_finitePart_lt ha] at h
      · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]
        exact bounded_replace_mem hy hk hi

/-- A bottom reading and a positive reading may not share a represented source block. -/
def BlockBottom (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, blockFloor x = blockFloor y → f x = ⊥ → f y = ⊥

/-- A normalized witness has a globally block-constant bottom flag. -/
theorem witness_blockBottom {m : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop m) τ)
    (s : Finset ExtOrd) : BlockBottom s τ := by
  intro x _ y _ hb hx
  apply bot_of_same_block (f := τ) _ hb hx
  intro z hz k i hi
  have h := hτ.clause5 z k (by rw [hz]; exact bot_le) i hi
  rwa [hz, extVisibilityReplace_bot] at h

/-- The finite source reads force all the bounded replacement reads. -/
theorem forcedSources_read {m : ℕ} {s : Finset ExtOrd} {f τ : ExtOrd → ExtOrd}
    (hf : BoundedMap m f) (hτ : Witness (gTop m) τ)
    (hr : ∀ x ∈ s, τ x = f x) : ∀ x ∈ forcedSources m s, τ x = f x := by
  classical
  intro x hx
  rcases Finset.mem_union.mp hx with hx | hx
  · exact hr x hx
  · obtain ⟨i, hi, hix⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hix
    have hi' : i ≤ m := by have := Finset.mem_range.mp hi; omega
    rw [hf.comm y m i le_rfl hi', hτ.clause5 y m
      (by rw [gTop_of_le le_rfl]; exact le_top) i hi', hr y hy]

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Raise only unrepresented low source inputs; all represented reads stay fixed. -/
theorem roundUp_bounded (s : Finset ExtOrd)
    (hclosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ m → i ≤ k → extVisibilityReplace x k i ∈ s) :
    BoundedMap m (f ∘ roundUp s) where
  bot := by simp only [Function.comp_apply, roundUp_bot, hf.bot]
  mono := hf.mono.comp (roundUp_mono s)
  comm x k i hk hi := by
    simp only [Function.comp_apply]
    rw [roundUp_commutes s m hclosed x k i hk hi, hf.comm _ k i hk hi]

/-- On a closed source inventory, blockwise bottom agreement repairs the unused floors. -/
theorem interpolate_closed (s : Finset ExtOrd)
    (hclosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ m → i ≤ k → extVisibilityReplace x k i ∈ s)
    (hb : BlockBottom s f) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x := by
  let hg := hf.roundUp_bounded s hclosed
  have hfloor : ∀ x ∈ s,
      (f ∘ roundUp s) (blockFloor x) = ⊥ → (f ∘ roundUp s) x = ⊥ := by
    intro x hx h
    change f (roundUp s x) = ⊥
    rw [roundUp_of_mem hx]
    exact hb _ (roundUp_floor_mem hx) x hx
      (by rw [blockFloor_roundUp, blockFloor_idem]) h
  refine ⟨finiteLowerEnvelope (stripDomain m s) (f ∘ roundUp s),
    hg.finite_witness s (hg.floor_check_on_strip s hfloor), ?_⟩
  intro x hx
  rw [hg.finite_read s hx]
  simp only [Function.comp_apply, roundUp_of_mem hx]

/-- Exact criterion: only original sources and the replacements they force are tested. -/
theorem interpolate_iff (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x) ↔
      BlockBottom (forcedSources m s) f := by
  constructor
  · rintro ⟨τ, hτ, hr⟩
    have he := forcedSources_read hf hτ hr
    intro x hx y hy hb hbot
    rw [← he y hy]
    exact witness_blockBottom hτ _ x hx y hy hb (by rw [he x hx]; exact hbot)
  · intro hb
    obtain ⟨τ, hτ, hr⟩ := hf.interpolate_closed (forcedSources m s)
      (forcedSources_closed m s) hb
    exact ⟨τ, hτ, fun x hx => hr x (subset_forcedSources m s hx)⟩

end BoundedMap

/-- Visibility replacement does not change a bottom flag. -/
theorem replace_eq_bot_iff (x : ExtOrd) (k i : ℕ) :
    extVisibilityReplace x k i = ⊥ ↔ x = ⊥ := by
  constructor
  · intro h
    by_contra hx
    exact extVisibilityReplace_ne_bot hx k i h
  · intro h
    rw [h, extVisibilityReplace_bot]

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Every forced reading has the source block and bottom flag of an original reading. -/
theorem forcedSources_origin {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ forcedSources m s) :
    ∃ x ∈ s, blockFloor z = blockFloor x ∧ (f z = ⊥ ↔ f x = ⊥) := by
  classical
  rcases Finset.mem_union.mp hz with hz | hz
  · exact ⟨z, hz, rfl, Iff.rfl⟩
  · obtain ⟨i, hi, hiz⟩ := Finset.mem_biUnion.mp hz
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hiz
    have hi' : i ≤ m := by have := Finset.mem_range.mp hi; omega
    refine ⟨x, hx, blockFloor_evr x m i, ?_⟩
    rw [hf.comm x m i le_rfl hi']
    exact replace_eq_bot_iff (f x) m i

/-- The forced table adds no new bottom-pattern tests. -/
theorem forcedSources_blockBottom_iff (s : Finset ExtOrd) :
    BlockBottom (forcedSources m s) f ↔ BlockBottom s f := by
  constructor
  · intro h x hx y hy hb hz
    exact h x (subset_forcedSources m s hx) y (subset_forcedSources m s hy) hb hz
  · intro h x hx y hy hb hz
    obtain ⟨u, hu, hux, huf⟩ := hf.forcedSources_origin hx
    obtain ⟨v, hv, hvy, hvf⟩ := hf.forcedSources_origin hy
    exact hvf.mpr (h u hu v hv (hux.symm.trans (hb.trans hvy)) (huf.mp hz))

/-- The exact test uses only the original source reads, not even their forced replacements. -/
theorem interpolate_iff_source_blocks (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x) ↔
      BlockBottom s f :=
  (hf.interpolate_iff s).trans (hf.forcedSources_blockBottom_iff s)

end BoundedMap

/-- The exact interpolation criterion also applies to a composite of normalized witnesses. -/
theorem comp_read_iff {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = ν (σ x)) ↔
      BlockBottom (forcedSources m s) (ν ∘ σ) :=
  (bounded_comp hσ hν hmK).interpolate_iff s

/-- Faithful composition on a finite source row is equivalent to a source-block bottom test. -/
theorem comp_read_iff_source_blocks {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = ν (σ x)) ↔
      BlockBottom s (ν ∘ σ) :=
  (bounded_comp hσ hν hmK).interpolate_iff_source_blocks s

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.PrefixFaithfulInterpolation
section _Consolidated_015

/-! # Finite interpolation preserving an entire faithful prefix

Two normalized witnesses agreeing at a grade-visible source cut can be joined,
keeping the first witness on the entire closed prefix. No extra visibility grade
is required: the cut itself belongs to the retained side. Combining this with
source-only interpolation gives an exact finite test for retaining an old prefix
while satisfying new literal source reads. It constructs witnesses, not rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- The bottom fibre of any faithful witness is constant on source blocks. -/
theorem witness_bot_of_same_block {g : ℕ → ExtOrd} {τ : ExtOrd → ExtOrd}
    (hτ : Witness g τ) {x y : ExtOrd} (hb : blockFloor x = blockFloor y)
    (hx : τ x = ⊥) : τ y = ⊥ := by
  apply bot_of_same_block (f := τ) _ hb hx
  intro z hz k i hi
  have h := hτ.clause5 z k (by rw [hz]; exact bot_le) i hi
  rwa [hz, extVisibilityReplace_bot] at h

/-- Bounded replacements do not bring an input above a visible cut back to the prefix. -/
theorem replace_gt_visible_cut {m k i : ℕ} {a x : ExtOrd}
    (ha : SelfVis m a) (hk : k ≤ m) (hx : a < x) :
    a < extVisibilityReplace x k i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨b, rfl⟩
  · exact bot_lt_iff_ne_bot.mpr (extVisibilityReplace_ne_bot (ne_of_gt hx) k i)
  · exact False.elim (not_lt_of_ge le_top hx)
  · rcases ExtOrd.cases x with rfl | rfl | ⟨c, rfl⟩
    · exact False.elim (not_lt_of_ge bot_le hx)
    · exact hx
    · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
      exact visReplace_gt_of_gt (hk.trans (selfVis_ofOrd_iff.mp ha)) (ofOrd_lt_ofOrd.mp hx)

/-- The entire closed prefix is invariant under bounded replacements. -/
theorem replace_le_visible_cut_iff {m k i : ℕ} {a x : ExtOrd}
    (ha : SelfVis m a) (hk : k ≤ m) (hi : i ≤ k) :
    extVisibilityReplace x k i ≤ a ↔ x ≤ a := by
  constructor
  · intro h
    by_contra hx
    exact not_lt_of_ge h (replace_gt_visible_cut ha hk (not_le.mp hx))
  · intro h
    exact (extVisibilityReplace_mono k i hi h).trans_eq
      (evr_eq_self_of_selfVis (selfVis_mono ha hk) i)

open Classical in
/-- Keep the old shifter through the cut, and the new one strictly above it. -/
noncomputable def prefixSplice (a : ExtOrd) (σ τ : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x ≤ a then σ x else τ x

theorem prefixSplice_of_le {a x : ExtOrd} {σ τ : ExtOrd → ExtOrd} (hx : x ≤ a) :
    prefixSplice a σ τ x = σ x := ite_eq_left hx

theorem prefixSplice_of_gt {a x : ExtOrd} {σ τ : ExtOrd → ExtOrd} (hx : a < x) :
    prefixSplice a σ τ x = τ x := ite_eq_right (not_le.mpr hx)

theorem prefixSplice_mono {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Monotone σ) (hτ : Monotone τ) (he : σ a = τ a) :
    Monotone (prefixSplice a σ τ) := by
  intro x y hxy
  by_cases hx : x ≤ a <;> by_cases hy : y ≤ a
  · rw [prefixSplice_of_le hx, prefixSplice_of_le hy]
    exact hσ hxy
  · rw [prefixSplice_of_le hx, prefixSplice_of_gt (not_le.mp hy)]
    exact (hσ hx).trans (he ▸ hτ (not_le.mp hy).le)
  · exact False.elim (hx (hxy.trans hy))
  · rw [prefixSplice_of_gt (not_le.mp hx), prefixSplice_of_gt (not_le.mp hy)]
    exact hτ hxy

/-- Agreement at the cut also controls a bottom fibre crossing that cut. -/
theorem prefixSplice_bot_block {m : ℕ} {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hτ : Witness (gTop m) τ) (he : σ a = τ a)
    {x y : ExtOrd} (hb : blockFloor x = blockFloor y)
    (hz : prefixSplice a σ τ x = ⊥) : prefixSplice a σ τ y = ⊥ := by
  by_cases hx : x ≤ a <;> by_cases hy : y ≤ a
  · rw [prefixSplice_of_le hx] at hz
    rw [prefixSplice_of_le hy]
    exact witness_bot_of_same_block hσ hb hz
  · rw [prefixSplice_of_le hx] at hz
    rw [prefixSplice_of_gt (not_le.mp hy)]
    have hba : blockFloor a = blockFloor x :=
      blockFloor_eq_of_between hx (not_le.mp hy).le hb
    have hza : σ a = ⊥ := witness_bot_of_same_block hσ hba.symm hz
    exact witness_bot_of_same_block hτ (hba.trans hb) (he ▸ hza)
  · rw [prefixSplice_of_gt (not_le.mp hx)] at hz
    rw [prefixSplice_of_le hy]
    exact le_bot_iff.mp ((hσ.mono hy).trans ((he.symm ▸ hτ.mono (not_le.mp hx).le).trans_eq hz))
  · rw [prefixSplice_of_gt (not_le.mp hx)] at hz
    rw [prefixSplice_of_gt (not_le.mp hy)]
    exact witness_bot_of_same_block hτ hb hz

/-- Witnesses splice at their own-grade-visible source cut; the whole old prefix stays literal. -/
theorem prefixSplice_witness {m : ℕ} {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hτ : Witness (gTop m) τ)
    (ha : SelfVis m a) (he : σ a = τ a) : Witness (gTop m) (prefixSplice a σ τ) where
  anti := hσ.anti
  vis := hσ.vis
  bot := by rw [prefixSplice_of_le bot_le]; exact hσ.bot
  mono := prefixSplice_mono hσ.mono hτ.mono he
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ m
    · by_cases hx : x ≤ a
      · rw [prefixSplice_of_le hx,
          prefixSplice_of_le ((replace_le_visible_cut_iff ha hk hi).mpr hx)]
        exact hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
      · rw [prefixSplice_of_gt (not_le.mp hx),
          prefixSplice_of_gt (replace_gt_visible_cut ha hk (not_le.mp hx))]
        exact hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
    · have hz : prefixSplice a σ τ x = ⊥ := by
        rwa [gTop_of_gt (not_le.mp hk), le_bot_iff] at hact
      rw [hz, extVisibilityReplace_bot]
      exact prefixSplice_bot_block hσ hτ he (blockFloor_evr x k i).symm hz

namespace BoundedMap

variable {m : ℕ} {f σ : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Exact finite interpolation with an infinite prescribed prefix. The only new source
anchor is the cut; no samples of the rest of the old prefix are needed. -/
theorem interpolate_prefix_iff (hσ : Witness (gTop m) σ) (s : Finset ExtOrd)
    {a : ExtOrd} (ha : SelfVis m a) (hae : f a = σ a)
    (hleft : ∀ x ∈ s, x ≤ a → f x = σ x) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      (∀ x, x ≤ a → τ x = σ x) ∧ (∀ x ∈ s, τ x = f x)) ↔
      BlockBottom (forcedSources m (insert a s)) f := by
  classical
  constructor
  · rintro ⟨τ, hτ, hpre, hr⟩
    apply (hf.interpolate_iff (insert a s)).mp
    refine ⟨τ, hτ, ?_⟩
    intro x hx
    rcases Finset.mem_insert.mp hx with hxa | hx
    · rw [hxa]
      exact (hpre a le_rfl).trans hae.symm
    · exact hr x hx
  · intro hb
    obtain ⟨τ, hτ, hr⟩ := (hf.interpolate_iff (insert a s)).mpr hb
    have he : σ a = τ a := hae.symm.trans (hr a (Finset.mem_insert_self _ _)).symm
    refine ⟨prefixSplice a σ τ, prefixSplice_witness hσ hτ ha he,
      fun x hx => prefixSplice_of_le hx, ?_⟩
    intro x hx
    by_cases hxa : x ≤ a
    · rw [prefixSplice_of_le hxa]
      exact (hleft x hx hxa).symm
    · rw [prefixSplice_of_gt (not_le.mp hxa)]
      exact hr x (Finset.mem_insert_of_mem hx)

/-- Only the original sources and the cut anchor are tested, while every old prefix value
is preserved. The off-row floors and the bounded replacement slots need no separate checks. -/
theorem interpolate_prefix_iff_source_blocks (hσ : Witness (gTop m) σ) (s : Finset ExtOrd)
    {a : ExtOrd} (ha : SelfVis m a) (hae : f a = σ a)
    (hleft : ∀ x ∈ s, x ≤ a → f x = σ x) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      (∀ x, x ≤ a → τ x = σ x) ∧ (∀ x ∈ s, τ x = f x)) ↔
      BlockBottom (insert a s) f :=
  (hf.interpolate_prefix_iff hσ s ha hae hleft).trans
    (hf.forcedSources_blockBottom_iff (insert a s))

end BoundedMap

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.SourceBlockLocalityTransport
section _Consolidated_016

/-! # Positive-cap agreement repairs locality composition

For a bounded-commuting scalar image of a respecting labelling, the only remaining
locality condition is the capped bottom pattern on each actual source block.
This is necessary and sufficient, independent of off-row witness choices.
Agreement below any nonbottom cap with a respecting ambient supplies that pattern.
No global faithful outer shifter, bottom reflection, or extra visibility grade is
needed. This does not construct the scalar map or the replacement base labelling.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- A normalized witness supplies bounded commutation at its own grade. -/
theorem boundedMap_of_witness {m : ℕ} {τ : ExtOrd → ExtOrd}
    (hτ : Witness (gTop m) τ) : BoundedMap m τ where
  bot := hτ.bot
  mono := hτ.mono
  comm x k i hk hi := hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi

/-- The outer scalar map needs bounded commutation, not a global faithful witness. -/
theorem BoundedMap.comp_witness {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hν : BoundedMap K ν) (hσ : Witness (gTop m) σ) (hmK : m ≤ K) :
    BoundedMap m (ν ∘ σ) where
  bot := by simp only [Function.comp_apply, hσ.bot, hν.bot]
  mono := hν.mono.comp hσ.mono
  comm x k i hk hi := by
    simp only [Function.comp_apply]
    rw [(boundedMap_of_witness hσ).comm x k i hk hi, hν.comm _ k i (hk.trans hmK) hi]

section Scheme

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- One implication per actual pair of source occurrences. No auxiliary floor values occur. -/
def RowBlockBottom (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    min (r (CellScheme.below.incl c d)) (r c) = ⊥ →
    min (r (CellScheme.below.incl c e)) (r c) = ⊥

/-- Actual respect forces the source-block bottom law, using normalized local witnesses. -/
theorem rowBlockBottom_of_respects {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) : RowBlockBottom sem BJ q := by
  obtain ⟨C⟩ := exists_localCharts hq
  intro c d e hb hz
  rw [← C.read c d] at hz
  rw [← C.read c e]
  exact witness_bot_of_same_block (C.witness c) hb hz

/-- For a scalar image of a respecting labelling, the source-block bottom law is exact.
The test is stated entirely in terms of semantic sources and actual capped target labels. -/
theorem map_respects_iff_rowBlockBottom {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : BoundedMap K ν) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) ↔
      RowBlockBottom sem BJ (fun d => ν (r d)) := by
  constructor
  · exact rowBlockBottom_of_respects
  · intro hb
    obtain ⟨C⟩ := exists_localCharts hr
    refine ⟨?_, ?_, ?_⟩
    · intro d
      have h := hν.comm (r d) (D.grade d.1) (D.grade d.1) (hK d) le_rfl
      rwa [← hr.orderly d] at h
    · intro c
      classical
      let _ := Fintype.ofFinite (D.below (D.cell c.1))
      let s := Finset.univ.image (sem.E c.1)
      let hf := hν.comp_witness (C.witness c) (hK c)
      have hbs : BlockBottom s (ν ∘ C.shift c) := by
        intro x hx y hy hxy hz
        obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨e, _, rfl⟩ := Finset.mem_image.mp hy
        change ν (C.shift c (sem.E c.1 e)) = ⊥
        change ν (C.shift c (sem.E c.1 d)) = ⊥ at hz
        rw [C.read c d, hν.mono.map_min] at hz
        rw [C.read c e, hν.mono.map_min]
        exact hb c d e hxy hz
      obtain ⟨τ, hτ, hread⟩ := (hf.interpolate_iff_source_blocks s).mpr hbs
      apply hτ.transformsTo
      intro d
      have hd : D.grade d.1 ≤ D.grade c.1 := d.2.2
      rw [gTop_of_le hd, min_top_right,
        hread _ (Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩)]
      change min (ν (r (CellScheme.below.incl c d))) (ν (r c)) =
        ν (C.shift c (sem.E c.1 d))
      rw [C.read c d, hν.mono.map_min]
    · intro d c hs hg
      obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
      exact ⟨e, he, hν.mono hde⟩

/-- Equal cellwise bottom flags give equal capped bottom flags at every controller. -/
theorem rowBlockBottom_of_same_pattern {q r : D.below BJ → ExtOrd}
    (hq : RowBlockBottom sem BJ q) (hpattern : ∀ d, r d = ⊥ ↔ q d = ⊥) :
    RowBlockBottom sem BJ r := by
  have he (c : D.below BJ) (d : D.below (D.cell c.1)) :
      min (r (CellScheme.below.incl c d)) (r c) = ⊥ ↔
        min (q (CellScheme.below.incl c d)) (q c) = ⊥ := by
    simp only [min_eq_bot, hpattern]
  intro c d e hb hz
  exact (he c e).mpr (hq c d e hb ((he c d).mp hz))

/-- Capped agreement at a nonbottom cap preserves the cellwise bottom flag. -/
theorem bottom_pattern_of_cap_agreement {X : Type*} {q r : X → ExtOrd} {γ : ExtOrd}
    (hγ : γ ≠ ⊥) (hag : ∀ d, min (r d) γ = min (q d) γ) :
    ∀ d, r d = ⊥ ↔ q d = ⊥ := by
  intro d
  have h := hag d
  have hr : min (r d) γ = ⊥ ↔ r d = ⊥ := by simp only [min_eq_bot, hγ, or_false]
  have hq : min (q d) γ = ⊥ ↔ q d = ⊥ := by simp only [min_eq_bot, hγ, or_false]
  rw [← hr, ← hq, h]

/-- Positive-cap agreement supplies all the source-block checks. The transformed labelling's
respect is a conclusion, not an assumption. The cap need not satisfy a visibility hypothesis. -/
theorem map_respects_of_positive_cap_agreement {q r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    {K : ℕ} {ν : ExtOrd → ExtOrd} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hν : BoundedMap K ν) {γ : ExtOrd} (hγ : γ ≠ ⊥)
    (hag : ∀ d, min (ν (r d)) γ = min (q d) γ) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  apply (map_respects_iff_rowBlockBottom hr hK hν).mpr
  exact rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq)
    (bottom_pattern_of_cap_agreement hγ hag)

end Scheme

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.FullRowLifting
section _Consolidated_017

/-! # Grade-one lifting as a single full-row witness problem

At an inhabited grade-one target, availability gives a full-index controller
dominating every value of any respecting labelling. Its locality, normalized
to an exact bounded witness, represents the entire labelling as a scalar image
of that controller's row. No index injectivity or tower presentation is used.

For consistent rows and a lawful ambient, a positive-cap lift is therefore
equivalent to one full-row witness satisfying the literal protected reads and
ALL target-occurrence cap equations. These equations supply the bottom-pattern
test needed to repair composition; faithful transformations are not assumed
transitive. At bottom cap the source-block test is retained explicitly.

This is an exact reduction, not a producer of a controller or a witness. It
does not identify mixed-grade labellings with one dominating controller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- A cell at the actual target index, not merely somewhere below it. -/
def Controller (D : CellScheme A) (BJ : Finset ι × ℕ) :=
  {c : Cell D // D.cell c = BJ}

namespace Controller

/-- The same controller as an occurrence in the target lower domain. -/
def here (c : Controller D BJ) : D.below BJ :=
  ⟨c.1, by rw [c.2]; exact GradedLe.refl _⟩

/-- Literal row transport to its propositionally equal target domain. -/
def row (c : Controller D BJ) (sem : Semantics D) (d : D.below BJ) : ExtOrd :=
  sem.E c.1 ⟨d.1, by rw [c.2]; exact d.2⟩

theorem row_respects (c : Controller D BJ) (hc : sem.IsConsistent) :
    RespectsSemanticsBelow sem BJ (c.row sem) := by
  rcases c with ⟨c, rfl⟩
  exact hc c

theorem grade_here (c : Controller D BJ) : D.grade c.here.1 = BJ.2 :=
  congrArg Prod.snd c.2

/-- A dominating full controller gives exact readback on every occurrence,
including all other controllers, with a globally bounded faithful witness. -/
theorem represents {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (c : Controller D BJ)
    (hdom : ∀ d, q d ≤ q c.here) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop BJ.2) τ ∧
      (∀ x, τ x ≤ q c.here) ∧ (∀ d, τ (c.row sem d) = q d) := by
  let pc : D.below (D.cell c.1) → ExtOrd :=
    fun d => q (CellScheme.below.incl c.here d)
  let self : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hv : SelfVis (D.grade self.1) (pc self) := (hq.orderly c.here).symm
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) hv (hq.locality c.here)
  refine ⟨τ, ?_, hb, ?_⟩
  · have hg : D.grade self.1 = BJ.2 := c.grade_here
    change Witness (gTop (D.grade self.1)) τ at hτ
    rwa [hg] at hτ
  · intro d
    let e : D.below (D.cell c.1) := ⟨d.1, by rw [c.2]; exact d.2⟩
    have he := hr e
    change τ (c.row sem d) = min (q d) (q c.here) at he
    exact he.trans (min_eq_left (hdom d))

end Controller

/-- All cells of a grade-one lower domain have grade one. -/
theorem grade_eq_one (hgrade : BJ.2 = 1) (d : D.below BJ) : D.grade d.1 = 1 :=
  le_antisymm (hgrade ▸ d.2.2) (D.grade_pos d.1)

/-- Availability at a maximum of the WHOLE target supplies one dominating
full controller. Neither uniqueness of indices nor a chosen branch is needed. -/
theorem exists_dominating_controller (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    ∃ c : Controller D BJ, ∀ d, q d ≤ q c.here := by
  have : Nonempty (D.below BJ) := ⟨c₀.here⟩
  obtain ⟨dmax, hmax⟩ := Finite.exists_max q
  obtain ⟨c, hc, hle⟩ := hq.availability dmax c₀.here
    (by change D.scope dmax.1 ⊆ (D.cell c₀.1).1; rw [c₀.2]; exact dmax.2.1)
    ((grade_eq_one hgrade dmax).trans (grade_eq_one hgrade c₀.here).symm)
  refine ⟨⟨c.1, hc.trans c₀.2⟩, fun d => ?_⟩
  exact (hmax d).trans hle

/-- The single-row normal form of any lawful grade-one labelling. -/
theorem exists_full_row_representation (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop BJ.2) τ ∧ (∀ x, τ x ≤ q c.here) ∧
      (∀ d, τ (c.row sem d) = q d) := by
  obtain ⟨c, hc⟩ := exists_dominating_controller hgrade c₀ hq
  obtain ⟨τ, hτ, hb, hr⟩ := c.represents hq hc
  exact ⟨c, τ, hτ, hb, hr⟩

/-- Literal protected values and cap agreement at EVERY target occurrence.
An arbitrary protected map is allowed; it need not be an entire face. -/
def Boundary {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) (r : D.below BJ → ExtOrd) : Prop :=
  (∀ d, min (r d) γ = min (q d) γ) ∧ ∀ x, r (embed x) = p x

/-- The literal lift problem on the target lower domain. -/
def HasLift {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ r, RespectsSemanticsBelow sem BJ r ∧ Boundary embed p q γ r

/-- A scalar witness query, retaining actual source occurrences and all caps.
No respect or extension-existence field is hidden in this predicate. -/
def RowQuery {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
    Witness (gTop BJ.2) τ ∧ Boundary embed p q γ (fun d => τ (c.row sem d))

/-- Necessary without consistency, ambient lawfulness, or positive cap. -/
theorem rowQuery_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (h : HasLift (sem := sem) embed p q γ) : RowQuery (sem := sem) embed p q γ := by
  obtain ⟨r, hr, hb⟩ := h
  obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
  exact ⟨c, τ, hτ, (funext he).symm ▸ hb⟩

/-- At a positive cap, boundary agreement supplies the source-block bottom
condition at every nested controller. All localities and availability follow. -/
theorem lift_of_rowQuery (hc : sem.IsConsistent)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥)
    (h : RowQuery (sem := sem) embed p q γ) : HasLift (sem := sem) embed p q γ := by
  obtain ⟨c, τ, hτ, hcap, hread⟩ := h
  refine ⟨fun d => τ (c.row sem d), ?_, hcap, hread⟩
  exact map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) (boundedMap_of_witness hτ) hγ hcap

/-- Exact positive-cap lifting criterion for arbitrary consistent schemes at
inhabited grade-one targets. No stronger visibility of the external cap is used. -/
theorem lift_iff_rowQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔ RowQuery (sem := sem) embed p q γ :=
  ⟨rowQuery_of_lift hgrade c₀, lift_of_rowQuery hc hq hγ⟩

/-- At any cap, including bottom, the additional source-block test is exact.
The test uses all actual nested source rows, not just the selected full row. -/
theorem lift_iff_rowQuery_with_blocks (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd} :
    HasLift (sem := sem) embed p q γ ↔
    ∃ c : Controller D BJ, ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop BJ.2) τ ∧
      Boundary embed p q γ (fun d => τ (c.row sem d)) ∧
      RowBlockBottom sem BJ (fun d => τ (c.row sem d)) := by
  constructor
  · rintro ⟨r, hr, hb⟩
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    refine ⟨c, τ, hτ, (funext he).symm ▸ hb, ?_⟩
    exact (funext he).symm ▸ rowBlockBottom_of_respects hr
  · rintro ⟨c, τ, hτ, hb, hblocks⟩
    exact ⟨fun d => τ (c.row sem d),
      (map_respects_iff_rowBlockBottom (c.row_respects hc) (fun d => d.2.2)
        (boundedMap_of_witness hτ)).mpr hblocks, hb⟩

/-- If every nested row is source-short at its own controller grade, composition
can be repaired structurally. Then the single-row query is exact even at bottom
cap, without an ambient-lawfulness hypothesis. This is stronger than codedness. -/
theorem lift_iff_rowQuery_of_short (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ)
    (hshort : ∀ c : D.below BJ, ∀ d : D.below (D.cell c.1),
      Short (D.grade c.1) (sem.E c.1 d))
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd} :
    HasLift (sem := sem) embed p q γ ↔ RowQuery (sem := sem) embed p q γ := by
  refine ⟨rowQuery_of_lift hgrade c₀, ?_⟩
  rintro ⟨c, τ, hτ, hb⟩
  exact ⟨fun d => τ (c.row sem d),
    map_respects_of_short (c.row_respects hc) (fun d => d.2.2) hshort hτ, hb⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.FullRowCoverage
section _Consolidated_018

/-! # Whole-face coverage and the ambient's inactive occurrences

The tower-independent acceptance theorem keeps the actual dominating controller
label and every protected occurrence. The stronger row query also pins every
ambient occurrence below the external cap, including those outside the face.
Its cap equations are exactly literal reads at inactive occurrences and lower
bounds at active ones. A source-order obstruction between these occurrences
rejects a whole row query, not just a proposed off-row interpolation formula.

None of the source-order filters below is advertised as sufficient.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Generic whole-face acceptance, with the actual self-visible controller cap.
In fact the same controller represents the entire target, not just the face.
The protected set need not be a face and the ambient need not be assumed lawful. -/
theorem active_coverage_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd} (hreaches : ∃ x, γ ≤ p x)
    (h : HasLift (sem := sem) embed p q γ) :
    ∃ c : Controller D BJ, γ ≤ q c.here ∧
      ∃ κ : ExtOrd, SelfVis BJ.2 κ ∧ (∀ x, p x ≤ κ) ∧
        ∃ τ : ExtOrd → ExtOrd, Witness (gTop BJ.2) τ ∧
          (∀ t, τ t ≤ κ) ∧ τ (c.row sem c.here) = κ ∧
          Boundary embed p q γ (fun d => τ (c.row sem d)) ∧
          TransformsTo (fun x => D.grade (embed x).1) (fun x => c.row sem (embed x)) p := by
  obtain ⟨r, hr, hcap, hread⟩ := h
  obtain ⟨c, τ, hτ, hb, he⟩ := exists_full_row_representation hgrade c₀ hr
  have hdom : ∀ x, p x ≤ r c.here := fun x =>
    (hread x).symm ▸ ((he (embed x)) ▸ hb (c.row sem (embed x)))
  have hact : γ ≤ q c.here := by
    obtain ⟨x, hx⟩ := hreaches
    have hh := hcap c.here
    rw [min_eq_right (hx.trans (hdom x))] at hh
    exact min_eq_right_iff.mp hh.symm
  refine ⟨c, hact, r c.here, ?_, hdom, τ, hτ, hb, he c.here, ?_, ?_⟩
  · have hv : SelfVis (D.grade c.here.1) (r c.here) := (hr.orderly c.here).symm
    rw [c.grade_here] at hv
    exact hv
  · exact (funext he).symm ▸ And.intro hcap hread
  · apply hτ.transformsTo
    intro x
    have hg : D.grade (embed x).1 ≤ BJ.2 := (embed x).2.2
    rw [gTop_of_le hg, min_top_right, he, hread]

section Scalar

variable {α : Type*} [LinearOrder α]

/-- Cap agreement is literal below the cap and only a lower bound at or above it. -/
theorem cap_eq_iff_profile (r q γ : α) :
    min r γ = min q γ ↔ (q < γ → r = q) ∧ (γ ≤ q → γ ≤ r) := by
  constructor
  · intro h
    constructor
    · intro hq
      have hr : r < γ := by
        by_contra hn
        rw [min_eq_right (not_lt.mp hn), min_eq_left hq.le] at h
        exact (ne_of_lt hq) h.symm
      simpa only [min_eq_left hr.le, min_eq_left hq.le] using h
    · intro hq
      rw [min_eq_right hq] at h
      exact min_eq_right_iff.mp h
  · rintro ⟨hlo, hhi⟩
    rcases lt_or_ge q γ with h | h
    · rw [hlo h]
    · rw [min_eq_right (hhi h), min_eq_right h]

end Scalar

/-- Every cap equation can be expanded without changing the query. Protected
reads remain literal even where the prescription exceeds the cap. -/
theorem boundary_iff_profile {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) (r : D.below BJ → ExtOrd) :
    Boundary embed p q γ r ↔
      (∀ d, q d < γ → r d = q d) ∧ (∀ d, γ ≤ q d → γ ≤ r d) ∧
        ∀ x, r (embed x) = p x := by
  constructor
  · rintro ⟨hc, hp⟩
    exact ⟨fun d => ((cap_eq_iff_profile _ _ _).mp (hc d)).1,
      fun d => ((cap_eq_iff_profile _ _ _).mp (hc d)).2, hp⟩
  · rintro ⟨hlo, hhi, hp⟩
    exact ⟨fun d => (cap_eq_iff_profile _ _ _).mpr ⟨hlo d, hhi d⟩, hp⟩

/-- Any pinned inactive occurrence must be strictly before a protected occurrence
at or above the cap in the chosen row's source order. The occurrence may lie
outside the face, and no comparison of graded indices substitutes for this test. -/
theorem source_lt_of_inactive_boundary {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    {c : Controller D BJ} {τ : ExtOrd → ExtOrd} (hτ : Monotone τ)
    (hb : Boundary embed p q γ (fun d => τ (c.row sem d)))
    {d : D.below BJ} {x : X} (hd : q d < γ) (hx : γ ≤ p x) :
    c.row sem d < c.row sem (embed x) := by
  have hfixed := ((boundary_iff_profile embed p q γ _).mp hb).1 d hd
  apply lt_of_not_ge
  intro hrev
  have hh := hτ hrev
  have hp : τ (c.row sem (embed x)) = p x := hb.2 x
  rw [hp, hfixed] at hh
  exact (not_le_of_gt (hd.trans_le hx)) hh

/-- A finite-style source-order rejection for the entire existential row query.
Each possible controller may have its own obstructing pair. It refutes every
faithful witness for that controller, not merely a chosen table. -/
theorem no_rowQuery_of_inactive_collision {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hbad : ∀ c : Controller D BJ, ∃ d : D.below BJ, ∃ x : X,
      q d < γ ∧ γ ≤ p x ∧ c.row sem (embed x) ≤ c.row sem d) :
    ¬ RowQuery (sem := sem) embed p q γ := by
  rintro ⟨c, τ, hτ, hb⟩
  obtain ⟨d, x, hd, hx, hrev⟩ := hbad c
  exact (not_le_of_gt (source_lt_of_inactive_boundary hτ.mono hb hd hx)) hrev

/-- Semantic impossibility from the source-order rejection, with no consistency
assumption. Grade one and an inhabited full target are used only for necessity. -/
theorem no_lift_of_inactive_collision (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hbad : ∀ c : Controller D BJ, ∃ d : D.below BJ, ∃ x : X,
      q d < γ ∧ γ ≤ p x ∧ c.row sem (embed x) ≤ c.row sem d) :
    ¬ HasLift (sem := sem) embed p q γ :=
  fun h => no_rowQuery_of_inactive_collision hbad (rowQuery_of_lift hgrade c₀ h)

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.MixedRowDecoding
section _Consolidated_019

/-! # Decode short new rows and long original rows together

At each owner, either its row is short at its own grade, or the outer witness
reflects bottom on its actual lower-domain values. The former uses repaired
composition; the latter uses the source-block criterion. No global bottom
reflection, shortness of original rows, or lawful-image hypothesis is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SharpWitnessComposition
open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Ownerwise mixed transport: short new rows and finitely reflecting old rows
can coexist on one actual scheme. -/
theorem map_respects_of_short_or_reflecting {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hc : ∀ c : D.below BJ,
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1),
        ν (r (CellScheme.below.incl c d)) = ⊥ ↔ r (CellScheme.below.incl c d) = ⊥)) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  apply map_respects_of_short_or_local hr hK hν
  intro c
  rcases hc c with hs | hb
  · exact Or.inl hs
  · right
    have hlocal := (map_respects_iff_rowBlockBottom (hr.mono c.2)
      (fun d => d.2.2.trans (hK c)) (boundedMap_of_witness hν)).mpr
      (rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects (hr.mono c.2)) hb)
    exact hlocal.locality ⟨c.1, GradedLe.refl _⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.SourcePrefixRows
section _Consolidated_020

/-! # Common-grid rows with all lower-controller occurrences retained

The row-layer step of the coupled source-prefix construction. A finite grid
and boundary profiles determine every same-grade cross-reading. Previously
constructed lower sections are used once, as whole sections. Their grid
agreement is the grade-induction hypothesis, not assumed future locality.

This module constructs the new/new faithful incidences and full-index
availability. It does not claim the lower-section induction, geometric
installation, bountifulness, or maximal coatom supply.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourcePrefixRows

open Transform Value ExtOrd

variable {X Y Q : Type*}

def Agree (a b : X → ExtOrd) (h : ExtOrd) : Prop :=
  ∀ x, min (a x) h = min (b x) h

theorem Agree.mono {a b : X → ExtOrd} {h c : ExtOrd}
    (hab : Agree a b h) (hc : c ≤ h) : Agree a b c := by
  intro x
  have hh := congrArg (fun z => min z c) (hab x)
  simpa only [min_assoc, min_eq_right hc] using hh

/-- Lift a scalar decoder comparison to all occurrences of two sections.
The comparison is needed only at actual common source values strictly below
their agreement cut. Values at or above the cut are handled by monotonicity.
This consumes, but does not assert existence of, the right-filled decoder
comparison required by the coupled construction. -/
theorem Agree.decode {a b : X → ExtOrd} {s h : ExtOrd} {ν μ : ExtOrd → ExtOrd}
    (hab : Agree a b s) (hν : Monotone ν) (hμ : Monotone μ)
    (hsν : h ≤ ν s) (hsμ : h ≤ μ s)
    (hcompare : ∀ d, a d < s → min (ν (a d)) h = min (μ (a d)) h) :
    Agree (fun d => ν (a d)) (fun d => μ (b d)) h := by
  intro d
  change min (ν (a d)) h = min (μ (b d)) h
  by_cases hd : a d < s
  · have hb : b d < s := by
      by_contra hn
      have he := hab d
      rw [min_eq_left hd.le, min_eq_right (le_of_not_gt hn)] at he
      exact (ne_of_lt hd) he
    have he := hab d
    rw [min_eq_left hd.le, min_eq_left hb.le] at he
    rw [← he]
    exact hcompare d hd
  · have ha : s ≤ a d := le_of_not_gt hd
    have hb : s ≤ b d := by
      have he := hab d
      rw [min_eq_right ha] at he
      exact he.trans_le (min_le_left _ _)
    rw [min_eq_right (hsν.trans (hν ha)), min_eq_right (hsμ.trans (hμ hb))]

open Classical in
noncomputable def cut (G : Finset ExtOrd) (a b : X → ExtOrd) : ExtOrd :=
  (G.filter (Agree a b)).sup id

theorem cut_le {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ h ∈ G, h ≤ H) (a b : X → ExtOrd) : cut G a b ≤ H := by
  classical
  apply Finset.sup_le
  intro h hh
  exact hG h (Finset.mem_filter.mp hh).1

theorem le_cut {G : Finset ExtOrd} {a b : X → ExtOrd} {h : ExtOrd}
    (hh : h ∈ G) (ha : Agree a b h) : h ≤ cut G a b := by
  classical
  exact Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hh, ha⟩)

theorem cut_mem {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    cut G a b ∈ G := by
  classical
  have hn : (G.filter (Agree a b)).Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨hbot, fun _ => by simp⟩⟩
  obtain ⟨h, hh, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
  change h = cut G a b at he
  exact he ▸ (Finset.mem_filter.mp hh).1

theorem agree_cut {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    Agree a b (cut G a b) := by
  classical
  have hn : (G.filter (Agree a b)).Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨hbot, fun _ => by simp⟩⟩
  obtain ⟨h, hh, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
  change h = cut G a b at he
  exact he ▸ (Finset.mem_filter.mp hh).2

theorem cut_symm {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    cut G a b = cut G b a := by
  apply le_antisymm
  · exact le_cut (cut_mem hbot a b) (fun x => (agree_cut hbot a b x).symm)
  · exact le_cut (cut_mem hbot b a) (fun x => (agree_cut hbot b a x).symm)

theorem cut_refl {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H) (a : X → ExtOrd) :
    cut G a a = H :=
  le_antisymm (cut_le hG a a) (le_cut hH (fun _ => rfl))

theorem cut_triangle {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b c : X → ExtOrd) :
    min (cut G a b) (cut G b c) ≤ cut G a c := by
  have hm : min (cut G a b) (cut G b c) ∈ G := by
    rcases le_total (cut G a b) (cut G b c) with h | h
    · simpa only [min_eq_left h] using cut_mem hbot a b
    · simpa only [min_eq_right h] using cut_mem hbot b c
  apply le_cut hm
  intro x
  exact ((agree_cut hbot a b).mono (min_le_left _ _) x).trans
    ((agree_cut hbot b c).mono (min_le_right _ _) x)

theorem cross_agreement {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b c : X → ExtOrd) :
    min (cut G a c) (cut G a b) = min (cut G b c) (cut G a b) := by
  apply le_antisymm
  · apply le_min _ (min_le_right _ _)
    have hh := cut_triangle hbot b a c
    rw [cut_symm hbot b a, min_comm] at hh
    exact hh
  · apply le_min _ (min_le_right _ _)
    simpa only [min_comm] using cut_triangle hbot a b c

/-- Proper cells, existing full lower controllers, and the new controllers
remain distinct occurrences. -/
abbrev Occ (X Y Q : Type*) := (X ⊕ Y) ⊕ Q

def grade (gx : X → ℕ) (gy : Y → ℕ) (k : ℕ) : Occ X Y Q → ℕ :=
  Sum.elim (Sum.elim gx gy) (fun _ => k)

noncomputable def row (G : Finset ExtOrd) (a : Q → X → ExtOrd)
    (lower : Q → Y → ExtOrd) (q : Q) : Occ X Y Q → ExtOrd
  | .inl (.inl x) => a q x
  | .inl (.inr y) => lower q y
  | .inr p => cut G (a q) (a p)

/-- This is precisely the lower-grade induction hypothesis consumed by
the row formula. No faithful incidence is included in it. -/
def GridCompatible (G : Finset ExtOrd) (a : Q → X → ExtOrd)
    (lower : Q → Y → ExtOrd) : Prop :=
  ∀ p q h, h ∈ G → Agree (a p) (a q) h → Agree (lower p) (lower q) h

theorem whole_agreement {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) (p q : Q) :
    Agree (row G a lower p) (row G a lower q) (cut G (a p) (a q)) := by
  intro d
  rcases d with (x | y) | r
  · exact agree_cut hbot (a p) (a q) x
  · exact hlower p q _ (cut_mem hbot _ _) (agree_cut hbot _ _) y
  · exact cross_agreement hbot (a p) (a q) (a r)

theorem whole_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) {p q : Q} {h : ExtOrd}
    (hh : h ∈ G) (ha : Agree (a p) (a q) h) :
    Agree (row G a lower p) (row G a lower q) h :=
  (whole_agreement hbot hlower p q).mono (le_cut hh ha)

theorem diagonal {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    (a : Q → X → ExtOrd) (lower : Q → Y → ExtOrd) (q : Q) :
    row G a lower q (.inr q) = H := cut_refl hH hG _

theorem row_bound {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ h ∈ G, h ≤ H) {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    (q : Q) (d : Occ X Y Q) : row G a lower q d ≤ H := by
  rcases d with (x | y) | p
  · exact ha q x
  · exact hl q y
  · exact cut_le hG _ _

/-- Every requester is dominated by this row's own full-index controller.
The witness is an actual occurrence of the constructed row layer. -/
theorem full_availability {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    (q : Q) (d : Occ X Y Q) :
    ∃ p : Q, row G a lower q d ≤ row G a lower q (.inr p) := by
  refine ⟨q, ?_⟩
  rw [diagonal hH hG]
  exact row_bound hG ha hl q d

theorem grade_le {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k) (d : Occ X Y Q) :
    grade gx gy k d ≤ k := by
  rcases d with (x | y) | q
  · exact hx x
  · exact hy y
  · exact le_rfl

theorem row_orderly {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, SelfVis (gx x) (a q x))
    (hl : ∀ q y, SelfVis (gy y) (lower q y)) (q : Q) :
    ∀ d, SelfVis (grade gx gy k d) (row G a lower q d) := by
  intro d
  rcases d with (x | y) | p
  · exact ha q x
  · exact hl q y
  · exact hG _ (cut_mem hbot _ _)

/-- A direct identity-and-cap witness handles every new controller. The
target cap is its actual reading in the owning row, not the row ceiling. -/
theorem controller_locality {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k)
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) (p q : Q) :
    TransformsTo (grade gx gy k) (row G a lower p)
      (fun d => min (row G a lower q d) (row G a lower q (.inr p))) := by
  have he : (fun d => min (row G a lower p d) (cut G (a q) (a p))) =
      (fun d => min (row G a lower q d) (cut G (a q) (a p))) :=
    funext fun d => (whole_agreement hbot hlower q p d).symm
  have ht := (TransformsTo.refl (grade := grade gx gy k) (row G a lower p)).cap
    (grade_le hx hy) (hG _ (cut_mem hbot (a q) (a p)))
  rw [he] at ht
  exact ht

/-- All new-controller incidences still hold after an arbitrary normalized
decoder. Shortness is needed only of the new source rows. The repaired
witness has clause 5 at all thresholds, not merely on observed sources. -/
theorem decoded_controller_locality {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k K : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k) (hkK : k ≤ K)
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower)
    (hshort : ∀ p d, SharpWitnessComposition.Short k (row G a lower p d))
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν) (p q : Q) :
    TransformsTo (grade gx gy k) (row G a lower p)
      (fun d => min (ν (row G a lower q d)) (ν (row G a lower q (.inr p)))) := by
  exact SharpWitnessComposition.map_capped_locality
    (c := (.inr p : Occ X Y Q)) (grade_le hx hy) hkK (hshort p)
    (hG _ (cut_mem hbot (a q) (a p)))
    (controller_locality hbot hx hy hG hlower p q) hν

theorem decoded_full_availability {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    {ν : ExtOrd → ExtOrd} (hν : Monotone ν) (q : Q) (d : Occ X Y Q) :
    ∃ p : Q, ν (row G a lower q d) ≤ ν (row G a lower q (.inr p)) := by
  obtain ⟨p, hp⟩ := full_availability hH hG ha hl q d
  exact ⟨p, hν hp⟩

/-! ## Boundary-orbit support and hidden prefixes

The support predicate records actual boundary occurrences, not merely a set
of numerical blocks. The lower section's support is an induction hypothesis;
the support of every new-controller reading follows from the row formula.
-/

/-- Values permitted in a supported section. In particular an invisible
auxiliary must be a boundary value or a replacement of one, unless it is
itself a designated grid point. -/
def Supported (G : Finset ExtOrd) (k : ℕ) (b : X → ExtOrd) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x ∈ G ∨ (∃ d, x = b d) ∨
    ∃ d i, i ≤ k ∧ x = extVisibilityReplace (b d) k i

theorem row_supported {G : Finset ExtOrd} (hbot : ⊥ ∈ G) {k : ℕ}
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hl : ∀ q y, Supported G k (a q) (lower q y)) (q : Q) :
    ∀ d, Supported G k (a q) (row G a lower q d) := by
  intro d
  rcases d with (x | y) | p
  · exact Or.inr (Or.inr (Or.inl ⟨x, rfl⟩))
  · exact hl q y
  · exact Or.inr (Or.inl (cut_mem hbot _ _))

/-- A replacement strictly below a visible cut has its actual boundary
anchor strictly below that cut too. No order reflection of a decoder is
used here. -/
theorem anchor_lt_of_replace_lt {b h : ExtOrd} {k i : ℕ}
    (hh : SelfVis k h) (hb : extVisibilityReplace b k i < h) : b < h := by
  by_contra hn
  exact (not_le_of_gt hb) (le_extVisibilityReplace_of_selfVis_le hh (le_of_not_gt hn))

/-- Fixing the grid and the literal proper prefix fixes all supported
auxiliaries below the cut, even those invisible at the controller grade.
The orbit case uses clause 5, not an assumed action on hidden values. -/
theorem fixes_supported_prefix {G : Finset ExtOrd} {k : ℕ}
    {b : X → ExtOrd} {h x : ExtOrd} {ν : ExtOrd → ExtOrd}
    (hν : Witness (gTop k) ν) (hh : SelfVis k h)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, b d < h → ν (b d) = b d)
    (hs : Supported G k b x) (hx : x < h) : ν x = x := by
  rcases hs with rfl | hxG | ⟨d, rfl⟩ | ⟨d, i, hi, rfl⟩
  · exact hν.bot
  · exact hgrid x hxG hx
  · exact hboundary d hx
  · rw [hν.clause5 (b d) k (by rw [gTop_of_le le_rfl]; exact le_top) i hi,
      hboundary d (anchor_lt_of_replace_lt hh hx)]

/-- A monotone decoder fixing supported values below the cut and not lowering
the cut preserves all capped readings of a supported section. This includes
bottom and literal top cuts, with no strict-positive-cap assumption. -/
theorem decode_supported_prefix {G : Finset ExtOrd} {k : ℕ}
    {b : X → ExtOrd} {s : Y → ExtOrd} {h : ExtOrd} {ν : ExtOrd → ExtOrd}
    (hν : Witness (gTop k) ν) (hh : SelfVis k h)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, b d < h → ν (b d) = b d)
    (hcut : h ≤ ν h) (hs : ∀ d, Supported G k b (s d)) :
    Agree (fun d => ν (s d)) s h := by
  intro d
  change min (ν (s d)) h = min (s d) h
  by_cases hd : s d < h
  · rw [fixes_supported_prefix hν hh hgrid hboundary (hs d) hd]
  · have hle : h ≤ s d := le_of_not_gt hd
    rw [min_eq_right (hcut.trans (hν.mono hle)), min_eq_right hle]

/-- The precise source-prefix conclusion for the constructed row layer.
Literal boundary readback and agreement at every auxiliary follow from the
decoder's boundary equations and lower-grade support/grid compatibility.
Whole-domain lawfulness still needs the proper/lower incoming incidences;
this theorem does not assume or assert those unconstructed incidences. -/
theorem decoded_source_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G) {k : ℕ}
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower)
    (hsupport : ∀ q y, Supported G k (a q) (lower q y))
    {p q : Q} {h : ExtOrd} (hhG : h ∈ G) (hh : SelfVis k h)
    (hpq : Agree (a p) (a q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, a q d < h → ν (a q d) = a q d)
    (hcut : h ≤ ν h) {r : X → ExtOrd} (hread : ∀ d, ν (a q d) = r d) :
    (∀ d, ν (row G a lower q (.inl (.inl d))) = r d) ∧
      Agree (fun d => ν (row G a lower q d)) (row G a lower p) h := by
  refine ⟨hread, ?_⟩
  have hfix := decode_supported_prefix hν hh hgrid hboundary hcut
    (row_supported hbot hsupport q)
  intro d
  exact (hfix d).trans ((whole_prefix hbot hlower hhG hpq d).symm)

end VaughtConjecture.Knight.SourcePrefixRows

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.SourcePrefixLayer
section _Consolidated_021

/-! # Installing one common-prefix controller layer

On an actual finite cell scheme, replace the rows at one maximal full-scope
grade by common-prefix rows. All other rows stay literal. The input profiles
are lawful only on the already constructed lower domains. The new-controller
incidences and their availability are constructed here, not input assumptions.

This is the row-installation half of the coupled grade induction. Existence
of the supported, grid-compatible selected lower profiles is still separate;
no full source-prefix extension or bountifulness theorem is claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourcePrefixLayer

open Transform Value ExtOrd SourcePrefixRows

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

abbrev Controller (D : CellScheme A) (k : ℕ) := {c : Cell D // D.cell c = (A, k)}

/-- An old owner's entire lower domain is old. In particular no full-scope
controller at grade `k` has been smuggled into a proper face. -/
theorem below_old (hmax : ∀ d : Cell D, D.grade d ≤ k)
    {c : Cell D} (hc : D.cell c ≠ (A, k)) (d : D.below (D.cell c)) :
    D.cell d.1 ≠ (A, k) := by
  intro hd
  apply hc
  apply Prod.ext
  · apply Finset.Subset.antisymm (D.isPlan.subset_of_mem (D.scope_mem_plan c))
    change A ⊆ (D.cell c).1
    simpa only [hd] using d.2.1
  · apply le_antisymm (hmax c)
    change k ≤ (D.cell c).2
    simpa only [hd] using d.2.2

/-- The actual lower-domain input to one grade step. `lower_lawful` concerns
only old owners. `grid_agreement` is the grid-agreement invariant of the already
constructed whole lower sections, not new-row locality or future completion.
The new-controller source readings are not fields: `profile` constructs them.
-/
structure Data (D : CellScheme A) (k : ℕ) (X : Type*) where
  base : Semantics D
  max_grade : ∀ d : Cell D, D.grade d ≤ k
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis k h
  boundary : Controller D k → X → ExtOrd
  lower : Controller D k → Cell D → ExtOrd
  lower_bound : ∀ q d, D.cell d ≠ (A, k) → lower q d ≤ ceiling
  lower_lawful : ∀ q c, D.cell c ≠ (A, k) →
    RespectsSemanticsBelow base (D.cell c) (fun d => lower q d.1)
  grid_agreement : ∀ p q h, h ∈ grid → Agree (boundary p) (boundary q) h →
    ∀ d, D.cell d ≠ (A, k) → min (lower p d) h = min (lower q d) h

namespace Data

variable (F : Data D k X)

noncomputable def profile (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then cut F.grid (F.boundary q) (F.boundary ⟨d, hd⟩)
  else F.lower q d

theorem profile_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    F.profile q d = F.lower q d := by simp only [profile, hd, ↓reduceDIte]

theorem profile_new (q p : Controller D k) :
    F.profile q p.1 = cut F.grid (F.boundary q) (F.boundary p) := by
  simp only [profile, p.2, ↓reduceDIte]

theorem profile_diagonal (q : Controller D k) : F.profile q q.1 = F.ceiling := by
  rw [F.profile_new]
  exact cut_refl F.ceiling_mem F.grid_bound _

theorem profile_bound (q : Controller D k) (d : Cell D) : F.profile q d ≤ F.ceiling := by
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact cut_le F.grid_bound _ _
  · rw [F.profile_old q hd]
    exact F.lower_bound q d hd

theorem profile_visible (q : Controller D k) (d : Cell D) :
    SelfVis (D.grade d) (F.profile q d) := by
  by_cases hd : D.cell d = (A, k)
  · have hg : D.grade d = k := congrArg Prod.snd hd
    rw [hg, show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact F.grid_visible _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q hd]
    exact ((F.lower_lawful q d hd).orderly ⟨d, GradedLe.refl _⟩).symm

theorem profile_agreement (q p : Controller D k) :
    Agree (F.profile q) (F.profile p) (cut F.grid (F.boundary q) (F.boundary p)) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new, F.profile_new]
    exact cross_agreement F.bot_mem _ _ _
  · rw [F.profile_old q hd, F.profile_old p hd]
    exact F.grid_agreement q p _ (cut_mem F.bot_mem _ _) (agree_cut F.bot_mem _ _) d hd

theorem profile_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (F.profile p) (F.profile q) h :=
  (F.profile_agreement p q).mono (le_cut hh hpq)

/-- Shortness of new rows is proved entry by entry, not imposed as a new-row
locality assumption. Only the selected old part and source grid are inputs. -/
theorem profile_short
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d)) (q : Controller D k) :
    ∀ d, SharpWitnessComposition.Short k (F.profile q d) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact hgrid _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q hd]
    exact hlower q d hd

theorem profile_supported
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      Supported F.grid k (F.boundary q) (F.lower q d)) (q : Controller D k) :
    ∀ d, Supported F.grid k (F.boundary q) (F.profile q d) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact Or.inr (Or.inl (cut_mem F.bot_mem _ _))
  · rw [F.profile_old q hd]
    exact hlower q d hd

/-- The scalar comparison gives whole-section grid compatibility, including
every lower and new controller. This is the implication used to close the
next grade's invariant once the right-filled decoders have been constructed.
-/
theorem decoded_profiles_agree
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d))
    (p q : Controller D k) {ν μ : ExtOrd → ExtOrd} {h : ExtOrd}
    (hν : Monotone ν) (hμ : Monotone μ)
    (hp : h ≤ ν (cut F.grid (F.boundary p) (F.boundary q)))
    (hq : h ≤ μ (cut F.grid (F.boundary p) (F.boundary q)))
    (hcompare : ∀ x, SharpWitnessComposition.Short k x →
      x < cut F.grid (F.boundary p) (F.boundary q) → min (ν x) h = min (μ x) h) :
    Agree (fun d => ν (F.profile p d)) (fun d => μ (F.profile q d)) h :=
  (F.profile_agreement p q).decode hν hμ hp hq
    (fun d hd => hcompare _ (F.profile_short hgrid hlower p d) hd)

noncomputable def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then F.profile ⟨c, hc⟩ d.1 else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · exact (F.profile_visible ⟨c, hc⟩ d.1).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    F.rows.E q.1 d = F.profile q d.1 := by
  simp only [rows, q.2, ↓reduceDIte]

/-- Full-source shortness propagates from the preceding layers. -/
theorem full_source_short
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d))
    (hbase : ∀ c : Cell D, D.scope c = A → D.cell c ≠ (A, k) →
      ∀ d : D.below (D.cell c), SharpWitnessComposition.Short (D.grade c) (F.base.E c d)) :
    ∀ c : Cell D, D.scope c = A → ∀ d : D.below (D.cell c),
      SharpWitnessComposition.Short (D.grade c) (F.rows.E c d) := by
  intro c hs d
  by_cases hc : D.cell c = (A, k)
  · have he : F.rows.E c d = F.profile ⟨c, hc⟩ d.1 := F.row_new ⟨c, hc⟩ d
    rw [he, show D.grade c = k from congrArg Prod.snd hc]
    exact F.profile_short hgrid hlower ⟨c, hc⟩ d.1
  · rw [F.row_old hc]
    exact hbase c hs hc d

/-- Respect on each old lower domain is literally unchanged. -/
theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow F.rows (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [F.row_old (below_old F.max_grade hc d)] using hr.locality d
  · intro d
    rw [F.row_old (below_old F.max_grade hc d)]
    exact hr.locality d

/-- Locality at every newly installed controller, using its actual
cross-reading as cap. The identity-and-cap witness covers the whole lower
domain, including every previously installed auxiliary. -/
theorem new_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      (F.rows.E p.1) (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1) (F.rows.E p.1)).cap
    (fun d => F.max_grade d.1)
    (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min (F.rows.E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
    funext d
    rw [F.row_new, F.profile_new]
    exact (F.profile_agreement q p d.1).symm
  rwa [he] at ht

/-- A constructed whole row is lawful on the actual carrier. Old-target
availability is taken from that target's lawful lower section; new-target
availability uses the row's own diagonal controller inside the target.
No whole-section lawfulness is assumed. -/
theorem profile_respects (q : Controller D k) : RespectsSemantics F.rows (F.profile q) where
  orderly d := (F.profile_visible q d).symm
  locality c := by
    by_cases hc : D.cell c = (A, k)
    · exact F.new_locality q ⟨c, hc⟩
    · have ht := (F.lower_lawful q c hc).locality ⟨c, GradedLe.refl _⟩
      simpa only [F.row_old hc, F.profile_old q hc,
        F.profile_old q (below_old F.max_grade hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t = (A, k)
    · refine ⟨q.1, q.2.trans ht.symm, ?_⟩
      rw [F.profile_diagonal]
      exact F.profile_bound q c
    · have hc : GradedLe (D.cell c) (D.cell t) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t ht).availability
        ⟨c, hc⟩ ⟨t, GradedLe.refl _⟩ hs hg
      refine ⟨w.1, hw, ?_⟩
      simpa only [F.profile_old q (below_old F.max_grade ht ⟨c, hc⟩),
        F.profile_old q (below_old F.max_grade ht w)] using hle

/-- The actual one-layer consistency constructor. It consumes consistency
only at old owners, never a consistency assumption for the rows it creates. -/
theorem consistent
    (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
      RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · let q : Controller D k := ⟨c, hc⟩
    have hp := F.profile_respects q
    have he : F.rows.E q.1 = fun d => F.profile q d.1 := funext (F.row_new q)
    change RespectsSemanticsBelow F.rows (D.cell q.1) (F.rows.E q.1)
    refine ⟨F.rows.orderly c, ?_, ?_⟩
    · intro d
      simpa only [he, CellScheme.below.incl] using hp.locality d.1
    · intro d t hs hg
      obtain ⟨w, hw, hle⟩ := hp.availability d.1 t.1 hs hg
      refine ⟨⟨w, ?_⟩, hw, ?_⟩
      · rw [hw]
        exact t.2
      · simpa only [he] using hle
  · rw [F.row_old hc]
    exact (F.old_respects_iff hc).mpr (hbase c hc)

/-- Decode a constructed row without assuming that protected proper rows
are short. Proper-owner locality comes from the literal decoded boundary.
All full-scope source rows are grade-short by the coupled construction, so
the repaired composition theorem supplies their faithful witnesses, including
clause 5 at every threshold. Availability is transported on actual indices.
-/
theorem decoded_respects (q : Controller D k) {K : ℕ} (hkK : k ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν)
    (hproper : ∀ c : Cell D, D.scope c ≠ A →
      RespectsSemanticsBelow F.base (D.cell c) (fun d => ν (F.lower q d.1)))
    (hshort : ∀ c : Cell D, D.scope c = A → ∀ d : D.below (D.cell c),
      SharpWitnessComposition.Short (D.grade c) (F.rows.E c d)) :
    RespectsSemantics F.rows (fun d => ν (F.profile q d)) where
  orderly d := by
    have h := hν.clause5 (F.profile q d) (D.grade d)
      (by rw [gTop_of_le ((F.max_grade d).trans hkK)]; exact le_top) (D.grade d) le_rfl
    rwa [F.profile_visible q d] at h
  locality c := by
    by_cases hc : D.scope c = A
    · exact SharpWitnessComposition.map_capped_locality
        (grade := fun d : D.below (D.cell c) => D.grade d.1)
        (c := (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)))
        (p := fun d : D.below (D.cell c) => F.profile q d.1) (fun d => d.2.2)
        ((F.max_grade c).trans hkK) (hshort c hc) (F.profile_visible q c)
        ((F.profile_respects q).locality c) hν
    · have hc' : D.cell c ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
      have ht := (hproper c hc).locality ⟨c, GradedLe.refl _⟩
      simpa only [F.row_old hc', F.profile_old q hc',
        F.profile_old q (below_old F.max_grade hc' _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (F.profile_respects q).availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

/-- The hidden-prefix conclusion on actual occurrences. Lower support is
used only to fix hidden sub-cut values; all cross-controller values are
already supported by their membership in the constructed source grid. -/
theorem decoded_prefix
    (hsupport : ∀ q d, D.cell d ≠ (A, k) →
      Supported F.grid k (F.boundary q) (F.lower q d))
    {p q : Controller D k} {h : ExtOrd} (hh : h ∈ F.grid)
    (hpq : Agree (F.boundary p) (F.boundary q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν)
    (hgrid : ∀ t ∈ F.grid, t < h → ν t = t)
    (hboundary : ∀ d, F.boundary q d < h → ν (F.boundary q d) = F.boundary q d)
    (hcut : h ≤ ν h) :
    Agree (fun d => ν (F.profile q d)) (F.profile p) h := by
  have hfix := decode_supported_prefix hν (F.grid_visible h hh) hgrid hboundary hcut
    (F.profile_supported hsupport q)
  intro d
  exact (hfix d).trans ((F.profile_prefix hh hpq d).symm)

end Data

end VaughtConjecture.Knight.SourcePrefixLayer

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.StageReindex
section _Consolidated_022

/-! # Reindexing of labelled types, and the transport theorem for face restrictions

**Reindexing** (`StageType.Reindex q q'`): a bijection of the cells preserving the plan, the
graded indices, the labels and the rows.  It is the literal "same labelled type up to the
enumeration of the cells".

**The transport theorem** (`reindex_restrictFace`): a labelled type `q` whose cells are in
bijection with the visible cells of `t` along a face `f` — graded indices, labels and rows
agreeing through the bijection — is a reindexing of the face restriction `t.restrictFace f`.
No monotonicity of the bijection is needed: the canonical enumeration of the restriction
(`toCell`, increasing) is absorbed by the reindexing.  `restrictEquiv` is the bijection between
the restricted cells and the visible cells.

Consumers: the fresh face of the two-context amalgam (`Knight/TwoContextPrescribedPair.lean`),
where the copy embedding is not monotone in the cell indices, so `typeMap` gives only the
restriction with the induced enumeration; the transport theorem turns it into the literal
face equation up to reindexing.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

section Reindex

variable {α : Ordinal.{0}} {m n : ℕ}

/-- **A reindexing of labelled types**: a bijection of cells preserving the plan, the graded
indices, the labels and the rows. -/
def StageType.Reindex (q q' : S α m) : Prop :=
  q'.scheme.scheme.plan = q.scheme.scheme.plan ∧
  ∃ e : Cell q.scheme.scheme ≃ Cell q'.scheme.scheme,
    (∀ c, q'.scheme.scheme.cell (e c) = q.scheme.scheme.cell c) ∧
    (∀ c, q'.label (e c) = q.label c) ∧
    (∀ (Sig : Cell q.scheme.scheme) (d : q.scheme.scheme.below (q.scheme.scheme.cell Sig))
      (hd : GradedLe (q'.scheme.scheme.cell (e d.1)) (q'.scheme.scheme.cell (e Sig))),
      q'.scheme.rows.E (e Sig) ⟨e d.1, hd⟩ = q.scheme.rows.E Sig d)

/-- The restricted cells are in bijection with the visible cells (the cell map, onto). -/
noncomputable def restrictEquiv (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) :
    Cell (D.restrictFace f hr) ≃ {d : Cell D // D.scope d ⊆ Finset.univ.image f} :=
  Equiv.ofBijective
    (fun i => ⟨toCell D f hr i, CellScheme.restrictFace.scope_toCell_subset D f hr i⟩)
    ⟨fun i j h => by
      have h' := congrArg Subtype.val h
      dsimp only at h'
      exact CellScheme.restrictFace.toCell_injective D f hr h',
     fun d => by
      obtain ⟨i, hi⟩ := CellScheme.restrictFace.exists_toCell_eq D f hr d.2
      exact ⟨i, Subtype.ext hi⟩⟩

theorem restrictEquiv_val (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) (i : Cell (D.restrictFace f hr)) :
    (restrictEquiv D f hr i).1 = toCell D f hr i := rfl

theorem toCell_restrictEquiv_symm (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) (d : {d : Cell D // D.scope d ⊆ Finset.univ.image f}) :
    toCell D f hr ((restrictEquiv D f hr).symm d) = d.1 := by
  rw [← restrictEquiv_val, Equiv.apply_symm_apply]

theorem restrictFace_cell_eq (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).cell i = D.pullCell f (toCell D f hr i) := rfl

/-- **The transport theorem**: a labelled type in bijection with the visible cells of `t` along
`f`, with agreeing indices, labels and rows, is a reindexing of the face restriction. -/
theorem reindex_restrictFace (t : S α n) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ t.scheme.scheme.plan) (q : S α m)
    (φ : Cell q.scheme.scheme ≃
      {d : Cell t.scheme.scheme // t.scheme.scheme.scope d ⊆ Finset.univ.image f})
    (hplan : (t.scheme.scheme.restrictFace f hr).plan = q.scheme.scheme.plan)
    (hcell : ∀ c, t.scheme.scheme.pullCell f (φ c).1 = q.scheme.scheme.cell c)
    (hlabel : ∀ c, t.label (φ c).1 = q.label c)
    (hrow : ∀ (Sig : Cell q.scheme.scheme) (d : q.scheme.scheme.below (q.scheme.scheme.cell Sig))
      (d' : t.scheme.scheme.below (t.scheme.scheme.cell (φ Sig).1)),
      d'.1 = (φ d.1).1 → t.scheme.rows.E (φ Sig).1 d' = q.scheme.rows.E Sig d) :
    StageType.Reindex q (t.restrictFace f hr) := by
  refine ⟨hplan, φ.trans (restrictEquiv t.scheme.scheme f hr).symm, ?_, ?_, ?_⟩
  · intro c
    change (t.scheme.scheme.restrictFace f hr).cell ((restrictEquiv _ f hr).symm (φ c)) = _
    rw [restrictFace_cell_eq, toCell_restrictEquiv_symm]
    exact hcell c
  · intro c
    change t.label (toCell t.scheme.scheme f hr ((restrictEquiv _ f hr).symm (φ c))) = _
    rw [toCell_restrictEquiv_symm]
    exact hlabel c
  · intro Sig d hd
    change t.scheme.rows.E (toCell t.scheme.scheme f hr ((restrictEquiv _ f hr).symm (φ Sig)))
      (belowMap t.scheme.scheme f hr _ ⟨_, hd⟩) = _
    have e1 := toCell_restrictEquiv_symm t.scheme.scheme f hr (φ Sig)
    have e2 := toCell_restrictEquiv_symm t.scheme.scheme f hr (φ d.1)
    have hle : GradedLe (t.scheme.scheme.cell (φ d.1).1) (t.scheme.scheme.cell (φ Sig).1) := by
      have h0 := (belowMap t.scheme.scheme f hr ((restrictEquiv _ f hr).symm (φ Sig))
        ⟨(restrictEquiv _ f hr).symm (φ d.1), hd⟩).2
      change GradedLe (t.scheme.scheme.cell (toCell _ f hr ((restrictEquiv _ f hr).symm (φ d.1))))
        (t.scheme.scheme.cell (toCell _ f hr ((restrictEquiv _ f hr).symm (φ Sig)))) at h0
      rw [e1, e2] at h0; exact h0
    refine (t.scheme.rows.E_congr' e1 (d' := ⟨(φ d.1).1, hle⟩) ?_).trans (hrow Sig d _ rfl)
    exact e2

end Reindex

end VaughtConjecture.Knight

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.TwoContextInputs
section _Consolidated_023

/-! # The two inputs of the two-context experiment, and the three-cell family

* **Input A** is `semScheme₀` (`family₀`: level-three cells `a₁ = (t₀, ω+3)`, `a₂ = (t₀, ω+4)`).
* **Input B** is `semScheme₁` (`family₁`: one level-three cell `b₁ = (t₁, ω·2+3)`, the same proper
  row `v₀ = ω+1` and the same lower levels `H₀c`, `s₀c`), unconditional by the general grade-one
  reduction `Family.properToFull_of_S₁`: every family whose level-one cells are all the shared
  witness `H₀c` is bountiful, by `family₀`'s argument.
* **The three-cell family** `family₂` (`S₃ = {a₁, a₂, b₁}`) holds both inputs' level-three cells
  over the shared lower levels; it is legal and bountiful (`semScheme₂`) and hosts the mixed
  controllers of the glued domain (`Knight/TwoContextGlue.lean`).

The two inputs differ above the shared lower levels (`family₁_distinct_from_family₀`).
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section General
variable {F : Family st₀}

/-- A cell of graded index `(univ, 1)` is a level-one cell. -/
theorem Family.exists_S₁_of_cellX {w : F.X} (h : F.cellX w = (Finset.univ, 1)) :
    ∃ H : ↥F.S₁, w = .inr (.inl H) := by
  rcases w with c | H | s | a
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact ⟨H, rfl⟩
  · exact absurd (congrArg Prod.snd h) (by decide : (2 : ℕ) ≠ 1)
  · exact absurd (congrArg Prod.snd h) (by decide : (3 : ℕ) ≠ 1)

/-- **Step 4**: the constant labelling respects the semantics on the grade-one lower set. -/
theorem Family.respects_constLabel_one_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) {u' : ExtOrd}
    (hu' : SelfVis 1 u') :
    RespectsSemanticsBelow F.rows (Finset.univ, 1)
      (F.constLabel (Finset.univ, 1) u') := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (F.cellX (F.e.symm d.1)).2
        (F.constLabel (Finset.univ, 1) u' d) := by
      change SelfVis _ (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥)
      split_ifs with hd
      · exact hu'.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    have hSig1 : (F.cellX (F.e.symm Sig.1)).2 ≤ 1 := Sig.2.2
    have hgr : ∀ d : F.scheme.below (F.scheme.cell Sig.1),
        F.scheme.grade d.1 ≤ 1 := fun d => (d.2.2 : _ ≤ _).trans hSig1
    have htarget : (fun d : F.scheme.below (F.scheme.cell Sig.1) =>
        min (F.constLabel (Finset.univ, 1) u' (CellScheme.below.incl Sig d))
          (F.constLabel (Finset.univ, 1) u' Sig)) = fun _ => u' := by
      funext d
      change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥)
        (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) = u'
      have hd1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := hgr d
      rw [ite_eq_left hd1, ite_eq_left hSig1, min_self]
    refine transformsTo_congr rfl rfl htarget.symm ?_
    rcases hx : F.e.symm Sig.1 with c | H | s | a
    · -- a proper cell: the constant source `v`
      have hc1 : c.gradeP ≤ 1 := by rw [hx] at hSig1; exact hSig1
      have hsrc : F.rows.E Sig.1 = fun _ => F.v := by
        funext d
        change F.rowX (F.e.symm Sig.1) _ = _
        rw [hx]
        change (if c.gradeP ≤ 1 then F.v else ⊥) = _
        rw [ite_eq_left hc1]
      exact transformsTo_congr rfl hsrc.symm rfl (transformsTo_const_const hgr F.v_ne hu')
    · -- the level-one cell: every source entry is nonbottom
      apply transformsTo_const_of_ne_bot hgr _ hu'
      intro d
      change F.rowX (F.e.symm Sig.1) (F.e.symm d.1) ≠ ⊥
      rw [hx]
      have hH : H.1 = H₀c := hS₁ _ H.2
      rcases hd : F.e.symm d.1 with c' | H' | s' | a'
      · have hc' : c'.gradeP ≤ 1 := by have := hgr d; rw [Family.grade_eq, hd] at this; exact this
        rw [Family.rowX_H_inl F H c' hc', hH]
        exact H₀c_G_ne_bot hc'
      · rw [Family.rowX_H_H, hH, hS₁ _ H'.2, meet₁_self]
        exact H₀c_δ_ne_bot
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · intro Sig Xi₀ _ hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) =
      if (F.cellX (F.e.symm Xi₀.1)).2 ≤ 1 then u' else ⊥
    have : (F.cellX (F.e.symm Sig.1)).2 = (F.cellX (F.e.symm Xi₀.1)).2 :=
      hg
    rw [this]

/-- **Steps 2–4**: the grade-one relabelling for `F`, in the form of the reviewer's
reduction. -/
theorem Family.gradeOne_relabel_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) :
    ∀ (q : F.scheme.below (Finset.univ, 1) → ExtOrd),
      RespectsSemanticsBelow F.rows (Finset.univ, 1) q →
      ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
        min u' γ = min (q (F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
          ⟨Finset.subset_univ _, le_rfl⟩)) γ →
        ∃ q' : F.scheme.below (Finset.univ, 1) → ExtOrd,
          RespectsSemanticsBelow F.rows (Finset.univ, 1) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  intro q hq γ u' _ hu' hag
  set s0c := F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩
    with hs0c
  by_cases hu : q s0c < γ
  · -- step 3: below the cap, the new value is the old one
    have heq : u' = q s0c := by
      rw [min_eq_left hu.le] at hag
      rcases lt_or_ge u' γ with h | h
      · rwa [min_eq_left h.le] at hag
      · rw [min_eq_right h] at hag
        exact absurd hag (ne_of_gt hu)
    exact ⟨q, hq, fun _ => rfl, heq.symm⟩
  · have hγu : γ ≤ q s0c := not_lt.mp hu
    have hγu' : γ ≤ u' := by
      rw [min_eq_right hγu] at hag
      by_contra h
      rw [min_eq_left (not_le.mp h).le] at hag
      exact (ne_of_lt (not_le.mp h)) hag
    -- step 2: every value of `q` is at least `γ`
    have hq_ge : ∀ d, γ ≤ q d := by
      intro d
      rcases hd : F.e.symm d.1 with c | H | s | a
      · have hc : c.gradeP = 1 := by
          have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
          rw [hd] at h1
          have h1' : c.gradeP ≤ 1 := h1
          have := c.gradeP_pos
          omega
        have hd_eq : d = F.cellOf (.inl c)
            ⟨Finset.subset_univ _, by change c.gradeP ≤ 1; omega⟩ := by
          apply Subtype.ext
          change d.1 = F.e (.inl c)
          rw [← hd, Equiv.apply_symm_apply]
        rw [hd_eq, F.respects_full_const hq le_rfl (c' := Prop3.s0) hc rfl]
        exact hγu
      · -- availability lifts `s0` to the (unique) level-one cell
        obtain ⟨Xi, hcell, hle⟩ := hq.availability s0c d
          (by
            change (F.cellX (F.e.symm (F.e (.inl .s0)))).1 ⊆
              (F.cellX (F.e.symm d.1)).1
            rw [Equiv.symm_apply_apply, hd]
            exact Finset.subset_univ _)
          (by
            change (F.cellX (F.e.symm (F.e (.inl .s0)))).2 =
              (F.cellX (F.e.symm d.1)).2
            rw [Equiv.symm_apply_apply, hd]
            rfl)
        have hXi : Xi = d := by
          have h1 : F.cellX (F.e.symm Xi.1) = (Finset.univ, 1) := by
            have := hcell
            rw [Family.cell_eq, Family.cell_eq, hd] at this
            exact this
          obtain ⟨H', hH'⟩ := F.exists_S₁_of_cellX h1
          apply Subtype.ext
          rw [← Equiv.apply_symm_apply F.e Xi.1, ← Equiv.apply_symm_apply F.e d.1,
            hH', hd, Subtype.ext ((hS₁ _ H'.2).trans (hS₁ _ H.2).symm)]
        rw [hXi] at hle
        exact hγu.trans hle
      · exfalso
        have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((3 : ℕ) ≤ 1))
    -- step 4: the constant labelling `u'`
    refine ⟨F.constLabel (Finset.univ, 1) u', F.respects_constLabel_one_of_S₁ hS₁ hu', ?_, ?_⟩
    · intro d
      change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ = min (q d) γ
      have hd1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
      rw [ite_eq_left hd1, min_eq_right hγu', min_eq_right (hq_ge d)]
    · change (if (F.cellX (F.e.symm (F.e (.inl .s0)))).2 ≤ 1 then u' else ⊥) = u'
      rw [Equiv.symm_apply_apply]
      exact ite_eq_left (by change Prop3.s0.gradeP ≤ 1; decide)

/-- **The grade-one reduction for any family whose level-one cells are the shared witness.** -/
theorem Family.properToFull_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) : F.ProperToFull :=
  F.properToFull_of_relabel ((F.relabel_iff_gradeOne).mpr (F.gradeOne_relabel_of_S₁ hS₁))

end General

/-! ## The second input: cap `γ₁ = ω·2 + 3` -/

noncomputable def γ₁ : ExtOrd := ofOrd (Ordinal.omega0 * (2 : ℕ) + (3 : ℕ))

theorem γ₁_vis : SelfVis 3 γ₁ := by
  unfold γ₁; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem γ₁_mem : γ₁ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem v₀_le_γ₁ : v₀ ≤ γ₁ := by
  unfold v₀ γ₁; rw [ofOrd_le_ofOrd]
  exact add_le_add (mul_le_mul_right (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 2)) _)
    (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 3))
theorem γ₁_ne_γ₀ : γ₁ ≠ γ₀ := by
  unfold γ₁ γ₀
  intro h
  have h' := congrArg finitePart (ofOrd_inj.mp h)
  rw [finitePart_mul_add, finitePart_mul_add] at h'
  exact absurd h' (by decide)

/-- **The second base core**: the same proper row, cap `γ₁`. -/
noncomputable def t₁ : Core3 (gradeP := Prop3.gradeP) (T := T₀) where
  F c := if c.gradeP ≤ 1 then v₀ else ⊥
  γ := γ₁
  F_mem c _ := by
    split_ifs
    · exact v₀_mem
    · exact bot_mem_codedAlphabet 3 T₀
  F_bot c hc := absurd hc (by have := c.gradeP_le_two; omega)
  γ_mem := γ₁_mem
  γ_vis := γ₁_vis
  F_le c := by
    split_ifs
    · exact v₀_le_γ₁
    · exact bot_le
  F_orderly c _ := by
    split_ifs with h
    · exact v₀_vis.mono h
    · exact selfVis_bot _

theorem t₁_F : t₁.F = t₀.F := rfl

/-- The witnesses of `t₁` are those of `t₀`: they depend on the proper row only. -/
theorem t₁_wit1 : witness1 st₀.hT t₁.F (t₁.orderly st₀) = H₀c := rfl
theorem t₁_wit2 : t₁.wit2 st₀ = s₀c := rfl

noncomputable def b₁ : CappedCore3 Prop3.gradeP T₀ := ⟨t₁, γ₁, γ₁_mem, γ₁_vis, le_rfl⟩

/-- **The second family**: the lower levels of `family₀`, one level-three cell `b₁`. -/
noncomputable def family₁ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {b₁}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨b₁, Finset.mem_singleton_self _⟩
  const₁ := family₀.const₁
  const₂ := family₀.const₂
  bot₂ := family₀.bot₂
  const₃ a ha c c' hc hc' := by
    rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ := family₀.wit₂
  wit₃₁ a ha := by
    rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

theorem family₁_S₁ : ∀ H ∈ family₁.S₁, H = H₀c := fun _ h => mem_S₁_eq h

theorem family₁_properToFull : family₁.ProperToFull := family₁.properToFull_of_S₁ family₁_S₁

/-- **The second unconditional three-point input.** -/
noncomputable def semScheme₁ : SemScheme 3 := family₁.toSemScheme family₁_properToFull

theorem family₁_not_mute : family₁.rowX (.inl .s0) (.inl .s0) ≠ ⊥ := by
  change (if Prop3.s0.gradeP ≤ 1 then v₀ else ⊥) ≠ ⊥
  rw [ite_eq_left (by decide)]
  exact ofOrd_ne_bot _

/-- The two inputs differ above the shared lower levels: the level-three diagonals are the two
caps `γ₁ ≠ γ₀`. -/
theorem family₁_distinct_from_family₀ :
    family₁.rowX (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩)))
        (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩))) ≠
      family₀.rowX (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩)))
        (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))) := by
  rw [Family.rowX_a_a, Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₁) (min γ₁ γ₁) ≠ min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀)
  rw [CappedCore3.meet₃_self', CappedCore3.meet₃_self', min_self, min_self]
  change min γ₁ γ₁ ≠ min γ₀ γ₀
  rw [min_self, min_self]
  exact γ₁_ne_γ₀

/-- **The three-cell family**: both inputs' level-three cells over the shared lower levels. -/
noncomputable def family₂ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {a₁, a₂, b₁}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
  const₁ := family₀.const₁
  const₂ := family₀.const₂
  bot₂ := family₀.bot₂
  const₃ a ha c c' hc hc' := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ := family₀.wit₂
  wit₃₁ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

theorem family₂_S₁ : ∀ H ∈ family₂.S₁, H = H₀c := fun _ h => mem_S₁_eq h
theorem family₂_properToFull : family₂.ProperToFull := family₂.properToFull_of_S₁ family₂_S₁

/-- **The three-cell domain**, unconditional: the mixed controllers' rows live here. -/
noncomputable def semScheme₂ : SemScheme 3 := family₂.toSemScheme family₂_properToFull

end VaughtConjecture.Knight

end

end _Consolidated_023
