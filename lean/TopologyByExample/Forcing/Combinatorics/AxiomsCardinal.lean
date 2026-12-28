/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Implications between statements of cardinal arithmetic

Consequences of the continuum hypothesis and of the generalized continuum hypothesis for the other
statements on the sizes of the continuum and its power set, proved in every transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `GCH` implies `CH`. -/
theorem gchIn_implies_chIn (h : GCHIn M) : CHIn M :=
  h ZFSet.omega TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0) (fun _ hx => hx)

/-- `CH` implies `¬ (𝔠 = ℵ₂)`. -/
theorem chIn_implies_not_continuumEqAleph2In (hCH : CHIn M) : ¬ ContinuumEqAleph2In M := by
  rintro ⟨hinj, _⟩
  exact not_hasInjectionIn_aleph2In_aleph1In
    (hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem hinj hCH)

/-- `CH` implies `¬ (ℵ₂ < 𝔠)`. -/
theorem chIn_implies_not_continuumGtAleph2In (hCH : CHIn M) : ¬ ContinuumGtAleph2In M := by
  intro hgt
  exact hgt (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem aleph2In_mem hCH
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))

/-- `CH` implies `¬ (ℵ_ω ≤ 𝔠)`. -/
theorem chIn_implies_not_continuumGeAlephOmegaIn (hCH : CHIn M) : ¬ ContinuumGeAlephOmegaIn M := by
  intro hge
  have h1 : HasInjectionIn M (aleph2In M) (aleph1In M) :=
    hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph2In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 2))) hge)
      hCH
  exact not_hasInjectionIn_aleph2In_aleph1In h1

