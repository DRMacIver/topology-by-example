/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.TreeBounds
import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Boolean.Product.Extension

/-!
# Reflection for the recursion of the vertical orders

Let `α` be an ordinal such that the rank stage `V_α` of the horizontal extension reflects the
formulas defining the recursion of the vertical orders. A bridge between two submodels which
fixes `V_α` then maps the codes of one recursion to those of the other.

* `isPackTable_uniform`, `isPackTable_iff`: the earlier values of the recursion are defined by a
  formula which does not depend on the model.
* `bridge_mem_and_map_of_reflect`, `bridge_maps_code_and_prev`: the bridge maps codes to codes.
* `exists_reflect_stage_ground`, `exists_pane_and_bounds`: the choice of `α`, of a cardinal
  bounding all sizes, and of a submodel with a long limit point.
* `cut_fits_and_binPairs`: the size bounds for the orders at the last stage hold at every stage.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- Predicate characterizing `y = CaptureStages.pack i (table Φ hE hT i)`. -/
def IsPackTable (Φ : CaptureCanonical.Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (E T i y : ZFSet.{u}) : Prop :=
  ∃ t ∈ V, IsFunction t ∧ dom t = i ∧
    (∀ j ∈ i, IsAtCut Φ V E T j (apply t j)) ∧ y = CaptureStages.pack i t

private theorem mem_of_pair_mem {V : Set ZFSet.{u}} [TransitiveModel V] {f a b : ZFSet.{u}}
    (hf : f ∈ V) (hp : ZFSet.pair a b ∈ f) : a ∈ V ∧ b ∈ V :=
  let h2 := TransitiveModel.trans (TransitiveModel.trans hf hp) (ZFSet.mem_pair.mpr (.inr rfl))
  ⟨TransitiveModel.trans h2 (ZFSet.mem_pair.mpr (.inl rfl)),
   TransitiveModel.trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- `IsPackTable Φ` is a uniform formula independent of `V`. -/
theorem isPackTable_uniform (Φ : CaptureCanonical.Recipe.{u}) :
    Uniform.{u} fun V _ ρ ↦ IsPackTable Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hAt : Uniform.{u} fun V _ ρ ↦
      IsAtCut Φ V (ρ 2) (ρ 3) (ρ 0) (apply (ρ 1) (ρ 0)) := by
    have hv : Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 2) (ρ 1) := by
      uform [CaptureFormula.Term.value]
    refine (Uniform.ex (hv.and ((isAtCut_uniform Φ).reindex
      fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | k => k))).of_iff fun V _ ρ hρ ↦ ?_
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    exact ⟨fun ⟨_, _, h1, h2⟩ ↦ h1 ▸ h2,
      fun h ↦ ⟨apply (ρ 1) (ρ 0), apply_mem (hρ 1) (hρ 0), rfl, h⟩⟩
  have hFn : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) :=
    (by uform : Uniform.{u} fun V _ ρ ↦
      (∀ p ∈ ρ 0, ∃ x ∈ V, ∃ y ∈ V, p = ZFSet.pair x y) ∧
      (∀ x ∈ V, ∀ y₁ ∈ V, ∀ y₂ ∈ V,
        ZFSet.pair x y₁ ∈ ρ 0 → ZFSet.pair x y₂ ∈ ρ 0 → y₁ = y₂)).of_iff fun V _ ρ hρ ↦
      ⟨fun ⟨h1, h2⟩ ↦ ⟨fun p hp ↦ let ⟨x, _, y, _, e⟩ := h1 p hp; ⟨x, y, e⟩,
          fun x y₁ y₂ h₁ h₂ ↦ let ⟨hx, hy₁⟩ := mem_of_pair_mem (hρ 0) h₁
            h2 x hx y₁ hy₁ y₂ (mem_of_pair_mem (hρ 0) h₂).2 h₁ h₂⟩,
       fun ⟨h1, h2⟩ ↦ ⟨fun p hp ↦ let ⟨x, y, e⟩ := h1 p hp
            let ⟨hx, hy⟩ := mem_of_pair_mem (hρ 0) (e ▸ hp); ⟨x, hx, y, hy, e⟩,
          fun x _ y₁ _ y₂ _ h₁ h₂ ↦ h2 x y₁ y₂ h₁ h₂⟩⟩
  have hDom : Uniform.{u} fun _ _ ρ ↦ dom (ρ 0) = ρ 3 :=
    (by uform : Uniform.{u} fun V _ ρ ↦
      ∀ j ∈ V, (∃ b ∈ V, ZFSet.pair j b ∈ ρ 0) ↔ j ∈ ρ 3).of_iff fun V _ ρ hρ ↦
      ⟨fun h ↦ ZFSet.ext fun j ↦ mem_dom.trans
          ⟨fun ⟨b, hb⟩ ↦ (h j (mem_of_pair_mem (hρ 0) hb).1).mp
              ⟨b, (mem_of_pair_mem (hρ 0) hb).2, hb⟩,
           fun hj ↦ let ⟨b, _, hb⟩ := (h j (TransitiveModel.trans (hρ 3) hj)).mpr hj; ⟨b, hb⟩⟩,
       fun h j _ ↦ by rw [← h, mem_dom]; exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
          fun ⟨b, hb⟩ ↦ ⟨b, (mem_of_pair_mem (hρ 0) hb).2, hb⟩⟩⟩
  have hAll : Uniform.{u} fun V _ ρ ↦ ∀ j ∈ ρ 3, IsAtCut Φ V (ρ 1) (ρ 2) j (apply (ρ 0) j) :=
    (Uniform.ex ((CaptureFormula.mem (.var 0) (.var 4)).and hAt.not)).not.of_iff fun V _ ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ, not_exists, not_and, not_not]
      exact ⟨fun h j hj ↦ h j (TransitiveModel.trans (hρ 3) hj) hj, fun h j _ hj ↦ h j hj⟩
  exact (Uniform.ex (hFn.and (hDom.and (hAll.and
    (CaptureStages.pack_formula.reindex fun | 0 => 4 | 1 => 3 | 2 => 0 | k => k))))).of_iff
    fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ, IsPackTable]
      rfl

