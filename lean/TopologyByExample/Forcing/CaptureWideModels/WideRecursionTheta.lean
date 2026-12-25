/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtZero
public import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.CapturePatterns.Chain

/-!
# Global `θ` selection for `WideSource` iterations

Selects a single regular cardinal `θ ∈ s.ground.carrier` that remains
regular in `s.middle.carrier` and uniformly satisfies `aleph1_lt_theta`,
`pow_X_H`, `pow_prep_H`, and `hpow_P0` (in fact `powersetIn s.middle
(S.iters n).poset.P ∈ heredCardLtIn s.middle θ` for every arity `n : ℕ`
and every cut `δ ⊆ s.base.κ`).

Main results:
1. `hasKappaCC_preserves_regular_ge`: any `κ`-cc forcing preserves the
   regularity of every regular cardinal `θ ≥ κ`.
2. `WideThetaChoice`: bundles `θ` and all its cardinality / `H(θ)` witnesses.
3. `theta_for_wide_source`: constructs `WideThetaChoice s c` for any
   `s : WideSource.{u}` and `c : Construction s.ground.carrier`.
4. `WideThetaChoice.pow_Pn_H` and `WideThetaChoice.pow_P0_H`: uniform
   `heredCardLtIn s.middle.carrier θ` bounds for every `RemapStageData`.
5. `WideThetaChoice.mk_modelParams`: builds `ModelParams S params gm` from
   parameter membership in `gm.M₀` / `gm.middleSubmodel`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

/-! ### 1. `κ`-cc preserves regular cardinals `≥ κ` -/