/-- `CH` implies `¬ (2^{ℵ₁} = 𝔠)` by Cantor's theorem (`|𝒫(ω₁)| > ℵ₁ = 𝔠`). -/
theorem chIn_implies_not_powerAleph1EqContinuumIn (hCH : CHIn M) :
    ¬ PowerAleph1EqContinuumIn M := by
  intro heq
  have hinj : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem heq hCH
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  exact not_hasSurjectionIn_powersetIn aleph1In_mem
    (hasSurjectionIn_of_hasInjectionIn (TransitiveModel.powersetIn_mem aleph1In_mem)
      aleph1In_mem
      ((TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩)
      hinj)

/-- `GCH` implies `¬ (ℵ_ω ≤ 2^𝔠)` (since `𝔠 = ℵ₁` and `2^𝔠 = 2^{ℵ₁} = ℵ₂ < ℵ_ω`). -/
theorem gchIn_implies_not_powerContinuumGeAlephOmegaIn (hGCH : GCHIn M) :
    ¬ PowerContinuumGeAlephOmegaIn M := by
  intro hge
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  -- `CH` gives an injection `f : 𝒫(ω) ↪ ω₁`, which induces an injection `𝒫(𝒫(ω)) ↪ 𝒫(ω₁)`.
  obtain ⟨f, hfM, hfInj⟩ := gchIn_implies_chIn hGCH
  let imgOf : ZFSet.{u} → ZFSet.{u} := fun X =>
    ZFSet.sep (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) (aleph1In M)
  have hImgMem : ∀ X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega),
      imgOf X ∈ M := by
    intro X hX
    have hXM := hTrans hPowPowW hX
    have hP : Definable1 M (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) :=
      (Delta0Pred.bex_const hTrans hXM (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hImgDef : Definable2 M (fun X Y => Y = imgOf X) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ α ∈ ρ 1, α ∈ aleph1In M ∧ ∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) ∧
        (∀ α ∈ aleph1In M, (∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) → α ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const aleph1In_mem 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)))).and
      (Delta0Pred.ball_const hTrans aleph1In_mem
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext α; rw [ZFSet.mem_sep]
      exact ⟨hf α, fun ⟨h1, h2⟩ => hb α h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun α hα => ZFSet.mem_sep.mp hα, fun α h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hPowPowW hImgMem hImgDef
  have hgInj : HasInjectionIn M
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))
      (TransitiveModel.powersetIn M (aleph1In M)) := by
    refine ⟨g, hgM, ⟨fun p hp => ?_, fun X hX => ?_⟩, fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
    · obtain ⟨X, Y, rfl⟩ := hgFn.1 p hp
      have hX : X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) :=
        hgdom ▸ mem_dom.mpr ⟨Y, hp⟩
      have hY : Y = imgOf X := (apply_eq_of_mem hgFn hp).symm.trans (hgapp X hX)
      exact ZFSet.pair_mem_prod.mpr ⟨hX,
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hY ▸ hImgMem X hX, hY ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨Y, hY⟩ := mem_dom.mp (hgdom.symm ▸ hX)
      exact ⟨Y, hY, fun Y' hY' => hgFn.2 X Y' Y hY' hY⟩
    · have hY1 : Y = imgOf X₁ := (apply_eq_of_mem hgFn h1).symm.trans (hgapp X₁ hX₁)
      have hY2 : Y = imgOf X₂ := (apply_eq_of_mem hgFn h2).symm.trans (hgapp X₂ hX₂)
      have hEq : imgOf X₁ = imgOf X₂ := hY1.symm.trans hY2
      have hX₁sub : X₁ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₁).2
      have hX₂sub : X₂ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₂).2
      ext x
      constructor
      · intro hx1
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₁sub hx1
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₁ := ZFSet.mem_sep.mpr ⟨hα1, x, hx1, hxα⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'2, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₂sub hx'2) α hα1 hxα hx'α) ▸ hx'2
      · intro hx2
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₂sub hx2
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₂ := ZFSet.mem_sep.mpr ⟨hα1, x, hx2, hxα⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'1, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₁sub hx'1) α hα1 hxα hx'α) ▸ hx'1
  -- By GCH at `ω₁`, `𝒫(ω₁) ↪ ω₂`, so `ω₃ ⊆ ℵ_ω ↪ 𝒫(𝒫(ω)) ↪ 𝒫(ω₁) ↪ ω₂`, contradiction!
  have hG1 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M) :=
    hGCH (aleph1In M) aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem hPow1 aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem hPowPowW hPow1
        (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem hPowPowW
          (hasInjectionIn_of_subset aleph3In_mem
            (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) hge)
        hgInj)
      hG1
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ₂ < 𝔠`. -/
theorem continuumGeAlephOmegaIn_implies_continuumGtAleph2In (h : ContinuumGeAlephOmegaIn M) :
    ContinuumGtAleph2In M := by
  intro hle
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph3In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) h)
      hle
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ_ω ≤ 2^𝔠` (via singleton embedding `x ↦ {x}`). -/
theorem continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn
    (h : ContinuumGeAlephOmegaIn M) : PowerContinuumGeAlephOmegaIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  have hSingDef : Definable2 M (fun x y => y = ({x} : ZFSet.{u})) :=
    (Delta0Pred.isUPair hTrans hNe 0 0 1).toDefinable.of_iff fun _ _ => by
      simp only [ZFSet.pair_eq_singleton]
  obtain ⟨s, hsM, hsFn, hsdom, hsapp⟩ :=
    mkFuncIn_mem hPowW (fun x hx => TransitiveModel.singleton_mem (hTrans hPowW hx)) hSingDef
  have hsInj : HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega)) := by
    refine ⟨s, hsM, ⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    · obtain ⟨x, y, rfl⟩ := hsFn.1 p hp
      have hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hsdom ▸ mem_dom.mpr ⟨y, hp⟩
      have hy : y = {x} := (apply_eq_of_mem hsFn hp).symm.trans (hsapp x hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (TransitiveModel.mem_powersetIn hPowW).mpr
        ⟨hy ▸ TransitiveModel.singleton_mem (hTrans hPowW hx),
         fun z hz => by rw [hy, ZFSet.mem_singleton] at hz; exact hz ▸ hx⟩⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp (hsdom.symm ▸ hx)
      exact ⟨y, hy, fun y' hy' => hsFn.2 x y' y hy' hy⟩
    · have hy1 : y = {x₁} := (apply_eq_of_mem hsFn h1).symm.trans (hsapp x₁ hx₁)
      have hy2 : y = {x₂} := (apply_eq_of_mem hsFn h2).symm.trans (hsapp x₂ hx₂)
      have hmem : x₁ ∈ ({x₂} : ZFSet.{u}) := (hy1.symm.trans hy2) ▸ ZFSet.mem_singleton.mpr rfl
      exact ZFSet.mem_singleton.mp hmem
  exact hasInjectionIn_trans alephOmegaIn_mem hPowW hPowPowW h hsInj

end TopologyByExample.Forcing