/-- `IsPackTable Φ V E T i y` holds iff `y = CaptureStages.pack i (table Φ hE hT i)`. -/
theorem isPackTable_iff (Φ : CaptureCanonical.Recipe.{u}) {V : Set ZFSet.{u}} [TransitiveModel V]
    {E T i y : ZFSet.{u}} (hE : E ∈ V) (hT : T ∈ V) (hi : i ∈ V) :
    IsPackTable Φ V E T i y ↔ y = CaptureStages.pack i (table Φ hE hT i) := by
  constructor
  · rintro ⟨t, -, htf, htd, hta, rfl⟩
    congr 1; ext p; constructor
    · intro hp; obtain ⟨j, b, rfl⟩ := htf.1 p hp
      have hj : j ∈ i := htd ▸ mem_dom.mpr ⟨b, hp⟩
      exact mem_wfRecGraph.mpr ⟨j, hj, ((isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mp
        ((apply_eq_of_mem htf hp).symm ▸ hta j hj)) ▸ rfl⟩
    · intro hp; obtain ⟨j, hj, rfl⟩ := mem_wfRecGraph.mp hp
      obtain ⟨b, hb⟩ := mem_dom.mp (htd.symm ▸ hj)
      have hbeq := (isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mp
        ((apply_eq_of_mem htf hb).symm ▸ hta j hj)
      change ZFSet.pair j (atCut Φ hE hT j) ∈ t; rwa [← hbeq]
  · rintro rfl
    exact ⟨table Φ hE hT i, table_mem Φ hE hT hi, csIter_isFunction_wfRecGraph _ _,
      ZFSet.ext fun j ↦ mem_dom.trans ⟨fun ⟨_, hb⟩ ↦
          let ⟨_, hk, he⟩ := mem_wfRecGraph.mp hb; (ZFSet.pair_inj.mp he).1 ▸ hk,
        fun hj ↦ ⟨_, mem_wfRecGraph.mpr ⟨j, hj, rfl⟩⟩⟩,
      fun j hj ↦ by rw [table_apply Φ hE hT hj]
                    exact (isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mpr rfl, rfl⟩

/-- Any `PaneBridge V V θ K` fixing a reflecting stage `vStageIn V α` puts any uniquely defined
element `y₁ ∈ vStageIn V α` into `K` and maps it to the corresponding `y₂`. -/
theorem bridge_mem_and_map_of_reflect {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (b : PaneBridge V V θ K) {φ : ZFFormula}
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hφ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ V) →
      (Realize V φ ρ ↔ P (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    {α : ZFSet.{u}} (hαV : α ∈ V) (hαO : α.IsOrdinal)
    (hVαK : vStageIn V α ∈ K) (hmap_Vα : b.map (vStageIn V α) = vStageIn V α)
    (hrefl : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn V α) →
      (Realize { z | z ∈ vStageIn V α } φ ρ ↔ Realize V φ ρ))
    {E₁ E₂ T₁ T₂ i y₁ y₂ : ZFSet.{u}}
    (hE₁K : E₁ ∈ K) (hT₁K : T₁ ∈ K) (hiK : i ∈ K)
    (hmapE : b.map E₁ = E₂) (hmapT : b.map T₁ = T₂) (hmapi : b.map i = i)
    (hE₁A : E₁ ∈ vStageIn V α) (hT₁A : T₁ ∈ vStageIn V α) (hiA : i ∈ vStageIn V α)
    (hy₁A : y₁ ∈ vStageIn V α) (hy₁H : y₁ ∈ HThetaSpace V θ)
    (hP₁ : P E₁ T₁ i y₁) (huniq₁ : ∀ z ∈ V, P E₁ T₁ i z → z = y₁)
    (huniq₂ : ∀ z ∈ V, P E₂ T₂ i z → z = y₂) : y₁ ∈ K ∧ b.map y₁ = y₂ := by
  let s := max 4 φ.freeBound
  have h0A : ∅ ∈ vStageIn V α := (mem_vStageIn_iff hαV hαO).mpr ⟨empty_mem _, by
    have hαne : α ≠ ∅ := fun he ↦ by
      have hlt := ((mem_vStageIn_iff hαV hαO).mp hiA).2
      rw [he, ZFSet.rank_empty] at hlt
      exact (show (0 : Ordinal.{u}) ≤ _ from bot_le).not_gt hlt
    have hpos : ∅ ∈ α :=
      ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hαO).mp (ZFSet.empty_subset _)).resolve_left
        (Ne.symm hαne)
    simpa [ZFSet.rank_empty] using ZFSet.rank_lt_of_mem hpos⟩
  let ρ : ℕ → ZFSet.{u} := fun k ↦
    if k = 0 then E₁ else if k = 1 then T₁ else if k = 2 then i
    else if k = s then vStageIn V α else ∅
  have hρs : ρ s = vStageIn V α := by
    simp [ρ, show s ≠ 0 by omega, show s ≠ 1 by omega, show s ≠ 2 by omega]
  have hρK : ∀ k, ρ k ∈ K := fun k ↦ by
    simp only [ρ]; split_ifs; exacts [hE₁K, hT₁K, hiK, hVαK, b.source.empty]
  let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | k => k + 1
  let ψ := relativize (s + 1) (φ.reindex sh)
  have hψ (η : ℕ → ZFSet.{u}) (hη : η (s + 1) ∈ HThetaSpace V θ) :
      Realize (HThetaSpace V θ) ψ η ↔ Realize { z | z ∈ η (s + 1) } (φ.reindex sh) η :=
    realize_relativize _ _ η fun _ ↦ b.source.down hη
  have hpad (a₁ a₂ a₃ a₄ : ZFSet.{u}) (ha₁ : a₁ ∈ vStageIn V α) (ha₂ : a₂ ∈ vStageIn V α)
      (ha₃ : a₃ ∈ vStageIn V α) (ha₄ : a₄ ∈ vStageIn V α)
      (η : ℕ → ZFSet.{u}) (hη : ∀ k, k ≥ 4 → k ≠ s → η k = ∅)
      (h0 : η 0 = a₁) (h1 : η 1 = a₂) (h2 : η 2 = a₃) (h3 : η 3 = a₄) :
      Realize { z | z ∈ vStageIn V α } φ η ↔ P a₁ a₂ a₃ a₄ := by
    let ρ₀ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else η k
    have hρ₀A : ∀ k, ρ₀ k ∈ vStageIn V α := fun k ↦ by
      by_cases hk : k = s
      · simp [ρ₀, hk, h0A]
      · simp only [ρ₀, hk, ↓reduceIte]
        rcases k with _ | _ | _ | _ | m
        exacts [h0 ▸ ha₁, h1 ▸ ha₂, h2 ▸ ha₃, h3 ▸ ha₄, by rw [hη (m + 4) (by omega) hk]; exact h0A]
    rw [realize_congr (ρ₂ := ρ₀) (fun k hk ↦ by
        simp only [ρ₀, show k ≠ s by omega, ↓reduceIte]),
      hrefl ρ₀ hρ₀A, hφ ρ₀ fun k ↦ TransitiveModel.trans (vStageIn_mem hαV) (hρ₀A k)]
    simp [ρ₀, show (0 : ℕ) ≠ s by omega, show (1 : ℕ) ≠ s by omega,
      show (2 : ℕ) ≠ s by omega, show (3 : ℕ) ≠ s by omega, h0, h1, h2, h3]
  have hsat : ∃ y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ((ZFFormula.mem 0 (s + 1)).and ψ) (envCons y ρ) :=
    ⟨y₁, hy₁H, by change y₁ ∈ ρ s; rwa [hρs],
      (hψ (envCons y₁ ρ) (by change ρ s ∈ _; rw [hρs]; exact b.source.member hVαK)).mpr (by
        change Realize { z | z ∈ ρ s } (φ.reindex sh) (envCons y₁ ρ); rw [hρs, realize_reindex]
        exact (hpad E₁ T₁ i y₁ hE₁A hT₁A hiA hy₁A _
          (fun k hk hks ↦ match k with
            | 0 | 1 | 2 | 3 => absurd hk (by decide)
            | m + 4 => by simp [sh, ρ, show m + 4 ≠ 1 by omega, show m + 4 ≠ 2 by omega, hks])
          (by simp [sh, ρ]) (by simp [sh, ρ]) (by simp [sh, ρ]) (by simp [sh])).mpr hP₁)⟩
  obtain ⟨y, hyK, hyA, hyR⟩ := elemSubmodel_witness b.source.elem hρK hsat
  have hyA' : y ∈ vStageIn V α := by change y ∈ ρ s at hyA; rwa [hρs] at hyA
  have hPy : P E₁ T₁ i y := by
    have h1 := (hψ (envCons y ρ) (by change ρ s ∈ _; rw [hρs]; exact b.source.member hVαK)).mp hyR
    change Realize { z | z ∈ ρ s } (φ.reindex sh) (envCons y ρ) at h1
    rw [hρs, realize_reindex] at h1
    exact (hpad E₁ T₁ i y hE₁A hT₁A hiA hyA' _
      (fun k hk hks ↦ match k with
        | 0 | 1 | 2 | 3 => absurd hk (by decide)
        | m + 4 => by simp [sh, ρ, show m + 4 ≠ 1 by omega, show m + 4 ≠ 2 by omega, hks])
      (by simp [sh, ρ]) (by simp [sh, ρ]) (by simp [sh, ρ]) (by simp [sh])).mp h1
  have hy_eq : y = y₁ := huniq₁ y (b.source.inside hyK) hPy; subst hy_eq
  refine ⟨hyK, ?_⟩
  have htr := (b.transfer ψ (envCons y ρ) fun k ↦ by cases k <;> [exact hyK; exact hρK _]).mp hyR
  rw [show b.map ∘ envCons y ρ = envCons (b.map y) (b.map ∘ ρ) from funext fun k ↦ by
    cases k <;> rfl] at htr
  have hms : (b.map ∘ ρ) s = vStageIn V α := by change b.map (ρ s) = _; rw [hρs, hmap_Vα]
  have h1 := (hψ (envCons (b.map y) (b.map ∘ ρ))
    (by change (b.map ∘ ρ) s ∈ _; rw [hms, ← hmap_Vα]; exact b.image hVαK)).mp htr
  change Realize { z | z ∈ (b.map ∘ ρ) s } (φ.reindex sh) (envCons (b.map y) (b.map ∘ ρ)) at h1
  rw [hms, realize_reindex] at h1
  exact huniq₂ (b.map y) (b.target.sub (b.image hyK))
    ((hpad E₂ T₂ i (b.map y)
      (by rw [← hmapE, ← hmap_Vα]; exact (b.mem hE₁K hVαK).mp hE₁A)
      (by rw [← hmapT, ← hmap_Vα]; exact (b.mem hT₁K hVαK).mp hT₁A)
      (by rw [← hmapi, ← hmap_Vα]; exact (b.mem hiK hVαK).mp hiA)
      (by rw [← hmap_Vα]; exact (b.mem hyK hVαK).mp hyA') _
      (fun k hk hks ↦ match k with
        | 0 | 1 | 2 | 3 => absurd hk (by decide)
        | m + 4 => by simp [sh, ρ, show m + 4 ≠ 1 by omega, show m + 4 ≠ 2 by omega, hks, b.empty])
      (by simp [sh, ρ, hmapE]) (by simp [sh, ρ, hmapT]) (by simp [sh, ρ, hmapi])
      (by simp [sh])).mp h1)

/-- Bundle of both `code` and `previousNames` transfer from a single reflecting stage. -/
theorem bridge_maps_code_and_prev {N : CTM.{u}} {θ K a : ZFSet.{u}}
    {L₁ L₂ : Layout N} (hr_eq : L₁.recipe = L₂.recipe)
    (b : PaneBridge N.carrier N.carrier θ K) {φ₁ φ₂ : ZFFormula}
    (hφ₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ N.carrier) →
      (Realize N.carrier φ₁ ρ ↔ IsAtCut L₁.recipe N.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hφ₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ N.carrier) →
      (Realize N.carrier φ₂ ρ ↔ IsPackTable L₁.recipe N.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    {α : ZFSet.{u}} (hαV : α ∈ N.carrier) (hαO : α.IsOrdinal)
    (hVαK : vStageIn N.carrier α ∈ K)
    (hmap_Vα : b.map (vStageIn N.carrier α) = vStageIn N.carrier α)
    (hrefl₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N.carrier α) →
      (Realize { z | z ∈ vStageIn N.carrier α } φ₁ ρ ↔ Realize N.carrier φ₁ ρ))
    (hrefl₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N.carrier α) →
      (Realize { z | z ∈ vStageIn N.carrier α } φ₂ ρ ↔ Realize N.carrier φ₂ ρ))
    (hEK : L₁.E ∈ K) (hTK : L₁.T ∈ K) (hmapE : b.map L₁.E = L₂.E) (hmapT : b.map L₁.T = L₂.T)
    (hEA : L₁.E ∈ vStageIn N.carrier α) (hTA : L₁.T ∈ vStageIn N.carrier α)
    (haA : a ∈ vStageIn N.carrier α)
    (hcodeA : ∀ i ∈ a, L₁.code i ∈ vStageIn N.carrier α)
    (hcodeH : ∀ i ∈ a, L₁.code i ∈ HThetaSpace N.carrier θ)
    (hprevA : ∀ i ∈ a, L₁.previousNames i ∈ vStageIn N.carrier α)
    (hprevH : ∀ i ∈ a, L₁.previousNames i ∈ HThetaSpace N.carrier θ)
    (haκ : a ∈ aleph2In N.carrier) :
    (∀ i ∈ a, i ∈ K → L₁.code i ∈ K ∧ b.map (L₁.code i) = L₂.code i) ∧
    (∀ i ∈ a, i ∈ K →
      L₁.previousNames i ∈ K ∧ b.map (L₁.previousNames i) = L₂.previousNames i) := by
  have hiA {i : ZFSet.{u}} (hi : i ∈ a) : i ∈ vStageIn N.carrier α :=
    (mem_vStageIn_iff hαV hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαV) haA) hi,
        lt_trans (ZFSet.rank_lt_of_mem hi) ((mem_vStageIn_iff hαV hαO).mp haA).2⟩
  exact ⟨fun i hia hiK ↦
      have hiV := TransitiveModel.trans (vStageIn_mem hαV) (hiA hia)
      bridge_mem_and_map_of_reflect b hφ₁ hαV hαO hVαK hmap_Vα hrefl₁ hEK hTK hiK hmapE hmapT
        (b.ordinal hiK (isOrdinal_aleph2In.mem_trans hia haκ)) hEA hTA (hiA hia)
        (hcodeA i hia) (hcodeH i hia)
        ((isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mpr rfl)
        (fun _ _ hz ↦ (isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mp hz)
        (fun _ _ hz ↦ (isAtCut_iff L₂.recipe L₂.horizontal L₂.patterns hiV).mp (hr_eq ▸ hz)),
    fun i hia hiK ↦
      have hiV := TransitiveModel.trans (vStageIn_mem hαV) (hiA hia)
      bridge_mem_and_map_of_reflect b hφ₂ hαV hαO hVαK hmap_Vα hrefl₂ hEK hTK hiK hmapE hmapT
        (b.ordinal hiK (isOrdinal_aleph2In.mem_trans hia haκ)) hEA hTA (hiA hia)
        (hprevA i hia) (hprevH i hia)
        ((isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mpr rfl)
        (fun _ _ hz ↦ (isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mp hz)
        (fun _ _ hz ↦ (isPackTable_iff L₂.recipe L₂.horizontal L₂.patterns hiV).mp (hr_eq ▸ hz))⟩

/-- A transitive set which injects into a member of `H(θ)` is in `H(θ)`. -/
theorem mem_space_of_transitive {V : Set ZFSet.{u}} [TransitiveModel V] {θ C v : ZFSet.{u}}
    (s : HThetaSize V θ) (hC : C ∈ HThetaSpace V θ) (hv : v ∈ V) (ht : ∀ y ∈ v, y ⊆ v)
    (hi : HasInjectionIn V v C) : v ∈ HThetaSpace V θ := by
  have htc : tc v = v := (tc_subset_of_isTransitive subset_rfl fun y hy _ hx ↦ ht y hy hx).antisymm
    (subset_tc v)
  exact (mem_heredCardLtIn s.mem s.regular.1).mpr
    ⟨hv, htc.symm ▸ size_lt_of_injection s hC hv hi⟩

private theorem definable2_realize4 {V : Set ZFSet.{u}} [TransitiveModel V]
    (φ : ZFFormula) {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
    Definable2 V fun x y ↦ Realize V φ (envOfList [a, b, x, y]) :=
  ⟨φ.reindex fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | _ => 5,
    fun | 0 => a | 1 => b | _ => ∅,
    fun i ↦ by rcases i with _ | _ | _; exacts [ha, hb, empty_mem V],
    fun ρ _ ↦ by
      change Realize V φ _ ↔ Realize V (φ.reindex _) _; rw [realize_reindex]
      rw [show envOfList [a, b, ρ 0, ρ 1] = interleave ρ (fun | 0 => a | 1 => b | _ => ∅) ∘
        (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | _ => 5) from funext fun k ↦ by
          rcases k with _ | _ | _ | _ | _ <;> simp [envOfList, interleave]]⟩

/-- Choose a reflecting ordinal `α ∈ M.carrier` for `φ₁ ∧ φ₂` containing `L₁.{E,T}`, `κ`,
`L₁.code κ`, and every `L₁.code i`, `L₁.previousNames i` for `i ∈ κ`. -/
theorem exists_reflect_stage_ground {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (φ₁ φ₂ : ZFFormula) :
    let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let κ := aleph2In M.carrier
    ∃ α ∈ M.carrier, α.IsOrdinal ∧
      L₁.E ∈ vStageIn N₁.carrier α ∧ L₁.T ∈ vStageIn N₁.carrier α ∧
      κ ∈ vStageIn N₁.carrier α ∧ L₁.code κ ∈ vStageIn N₁.carrier α ∧
      (∀ i ∈ κ, L₁.code i ∈ vStageIn N₁.carrier α) ∧
      (∀ i ∈ κ, L₁.previousNames i ∈ vStageIn N₁.carrier α) ∧
      (∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
        (Realize { z | z ∈ vStageIn N₁.carrier α } φ₁ ρ ↔ Realize N₁.carrier φ₁ ρ)) ∧
      (∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
        (Realize { z | z ∈ vStageIn N₁.carrier α } φ₂ ρ ↔ Realize N₁.carrier φ₂ ρ)) := by
  let L₁ := sd.toSource.layout hg; let N₁ := M.extend _ hg; let κ := aleph2In M.carrier
  let : TransitiveModel N₁.carrier := N₁.model
  have hκN := subset_genericExtension _ hg.one_mem aleph2In_mem
  have hcode_mem : ∀ i ∈ κ, L₁.code i ∈ N₁.carrier := fun i hi ↦
    L₁.code_mem (sd.toSource.index hg hi)
  have hprev_mem : ∀ i ∈ κ, L₁.previousNames i ∈ N₁.carrier := fun i hi ↦
    CaptureStages.pack_mem (TransitiveModel.trans hκN hi)
      (table_mem L₁.recipe L₁.horizontal L₁.patterns (TransitiveModel.trans hκN hi))
  obtain ⟨φC, hφC⟩ := isAtCut_uniform.{u} markAll
  obtain ⟨φP, hφP⟩ := isPackTable_uniform.{u} markAll
  obtain ⟨S_code, hScN, hSc_iff⟩ := replacement_of_definable
    (show Definable2 N₁.carrier fun i y ↦ i ∈ κ ∧ y = L₁.code i from
      have hd1 : Definable2 N₁.carrier fun i y ↦
          i ∈ κ ∧ Realize N₁.carrier φC (envOfList [L₁.E, L₁.T, i, y]) :=
        DefinablePred.and (⟨.mem 0 1, fun _ ↦ κ, fun _ ↦ hκN, fun _ _ ↦ Iff.rfl⟩ :
          Definable2 N₁.carrier fun i _ ↦ i ∈ κ)
          (definable2_realize4 φC L₁.horizontal L₁.patterns)
      hd1.of_iff fun ρ hρ ↦
        and_congr_right fun _ ↦ by
          rw [hφC N₁.carrier _ fun k ↦ by
            match k with
            | 0 => exact L₁.horizontal | 1 => exact L₁.patterns
            | 2 => exact hρ 0 | 3 => exact hρ 1 | _ + 4 => exact empty_mem _]
          change IsAtCut markAll N₁.carrier L₁.E L₁.T (ρ 0) (ρ 1) ↔ _
          rw [← sd.recipe_eq hg]; exact isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns (hρ 0))
    hκN fun i hi ↦ ⟨L₁.code i, ⟨hcode_mem i hi, hi, rfl⟩, fun _ h ↦ h.2.2⟩
  obtain ⟨S_prev, hSpN, hSp_iff⟩ := replacement_of_definable
    (show Definable2 N₁.carrier fun i y ↦ i ∈ κ ∧ y = L₁.previousNames i from
      have hd2 : Definable2 N₁.carrier fun i y ↦
          i ∈ κ ∧ Realize N₁.carrier φP (envOfList [L₁.E, L₁.T, i, y]) :=
        DefinablePred.and (⟨.mem 0 1, fun _ ↦ κ, fun _ ↦ hκN, fun _ _ ↦ Iff.rfl⟩ :
          Definable2 N₁.carrier fun i _ ↦ i ∈ κ)
          (definable2_realize4 φP L₁.horizontal L₁.patterns)
      hd2.of_iff fun ρ hρ ↦
        and_congr_right fun _ ↦ by
          rw [hφP N₁.carrier _ fun k ↦ by
            match k with
            | 0 => exact L₁.horizontal | 1 => exact L₁.patterns
            | 2 => exact hρ 0 | 3 => exact hρ 1 | _ + 4 => exact empty_mem _]
          change IsPackTable markAll N₁.carrier L₁.E L₁.T (ρ 0) (ρ 1) ↔ _
          rw [← sd.recipe_eq hg]; exact isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns (hρ 0))
    hκN fun i hi ↦ ⟨L₁.previousNames i, ⟨hprev_mem i hi, hi, rfl⟩, fun _ h ↦ h.2.2⟩
  let A := insert L₁.E (insert L₁.T (insert κ (insert (L₁.code κ) (S_code ∪ S_prev))))
  obtain ⟨α, hαN, hαO, hAA, hrefl⟩ := exists_vStage_reflecting N₁ (φ₁.and φ₂)
    (insert_mem L₁.horizontal (insert_mem L₁.patterns (insert_mem hκN
      (insert_mem (L₁.code_mem (sd.toSource.last hg)) (union_mem hScN hSpN)))))
  have hdown {x : ZFSet.{u}} (hx : x ∈ A) : x ∈ vStageIn N₁.carrier α :=
    (mem_vStageIn_iff hαN hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN) hAA) hx,
        lt_trans (ZFSet.rank_lt_of_mem hx) ((mem_vStageIn_iff hαN hαO).mp hAA).2⟩
  exact ⟨α, (isOrdinal_mem_genericExtension_iff hg hαO).mp hαN, hαO,
    hdown (ZFSet.mem_insert _ _), hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
    hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))),
    hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
    fun i hi ↦ hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (.inl ((hSc_iff _).mpr ⟨hcode_mem i hi, i, hi, hi, rfl⟩))))))),
    fun i hi ↦ hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (.inr ((hSp_iff _).mpr ⟨hprev_mem i hi, i, hi, hi, rfl⟩))))))),
    fun ρ hρ ↦ hrefl φ₁ (by simp [Elementary.subformulas, Elementary.self_mem_subformulas]) ρ hρ,
    fun ρ hρ ↦ hrefl φ₂ (by simp [Elementary.subformulas, Elementary.self_mem_subformulas]) ρ hρ⟩