/-- If `κ` is regular uncountable in `M`, `poset` has the `κ`-cc in `M`, and
`θ ≥ κ` is a regular cardinal in `M`, then `θ` remains regular in `M[G]`. -/
theorem hasKappaCC_preserves_regular_ge (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hκθ : κ ⊆ θ) :
    IsRegularCardinalIn (M.extend poset hG).carrier θ := by
  have hSub := subset_genericExtension poset hG.one_mem
  have hCard := hasKappaCC_preserves_cardinals_ge M poset hκM hκReg hWκ hKcc hG
    hθM hθReg.1 hκθ
  refine ⟨hCard, hθReg.2.1, fun α hα f hfMG hfFunc ↦ ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hθM hα
  have hαOrd : α.IsOrdinal := hθReg.1.1.mem hα
  obtain ⟨F, hFM, hFFn, hFdom, hFsmall, hFcov⟩ :=
    hasKappaCC_approx M poset hκM hKcc hG hαM hθM hfMG hfFunc
  let U := ZFSet.sUnion (ran F)
  have hRanM : ran F ∈ M.carrier := ran_mem hFM
  have hUM : U ∈ M.carrier := TransitiveModel.sUnion_mem hRanM
  have hUsub : U ⊆ θ := fun γ hγ ↦ by
    obtain ⟨S, hSR, hγS⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨ξ, hξ⟩ := mem_ran.mp hSR
    have hξα : ξ ∈ α := hFdom ▸ mem_dom.mpr ⟨S, hξ⟩
    have hSeq : S = apply F ξ := (apply_eq_of_mem hFFn hξ).symm
    exact (hFsmall ξ hξα).1 (hSeq ▸ hγS)
  have hU_bound : ∃ β ∈ θ, ∀ γ ∈ U, γ ∈ β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκReg.1.1 hθReg.1.1 with hκlt | hκeq | hθlt
    · -- Case `κ ∈ θ`: bound `|U|` by `μ := cardIn M (α ∪ κ) ∈ θ`, then use regularity of `θ`.
      have hWSub : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκ
      let β₀ := α ∪ κ
      have hβ₀M : β₀ ∈ M.carrier := TransitiveModel.union_mem hαM hκM
      have hβ₀lt : β₀ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκReg.1.1 with hlt | hEq | hgt
        · have hE : β₀ = κ := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h ↦ h.elim (fun hz ↦ hκReg.1.1.isTransitive.mem_trans hz hlt) id, Or.inr⟩
          exact hE ▸ hκlt
        · have hE : β₀ = α := by subst hEq; ext z; simp [β₀]
          exact hE ▸ hα
        · have hE : β₀ = α := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h ↦ h.elim id (fun hz ↦ hαOrd.isTransitive.mem_trans hz hgt), Or.inl⟩
          exact hE ▸ hα
      let μ := cardIn M.carrier β₀
      have hμM : μ ∈ M.carrier := cardIn_mem hβ₀M
      have hμCard : IsCardinalIn M.carrier μ := isCardinalIn_cardIn hβ₀M
      have hβ₀Ord : β₀.IsOrdinal := hθReg.1.1.mem hβ₀lt
      have hμLe : μ ⊆ β₀ :=
        cardIn_le_of_hasInjectionIn hβ₀M hβ₀M hβ₀Ord (hasInjectionIn_refl hβ₀M)
      have hμθ : μ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hβ₀Ord with hlt | hEq | hgt
        · exact hθReg.1.1.isTransitive.mem_trans hlt hβ₀lt
        · exact hEq.symm ▸ hβ₀lt
        · exact (ZFSet.mem_irrefl β₀ (hμLe hgt)).elim
      have hβ₀Injμ : HasInjectionIn M.carrier β₀ μ := hasInjectionIn_cardIn hβ₀M
      have hκInjμ : HasInjectionIn M.carrier κ μ :=
        hasInjectionIn_trans hκM hβ₀M hμM
          (hasInjectionIn_of_subset hκM fun z hz ↦ ZFSet.mem_union.mpr (Or.inr hz)) hβ₀Injμ
      have hWμ : ZFSet.omega.{u} ⊆ μ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | hEq | hgt
        · exact hμCard.1.isTransitive _ hlt
        · exact hEq ▸ fun _ h ↦ h
        · exact (hκReg.1.2 μ (hκReg.1.1.isTransitive.mem_trans hgt hWκ) hκInjμ).elim
      have hαInjμ : HasInjectionIn M.carrier α μ :=
        hasInjectionIn_trans hαM hβ₀M hμM
          (hasInjectionIn_of_subset hαM fun z hz ↦ ZFSet.mem_union.mpr (Or.inl hz)) hβ₀Injμ
      have hUInjμ : HasInjectionIn M.carrier U μ :=
        hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαInjμ hFM hFFn hFdom
          (fun x hx ↦ let ⟨δ, hδκ, hFxδ⟩ := (hFsmall x hx).2
            hasInjectionIn_trans (apply_mem hFM (TransitiveModel.trans hαM hx))
              (TransitiveModel.trans hκM hδκ) hμM hFxδ
              (hasInjectionIn_trans (TransitiveModel.trans hκM hδκ) hκM hμM
                (hasInjectionIn_of_subset (TransitiveModel.trans hκM hδκ)
                  (hκReg.1.1.isTransitive _ hδκ)) hκInjμ))
      obtain ⟨inj, hinjM, hinj⟩ := hUInjμ
      obtain ⟨g, hgM, hgF, hgSpec⟩ := exists_selector_of_definable hμM hθM
        (P := fun x y ↦ (∃ γ ∈ U, ZFSet.pair γ x ∈ inj ∧ y = γ) ∨
          ((¬ ∃ γ ∈ U, ZFSet.pair γ x ∈ inj) ∧ y = ∅))
        (by
          have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
          zfdef)
        fun x _ ↦ by
          by_cases h : ∃ γ ∈ U, ZFSet.pair γ x ∈ inj
          · obtain ⟨γ, hγU, hγx⟩ := h
            exact ⟨γ, hUsub hγU, .inl ⟨γ, hγU, hγx, rfl⟩⟩
          · exact ⟨∅, hWSub ZFSet.omega_zero |> hκθ, .inr ⟨h, rfl⟩⟩
      obtain ⟨β, hβθ, hβbd⟩ := hθReg.2.2 μ hμθ g hgM hgF
      refine ⟨β, hβθ, fun γ hγU ↦ ?_⟩
      obtain ⟨x, hx, -⟩ := hinj.1.2 γ hγU
      have hxμ : x ∈ μ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hx)).2
      have hgx : apply g x = γ := by
        rcases hgSpec x hxμ with ⟨γ', hγ'U, hγ'x, he⟩ | ⟨hno, -⟩
        · exact he.trans (hinj.2 γ' hγ'U γ hγU x hxμ hγ'x hx)
        · exact (hno ⟨γ, hγU, hx⟩).elim
      exact hgx ▸ hβbd x hxμ
    · -- Case `κ = θ`: `U` has size `< θ`, so directly bound `U` below `θ`.
      subst hκeq
      have hRanInj : HasInjectionIn M.carrier (ran F) α := by
        have hSurj : HasSurjectionIn M.carrier α (ran F) :=
          ⟨F, hFM, ⟨fun pr hpr ↦ let ⟨x, y, hEq⟩ := hFFn.1 pr hpr
              ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩,
                mem_ran.mpr ⟨x, hEq ▸ hpr⟩⟩ |> (hEq.symm ▸ ·),
            fun x hx ↦ ⟨apply F x, pair_apply_mem hFFn (hFdom ▸ hx),
              fun y hy ↦ (apply_eq_of_mem hFFn hy).symm⟩⟩,
           fun s hs ↦ let ⟨x, hxs⟩ := mem_ran.mp hs; ⟨x, hFdom ▸ mem_dom.mpr ⟨s, hxs⟩, hxs⟩⟩
        exact hasInjectionIn_of_hasSurjectionIn hRanM hαM hSurj
      obtain ⟨δ, hδθ, hUδ⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ hRanM
        ⟨α, hα, hRanInj⟩ (fun s hs ↦ by
          obtain ⟨x, hxs⟩ := mem_ran.mp hs
          have hxα : x ∈ α := hFdom ▸ mem_dom.mpr ⟨s, hxs⟩
          have hsEq : s = apply F x := (apply_eq_of_mem hFFn hxs).symm
          exact hsEq ▸ (hFsmall x hxα).2)
      obtain ⟨inj, hinjM, hinj⟩ := hUδ
      have hδM : δ ∈ M.carrier := TransitiveModel.trans hκM hδθ
      obtain ⟨g, hgM, hgF, hgSpec⟩ := exists_selector_of_definable hδM hκM
        (P := fun x y ↦ (∃ γ ∈ U, ZFSet.pair γ x ∈ inj ∧ y = γ) ∨
          ((¬ ∃ γ ∈ U, ZFSet.pair γ x ∈ inj) ∧ y = ∅))
        (by
          have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
          zfdef)
        fun x _ ↦ by
          by_cases h : ∃ γ ∈ U, ZFSet.pair γ x ∈ inj
          · obtain ⟨γ, hγU, hγx⟩ := h
            exact ⟨γ, hUsub hγU, .inl ⟨γ, hγU, hγx, rfl⟩⟩
          · exact ⟨∅, hκReg.1.1.isTransitive.mem_trans (zfNat_mem_omega 0) hWκ, .inr ⟨h, rfl⟩⟩
      obtain ⟨β, hβθ, hβbd⟩ := hθReg.2.2 δ hδθ g hgM hgF
      refine ⟨β, hβθ, fun γ hγU ↦ ?_⟩
      obtain ⟨x, hx, -⟩ := hinj.1.2 γ hγU
      have hxδ : x ∈ δ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hx)).2
      have hgx : apply g x = γ := by
        rcases hgSpec x hxδ with ⟨γ', hγ'U, hγ'x, he⟩ | ⟨hno, -⟩
        · exact he.trans (hinj.2 γ' hγ'U γ hγU x hxδ hγ'x hx)
        · exact (hno ⟨γ, hγU, hx⟩).elim
      exact hgx ▸ hβbd x hxδ
    · exact (ZFSet.mem_irrefl θ (hκθ hθlt)).elim
  obtain ⟨β, hβθ, hβbd⟩ := hU_bound
  refine ⟨β, hβθ, fun ξ hξ ↦ ?_⟩
  have hmem : apply f ξ ∈ apply F ξ := hFcov ξ hξ
  have hξU : apply f ξ ∈ U :=
    ZFSet.mem_sUnion.mpr ⟨apply F ξ,
      mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξ)⟩, hmem⟩
  exact hβbd _ hξU

