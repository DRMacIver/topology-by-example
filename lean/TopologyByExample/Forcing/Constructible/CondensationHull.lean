/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.Forcing.Submodels.Collapse
public import TopologyByExample.Forcing.Submodels.SkolemHullSize

/-!
# Condensation for Skolem hulls

The Mostowski collapse of the Skolem hull of a subset of a limit level is again a level, and it
fixes the elements of every transitive subset of the hull. Everything takes place in a transitive
model of the axiom of constructibility.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `T ⊆ H` is transitive, then `mostowskiCollapse { z | z ∈ H }` fixes every element of `T`. -/
theorem mostowskiCollapse_eq_self_of_transitive {H T : ZFSet.{u}}
    (hTH : T ⊆ H) (hTrans : ZFSet.IsTransitive T) :
    ∀ x ∈ T, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = x := by
  intro x
  refine ZFSet.mem_wf.induction (C := fun x =>
      x ∈ T → mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = x) x fun x ih hxT => ?_
  ext z
  rw [mem_mostowskiCollapse]
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, _, hyx, rfl⟩
    have hyT : y ∈ T := hTrans x hxT hyx
    rwa [ih y hyx hyT]
  · intro hzx
    have hzT : z ∈ T := hTrans x hxT hzx
    exact ⟨z, hTH hzT, hzx, ih z hzx hzT⟩