/-- Bundle the ground cardinal `B₀`, reflecting stage `α`, and long-limit pane `(θ, K₀, a)`. -/
theorem exists_pane_and_bounds {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {f X₀ α : ZFSet.{u}} (hfM : f ∈ M.carrier)
    (hf_func : (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f)
    (hX₀M : X₀ ∈ M.carrier) (hX₀sz : HasInjectionIn M.carrier X₀ (aleph1In M.carrier))
    (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ B₀ θ K₀ a : ZFSet.{u},
      B₀ ∈ M.carrier ∧ IsCardinalIn M.carrier B₀ ∧ Pane M.carrier θ K₀ ∧
      X₀ ⊆ K₀ ∧ f ∈ K₀ ∧ aleph2In M.carrier ∈ K₀ ∧
      HasInjectionIn M.carrier K₀ (aleph1In M.carrier) ∧
      a = K₀ ∩ aleph2In M.carrier ∧ a ∈ aleph2In M.carrier ∧
      Limit a ∧ ¬ Short M.carrier a ∧ (∀ j ∈ a, apply f j ∈ a) ∧
      powersetIn M.carrier (powersetIn M.carrier B₀) ∈ HThetaSpace M.carrier θ ∧
      (HThetaSize (M.extend R hg).carrier θ →
        vStageIn (M.extend R hg).carrier α ∈ HThetaSpace (M.extend R hg).carrier θ) ∧
      (Fits R θ ∧ ∀ G' (hg' : IsGeneric R G'),
        let N := M.extend R hg'; let L := sd.toSource.layout hg'; let hκδ := sd.toSource.last hg'
        HThetaSize N.carrier θ ∧ Fits (L.hor hκδ) θ ∧ ∀ H (hH : IsGeneric (L.hor hκδ) H),
          let W := L.world hH
          HThetaSize W.carrier θ ∧ Fits (L.order hH) θ ∧ ∀ J (hJ : IsGeneric (L.order hH) J),
            let U := W.extend (L.order hH) hJ; letI : TransitiveModel U.carrier := U.model
            HThetaSize U.carrier θ ∧
            powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
            powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
              HThetaSpace U.carrier θ) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨γ_hor, hγhM, hγhO, hγh⟩ := exists_ground_hor_tc_bound sd
  obtain ⟨γ_ord, hγoM, hγoO, hγo⟩ := exists_ground_order_tc_bound sd
  let N₁ := M.extend R hg; let : TransitiveModel N₁.carrier := N₁.model
  have hαN₁ := subset_genericExtension _ hg.one_mem hαM
  let β_α := cardIn N₁.carrier (vStageIn N₁.carrier α)
  have hβN : β_α ∈ N₁.carrier := cardIn_mem (vStageIn_mem hαN₁)
  have hβO : ZFSet.IsOrdinal β_α := isOrdinal_cardIn (vStageIn_mem hαN₁)
  have hβαM := (isOrdinal_mem_genericExtension_iff hg hβO).mp hβN
  let U_base := ZFSet.omega.{u} ∪ aleph2In M.carrier ∪ tc R.P ∪ γ_hor ∪ γ_ord ∪ β_α
  have hUbM := union_mem (union_mem (union_mem (union_mem (union_mem omega_mem aleph2In_mem)
    (tc_mem R.P_mem)) hγhM) hγoM) hβαM
  let B₀ := cardIn M.carrier U_base
  have hB₀M := cardIn_mem hUbM; have hB₀Card := isCardinalIn_cardIn hUbM
  have hinj_U {x : ZFSet.{u}} (hxM : x ∈ M.carrier) (hxU : x ⊆ U_base) :=
    hasInjectionIn_trans hxM hUbM hB₀M (hasInjectionIn_of_subset hxM hxU)
      (hasInjectionIn_cardIn hUbM)
  have hB₀2 : aleph2In M.carrier ⊆ B₀ := by
    by_contra hns
    have hlt : B₀ ∈ aleph2In M.carrier := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hB₀Card.1 (isCardinalIn_aleph2In (M := M.carrier)).1
        with h | h | h
      · exact h
      · exact (hns (h ▸ subset_rfl)).elim
      · exact (hns (hB₀Card.1.subset_of_mem h)).elim
    exact isCardinalIn_aleph2In.2 B₀ hlt (hinj_U aleph2In_mem fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))))))))
  obtain ⟨θ, K₀, a, hPane, hiterM, hX₀K, hfK, hκK, hKsz, ha_eq, haκ, ha_ll, ha_cl⟩ :=
    exists_pane_long_limit hfM hf_func hX₀M hX₀sz (powersetIn_mem (powersetIn_mem hB₀M))
  have hβα_B := hinj_U hβαM fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hbounds := three_step_bounds sd hB₀M hB₀2
    (hinj_U (tc_mem R.P_mem) fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))))))
    hγhM hγoM hγhO hγoO
    (hinj_U hγhM fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_union.mpr (.inr h))))))
    (hinj_U hγoM fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))
    hγh hγo hPane.toHThetaSize hiterM
  have h0a : ∅ ∈ a :=
    ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem ha_ll.1.1).mp (ZFSet.empty_subset _)).resolve_left
      (Ne.symm ha_ll.1.2.1)
  have hlim_a : Limit a := ⟨h0a, fun hs ↦ by
    have hsucc : insert (ZFSet.sUnion a) (ZFSet.sUnion a) ∈ a := ha_ll.1.2.2 _ hs
    have hsub' : insert (ZFSet.sUnion a) (ZFSet.sUnion a) ⊆ ZFSet.sUnion a :=
      fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨_, hsucc, hz⟩
    exact ZFSet.mem_irrefl _ (hsub' (ZFSet.mem_insert _ _))⟩
  have hnot_short_a : ¬ Short M.carrier a := by
    rintro ⟨X, hXM, hXa, hXc, haeq⟩
    obtain ⟨f, hfM, hff, hfinj⟩ := hXc
    let g := ZFSet.pairSep (fun n y ↦ (ZFSet.pair y n ∈ f ∧ y ∈ X) ∨
        ((¬ ∃ x ∈ X, ZFSet.pair x n ∈ f) ∧ y = ∅)) ZFSet.omega.{u} a
    have hgM : g ∈ M.carrier := pairSep_mem
      (by have _ := hfM; have _ := hXM; zfdef) omega_mem (TransitiveModel.trans aleph2In_mem haκ)
    have hgf : ZFSet.omega.{u}.IsFunc a g := ⟨Filling.pairSep_subset, fun n hn ↦ by
      by_cases hex : ∃ x ∈ X, ZFSet.pair x n ∈ f
      · obtain ⟨x, hxX, hxn⟩ := hex
        exact ⟨x, Filling.pair_mem_pairSep.mpr ⟨hn, hXa hxX, .inl ⟨hxn, hxX⟩⟩, fun y hy ↦
          (Filling.pair_mem_pairSep.mp hy).2.2.elim
            (fun h ↦ hfinj y h.2 x hxX n hn h.1 hxn) (fun h ↦ (h.1 ⟨x, hxX, hxn⟩).elim)⟩
      · exact ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hn, h0a, .inr ⟨hex, rfl⟩⟩, fun y hy ↦
          (Filling.pair_mem_pairSep.mp hy).2.2.elim (fun h ↦ (hex ⟨y, h.2, h.1⟩).elim) And.right⟩⟩
    have hg_fn : IsFunction g :=
      ⟨fun _ hp ↦ let ⟨n, _, y, _, he⟩ := ZFSet.mem_prod.mp (hgf.1 hp); ⟨n, y, he⟩,
       fun n y₁ y₂ h1 h2 ↦ let ⟨_, _, hu⟩ := hgf.2 n (ZFSet.pair_mem_prod.mp (hgf.1 h1)).1
         (hu y₁ h1).trans (hu y₂ h2).symm⟩
    exact ha_ll.2 ⟨ZFSet.omega.{u}, omega_mem_aleph1In, g, hgM, hgf, fun β hβ ↦ by
      obtain ⟨x, hxX, hβx⟩ := ZFSet.mem_sUnion.mp (haeq ▸ hβ)
      obtain ⟨n, hxn, -⟩ := hff.2 x hxX
      have hn := (ZFSet.pair_mem_prod.mp (hff.1 hxn)).2
      exact ⟨n, hn, (apply_eq_of_mem hg_fn (Filling.pair_mem_pairSep.mpr
        ⟨hn, hXa hxX, Or.inl ⟨hxn, hxX⟩⟩)).symm ▸ hβx⟩⟩
  refine ⟨B₀, θ, K₀, a, hB₀M, hB₀Card, hPane, hX₀K, hfK, hκK, hKsz, ha_eq, haκ, hlim_a,
    hnot_short_a, ha_cl, hiterM, fun hθN₁ ↦ ?_, hbounds⟩
  let : TransitiveModel N₁.carrier := N₁.model
  let : TransitiveModel (genericExtension M.carrier R.P G) := N₁.model
  have hsub : M.carrier ⊆ (M.extend R hg).carrier := subset_genericExtension R hg.one_mem
  have hB := powersetIn_mem hB₀M
  have hi : HasInjectionIn M.carrier β_α (powersetIn M.carrier (powersetIn M.carrier B₀)) :=
    hasInjectionIn_trans hβαM hB₀M (powersetIn_mem hB) hβα_B
      (hasInjectionIn_trans hB₀M hB (powersetIn_mem hB) (hasInjectionIn_self_powersetIn hB₀M)
        (hasInjectionIn_self_powersetIn hB))
  exact mem_space_of_transitive hθN₁ (space_mono hsub hPane.toHThetaSize hθN₁ hiterM)
    (vStageIn_mem hαN₁) (fun _ hy _ hx ↦ (mem_vStageIn_iff hαN₁ hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN₁) hy) hx,
        lt_trans (ZFSet.rank_lt_of_mem hx) ((mem_vStageIn_iff hαN₁ hαO).mp hy).2⟩)
    (hasInjectionIn_trans (vStageIn_mem hαN₁) (hsub hβαM) (hsub (powersetIn_mem (powersetIn_mem
      hB₀M))) (hasInjectionIn_cardIn (vStageIn_mem hαN₁)) (hi.in_larger_model hsub))