/-! ### 2. Global `θ` selection for `WideSource` -/

/-- A single regular cardinal `θ` valid globally across all `δ ⊆ s.base.κ`
for a `WideSource` `s` and ground construction `c`. -/
structure WideThetaChoice (s : WideSource.{u}) (c : Construction s.ground.carrier) where
  /-- The chosen regular cardinal `θ`. -/
  θ : ZFSet.{u}
  /-- `θ ∈ s.ground.carrier`. -/
  mem_ground : θ ∈ s.ground.carrier
  /-- `θ` is regular in `s.ground.carrier`. -/
  reg_ground : IsRegularCardinalIn s.ground.carrier θ
  /-- `θ ∈ s.middle.carrier`. -/
  mem_middle : θ ∈ s.middle.carrier
  /-- `θ` is regular in `s.middle.carrier`. -/
  reg_middle : IsRegularCardinalIn s.middle.carrier θ
  /-- `ω ∈ θ`. -/
  omega_lt : ZFSet.omega.{u} ∈ θ
  /-- `aleph1In s.ground.carrier ∈ θ`. -/
  aleph1_lt_ground : aleph1In s.ground.carrier ∈ θ
  /-- `aleph1In s.middle.carrier ∈ θ`. -/
  aleph1_lt : aleph1In s.middle.carrier ∈ θ
  /-- `aleph2In s.ground.carrier ∈ θ`. -/
  aleph2_lt_ground : aleph2In s.ground.carrier ∈ θ
  /-- `aleph2In s.middle.carrier ∈ θ`. -/
  aleph2_lt : aleph2In s.middle.carrier ∈ θ
  /-- `𝒫^{s.ground}(prep.P) ∈ H(θ)^{s.ground}`. -/
  pow_prep_H : TransitiveModel.powersetIn s.ground.carrier
    (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈
    heredCardLtIn s.ground.carrier θ
  /-- `𝒫^{s.middle}(c.X) ∈ H(θ)^{s.middle}`. -/
  pow_X_H : TransitiveModel.powersetIn s.middle.carrier c.X ∈
    heredCardLtIn s.middle.carrier θ
  /-- Uniform ambient bound containing every `(S.iters n).poset.P`. -/
  pow_ambient_H : TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod
      (TransitiveModel.powersetIn s.middle.carrier
        (ZFSet.prod ZFSet.omega.{u} (s.ground_sub c.forest.mem |> fun _ ↦ c.J)))
      s.base.reservoir) ∈
    heredCardLtIn s.middle.carrier θ
  /-- `s.base.reservoir ∈ H(θ)^{s.middle}`. -/
  reservoir_H : s.base.reservoir ∈ heredCardLtIn s.middle.carrier θ