/-- **Condensation for Internal Skolem Hulls**:
Given `SatisfiesAxLProp M`, a limit ordinal `lam > ω` with `lam.toZFSet ∈ M`, an infinite
cardinal `μ ∈ M`, and a nonempty `X ⊆ lStage lam` in `M` injecting into `μ`, the Skolem hull
`H = skolemHull (lStage lam) (lOrder lam) X` lies in `M`, is elementary in `lStage lam`,
and its Mostowski collapse `π = mostowskiCollapse { z | z ∈ H }` is an internal bijection
`H ≃ lStage β` for a limit ordinal `β > ω` with `β.toZFSet ∈ cardSuccIn M μ`. -/
theorem condensation_skolemHull (hAx : SatisfiesAxLProp M) {lam : Ordinal.{u}}
    (hLim : Order.IsSuccLimit lam) (hOm : Ordinal.omega0.{u} < lam)
    (hLamM : lam.toZFSet ∈ M) {μ X : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hXM : X ∈ M) (hXSub : X ⊆ lStage lam) (hXne : ∃ x₀, x₀ ∈ X)
    (hXμ : HasInjectionIn M X μ) :
    let H := skolemHull (lStage lam) (lOrder lam) X
    H ∈ M ∧ X ⊆ H ∧ H ⊆ lStage lam ∧
    ∃ β : Ordinal.{u}, Order.IsSuccLimit β ∧ Ordinal.omega0.{u} < β ∧
      lStage β ∈ M ∧ β.toZFSet ∈ M ∧ β.toZFSet ∈ cardSuccIn M μ ∧
      mostowskiCollapseGraph H ∈ M ∧
      ZFSet.IsFunc H (lStage β) (mostowskiCollapseGraph H) ∧
      (∀ x ∈ H, ZFSet.pair x (mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x) ∈
        mostowskiCollapseGraph H) ∧
      (∀ x ∈ H, ∀ y ∈ H, x ∈ y ↔
        mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x ∈
          mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y) ∧
      (∀ x ∈ H, ∀ y ∈ H,
        mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x =
          mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y → x = y) ∧
      (∀ z ∈ lStage β, ∃ x ∈ H, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = z) := by
  have hStageM := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 lam hLamM).2.1
  have hOrdM := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 lam hLamM).2.2
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := (lOrder_props lam).1
  let H := skolemHull (lStage lam) (lOrder lam) X
  have hHM : H ∈ M := skolemHull_mem hStageM hOrdM hXM
  have hXH : X ⊆ H := skolemHull_subset_base hXSub
  have hHSub : H ⊆ lStage lam := skolemHull_subset_ambient
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  obtain ⟨x₀, hx₀X⟩ := hXne
  have hHne : { z : ZFSet.{u} | z ∈ H }.Nonempty := ⟨x₀, hXH hx₀X⟩
  have hSatH : Satisfies { z : ZFSet.{u} | z ∈ H } axL.{u} := by
    have hSatLam := satisfies_axL_lStage_limit hOm
      (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β))
    rw [← realize_of_isSentence isSentence_axL (fun _ => x₀)] at hSatLam ⊢
    exact (skolemHull_realize_iff hWO axL (fun _ => x₀) (fun _ => hXH hx₀X)).mpr hSatLam
  obtain ⟨β, hβLim, hβOm, hImgEq⟩ := condensation_mostowski
    (B := lStage lam) (fun x hx => hHSub hx) hHExt hHne hSatH
  have hGraphM : mostowskiCollapseGraph H ∈ M := mostowskiCollapseGraph_mem hHM
  have hPairGraph : ∀ x ∈ H,
      ZFSet.pair x (mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x) ∈ mostowskiCollapseGraph H :=
    fun x hx => mem_wfRecGraph.mpr ⟨x, hx, congrArg (ZFSet.pair x) (wfRec_collapseStep_eq H x).symm⟩
  have hImgMem : ∀ z, z ∈ lStage β ↔
      ∃ x ∈ H, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = z := fun z => by
    have h := Set.ext_iff.mp hImgEq z
    simpa only [SetLike.setOfPred_mem_eq, SetLike.mem_coe, Set.mem_image] using h.symm
  have hRanEq : ran (mostowskiCollapseGraph H) = lStage β := by
    ext z
    rw [mem_ran, hImgMem]
    constructor
    · rintro ⟨x, hxz⟩
      obtain ⟨x', hx'H, hp⟩ := mem_wfRecGraph.mp hxz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨x, hx'H, (wfRec_collapseStep_eq H x).symm⟩
    · rintro ⟨x, hxH, rfl⟩
      exact ⟨x, hPairGraph x hxH⟩
  have hLβM : lStage β ∈ M := hRanEq ▸ ran_mem hGraphM
  have hGraphFunc : ZFSet.IsFunc H (lStage β) (mostowskiCollapseGraph H) := by
    refine ⟨fun p hp => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hxH, rfl⟩ := mem_wfRecGraph.mp hp
      rw [wfRec_collapseStep_eq]
      exact ZFSet.pair_mem_prod.mpr ⟨hxH, (hImgMem _).mpr ⟨x, hxH, rfl⟩⟩
    · refine ⟨mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x, hPairGraph x hx, fun y hy => ?_⟩
      obtain ⟨x', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact wfRec_collapseStep_eq H x
  have hβSub : β.toZFSet ⊆ lStage β := fun y hy => by
    have hyOrd := (ZFSet.isOrdinal_toZFSet β).mem hy
    have hlt : y.rank < β := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hyOrd.toZFSet_rank_eq]; exact hy
    rw [← hyOrd.toZFSet_rank_eq]
    exact toZFSet_mem_lStage_of_lt hlt
  have hβEqSep : β.toZFSet = ZFSet.sep ZFSet.IsOrdinal (lStage β) := by
    ext y; rw [ZFSet.mem_sep]
    constructor
    · intro hy; exact ⟨hβSub hy, (ZFSet.isOrdinal_toZFSet β).mem hy⟩
    · rintro ⟨hyL, hyOrd⟩
      have hlt : y.rank < β := rank_lStage β ▸ ZFSet.rank_lt_of_mem hyL
      rw [← hyOrd.toZFSet_rank_eq]
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hβM : β.toZFSet ∈ M := by
    have hOrdDef := (PureDelta0.isOrdinal 0).toDefinable1 (M := M) [] (by simp)
    exact hβEqSep ▸ TransitiveModel.sep_mem_of_definable
      (hOrdDef.of_iff fun _ _ => by simp only [envCons_zero]) hLβM
  -- Show `HasInjectionIn M β.toZFSet μ` via `β.toZFSet ⊆ lStage β ≃ H ↪ μ`, hence `β ∈ μ⁺`.
  have hHμ : HasInjectionIn M H μ :=
    hasInjectionIn_skolemHull hStageM hOrdM hXM hXSub hWO hμM hμCard hWμ hXμ
  have hLβH : HasInjectionIn M (lStage β) H :=
    hasInjectionIn_of_hasSurjectionIn hLβM hHM ⟨_, hGraphM, hGraphFunc, fun z hz => by
      obtain ⟨x, hxH, rfl⟩ := (hImgMem z).mp hz
      exact ⟨x, hxH, hPairGraph x hxH⟩⟩
  have hβLβ : HasInjectionIn M β.toZFSet (lStage β) :=
    hasInjectionIn_of_subset hβM hβSub
  have hβμ : HasInjectionIn M β.toZFSet μ :=
    hasInjectionIn_trans hβM hHM hμM (hasInjectionIn_trans hβM hLβM hHM hβLβ hLβH) hHμ
  have hβCardSucc : β.toZFSet ∈ cardSuccIn M μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_toZFSet β)
        (isOrdinal_cardSuccIn hμM) with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hμM (heq ▸ hβμ)).elim
    · exact (not_hasInjectionIn_cardSuccIn hμM (hasInjectionIn_trans (cardSuccIn_mem hμM) hβM hμM
        (hasInjectionIn_of_subset (cardSuccIn_mem hμM)
          ((ZFSet.isOrdinal_toZFSet β).isTransitive _ hgt)) hβμ)).elim
  refine ⟨hHM, hXH, hHSub, β, hβLim, hβOm, hLβM, hβM, hβCardSucc, hGraphM, hGraphFunc,
    hPairGraph, fun _ hx _ _ => (mostowskiCollapse_mem_iff hHExt hx).symm,
    fun _ hx _ hy h => mostowskiCollapse_injOn hHExt hx hy h,
    fun z hz => (hImgMem z).mp hz⟩

end TopologyByExample.Forcing