/-- Transfer `Fits (L.hor hi) θ`, `Fits (L.order hH) θ`, and `binPairs` space membership from
`κ` down to any proper cut `i ∈ κ`. -/
theorem cut_fits_and_binPairs {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {θ : ZFSet.{u}} (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ H_κ (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ),
      let L := sd.toSource.layout hg; let W_κ := L.world hH_κ
      HThetaSize W_κ.carrier θ ∧ Fits (L.order hH_κ) θ ∧
      ∀ J_κ (hJ_κ : IsGeneric (L.order hH_κ) J_κ),
        let U_κ := W_κ.extend (L.order hH_κ) hJ_κ; letI : TransitiveModel U_κ.carrier := U_κ.model
      HThetaSize U_κ.carrier θ ∧
      powersetIn U_κ.carrier (binPairs U_κ.carrier) ∈ HThetaSpace U_κ.carrier θ ∧
      powersetIn U_κ.carrier (ZFSet.prod (binPairs U_κ.carrier) ZFSet.omega) ∈
        HThetaSpace U_κ.carrier θ)
    {i : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier) :
    let L := sd.toSource.layout hg; let hiδ := sd.toSource.index hg hi
    Fits (L.hor hiδ) θ ∧ ∀ H (hH : IsGeneric (L.hor hiδ) H),
      Fits (L.order hH) θ ∧ ∀ J (hJ : IsGeneric (L.order hH) J),
        let U := (L.world hH).extend (L.order hH) hJ; letI : TransitiveModel U.carrier := U.model
        powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
          HThetaSpace U.carrier θ := by
  let N := M.extend _ hg; let L := sd.toSource.layout hg; let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg; let hiδ := sd.toSource.index hg hi
  have hsub_MN := subset_genericExtension _ hg.one_mem
  have hisub : i ⊆ κ := isOrdinal_aleph2In.subset_of_mem hi
  have hhor_cut := L.cut hiδ hκδ hisub
  have hhor_fits := fits_of_cut hhor_cut hhor_κ_fits
  have hκ_lim : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
       ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have hord_cut_of {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric (L.hor hκδ) H_κ) :
      Cut (L.old hH_κ hiδ hisub) (L.order hH_κ) := by
    let s := L.earlier hH_κ fun _ _ ↦ L.valid _
    rw [show L.old hH_κ hiδ hisub = s.order hi from record_inj
      (((L.old_live hH_κ hiδ hisub).code.symm.trans (L.previous_value (L.empty hH_κ) hi).symm).trans
        (s.code hi)),
      show L.order hH_κ = s.result hκ_lim.1 (L.cut_mem hH_κ) from record_inj
        ((L.live hH_κ).code.symm.trans (L.at_limit hH_κ hκ_lim fun _ _ ↦ L.valid _).code)]
    exact s.toResult hκ_lim.1 (L.cut_mem hH_κ) hi
  have hcast_old {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric (L.hor hκδ) H_κ) {H : Set ZFSet.{u}}
      (hH : IsGeneric (L.hor hiδ) H) (he : part (L.hor hiδ) H_κ = H) :
      L.old hH_κ hiδ hisub = later (W := (L.world hH_κ).carrier) (L.order hH)
        (by have := hhor_cut.extension H_κ; rwa [he] at this) := by
    have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (hS : S₁ = S₂)
        (g₁ : IsGeneric (L.hor hiδ) S₁) (g₂ : IsGeneric (L.hor hiδ) S₂),
        record (L.order g₁) = record (L.order g₂) := by intro _ _ hS _ _; subst hS; rfl
    exact (L.old_eq hH_κ hiδ hisub).trans (record_inj (hcast he _ _))
  refine ⟨hhor_fits, fun H hH ↦ ?_⟩
  let W := L.world hH
  let : TransitiveModel N.carrier := N.model
  have hsub_MW := hsub_MN.trans (subset_genericExtension (L.hor hiδ) hH.one_mem)
  have h1N := ccc_aleph1In_eq N _ ((sd.chainAt hg).hor_ccc hiδ) hH
  have h1W := h1N.trans (sd.toSource.first hg)
  have hθW : HThetaSize W.carrier θ := size_extension hhor_fits hH h1N
  obtain ⟨H_κ, hH_κ, hH_eq⟩ := exists_generic_extending_cut N hhor_cut hH
  have hsub_WWκ : W.carrier ⊆ (L.world hH_κ).carrier := by
    have := hhor_cut.extension H_κ; rwa [hH_eq] at this
  obtain ⟨hθWκ, hord_κ_fits, -⟩ := hWκ_ok H_κ hH_κ
  have hord_old_fits := fits_of_cut (hord_cut_of hH_κ) hord_κ_fits
  have hord_eq := hcast_old hH_κ hH hH_eq
  have hord_fits : Fits (L.order hH) θ :=
    ⟨hθW, mem_space_of_larger_space hsub_WWκ hθW hθWκ (L.order hH).P_mem
        (by have := hord_old_fits.points; rwa [hord_eq] at this),
      mem_space_of_larger_space hsub_WWκ hθW hθWκ (L.order hH).le_mem
        (by have := hord_old_fits.order; rwa [hord_eq] at this),
      mem_space_of_larger_space hsub_WWκ hθW hθWκ (powersetIn_mem (L.order hH).P_mem)
        (hθWκ.subset (hsub_WWκ (powersetIn_mem (L.order hH).P_mem)) hord_old_fits.power fun _ hS ↦
          let ⟨hSW, hSP⟩ := (mem_powersetIn (L.order hH).P_mem).mp hS
          (mem_powersetIn (L.old hH_κ hiδ hisub).P_mem).mpr ⟨hsub_WWκ hSW, hord_eq ▸ hSP⟩)⟩
  refine ⟨hord_fits, fun J hJ ↦ ?_⟩
  let U := W.extend (L.order hH) hJ; let : TransitiveModel U.carrier := U.model
  have hsub_WU := subset_genericExtension _ hJ.one_mem
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  have h1W' := (omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hiδ).quiet hH))
    (layout_order_aleph2CC sd hg hX₁ hiδ (by rw [sd.toSource.second hg]; exact hisub) hH) hJ).aleph1
  have h1U := h1W'.trans h1W
  have hθU : HThetaSize U.carrier θ := size_extension hord_fits hJ h1W'
  let Q := quotient hhor_cut hH
  obtain ⟨H_t, hH_t, -⟩ := exists_generic U (later (W := U.carrier) Q hsub_WU) Q.one_mem_P
  obtain ⟨hH_t_W, hJ_old, hU_comm⟩ := Product.commute (Q := Q) hJ hH_t
  obtain ⟨hH_κ', hpart_eq⟩ := generic_of_quotient hhor_cut hH hH_t_W
  have hW_eq := congrArg CTM.carrier (extend_quotient hhor_cut hH hH_t_W hH_κ').symm
  have hord_old_eq := hcast_old hH_κ' hH hpart_eq
  let P_old := later (W := (W.extend Q hH_t_W).carrier) (L.order hH)
    (subset_genericExtension Q hH_t_W.one_mem)
  have hP_old_eq : P_old.P = (L.old hH_κ' hiδ hisub).P :=
    congrArg ForcingPoset.P hord_old_eq.symm
  have hle_old_eq : P_old.le = (L.old hH_κ' hiδ hisub).le :=
    congrArg ForcingPoset.le hord_old_eq.symm
  have hJ_old' : IsGeneric (L.old hH_κ' hiδ hisub) J :=
    ⟨⟨by rw [hord_old_eq]; exact hJ_old.subset, by rw [hord_old_eq]; exact hJ_old.one_mem,
      fun p q hp hq hl ↦ hJ_old.upward hp
        (by rwa [hP_old_eq])
        (by change ZFSet.pair p q ∈ P_old.le; rwa [hle_old_eq]),
      fun p q hp hq ↦ let ⟨r, hr, h1, h2⟩ := hJ_old.directed hp hq
        ⟨r, hr, by change ZFSet.pair r p ∈ (L.old hH_κ' hiδ hisub).le; rw [← hle_old_eq]; exact h1,
          by change ZFSet.pair r q ∈ (L.old hH_κ' hiδ hisub).le; rw [← hle_old_eq]; exact h2⟩⟩,
     fun D hD hDd ↦ hJ_old.meets_dense D (hW_eq ▸ hD) fun p hp ↦ by
       obtain ⟨r, hr, hl⟩ := hDd p (by rwa [← hP_old_eq])
       exact ⟨r, hr, by change ZFSet.pair r p ∈ P_old.le; rwa [hle_old_eq]⟩⟩
  obtain ⟨J_κ, hJ_κ, hJ_eq⟩ :=
    exists_generic_extending_cut (L.world hH_κ') (hord_cut_of hH_κ') hJ_old'
  have hsub_UUκ : U.carrier ⊆ ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier := fun x hx ↦ by
    obtain ⟨τ, hτ, hτN, rfl⟩ := (hU_comm ▸ subset_genericExtension _ hH_t.one_mem hx :
      x ∈ ((W.extend Q hH_t_W).extend P_old hJ_old).carrier)
    exact (hord_cut_of hH_κ').extension J_κ (hJ_eq.symm ▸ ⟨τ, hW_eq ▸ hτ, hord_old_eq ▸ hτN, rfl⟩)
  obtain ⟨hθUκ, hPT_κ, hPf_κ⟩ := (hWκ_ok H_t hH_κ').2.2 J_κ hJ_κ
  let : TransitiveModel ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier :=
    ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).model
  have h1_eq : aleph1In U.carrier =
      aleph1In ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier :=
    h1U.trans ((omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ'))
      (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ') hJ_κ).aleph1.trans
      ((ccc_aleph1In_eq _ _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ').trans
        (sd.toSource.first hg))).symm
  have hbp_sub : binPairs U.carrier ⊆
      binPairs ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier := fun _ hx ↦
    let ⟨hxm, hxs⟩ := (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mp hx
    (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mpr ⟨hsub_UUκ hxm, h1_eq ▸ hxs⟩
  exact ⟨mem_space_of_larger_space hsub_UUκ hθU hθUκ (powersetIn_mem binPairs_mem)
      (hθUκ.subset (hsub_UUκ (powersetIn_mem binPairs_mem)) hPT_κ fun _ hS ↦
        let ⟨hSm, hSs⟩ := (mem_powersetIn binPairs_mem).mp hS
        (mem_powersetIn binPairs_mem).mpr ⟨hsub_UUκ hSm, fun _ hx ↦ hbp_sub (hSs hx)⟩),
    mem_space_of_larger_space hsub_UUκ hθU hθUκ (powersetIn_mem (prod_mem binPairs_mem omega_mem))
      (hθUκ.subset (hsub_UUκ (powersetIn_mem (prod_mem binPairs_mem omega_mem))) hPf_κ fun _ hS ↦
        let ⟨hSm, hSs⟩ := (mem_powersetIn (prod_mem binPairs_mem omega_mem)).mp hS
        (mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr ⟨hsub_UUκ hSm, fun _ hp ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hSs hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hbp_sub ha, hb⟩⟩)⟩

end TopologyByExample.Forcing.CaptureFinal