namespace WideThetaChoice

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}

/-- For every `n : ℕ`, `𝒫^{s.middle}((extraZeroLift s c n).P × s.base.reservoir)`
belongs to `heredCardLtIn s.middle.carrier T.θ`. -/
theorem pow_base_prod_H (T : WideThetaChoice s c) (n : ℕ) :
    TransitiveModel.powersetIn s.middle.carrier
      (ZFSet.prod (extraZeroLift s c n).P s.base.reservoir) ∈
    heredCardLtIn s.middle.carrier T.θ := by
  let U_extra := TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod ZFSet.omega.{u} c.J)
  have hsub : TransitiveModel.powersetIn s.middle.carrier
      (ZFSet.prod (extraZeroLift s c n).P s.base.reservoir) ⊆
      TransitiveModel.powersetIn s.middle.carrier (ZFSet.prod U_extra s.base.reservoir) := by
    intro A hA
    obtain ⟨hAm, hAsub⟩ := (mem_powersetIn
      (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)).mp hA
    refine (mem_powersetIn (prod_mem
      (powersetIn_mem (prod_mem omega_mem (s.ground_sub c.forest.mem)))
      s.base.reservoir_mem)).mpr ⟨hAm, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hAsub hz)
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hu⟩
    have haf : ZFSet.IsFunc (zfNat n) c.J a := c.forest.mem_power.mp ha
    refine (mem_powersetIn (prod_mem omega_mem (s.ground_sub c.forest.mem))).mpr
      ⟨TransitiveModel.trans (extraZeroLift s c n).P_mem ha, fun w hw ↦ ?_⟩
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hw)
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi, ht⟩
  exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (powersetIn_mem (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem))
    T.pow_ambient_H hsub

