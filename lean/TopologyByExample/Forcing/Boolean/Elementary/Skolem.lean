/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Submodels.SkolemHullSize

/-!
# Existence of countable and `ℵ₁`-sized long-limit elementary submodels

Defines `IsLongLimit V a` (limit ordinal with no countable cofinal sequence in `V`),
proves `exists_countableElemModel`, and proves `exists_pane_long_limit`: every
`ℵ₁`-sized `X₀ ∈ V` extends to an `ℵ₁`-sized `Pane V θ K` such that `a := K ∩ ω₂^V`
is a long limit strictly below `ω₂^V` and closed under a ground function `f : ω₂^V → ω₂^V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- `a` is a limit ordinal with no countable cofinal sequence in `V`. -/
def IsLongLimit (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) : Prop :=
  IsLimitOrdinal a ∧
    ¬ ∃ α ∈ aleph1In V, ∃ g ∈ V, ZFSet.IsFunc α a g ∧ ∀ β ∈ a, ∃ ξ ∈ α, β ∈ apply g ξ

/-- Every countable `X ⊆ H(θ)^V` in `V` extends to a `CountableElemModel V θ K`. -/
theorem exists_countableElemModel {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ X : ZFSet.{u}} (hSize : HThetaSize V θ)
    (hXM : X ∈ V) (hXH : X ⊆ heredCardLtIn V θ) (hXC : IsCountableIn V X) :
    ∃ K : ZFSet.{u}, X ⊆ K ∧ CountableElemModel V θ K := by
  let X' := insert ∅ X
  have hX'M : X' ∈ V := insert_mem (empty_mem V) hXM
  have hX'H : X' ⊆ heredCardLtIn V θ := fun z hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hSize.empty) (fun h ↦ hXH h)
  have hX'C : IsCountableIn V X' := isCountableIn_insert (empty_mem V) hXM hXC
  obtain ⟨K, -, hX'K, hEl⟩ := exists_countable_elemSubmodel hSize.space_mem hX'M hX'H hX'C
  exact ⟨K, fun z hz ↦ hX'K (ZFSet.mem_insert_of_mem _ hz),
    CountableElemModel.ofIsCountableElemSubmodel hSize hEl ⟨∅, hX'K (ZFSet.mem_insert _ _)⟩⟩

/-- Convert a `PureDelta0` predicate into a `DefinablePred` binding `ls` after the first
`k` free variables. -/
theorem pureDelta0_toDefParams {V : Set ZFSet.{u}} [TransitiveModel V] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (ls : List ZFSet.{u}) (hls : ∀ z ∈ ls, z ∈ V) :
    DefinablePred V (fun ρ ↦ P (fun i ↦ if i < k then ρ i else ls.getD (i - k) ∅)) := by
  obtain ⟨φ, hφ⟩ := hP.toPureFormula
  let ps : ℕ → ZFSet.{u} := fun i ↦ ls.getD i ∅
  have hps : ∀ i, ps i ∈ V := fun i ↦ by
    dsimp only [ps]
    induction ls generalizing i with
    | nil => exact empty_mem V
    | cons a l ih =>
      cases i with
      | zero => exact hls a (by simp)
      | succ i => exact ih (fun z hz ↦ hls z (by simp [hz])) i
  let sh : ℕ → ℕ := fun i ↦ if i < k then 2 * i else 2 * (i - k) + 1
  refine ⟨φ.reindex sh, ps, hps, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have hc : interleave ρ ps ∘ sh = fun i ↦ if i < k then ρ i else ps (i - k) := by
    funext i; dsimp only [Function.comp_apply, sh]; split_ifs
    · exact interleave_even ρ ps i
    · exact interleave_odd ρ ps (i - k)
  rw [hc]
  exact (hφ V (fun _ _ hu hv ↦ trans hu hv) (fun i ↦ if i < k then ρ i else ps (i - k))
    fun i ↦ by split_ifs <;> [exact hρ _; exact hps _]).symm

/-! ### `ω₁`-chain of Skolem hulls closed under `ω₂`-suprema -/

private noncomputable def paneStep (H R Z₀ κ α g : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if α = ∅ then skolemHull H R Z₀
    else if ZFSet.sUnion α ∈ α then
      skolemHull H R (insert (ZFSet.sUnion (apply g (ZFSet.sUnion α) ∩ κ))
        (apply g (ZFSet.sUnion α)))
    else ZFSet.sUnion (ran g)

private theorem paneStep_zero (H R Z₀ κ g : ZFSet.{u}) :
    paneStep H R Z₀ κ ∅ g = skolemHull H R Z₀ := by
  simp [paneStep]

private theorem paneStep_succ (H R Z₀ κ α g : ZFSet.{u}) (hs : ZFSet.sUnion α ∈ α) :
    paneStep H R Z₀ κ α g =
      skolemHull H R (insert (ZFSet.sUnion (apply g (ZFSet.sUnion α) ∩ κ))
        (apply g (ZFSet.sUnion α))) := by
  have h0 : α ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ hs)
  simp [paneStep, h0, hs]

private theorem paneStep_limit (H R Z₀ κ α g : ZFSet.{u}) (h0 : α ≠ ∅)
    (hs : ZFSet.sUnion α ∉ α) :
    paneStep H R Z₀ κ α g = ZFSet.sUnion (ran g) := by
  simp [paneStep, h0, hs]

private theorem paneStep_mem {V : Set ZFSet.{u}} [TransitiveModel V] {H R Z₀ κ α g : ZFSet.{u}}
    (hHM : H ∈ V) (hRM : R ∈ V) (hZ₀M : Z₀ ∈ V) (hκ : κ ∈ V) (hα : α ∈ V) (hg : g ∈ V) :
    paneStep H R Z₀ κ α g ∈ V := by
  unfold paneStep; split_ifs
  · exact skolemHull_mem hHM hRM hZ₀M
  · have hprev := apply_mem hg (sUnion_mem hα)
    exact skolemHull_mem hHM hRM (insert_mem (sUnion_mem (inter_mem hprev hκ)) hprev)
  · exact sUnion_mem (ran_mem hg)

private theorem sUnion_inter_aleph2_mem {V : Set ZFSet.{u}} [TransitiveModel V] {U : ZFSet.{u}}
    (hUm : U ∈ V) (hUsz : HasInjectionIn V U (aleph1In V)) :
    ZFSet.sUnion (U ∩ aleph2In V) ∈ aleph2In V := by
  let a₁ := aleph1In V; let κ := aleph2In V
  have ha₁ : a₁ ∈ V := aleph1In_mem; have hκ : κ ∈ V := aleph2In_mem
  have hSUm : U ∩ κ ∈ V := inter_mem hUm hκ
  have hSUsz : HasInjectionIn V (U ∩ κ) a₁ := hasInjectionIn_trans hSUm hUm ha₁
    (hasInjectionIn_of_subset hSUm fun _ h ↦ (ZFSet.mem_inter.mp h).1) hUsz
  rcases ZFSet.eq_empty_or_nonempty (U ∩ κ) with hempty | ⟨u, hu⟩
  · rw [hempty, show (∅ : ZFSet.{u}).sUnion = ∅ by ext x; simp]
    exact isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
      (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In)
  · obtain ⟨h2reg, _⟩ := isRegularCardinalIn_cardSuccIn (M := V)
      ha₁ isCardinalIn_aleph1In omega_subset_aleph1In
    obtain ⟨g, hgm, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hSUm ha₁ hu hSUsz
    have hgk : a₁.IsFunc κ g := ⟨fun z hz ↦
      let ⟨ξ, hξ, _, hx, e⟩ := ZFSet.mem_prod.mp (hgs.1.1 hz)
      e ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, (ZFSet.mem_inter.mp hx).2⟩, hgs.1.2⟩
    obtain ⟨β, hβκ, hbd⟩ := h2reg.2.2 a₁ aleph1In_mem_aleph2In g hgm hgk
    have hsub_β : ZFSet.sUnion (U ∩ κ) ⊆ β := fun y hy ↦ by
      obtain ⟨x, hx, hyx⟩ := ZFSet.mem_sUnion.mp hy
      obtain ⟨ξ, hξ, hξx⟩ := hgs.2 x hx
      exact (isOrdinal_aleph2In.mem hβκ).mem_trans hyx
        (apply_eq_of_mem (isFunction_of_isFunc hgs.1) hξx ▸ hbd ξ hξ)
    have ho_s : (ZFSet.sUnion (U ∩ κ)).IsOrdinal :=
      isOrdinal_sUnion fun _ hx ↦ isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hx).2
    exact ((ho_s.subset_iff_eq_or_mem (isOrdinal_aleph2In.mem hβκ)).mp hsub_β).elim
      (fun h ↦ h ▸ hβκ) (fun h ↦ isOrdinal_aleph2In.mem_trans h hβκ)

private theorem paneStep_def {V : Set ZFSet.{u}} [TransitiveModel V] {H R Z₀ κ : ZFSet.{u}}
    (hHM : H ∈ V) (hRM : R ∈ V) (hZ₀M : Z₀ ∈ V) (hκ : κ ∈ V) :
    Definable3 V (fun α g y ↦ y = paneStep H R Z₀ κ α g) := by
  have hsk := definable2_skolemHull hHM hRM
  have hSU : Definable2 V (fun A U ↦ U = ZFSet.sUnion A) := by
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ 2 ↔ ∃ s ∈ ρ 1, ρ 0 ∈ s := by pure_delta0
    refine (DefinablePred.all (PureDelta0.toDefinablePred hB)).of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = ZFSet.sUnion (ρ 0)
    constructor
    · intro h; ext x; by_cases hx : x ∈ V
      · have h' := h x hx; simp only [envCons_zero, envCons_succ] at h'
        rw [h', ZFSet.mem_sUnion]
      · exact ⟨fun h1 ↦ (hx (trans (hρ 1) h1)).elim,
          fun h1 ↦ (hx (trans (sUnion_mem (hρ 0)) h1)).elim⟩
    · intro h x hx; simp only [envCons_zero, envCons_succ]; rw [h, ZFSet.mem_sUnion]
  have hR : Definable2 V (fun g rg ↦ rg = ran g) := by
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 2 ↔ ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ b = ρ 0 := by pure_delta0
    refine (DefinablePred.all (PureDelta0.toDefinablePred hB)).of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = ran (ρ 0)
    constructor
    · intro h; ext y; by_cases hy : y ∈ V
      · have h' := h y hy; simp only [envCons_zero, envCons_succ] at h'
        rw [h', mem_ran]
        exact ⟨fun ⟨_, hp, a, _, e, eb⟩ ↦ ⟨a, by rwa [← eb, ← e]⟩,
          fun ⟨a, ha⟩ ↦ ⟨_, ha, a, y, rfl, rfl⟩⟩
      · exact ⟨fun h1 ↦ (hy (trans (hρ 1) h1)).elim,
          fun h1 ↦ (hy (trans (ran_mem (hρ 0)) h1)).elim⟩
    · intro h y _; simp only [envCons_zero, envCons_succ]; rw [h, mem_ran]
      exact ⟨fun ⟨a, ha⟩ ↦ ⟨_, ha, a, y, rfl, rfl⟩,
        fun ⟨_, hp, a, _, e, eb⟩ ↦ ⟨a, by rwa [← eb, ← e]⟩⟩
  have hApp : Definable3 V (fun g β y ↦ y = apply g β) := by
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 3 ↔ ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ a = ρ 2 ∧ ρ 0 ∈ b := by pure_delta0
    refine (DefinablePred.all (PureDelta0.toDefinablePred hB)).of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 2 = apply (ρ 0) (ρ 1)
    constructor
    · intro h; ext z; by_cases hz : z ∈ V
      · have h' := h z hz; simp only [envCons_zero, envCons_succ] at h'
        rw [h', apply, ZFSet.mem_sUnion]
        exact ⟨fun ⟨_, hp, _, b, e1, e2, hzb⟩ ↦
            ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, e2 ▸ e1 ▸ hp⟩, e2 ▸ e1 ▸ hp⟩, hzb⟩,
          fun ⟨b, hb, hzb⟩ ↦ ⟨_, (ZFSet.mem_sep.mp hb).2, ρ 1, b, rfl, rfl, hzb⟩⟩
      · exact ⟨fun h1 ↦ (hz (trans (hρ 2) h1)).elim,
          fun h1 ↦ (hz (trans (apply_mem (hρ 0) (hρ 1)) h1)).elim⟩
    · intro h z _; simp only [envCons_zero, envCons_succ]; rw [h, apply, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hzb⟩ ↦ ⟨_, (ZFSet.mem_sep.mp hb).2, ρ 1, b, rfl, rfl, hzb⟩,
        fun ⟨_, hp, _, b, e1, e2, hzb⟩ ↦
          ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, e2 ▸ e1 ▸ hp⟩, e2 ▸ e1 ▸ hp⟩, hzb⟩⟩
  have hIsEmpty : Definable1 V (fun α ↦ α = ∅) := by
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ∅ := by pure_delta0
    exact PureDelta0.toDefinablePred hB
  have hHasSU : Definable1 V (fun α ↦ ZFSet.sUnion α ∈ α) :=
    (DefinablePred.ex ((hSU.reindex fun | 0 => 1 | _ => 0).and
      (PureDelta0.toDefinablePred (PureDelta0.mem 0 1)))).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, e, h⟩ ↦ e ▸ h, fun h ↦ ⟨_, sUnion_mem (hρ 0), rfl, h⟩⟩
  have hBranch1 : Definable3 V (fun _ _ y ↦ y = skolemHull H R Z₀) :=
    (DefinablePred.bex_const trans (singleton_mem hZ₀M)
      (hsk.reindex fun | 0 => 0 | _ => 3)).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, ZFSet.mem_singleton,
        exists_eq_left]
  have hBranch2 : Definable3 V (fun α g y ↦
      y = skolemHull H R (insert (ZFSet.sUnion (apply g (ZFSet.sUnion α) ∩ κ))
        (apply g (ZFSet.sUnion α)))) := by
    have hInt : Definable2 V (fun U Uk ↦ ∀ x ∈ V, x ∈ Uk ↔ x ∈ U ∧ x ∈ κ) := by
      have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 2 ↔ ρ 0 ∈ ρ 1 ∧ ρ 0 ∈ ρ 3 := by pure_delta0
      exact (DefinablePred.all (pureDelta0_toDefParams 3 hB [κ] (by simp [hκ]))).of_iff
        fun _ _ ↦ by simp
    have hIns : Definable3 V (fun γ U W ↦ ∀ x ∈ V, x ∈ W ↔ x = γ ∨ x ∈ U) := by
      have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 3 ↔ ρ 0 = ρ 1 ∨ ρ 0 ∈ ρ 2 := by pure_delta0
      exact DefinablePred.all (PureDelta0.toDefinablePred hB)
    exact (DefinablePred.ex ((hSU.reindex fun | 0 => 1 | _ => 0).and
      (DefinablePred.ex ((hApp.reindex fun | 0 => 3 | 1 => 1 | _ => 0).and
        (DefinablePred.ex ((hInt.reindex fun | 0 => 1 | _ => 0).and
          (DefinablePred.ex ((hSU.reindex fun | 0 => 1 | _ => 0).and
            (DefinablePred.ex ((hIns.reindex fun | 0 => 1 | 1 => 3 | _ => 0).and
              (hsk.reindex fun | 0 => 0 | _ => 7))))))))))).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨β, -, rfl, U, -, rfl, Uk, hUkM, hUk, γ, -, rfl, W, hWM, hW, hy⟩
        have hUkm := inter_mem (apply_mem (hρ 1) (sUnion_mem (hρ 0))) hκ
        have hUkeq : Uk = apply (ρ 1) (ZFSet.sUnion (ρ 0)) ∩ κ := by
          ext x; by_cases hx : x ∈ V
          · rw [hUk x hx, ZFSet.mem_inter]
          · exact ⟨fun h ↦ (hx (TransitiveModel.trans hUkM h)).elim,
              fun h ↦ (hx (TransitiveModel.trans hUkm h)).elim⟩
        have hWm := insert_mem (sUnion_mem hUkm) (apply_mem (hρ 1) (sUnion_mem (hρ 0)))
        have hWeq : W = insert (ZFSet.sUnion Uk) (apply (ρ 1) (ZFSet.sUnion (ρ 0))) := by
          ext x; by_cases hx : x ∈ V
          · rw [hW x hx, ZFSet.mem_insert_iff]
          · exact ⟨fun h ↦ (hx (TransitiveModel.trans hWM h)).elim,
              fun h ↦ (hx (TransitiveModel.trans (hUkeq ▸ hWm) h)).elim⟩
        rwa [hWeq, hUkeq] at hy
      · intro hy
        have hbm := sUnion_mem (hρ 0); have hUm := apply_mem (hρ 1) hbm
        have hUkm := inter_mem hUm hκ; have hgm := sUnion_mem hUkm
        exact ⟨_, hbm, rfl, _, hUm, rfl, _, hUkm, fun _ _ ↦ ZFSet.mem_inter,
          _, hgm, rfl, _, insert_mem hgm hUm, fun _ _ ↦ ZFSet.mem_insert_iff, hy⟩
  have hBranch3 : Definable3 V (fun _ g y ↦ y = ZFSet.sUnion (ran g)) :=
    (DefinablePred.ex ((hR.reindex fun | 0 => 2 | _ => 0).and
      (hSU.reindex fun | 0 => 0 | _ => 3))).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, rfl, hy⟩ ↦ hy, fun hy ↦ ⟨_, ran_mem (hρ 1), rfl, hy⟩⟩
  exact (((hIsEmpty.reindex fun _ ↦ 0).and hBranch1).or
    (((hIsEmpty.reindex fun _ ↦ 0).not.and (hHasSU.reindex fun _ ↦ 0)).and hBranch2) |>.or
    (((hIsEmpty.reindex fun _ ↦ 0).not.and (hHasSU.reindex fun _ ↦ 0).not).and hBranch3)).of_iff
    fun ρ _ ↦ by
      change _ ↔ ρ 2 = paneStep H R Z₀ κ (ρ 0) (ρ 1)
      unfold paneStep; simp only [Function.comp_apply]
      by_cases h0 : ρ 0 = ∅ <;> by_cases hs : ZFSet.sUnion (ρ 0) ∈ ρ 0 <;> simp [h0, hs]

private theorem paneChain_props {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ R Z₀ : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hRM : R ∈ V) (hWO : IsStrictWellOrder (heredCardLtIn V θ) R)
    (hZ₀M : Z₀ ∈ V) (hZ₀H : Z₀ ⊆ heredCardLtIn V θ)
    (hZ₀sz : HasInjectionIn V Z₀ (aleph1In V)) (hκH : aleph2In V ∈ heredCardLtIn V θ) :
    let stepF := paneStep (heredCardLtIn V θ) R Z₀ (aleph2In V)
    let seq := wfRec stepF
    let Gr := wfRecGraph stepF (aleph1In V)
    Gr ∈ V ∧ (∀ α ∈ aleph1In V, seq α ∈ V) ∧
    (∀ α ∈ aleph1In V, seq α ⊆ heredCardLtIn V θ ∧ HasInjectionIn V (seq α) (aleph1In V)) ∧
    (∀ α ∈ aleph1In V, Z₀ ⊆ seq α) ∧
    (∀ α β, β ∈ α → α ∈ aleph1In V → seq β ⊆ seq α) := by
  let H := heredCardLtIn V θ; have hHM : H ∈ V := heredCardLtIn_mem hθM
  have hHtr := heredCardLtIn_isTransitive hθM hθReg.1
  let a₁ := aleph1In V; let κ := aleph2In V
  have ha₁ : a₁ ∈ V := aleph1In_mem; have hκ : κ ∈ V := aleph2In_mem
  let stepF := paneStep H R Z₀ κ; let seq := wfRec stepF; let Gr := wfRecGraph stepF a₁
  have hGrM : Gr ∈ V :=
    wfRecGraph_mem (fun _ hα _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα hg)
      (paneStep_def hHM hRM hZ₀M hκ) ha₁
  have hseqM (α) (hα : α ∈ a₁) : seq α ∈ V :=
    wfRec_mem (fun _ hα' _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα' hg)
      (paneStep_def hHM hRM hZ₀M hκ) (trans ha₁ hα)
  have hseq_subH (α) (hα : α ∈ a₁) : seq α ⊆ H ∧ HasInjectionIn V (seq α) a₁ := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · rw [h0, paneStep_zero]
        exact ⟨skolemHull_subset_ambient, hasInjectionIn_skolemHull hHM hRM hZ₀M hZ₀H hWO
          aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hZ₀sz⟩
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          have hpa := isOrdinal_aleph1In.mem_trans hs hα
          rw [hprev]
          have hγ : ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ) ∈ κ :=
            sUnion_inter_aleph2_mem (hseqM _ hpa) (ih _ hs hpa).2
          have hWM : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) ∈ V :=
            insert_mem (trans hκ hγ) (hseqM _ hpa)
          have hWH : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) ⊆ H :=
            fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ h ▸ hHtr _ hκH hγ) (fun h ↦ (ih _ hs hpa).1 h)
          have hWsz : HasInjectionIn V
              (insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α))) a₁ := by
            have hsng := hasInjectionIn_trans (singleton_mem (trans hκ hγ)) omega_mem ha₁
              (isCountableIn_singleton (trans hκ hγ))
              (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
            have he : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) =
                {ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)} ∪ seq (ZFSet.sUnion α) := by
              ext x; simp [ZFSet.mem_insert_iff, ZFSet.mem_union]
            rw [he]; exact hasInjectionIn_union_aleph1 (singleton_mem (trans hκ hγ))
              (hseqM _ hpa) hsng (ih _ hs hpa).2
          exact ⟨skolemHull_subset_ambient, hasInjectionIn_skolemHull hHM hRM hWM hWH hWO
            aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hWsz⟩
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          have hGαM : wfRecGraph stepF α ∈ V :=
            wfRecGraph_mem (fun _ hα' _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα' hg)
              (paneStep_def hHM hRM hZ₀M hκ) (trans ha₁ hα)
          have hαsz : HasInjectionIn V α a₁ :=
            hasInjectionIn_of_subset (trans ha₁ hα) (isOrdinal_aleph1In.isTransitive _ hα)
          have hFα := isFunction_wfRecGraph stepF α
          have hDα : dom (wfRecGraph stepF α) = α := by
            ext β; rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦
              let ⟨_, hβ, e⟩ := mem_wfRecGraph.mp h; (ZFSet.pair_inj.mp e).1 ▸ hβ,
              fun hβ ↦ ⟨seq β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩⟩
          refine ⟨fun x hx ↦ ?_, hasInjectionIn_sUnion_of_indexed_card ha₁ isCardinalIn_aleph1In
            omega_subset_aleph1In (trans ha₁ hα) hαsz hGαM hFα hDα fun β hβ ↦ ?_⟩
          · obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
            obtain ⟨β, hβY⟩ := mem_ran.mp hY
            obtain ⟨β', hβ', e⟩ := mem_wfRecGraph.mp hβY
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
            exact (ih β hβ' (isOrdinal_aleph1In.mem_trans hβ' hα)).1 hxY
          · rw [apply_eq_of_mem hFα (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)]
            exact (ih β hβ (isOrdinal_aleph1In.mem_trans hβ hα)).2
  have hseq_base (α) (hα : α ∈ a₁) : Z₀ ⊆ seq α := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · rw [h0, paneStep_zero]; exact skolemHull_subset_base hZ₀H
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hpa := isOrdinal_aleph1In.mem_trans hs hα
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          rw [hprev]
          have hsub : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) ⊆ H :=
            fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ h ▸ hHtr _ hκH (sUnion_inter_aleph2_mem (hseqM _ hpa) (hseq_subH _ hpa).2))
              (fun h ↦ (hseq_subH _ hpa).1 h)
          exact fun x hx ↦ skolemHull_subset_base hsub (ZFSet.mem_insert_of_mem _ (ih _ hs hpa hx))
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          have h0α : ∅ ∈ α := by
            rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
            · exact (ZFSet.notMem_empty _ h).elim
            · exact (h0 h).elim
            · exact h
          exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨seq ∅, mem_ran.mpr ⟨∅,
            mem_wfRecGraph.mpr ⟨∅, h0α, rfl⟩⟩, by
              have h0eq : seq ∅ = skolemHull H R Z₀ :=
                (wfRec_eq stepF ∅).trans (paneStep_zero H R Z₀ κ _)
              rw [h0eq]; exact skolemHull_subset_base hZ₀H hx⟩
  have hseq_mono (α) : ∀ β, β ∈ α → α ∈ a₁ → seq β ⊆ seq α := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro β hβα hα
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · exact (ZFSet.notMem_empty β (h0 ▸ hβα)).elim
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hpa := isOrdinal_aleph1In.mem_trans hs hα
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          rw [hprev]
          have hβle : β = ZFSet.sUnion α ∨ β ∈ ZFSet.sUnion α :=
            ((isOrdinal_aleph1In.mem (isOrdinal_aleph1In.mem_trans hβα hα)).subset_iff_eq_or_mem
              (isOrdinal_aleph1In.mem hpa)).mp fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨β, hβα, hz⟩
          have h1 : seq β ⊆ seq (ZFSet.sUnion α) :=
            hβle.elim (fun h ↦ h ▸ subset_rfl) (fun h ↦ ih _ hs β h hpa)
          have hsub : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) ⊆ H :=
            fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ h ▸ hHtr _ hκH (sUnion_inter_aleph2_mem (hseqM _ hpa) (hseq_subH _ hpa).2))
              (fun h ↦ (hseq_subH _ hpa).1 h)
          exact fun x hx ↦ skolemHull_subset_base hsub (ZFSet.mem_insert_of_mem _ (h1 hx))
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨seq β, mem_ran.mpr ⟨β,
            mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩⟩, hx⟩
  exact ⟨hGrM, hseqM, hseq_subH, hseq_base, hseq_mono⟩

private theorem paneChain_all {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ R Z₀ : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hθw : ZFSet.omega.{u} ∈ θ) (hRM : R ∈ V) (hWO : IsStrictWellOrder (heredCardLtIn V θ) R)
    (hZ₀M : Z₀ ∈ V) (hZ₀H : Z₀ ⊆ heredCardLtIn V θ) (h0Z₀ : ∅ ∈ Z₀)
    (hZ₀sz : HasInjectionIn V Z₀ (aleph1In V)) (hκH : aleph2In V ∈ heredCardLtIn V θ) :
    let stepF := paneStep (heredCardLtIn V θ) R Z₀ (aleph2In V)
    let K := ZFSet.sUnion (ran (wfRecGraph stepF (aleph1In V)))
    IsElemSubmodel (heredCardLtIn V θ) K ∧ Z₀ ⊆ K ∧ HasInjectionIn V K (aleph1In V) ∧
    (∀ α ∈ aleph1In V,
      ZFSet.sUnion (wfRec stepF α ∩ aleph2In V) ∈ K ∩ aleph2In V ∧
      ∀ β ∈ wfRec stepF α ∩ aleph2In V, β ∈ ZFSet.sUnion (wfRec stepF α ∩ aleph2In V)) ∧
    ¬ ∃ α ∈ aleph1In V, ∃ g ∈ V, ZFSet.IsFunc α (K ∩ aleph2In V) g ∧
        ∀ β ∈ K ∩ aleph2In V, ∃ ξ ∈ α, β ∈ apply g ξ := by
  let H := heredCardLtIn V θ; have hHtr := heredCardLtIn_isTransitive hθM hθReg.1
  let a₁ := aleph1In V; let κ := aleph2In V
  have ha₁ : a₁ ∈ V := aleph1In_mem; have hκ : κ ∈ V := aleph2In_mem
  have h0a₁ : ∅ ∈ a₁ := isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  let stepF := paneStep H R Z₀ κ; let seq := wfRec stepF; let Gr := wfRecGraph stepF a₁
  let K := ZFSet.sUnion (ran Gr)
  obtain ⟨hGrM, hseqM, hseq_subH, hseq_base, hseq_mono⟩ :=
    paneChain_props hθM hθReg hRM hWO hZ₀M hZ₀H hZ₀sz hκH
  have hGrFn := isFunction_wfRecGraph stepF a₁
  have hGrDom : dom Gr = a₁ := by
    ext α; rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦
      let ⟨_, hα', e⟩ := mem_wfRecGraph.mp h; (ZFSet.pair_inj.mp e).1 ▸ hα',
      fun hα ↦ ⟨seq α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩⟩
  have hmemK {α x} (hα : α ∈ a₁) (hx : x ∈ seq α) : x ∈ K :=
    ZFSet.mem_sUnion.mpr ⟨seq α, mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩, hx⟩
  have hseq_elem (α) (hα : α ∈ a₁) (hc : α = ∅ ∨ ZFSet.sUnion α ∈ α) :
      IsElemSubmodel H (seq α) := by
    have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
    rw [hweq]
    rcases hc with rfl | hs
    · rw [paneStep_zero]
      exact ⟨skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
    · rw [paneStep_succ _ _ _ _ _ _ hs]
      exact ⟨skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
  have hElem : IsElemSubmodel H K := by
    refine ⟨fun x hx ↦ ?_, fun φ ρ hρ ↦ ?_⟩
    · obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨α, hαY⟩ := mem_ran.mp hY
      obtain ⟨α', hα', e⟩ := mem_wfRecGraph.mp hαY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact (hseq_subH α hα').1 hxY
    · induction φ generalizing ρ with
      | eq _ _ => rfl
      | mem _ _ => rfl
      | and _ _ ih₁ ih₂ => exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
      | not _ ih => exact not_congr (ih ρ hρ)
      | ex φ ih =>
        constructor
        · rintro ⟨x, hxK, hxR⟩
          exact ⟨x, (by
            obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hxK
            obtain ⟨α, hαY⟩ := mem_ran.mp hY
            obtain ⟨α', hα', e⟩ := mem_wfRecGraph.mp hαY
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
            exact (hseq_subH α hα').1 hxY),
            (ih (envCons x ρ) fun i ↦ by cases i <;> [exact hxK; exact hρ _]).mp hxR⟩
        · intro ⟨x, hxH, hxR⟩
          let m := φ.freeBound
          have hfin (k : ℕ) : ∃ α ∈ a₁, ∀ i < k, ρ i ∈ seq α := by
            induction k with
            | zero => exact ⟨∅, h0a₁, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
            | succ k ihk =>
              obtain ⟨α, hα, hαk⟩ := ihk
              obtain ⟨Y, hY, hρY⟩ := ZFSet.mem_sUnion.mp (hρ k)
              obtain ⟨β, hβY⟩ := mem_ran.mp hY
              obtain ⟨β', hβ', e⟩ := mem_wfRecGraph.mp hβY
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
              rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous
                  (isOrdinal_aleph1In.mem hβ') with hlt | rfl | hgt
              · exact ⟨β, hβ', fun i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim
                  (fun h ↦ hseq_mono β α hlt hβ' (hαk i h)) (fun h ↦ h ▸ hρY)⟩
              · exact ⟨α, hα, fun i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim
                  (hαk i) (fun h ↦ h ▸ hρY)⟩
              · exact ⟨α, hα, fun i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim
                  (hαk i) (fun h ↦ h ▸ hseq_mono α β hgt hα hρY)⟩
          obtain ⟨α, hα, hαm⟩ := hfin (m + 1)
          let α' := insert α α; have hα'a₁ : α' ∈ a₁ := isLimitOrdinal_aleph1In.2.2 α hα
          have hα'_s : ZFSet.sUnion α' ∈ α' := by
            rw [sUnion_insert_self (isOrdinal_aleph1In.mem hα)]; exact ZFSet.mem_insert α α
          let ρ' i := if i < m + 1 then ρ i else ∅
          have hρ' i : ρ' i ∈ seq α' := by
            dsimp only [ρ']; split_ifs with hi
            · exact hseq_mono α' α (ZFSet.mem_insert α α) hα'a₁ (hαm i hi)
            · exact hseq_base α' hα'a₁ h0Z₀
          have hcg (w) : Realize { z | z ∈ H } φ (envCons w ρ) ↔
              Realize { z | z ∈ H } φ (envCons w ρ') :=
            realize_congr fun i hi ↦ by
              cases i with
              | zero => rfl
              | succ k =>
                change ρ k = if k < m + 1 then ρ k else ∅
                exact (ite_eq_left (by omega : k < m + 1)).symm
          have hel := hseq_elem α' hα'a₁ (.inr hα'_s)
          obtain ⟨y, hyα', hyR'⟩ := (hel.2 (.ex φ) ρ' hρ').mpr ⟨x, hxH, (hcg x).mp hxR⟩
          exact ⟨y, hmemK hα'a₁ hyα',
            (ih (envCons y ρ) fun i ↦ by cases i <;> [exact hmemK hα'a₁ hyα'; exact hρ _]).mpr
              ((hcg y).mpr ((hel.2 φ (envCons y ρ')
                fun i ↦ by cases i <;> [exact hyα'; exact hρ' _]).mp hyR'))⟩
  have hKsz : HasInjectionIn V K a₁ :=
    hasInjectionIn_sUnion_of_indexed_card ha₁ isCardinalIn_aleph1In
      omega_subset_aleph1In ha₁ (hasInjectionIn_refl ha₁) hGrM hGrFn hGrDom fun α hα ↦ by
        rw [apply_eq_of_mem hGrFn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)]; exact (hseq_subH α hα).2
  have hstep_gt (α) (hα : α ∈ a₁) :
      ZFSet.sUnion (seq α ∩ κ) ∈ K ∩ κ ∧ ∀ β ∈ seq α ∩ κ, β ∈ ZFSet.sUnion (seq α ∩ κ) := by
    let α' := insert α α; have hα'a₁ : α' ∈ a₁ := isLimitOrdinal_aleph1In.2.2 α hα
    have hγ := sUnion_inter_aleph2_mem (hseqM α hα) (hseq_subH α hα).2
    have hγ_in : ZFSet.sUnion (seq α ∩ κ) ∈ seq α' := by
      have hs : ZFSet.sUnion α' ∈ α' := by
        rw [sUnion_insert_self (isOrdinal_aleph1In.mem hα)]; exact ZFSet.mem_insert α α
      have hweq : seq α' = paneStep H R Z₀ κ α' (wfRecGraph stepF α') := wfRec_eq stepF α'
      rw [hweq, paneStep_succ _ _ _ _ _ _ hs,
        sUnion_insert_self (isOrdinal_aleph1In.mem hα),
        apply_eq_of_mem (isFunction_wfRecGraph _ _)
          (mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert α α, rfl⟩)]
      exact skolemHull_subset_base (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
        (fun h ↦ h ▸ hHtr _ hκH hγ) (fun h ↦ (hseq_subH α hα).1 h)) (ZFSet.mem_insert _ _)
    refine ⟨ZFSet.mem_inter.mpr ⟨hmemK hα'a₁ hγ_in, hγ⟩, fun β hβ ↦ ?_⟩
    refine (((isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hβ).2).subset_iff_eq_or_mem
      (isOrdinal_aleph2In.mem hγ)).mp fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨β, hβ, hz⟩).resolve_left
      fun heq ↦ ?_
    have hsc (γ) (hγa : γ ∈ a₁) (x) (hx : x ∈ seq γ) : insert x x ∈ seq γ := by
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        by_cases h0 : γ = ∅
        · exact elemSubmodel_insert_mem hθM hθReg hθw (hseq_elem γ hγa (.inl h0)) hx hx
        · by_cases hs : ZFSet.sUnion γ ∈ γ
          · exact elemSubmodel_insert_mem hθM hθReg hθw (hseq_elem γ hγa (.inr hs)) hx hx
          · have hweq : seq γ = paneStep H R Z₀ κ γ (wfRecGraph stepF γ) := wfRec_eq stepF γ
            rw [hweq, paneStep_limit _ _ _ _ _ _ h0 hs] at hx ⊢
            obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
            obtain ⟨ζ, hζY⟩ := mem_ran.mp hY
            obtain ⟨ζ', hζ', e⟩ := mem_wfRecGraph.mp hζY
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
            exact ZFSet.mem_sUnion.mpr ⟨seq ζ, mem_ran.mpr ⟨ζ, mem_wfRecGraph.mpr ⟨ζ, hζ', rfl⟩⟩,
              ih ζ hζ' (isOrdinal_aleph1In.mem_trans hζ' hγa) hxY⟩
    have hβsk : insert β β ∈ seq α ∩ κ :=
      ZFSet.mem_inter.mpr ⟨hsc α hα β (ZFSet.mem_inter.mp hβ).1,
        isLimitOrdinal_aleph2In.2.2 β (ZFSet.mem_inter.mp hβ).2⟩
    exact ZFSet.mem_irrefl (ZFSet.sUnion (seq α ∩ κ))
      (ZFSet.mem_sUnion.mpr ⟨insert β β, hβsk, heq ▸ ZFSet.mem_insert β β⟩)
  have hLong : ¬ ∃ α ∈ a₁, ∃ g ∈ V, ZFSet.IsFunc α (K ∩ κ) g ∧
      ∀ β ∈ K ∩ κ, ∃ ξ ∈ α, β ∈ apply g ξ := by
    rintro ⟨α, hαa₁, g, hgM, hgF, hgCof⟩
    have hαM : α ∈ V := trans ha₁ hαa₁
    have hdef : Definable2 V fun ξ β ↦ β ∈ a₁ ∧ ξ ∈ α ∧ apply g ξ ∈ seq β := by
      have hB' : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 5 ∧ ∃ Y ∈ ρ 3, ∃ b y, Y = ZFSet.pair b y ∧ b = ρ 1 ∧
            ∃ p ∈ ρ 4, ∃ x v, p = ZFSet.pair x v ∧ x = ρ 0 ∧ v ∈ y := by
        pure_delta0
      have hGrM' : Gr ∈ V := hGrM
      exact (pureDelta0_toDefParams 2 hB' [a₁, Gr, g, α] (by simp [ha₁, hGrM', hgM, hαM])).of_iff
        fun ρ _ ↦ by
          simp only [show (if 0 < 2 then ρ 0 else [a₁, Gr, g, α].getD 0 ∅) = ρ 0 from rfl,
            show (if 1 < 2 then ρ 1 else [a₁, Gr, g, α].getD 0 ∅) = ρ 1 from rfl,
            show (if 2 < 2 then ρ 2 else [a₁, Gr, g, α].getD 0 ∅) = a₁ from rfl,
            show (if 3 < 2 then ρ 3 else [a₁, Gr, g, α].getD 1 ∅) = Gr from rfl,
            show (if 4 < 2 then ρ 4 else [a₁, Gr, g, α].getD 2 ∅) = g from rfl,
            show (if 5 < 2 then ρ 5 else [a₁, Gr, g, α].getD 3 ∅) = α from rfl]
          refine and_congr_right fun hβ ↦ and_congr_right fun hξα ↦ ?_
          constructor
          · rintro ⟨_, hY, _, y, rfl, rfl, _, hp, _, v, rfl, rfl, hvy⟩
            obtain ⟨_, _, e⟩ := mem_wfRecGraph.mp hY; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
            rwa [apply_eq_of_mem (isFunction_of_isFunc hgF) hp]
          · intro h
            exact ⟨_, mem_wfRecGraph.mpr ⟨ρ 1, hβ, rfl⟩, _, _, rfl, rfl,
              _, pair_apply_mem (isFunction_of_isFunc hgF) (dom_eq_of_isFunc hgF ▸ hξα),
              _, _, rfl, rfl, h⟩
    have hreg := (isRegularCardinalIn_cardSuccIn (M := V) omega_mem
      (isCardinalIn_alephNatIn 0) fun _ h ↦ h).1
    have hCov : ∀ ξ ∈ α, ∃ β ∈ V, β ∈ a₁ ∧ ξ ∈ α ∧ apply g ξ ∈ seq β := fun ξ hξ ↦ by
      have hmem : apply g ξ ∈ K ∩ κ := apply_mem_codomain hgF hξ
      obtain ⟨Y, hY, hξY⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp hmem).1
      obtain ⟨β, hβY⟩ := mem_ran.mp hY
      obtain ⟨β', hβ', e⟩ := mem_wfRecGraph.mp hβY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact ⟨β, trans ha₁ hβ', hβ', hξ, hξY⟩
    obtain ⟨B, hBM, hBcov⟩ := collection_of_definable hdef hαM hCov
    obtain ⟨h, hhM, hhF, hhRel⟩ := exists_selector_of_definable hαM hBM hdef hBcov
    have hhA1 : α.IsFunc a₁ h := ⟨fun z hz ↦
      let ⟨ξ, hξ, β, _, e⟩ := ZFSet.mem_prod.mp (hhF.1 hz)
      e ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, by
        have := (hhRel ξ hξ).1; rwa [apply_eq_of_mem (isFunction_of_isFunc hhF) (e ▸ hz)] at this⟩,
      hhF.2⟩
    obtain ⟨δ, hδa₁, hδbd⟩ := hreg.2.2 α hαa₁ h hhM hhA1
    obtain ⟨hγa, hγgt⟩ := hstep_gt δ hδa₁
    obtain ⟨ξ, hξα, hγξ⟩ := hgCof (ZFSet.sUnion (seq δ ∩ κ)) hγa
    have hbd : apply h ξ ∈ δ := hδbd ξ hξα
    have hξin : apply g ξ ∈ seq δ ∩ κ := ZFSet.mem_inter.mpr
      ⟨hseq_mono δ (apply h ξ) hbd hδa₁ (hhRel ξ hξα).2.2,
       (ZFSet.mem_inter.mp (apply_mem_codomain hgF hξα)).2⟩
    exact ZFSet.mem_irrefl _ ((isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hγa).2).mem_trans
      hγξ (hγgt _ hξin))
  exact ⟨hElem, fun x hx ↦ hmemK h0a₁ (hseq_base ∅ h0a₁ hx), hKsz, hstep_gt, hLong⟩

/-- Existence of an `ℵ₁`-sized `Pane V θ K` containing `X₀`, `f`, `ω₂^V`, and `B ∈ H(θ)^V`,
such that `a := K ∩ ω₂^V` is a long limit strictly below `ω₂^V` and closed under `f`. -/
theorem exists_pane_long_limit {V : Set ZFSet.{u}} [TransitiveModel V]
    {f X₀ B : ZFSet.{u}}
    (hfM : f ∈ V) (hf : (aleph2In V).IsFunc (aleph2In V) f)
    (hX₀M : X₀ ∈ V) (hX₀sz : HasInjectionIn V X₀ (aleph1In V))
    (hBM : B ∈ V) :
    ∃ θ K a : ZFSet.{u},
      Pane V θ K ∧
      B ∈ HThetaSpace V θ ∧
      X₀ ⊆ K ∧
      f ∈ K ∧
      aleph2In V ∈ K ∧
      HasInjectionIn V K (aleph1In V) ∧
      a = K ∩ aleph2In V ∧
      a ∈ aleph2In V ∧
      IsLongLimit V a ∧
      ∀ j ∈ a, apply f j ∈ a := by
  let a₁ := aleph1In V; let κ := aleph2In V
  have ha₁ : a₁ ∈ V := aleph1In_mem; have hκ : κ ∈ V := aleph2In_mem
  have hbaseM : insert f (insert κ (insert B X₀)) ∈ V :=
    insert_mem hfM (insert_mem hκ (insert_mem hBM hX₀M))
  obtain ⟨θ, hθM, hθReg, hθ1, hbaseH⟩ :=
    exists_regular_uncountable_cardinal_with (M := V) (union_mem hbaseM ha₁)
  let H := heredCardLtIn V θ; have hHM : H ∈ V := heredCardLtIn_mem hθM
  have hHtr := heredCardLtIn_isTransitive hθM hθReg.1
  have hθw : ZFSet.omega.{u} ∈ θ := hθReg.1.1.mem_trans omega_mem_aleph1In hθ1
  have hBH : B ∈ H := hHtr _ hbaseH (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hκH : κ ∈ H := hHtr _ hbaseH (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert _ _))))
  have hfH : f ∈ H := hHtr _ hbaseH (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))
  have hX₀H : X₀ ⊆ H := fun _ hx ↦ hHtr _ hbaseH (ZFSet.mem_union.mpr (.inl
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx)))))
  have ha₁Sub : a₁ ⊆ H := fun _ hx ↦ hHtr _ hbaseH (ZFSet.mem_union.mpr (.inr hx))
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := V) hHM
  let Z₀ := insert f (insert κ X₀) ∪ a₁
  have hZ₀M : Z₀ ∈ V := union_mem (insert_mem hfM (insert_mem hκ hX₀M)) ha₁
  have hZ₀H : Z₀ ⊆ H := fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ by
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact hfH
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact hκH
    · exact hX₀H h) (fun h ↦ ha₁Sub h)
  have hZ₀sz : HasInjectionIn V Z₀ a₁ := by
    have hsng {x} (hx : x ∈ V) := hasInjectionIn_trans (singleton_mem hx) omega_mem ha₁
      (isCountableIn_singleton hx) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    have heq : Z₀ = {f} ∪ ({κ} ∪ X₀) ∪ a₁ := by
      ext x; simp [Z₀, ZFSet.mem_insert_iff, ZFSet.mem_union]
    rw [heq]
    exact hasInjectionIn_union_aleph1 (union_mem (singleton_mem hfM)
      (union_mem (singleton_mem hκ) hX₀M)) ha₁
      (hasInjectionIn_union_aleph1 (singleton_mem hfM) (union_mem (singleton_mem hκ) hX₀M)
        (hsng hfM) (hasInjectionIn_union_aleph1 (singleton_mem hκ) hX₀M (hsng hκ) hX₀sz))
      (hasInjectionIn_refl ha₁)
  have h0Z₀ : ∅ ∈ Z₀ := ZFSet.mem_union.mpr (.inr
    (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In))
  obtain ⟨hElem, hZ₀K, hKsz, -, hLong⟩ :=
    paneChain_all hθM hθReg hθw hRM hWO hZ₀M hZ₀H h0Z₀ hZ₀sz hκH
  let K := ZFSet.sUnion (ran (wfRecGraph (paneStep H R Z₀ κ) a₁))
  have hGrM : wfRecGraph (paneStep H R Z₀ κ) a₁ ∈ V :=
    wfRecGraph_mem (fun _ hα _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα hg)
      (paneStep_def hHM hRM hZ₀M hκ) ha₁
  have hKM : K ∈ V := sUnion_mem (ran_mem hGrM)
  have hPane : Pane V θ K :=
    ⟨⟨⟨hθM, hθReg, hθ1⟩, hKM, hElem, ⟨∅, hZ₀K h0Z₀⟩⟩,
      fun _ hα ↦ hZ₀K (ZFSet.mem_union.mpr (.inr hα))⟩
  let a := K ∩ κ
  have ha_ord : a.IsOrdinal := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun α hα β hβα ↦ ZFSet.mem_inter.mpr
      ⟨hPane.small (ZFSet.mem_inter.mp hα).1
        (hasInjectionIn_of_mem_cardSuccIn ha₁ (ZFSet.mem_inter.mp hα).2) hβα,
       isOrdinal_aleph2In.mem_trans hβα (ZFSet.mem_inter.mp hα).2⟩,
      fun _ hα ↦ isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hα).2⟩
  have ha_mem : a ∈ κ :=
    (ha_ord.subset_iff_eq_or_mem isOrdinal_aleph2In).mp (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      |>.resolve_left fun heq ↦ by
        have hasz : HasInjectionIn V a a₁ :=
          hasInjectionIn_trans (inter_mem hKM hκ) hKM ha₁
            (hasInjectionIn_of_subset (inter_mem hKM hκ) fun _ h ↦ (ZFSet.mem_inter.mp h).1) hKsz
        rw [heq] at hasz; exact not_hasInjectionIn_cardSuccIn ha₁ hasz
  have ha_lim : IsLimitOrdinal a :=
    ⟨ha_ord, fun h ↦ ZFSet.notMem_empty ∅ (by
      have hm : (∅ : ZFSet.{u}) ∈ a := ZFSet.mem_inter.mpr
        ⟨hPane.empty, isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
          (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In)⟩
      rwa [h] at hm),
      fun β hβ ↦ ZFSet.mem_inter.mpr
        ⟨elemSubmodel_insert_mem hθM hθReg hθw hElem
          (ZFSet.mem_inter.mp hβ).1 (ZFSet.mem_inter.mp hβ).1,
         isLimitOrdinal_aleph2In.2.2 β (ZFSet.mem_inter.mp hβ).2⟩⟩
  refine ⟨θ, K, a, hPane, hBH,
    fun _ hx ↦ hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ hx)))),
    hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
    hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
    hKsz, rfl, ha_mem, ⟨ha_lim, hLong⟩, fun j hj ↦ ZFSet.mem_inter.mpr
      ⟨hPane.lookup (hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))))
        (ZFSet.mem_inter.mp hj).1, apply_mem_codomain hf (ZFSet.mem_inter.mp hj).2⟩⟩

end TopologyByExample.Forcing.Elementary
