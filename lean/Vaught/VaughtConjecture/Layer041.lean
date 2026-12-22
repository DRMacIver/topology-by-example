/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer010
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer037

/-!
# `VaughtConjecture.Layer041`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedLiftComposition
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PartialSections
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.EffectiveGradeLifting
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ExactSemanticFace
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.StageReindex
section _Consolidated_005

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

end _Consolidated_005