/-- Uniform `hpow_P` bound: for ANY `δ ⊆ s.base.κ`, ANY `S : RemapStageData`,
and ANY arity `n : ℕ`, `𝒫^{s.middle}((S.iters n).poset.P) ∈ H(T.θ)^{s.middle}`. -/
theorem pow_Pn_H (T : WideThetaChoice s c) {P_tag : TagPartition s.middle}
    {δ : ZFSet.{u}} (S : RemapStageData s c P_tag δ) (n : ℕ) :
    TransitiveModel.powersetIn s.middle.carrier (S.iters n).poset.P ∈
    heredCardLtIn s.middle.carrier T.θ := by
  have hsub : TransitiveModel.powersetIn s.middle.carrier (S.iters n).poset.P ⊆
      TransitiveModel.powersetIn s.middle.carrier
        (ZFSet.prod (extraZeroLift s c n).P s.base.reservoir) := by
    intro A hA
    obtain ⟨hAm, hAsub⟩ := (mem_powersetIn (S.iters n).poset.P_mem).mp hA
    refine (mem_powersetIn (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)).mpr
      ⟨hAm, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hAsub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hu).1⟩
  exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (powersetIn_mem (S.iters n).poset.P_mem) (T.pow_base_prod_H n) hsub

/-- Uniform `hpow_P0` bound required by `IndExtState.step_fan`. -/
theorem pow_P0_H (T : WideThetaChoice s c) {P_tag : TagPartition s.middle}
    {δ : ZFSet.{u}} (S : RemapStageData s c P_tag δ) :
    TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
    heredCardLtIn s.middle.carrier T.θ :=
  T.pow_Pn_H S 0

/-- Construct `ModelParams S params gm` from parameter membership in `gm.M₀`
and `gm.middleSubmodel`. -/
theorem mk_modelParams (T : WideThetaChoice s c) {P_tag : TagPartition s.middle}
    {δ params : ZFSet.{u}} (S : RemapStageData s c P_tag δ) (gm : GoodCutModel s T.θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLeN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀)
    (hδ : δ ∈ gm.M₀) (hkinds : S.kinds ∈ gm.middleSubmodel)
    (hbooks : ∀ n, S.books n ∈ gm.middleSubmodel) (hparams : params ∈ gm.middleSubmodel)
    (hX : c.X ∈ gm.M₀) (hJ : c.J ∈ gm.M₀)
    (hiterP : ∀ n, (S.iters n).poset.P ∈ gm.middleSubmodel)
    (hiterLe : ∀ n, (S.iters n).poset.le ∈ gm.middleSubmodel)
    (hbaseP : ∀ n, (extraZeroLift s c n).P ∈ gm.middleSubmodel)
    (hbaseLe : ∀ n, (extraZeroLift s c n).le ∈ gm.middleSubmodel)
    (hthreads : IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter) :
    ModelParams S params gm where
  elem := gm.middleSubmodel_elem T.pow_prep_H hPN hLeN
  theta_reg_M := T.reg_middle
  aleph1_lt_theta := T.aleph1_lt
  delta_mem := hδ
  kinds_mem := hkinds
  books_mem := hbooks
  params_mem := hparams
  X_mem := hX
  forest_mem := hJ
  pow_X_H := T.pow_X_H
  iterP_mem := hiterP
  iterLe_mem := hiterLe
  baseP_mem := hbaseP
  baseLe_mem := hbaseLe
  threads_gen := hthreads

end WideThetaChoice

/-- Helper: monotonicity of `heredCardLtIn M θ` in `θ`. -/
theorem heredCardLtIn_mono {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₁ θ₂ : ZFSet.{u}} (h₁M : θ₁ ∈ M) (h₁C : IsCardinalIn M θ₁)
    (h₂M : θ₂ ∈ M) (h₂C : IsCardinalIn M θ₂) (hsub : θ₁ ⊆ θ₂) :
    heredCardLtIn M θ₁ ⊆ heredCardLtIn M θ₂ := by
  intro x hx
  obtain ⟨hxM, α, hα, hinj⟩ := (mem_heredCardLtIn h₁M h₁C).mp hx
  exact (mem_heredCardLtIn h₂M h₂C).mpr ⟨hxM, α, hsub hα, hinj⟩

/-- Existence of a global regular cardinal `θ` discharging `aleph1_lt_theta`,
`pow_X_H`, `pow_prep_H`, and `hpow_P0` uniformly across all `δ ⊆ s.base.κ`. -/
theorem theta_for_wide_source (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    Nonempty (WideThetaChoice s c) := by
  let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
  let powX := TransitiveModel.powersetIn s.middle.carrier c.X
  let U_extra := TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod ZFSet.omega.{u} c.J)
  let powAmb := TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod U_extra s.base.reservoir)
  let powPrep := TransitiveModel.powersetIn s.ground.carrier P_prep.P
  have hpowX_m : powX ∈ s.middle.carrier := powersetIn_mem (s.ground_sub c.mem_X)
  have hpowAmb_m : powAmb ∈ s.middle.carrier :=
    powersetIn_mem (prod_mem
      (powersetIn_mem (prod_mem omega_mem (s.ground_sub c.forest.mem)))
      s.base.reservoir_mem)
  have hpowPrep_g : powPrep ∈ s.ground.carrier := powersetIn_mem P_prep.P_mem
  have hpowPrep_m : powPrep ∈ s.middle.carrier := s.ground_sub hpowPrep_g
  -- Put all four witnesses into a single set `big ∈ s.middle.carrier`.
  let big := ({powX, powAmb} : ZFSet.{u}) ∪ ({powPrep, s.base.reservoir} : ZFSet.{u})
  have hbig_m : big ∈ s.middle.carrier :=
    union_mem (upair_mem hpowX_m hpowAmb_m) (upair_mem hpowPrep_m s.base.reservoir_mem)
  obtain ⟨θ₀, hθ₀_m, hθ₀_reg, h1θ₀_m, hbig_H₀⟩ :=
    exists_regular_uncountable_cardinal_with hbig_m
  -- Since `θ₀` is an ordinal in `s.middle`, it already belongs to `s.ground`!
  have hθ₀_g : θ₀ ∈ s.ground.carrier :=
    (isOrdinal_mem_genericExtension_iff s.generic hθ₀_reg.1.1).mp hθ₀_m
  -- Also ensure `θ` bounds `aleph2In s.ground` and `powPrep` in `s.ground`.
  let base_g := cardIn s.ground.carrier (tc powPrep) ∪ θ₀ ∪ aleph2In s.ground.carrier
  have hbase_g_m : base_g ∈ s.ground.carrier :=
    union_mem (union_mem (cardIn_mem (tc_mem hpowPrep_g)) hθ₀_g) aleph2In_mem
  have hbase_g_ord : base_g.IsOrdinal :=
    isOrdinal_union (isOrdinal_union (isOrdinal_cardIn (tc_mem hpowPrep_g)) hθ₀_reg.1.1)
      isOrdinal_aleph2In
  let μ := cardSuccIn s.ground.carrier base_g
  have hμ_g : μ ∈ s.ground.carrier := cardSuccIn_mem hbase_g_m
  have hμ_card : IsCardinalIn s.ground.carrier μ := isCardinalIn_cardSuccIn hbase_g_m
  have hbase_μ : base_g ∈ μ := mem_cardSuccIn_of_isOrdinal hbase_g_m hbase_g_ord
  have hW_μ : ZFSet.omega.{u} ⊆ μ := fun z hz ↦
    hμ_card.1.isTransitive _ hbase_μ
      (ZFSet.mem_union.mpr (.inr (omega_subset_alephNatIn 2 hz)))
  let θ := cardSuccIn s.ground.carrier μ
  have hθ_g : θ ∈ s.ground.carrier := cardSuccIn_mem hμ_g
  obtain ⟨hθ_reg_g, hW_θ⟩ := isRegularCardinalIn_cardSuccIn hμ_g hμ_card hW_μ
  have hμ_θ : μ ∈ θ := mem_cardSuccIn_of_isOrdinal hμ_g hμ_card.1
  have hbase_θ : base_g ∈ θ := hθ_reg_g.1.1.isTransitive.mem_trans hbase_μ hμ_θ
  have hle_θ : ∀ {α : ZFSet.{u}}, α.IsOrdinal → α ⊆ base_g → α ∈ θ := fun hα hsub ↦ by
    rcases ZFSet.IsOrdinal.mem_trichotomous hα hbase_g_ord with hlt | heq | hgt
    · exact hθ_reg_g.1.1.isTransitive.mem_trans hlt hbase_θ
    · exact heq ▸ hbase_θ
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  have hθ₀_θ : θ₀ ∈ θ :=
    hle_θ hθ₀_reg.1.1 fun z hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hz)))
  have h2_θ_g : aleph2In s.ground.carrier ∈ θ :=
    hle_θ isOrdinal_aleph2In fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)
  have h1_θ_g : aleph1In s.ground.carrier ∈ θ :=
    hθ_reg_g.1.1.isTransitive.mem_trans aleph1In_mem_aleph2In h2_θ_g
  have htc_θ : cardIn s.ground.carrier (tc powPrep) ∈ θ :=
    hle_θ (isOrdinal_cardIn (tc_mem hpowPrep_g))
      fun z hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz)))
  have h2_reg_g : IsRegularCardinalIn s.ground.carrier (aleph2In s.ground.carrier) :=
    PartitionForcing.aleph2_regular
  have hW_2_g : ZFSet.omega.{u} ∈ aleph2In s.ground.carrier :=
    PartitionForcing.omega_mem_aleph2
  have hcc : HasKappaCC s.ground.carrier P_prep (aleph2In s.ground.carrier) :=
    fun A hAm hanti ↦ ⟨aleph1In s.ground.carrier, aleph1In_mem_aleph2In,
      prep_cc s.setup.ch aleph2In_mem true A hAm hanti⟩
  have hθ_reg_m : IsRegularCardinalIn s.middle.carrier θ :=
    hasKappaCC_preserves_regular_ge s.ground P_prep aleph2In_mem h2_reg_g hW_2_g hcc
      s.generic hθ_g hθ_reg_g (hθ_reg_g.1.1.isTransitive _ h2_θ_g)
  have hθ_m : θ ∈ s.middle.carrier := s.ground_sub hθ_g
  have hθ₀_sub_θ : θ₀ ⊆ θ := hθ_reg_m.1.1.isTransitive _ hθ₀_θ
  have hH_sub := heredCardLtIn_mono hθ₀_m hθ₀_reg.1 hθ_m hθ_reg_m.1 hθ₀_sub_θ
  have hbig_H : big ∈ heredCardLtIn s.middle.carrier θ := hH_sub hbig_H₀
  have hH_tr := heredCardLtIn_isTransitive hθ_m hθ_reg_m.1
  have hpair1_H : ({powX, powAmb} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθ_m hθ_reg_m.1
      (upair_mem hpowX_m hpowAmb_m) hbig_H ?_
    exact fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)
  have hpair2_H : ({powPrep, s.base.reservoir} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθ_m hθ_reg_m.1
      (upair_mem hpowPrep_m s.base.reservoir_mem) hbig_H ?_
    exact fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)
  have hpowX_H : powX ∈ heredCardLtIn s.middle.carrier θ :=
    hH_tr _ hpair1_H (ZFSet.mem_pair.mpr (.inl rfl))
  have hpowAmb_H : powAmb ∈ heredCardLtIn s.middle.carrier θ :=
    hH_tr _ hpair1_H (ZFSet.mem_pair.mpr (.inr rfl))
  have hres_H : s.base.reservoir ∈ heredCardLtIn s.middle.carrier θ :=
    hH_tr _ hpair2_H (ZFSet.mem_pair.mpr (.inr rfl))
  have hpowPrep_H : powPrep ∈ heredCardLtIn s.ground.carrier θ :=
    (mem_heredCardLtIn hθ_g hθ_reg_g.1).mpr
      ⟨hpowPrep_g, cardIn s.ground.carrier (tc powPrep), htc_θ,
        hasInjectionIn_cardIn (tc_mem hpowPrep_g)⟩
  have h1_θ_m : aleph1In s.middle.carrier ∈ θ := by
    rw [s.aleph1_eq]; exact h1_θ_g
  have h2_θ_m : aleph2In s.middle.carrier ∈ θ := by
    rw [← s.length]; exact h2_θ_g
  exact ⟨⟨θ, hθ_g, hθ_reg_g, hθ_m, hθ_reg_m, hW_θ, h1_θ_g, h1_θ_m, h2_θ_g, h2_θ_m,
    hpowPrep_H, hpowX_H, hpowAmb_H, hres_H⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
