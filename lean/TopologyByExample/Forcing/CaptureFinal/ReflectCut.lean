/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.TreeBounds
import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflection, quotient extension equality, and cut bounds

Consolidates:
- `IsPackTable`, `isPackTable_uniform`, `isPackTable_iff`,
  `bridge_mem_and_map_of_reflect`, `bridge_maps_code_and_prev`,
- `mem_space_of_transitive_card_inj`, `exists_reflect_stage_ground`, `exists_pane_and_bounds`,
- `quotient_extension_eq`, `cut_fits_and_binPairs`.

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

/-- Relativize any `ZFFormula` to `ρ s` inside `HThetaSpace V θ`. -/
private theorem relativize_formula_space {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (h₀ : Pane V θ K) (χ : ZFFormula) (s : ℕ) :
    ∃ ψ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, ρ s ∈ HThetaSpace V θ →
      (Realize (HThetaSpace V θ) ψ ρ ↔ Realize { z | z ∈ ρ s } χ ρ) := by
  induction χ generalizing s with
  | eq j k => exact ⟨.eq j k, fun _ _ ↦ Iff.rfl⟩
  | mem j k => exact ⟨.mem j k, fun _ _ ↦ Iff.rfl⟩
  | and _ _ ih₁ ih₂ =>
    obtain ⟨ψ₁, h₁⟩ := ih₁ s; obtain ⟨ψ₂, h₂⟩ := ih₂ s
    exact ⟨.and ψ₁ ψ₂, fun ρ hρ ↦ and_congr (h₁ ρ hρ) (h₂ ρ hρ)⟩
  | not _ ih =>
    obtain ⟨ψ, h⟩ := ih s; exact ⟨.not ψ, fun ρ hρ ↦ not_congr (h ρ hρ)⟩
  | ex _ ih =>
    obtain ⟨ψ, h⟩ := ih (s + 1)
    exact ⟨.ex ((ZFFormula.mem 0 (s + 1)).and ψ), fun ρ hρ ↦
      ⟨fun ⟨x, _, hxs, hxR⟩ ↦ ⟨x, hxs, (h (envCons x ρ) hρ).mp hxR⟩,
       fun ⟨x, hxs, hxR⟩ ↦ ⟨x, h₀.down hρ hxs, hxs, (h (envCons x ρ) hρ).mpr hxR⟩⟩⟩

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
  obtain ⟨ψ, hψ⟩ := relativize_formula_space b.pane (φ.reindex sh) (s + 1)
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

/-- A transitive set `v ∈ V` whose `cardIn V v` injects into `B₀` lies in `HThetaSpace V θ`. -/
theorem mem_space_of_transitive_card_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B₀ v : ZFSet.{u}} (hMV : M.carrier ⊆ V) (hθV : HThetaSize V θ) (hB₀M : B₀ ∈ M.carrier)
    (hvV : v ∈ V) (hvTr : ∀ y ∈ v, ∀ x ∈ y, x ∈ v)
    (hcard : HasInjectionIn V (cardIn V v) B₀)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ HThetaSpace V θ) : v ∈ HThetaSpace V θ := by
  have htc : tc v = v :=
    ZFSet.ext fun _ ↦ ⟨fun h ↦ tc_subset_of_isTransitive subset_rfl hvTr h, fun h ↦ subset_tc v h⟩
  obtain ⟨_, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθV.mem hθV.regular.1).mp hiter
  have hμV := TransitiveModel.trans hθV.mem hμθ
  have h6V := hMV (iterPowProd_mem hB₀M 6)
  exact (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr ⟨hvV, μ, hμθ, by
    rw [htc]
    exact (hasInjectionIn_trans hvV (cardIn_mem hvV) hμV (hasInjectionIn_cardIn hvV)
      (hasInjectionIn_trans (cardIn_mem hvV) (hMV hB₀M) hμV hcard
        (hasInjectionIn_trans (hMV hB₀M) h6V hμV
          (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (Nat.zero_le 6)) hMV)
          (hasInjectionIn_trans h6V (tc_mem h6V) hμV
            (hasInjectionIn_of_subset h6V (subset_tc _)) hμi))))⟩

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
  exact ⟨α, ord_mem_ground M _ hg hαN hαO, hαO,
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
    fun ρ hρ ↦ hrefl φ₁ (by simp [subformulas, self_mem_subformulas]) ρ hρ,
    fun ρ hρ ↦ hrefl φ₂ (by simp [subformulas, self_mem_subformulas]) ρ hρ⟩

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
      iterPowProd M.carrier B₀ 6 ∈ HThetaSpace M.carrier θ ∧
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
  have hβαM := ord_mem_ground M R hg (cardIn_mem (vStageIn_mem hαN₁))
    (isOrdinal_cardIn (vStageIn_mem hαN₁))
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
  have hB₀W : ZFSet.omega.{u} ⊆ B₀ := fun _ hx ↦
    hB₀2 (isOrdinal_aleph2In.mem_trans (omega_subset_aleph1In hx) aleph1In_mem_aleph2In)
  obtain ⟨θ, K₀, a, hPane, hiterM, hX₀K, hfK, hκK, hKsz, ha_eq, haκ, ha_ll, ha_cl⟩ :=
    exists_pane_long_limit hfM hf_func hX₀M hX₀sz (iterPowProd_mem hB₀M 6)
  have hβα_B := hinj_U hβαM fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hbounds := iterPow_three_step_bounds sd hB₀M hB₀Card hB₀W hB₀2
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
  obtain ⟨h6M, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hPane.mem hPane.regular.1).mp hiterM
  exact mem_space_of_transitive_card_inj hsub hθN₁ hB₀M (vStageIn_mem hαN₁)
    (fun _ hy _ hx ↦ (mem_vStageIn_iff hαN₁ hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN₁) hy) hx,
        lt_trans (ZFSet.rank_lt_of_mem hx) ((mem_vStageIn_iff hαN₁ hαO).mp hy).2⟩)
    (HasInjectionIn.in_larger_model hβα_B hsub)
    ((mem_heredCardLtIn hθN₁.mem hθN₁.regular.1).mpr
      ⟨hsub h6M, μ, hμθ, HasInjectionIn.in_larger_model hμi hsub⟩)

private theorem definable2_vStageIn_local {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V fun α S ↦ α.IsOrdinal ∧ S = vStageIn V α := by
  have hr := definable2_rank (M := V); have hO := definable1_isOrdinal (V := V)
  have hto_inj {o₁ o₂ : Ordinal.{u}} (h : o₁.toZFSet = o₂.toZFSet) : o₁ = o₂ := by
    simpa [Ordinal.rank_toZFSet] using congrArg ZFSet.rank h
  have hd' : Definable2 V fun α S ↦ α.IsOrdinal ∧
      ∀ x ∈ V, x ∈ S ↔ ∃ r ∈ α, r = x.rank.toZFSet := by zfdef [hO, hr]
  exact hd'.of_iff fun ρ hρ ↦
    and_congr_right fun hOrd ↦
      ⟨fun h ↦ ext_in (hρ 1) (vStageIn_mem (hρ 0)) fun x hx ↦ by
        rw [h x hx, mem_vStageIn_iff (hρ 0) hOrd]
        exact ⟨fun ⟨r, hr, he⟩ ↦ ⟨hx, by
            rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hr
            obtain ⟨o, ho, rfl⟩ := hr; exact hto_inj he ▸ ho⟩,
          fun ⟨_, hlt⟩ ↦
            have hr' : x.rank.toZFSet ∈ ρ 0 := by
              rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hlt, rfl⟩
            ⟨x.rank.toZFSet, hr', rfl⟩⟩,
       fun he x hx ↦ by
        rw [he, mem_vStageIn_iff (hρ 0) hOrd]
        exact ⟨fun ⟨_, hlt⟩ ↦
            have hr' : x.rank.toZFSet ∈ ρ 0 := by
              rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hlt, rfl⟩
            ⟨x.rank.toZFSet, hr', rfl⟩,
          fun ⟨r, hr, hre⟩ ↦ ⟨hx, by
            rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hr
            obtain ⟨o, ho, rfl⟩ := hr; exact hto_inj hre ▸ ho⟩⟩⟩

private theorem rank_rec_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    (g : ZFSet.{u} → ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hFM : ∀ a ∈ V, ∀ f ∈ V, F a f ∈ V) (hFD : Definable3 V fun a f y ↦ y = F a f)
    (hFeq : ∀ a f, (∀ b ∈ dom a, ZFSet.pair b (g b) ∈ f) →
      (∀ b y, ZFSet.pair b y ∈ f → y = g b) → F a f = g a)
    {σ : ZFSet.{u}} (hσV : σ ∈ V) : g σ ∈ V := by
  let sOrd (β : ZFSet.{u}) := insert β β
  have hrk (β : ZFSet.{u}) : (sOrd β).rank = Order.succ β.rank := by
    change (insert β β).rank = Order.succ β.rank
    rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _)]
  let α := sOrd σ.rank.toZFSet
  have hαV := insert_mem (rank_toZFSet_mem hσV) (rank_toZFSet_mem hσV)
  have hαO := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet σ.rank)
  let step (β prev : ZFSet.{u}) := ZFSet.sep (fun p ↦ ∃ a ∈ vStageIn V (sOrd β),
      p = ZFSet.pair a (F a (ZFSet.sUnion (ran prev))))
    (ZFSet.prod (vStageIn V (sOrd β))
      (ZFSet.range fun a : {x // x ∈ vStageIn V (sOrd β)} ↦ F a.val (ZFSet.sUnion (ran prev))))
  have hstepM : ∀ β ∈ V, ∀ prev ∈ V, step β prev ∈ V := fun β hβ prev hp ↦ by
    have hfV := sUnion_mem (ran_mem hp); have hVV := vStageIn_mem (insert_mem hβ hβ)
    have hdR : Definable2 V fun a y ↦ y = F a (ZFSet.sUnion (ran prev)) :=
      (by zfdef [hFD] : Definable2 V fun a y ↦ ∃ f ∈ V, f = ZFSet.sUnion (ran prev) ∧
        y = F a f).of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, hfV, rfl, h⟩⟩
    obtain ⟨img, himgV, himg⟩ := replacement_of_definable hdR hVV fun a ha ↦
      ⟨_, ⟨hFM a (TransitiveModel.trans hVV ha) _ hfV, rfl⟩, fun _ h ↦ h.2⟩
    have heq : step β prev = ZFSet.sep (fun p ↦ ∃ a ∈ vStageIn V (sOrd β),
        ∃ z ∈ img, p = ZFSet.pair a z ∧ z = F a (ZFSet.sUnion (ran prev)))
        (ZFSet.prod (vStageIn V (sOrd β)) img) := ZFSet.ext fun p ↦ by
      simp only [step, ZFSet.mem_sep]
      exact ⟨fun ⟨_, a, ha, he⟩ ↦
          ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, (himg _).mpr ⟨hFM a (TransitiveModel.trans hVV ha) _
            hfV, a, ha, rfl⟩⟩, a, ha, _, (himg _).mpr ⟨hFM a (TransitiveModel.trans hVV ha) _ hfV,
            a, ha, rfl⟩, he, rfl⟩,
        fun ⟨_, a, ha, _, _, he, hz⟩ ↦ ⟨he ▸ hz ▸ ZFSet.pair_mem_prod.mpr ⟨ha,
          ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, hz ▸ he⟩⟩
    rw [heq]; exact sep_mem_of_definable (by zfdef [hdR]) (prod_mem hVV himgV)
  classical
  let step' (β prev : ZFSet.{u}) := if β.IsOrdinal then step β prev else ∅
  have hstep'M : ∀ β ∈ V, ∀ prev ∈ V, step' β prev ∈ V := fun β hβ prev hp ↦ by
    by_cases hO : β.IsOrdinal <;> simp [step', hO, hstepM β hβ prev hp, empty_mem V]
  have hstepD : Definable3 V fun β prev y ↦ β.IsOrdinal ∧ y = step β prev :=
    (by have hv := definable2_vStageIn_local (V := V); have hO := definable1_isOrdinal (V := V)
        have hr := definable2_ran (V := V)
        zfdef [hO, hv, hr, hFD] : Definable3 V fun β prev y ↦ β.IsOrdinal ∧
      ∃ b ∈ V, (∀ t ∈ V, t ∈ b ↔ t ∈ β ∨ t = β) ∧
      ∃ S ∈ V, (b.IsOrdinal ∧ S = vStageIn V b) ∧ ∃ r ∈ V, r = ran prev ∧
      ∃ f ∈ V, (∀ u ∈ V, u ∈ f ↔ ∃ w ∈ r, u ∈ w) ∧
        ∀ p ∈ V, p ∈ y ↔ ∃ a ∈ S, ∃ z ∈ V, z = F a f ∧ p = ZFSet.pair a z).of_iff fun ρ hρ ↦
      and_congr_right fun hOrd ↦ by
        have hsiV := insert_mem (hρ 0) (hρ 0); have hfV := sUnion_mem (ran_mem (hρ 1))
        exact ⟨fun ⟨b, hbV, hbi, S, _, ⟨_, hSe⟩, _, _, rfl, f, hfV', hfi, hiff⟩ ↦ by
            have hbe : b = sOrd (ρ 0) := ext_in hbV hsiV fun t ht ↦ by
              rw [hbi t ht]; simp [sOrd, ZFSet.mem_insert_iff, or_comm]
            have hfe : f = ZFSet.sUnion (ran (ρ 1)) := ext_in hfV' hfV fun u hu ↦ by
              rw [hfi u hu, ZFSet.mem_sUnion]
            rw [hbe] at hSe; rw [hfe] at hiff; rw [hSe] at hiff
            exact ext_in (hρ 2) (hstepM (ρ 0) (hρ 0) (ρ 1) (hρ 1)) fun p hp ↦ by
              rw [hiff p hp]; simp only [step, ZFSet.mem_sep]
              exact ⟨fun ⟨a, ha, _, _, hz, hp'⟩ ↦ ⟨hp' ▸ hz ▸ ZFSet.pair_mem_prod.mpr ⟨ha,
                  ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, hz ▸ hp'⟩,
                fun ⟨_, a, ha, hp'⟩ ↦ ⟨a, ha, _, hFM a (TransitiveModel.trans (vStageIn_mem hsiV)
                  ha) _ hfV, rfl, hp'⟩⟩,
          fun he ↦ he ▸ ⟨sOrd (ρ 0), hsiV, fun _ _ ↦ by simp [sOrd, ZFSet.mem_insert_iff, or_comm],
            vStageIn V (sOrd (ρ 0)), vStageIn_mem hsiV, ⟨ZFSet.isOrdinal_succ hOrd, rfl⟩,
            ran (ρ 1), ran_mem (hρ 1), rfl, ZFSet.sUnion (ran (ρ 1)), hfV,
            fun _ _ ↦ ZFSet.mem_sUnion,
            fun _ _ ↦ by
              simp only [step, ZFSet.mem_sep]
              exact ⟨fun ⟨_, a, ha, hp'⟩ ↦ ⟨a, ha, _, hFM a (TransitiveModel.trans
                  (vStageIn_mem hsiV) ha) _ hfV, rfl, hp'⟩,
                fun ⟨a, ha, _, _, hz, hp'⟩ ↦ ⟨hp' ▸ hz ▸ ZFSet.pair_mem_prod.mpr ⟨ha,
                  ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, hz ▸ hp'⟩⟩⟩⟩
  have hOn : Definable3 V fun β _ _ ↦ ¬ β.IsOrdinal := by
    obtain ⟨φ, ps, hps, hiff⟩ := definable1_isOrdinal (V := V)
    exact ⟨.not (φ.reindex fun | 0 => 0 | k + 1 => if (k + 1) % 2 = 0 then 0 else k + 1), ps, hps,
      fun ρ hρ ↦ by
        rw [realize_not, realize_reindex, show interleave ρ ps ∘
          (fun | 0 => 0 | k + 1 => if (k + 1) % 2 = 0 then 0 else k + 1) =
          interleave (fun _ ↦ ρ 0) ps from funext fun n ↦ by
            cases n with
            | zero => simp [interleave]
            | succ k =>
              by_cases h : (k + 1) % 2 = 0
              · simp [interleave, h]
              · simp [interleave, h]]
        exact not_congr (hiff (fun _ ↦ ρ 0) (fun _ ↦ hρ 0))⟩
  have hstep'D : Definable3 V fun β prev y ↦ y = step' β prev :=
    (hstepD.or (hOn.and (by zfdef : Definable3 V fun _ _ y ↦ y = ∅))).of_iff fun ρ _ ↦ by
      by_cases hO' : (ρ 0).IsOrdinal <;> simp [step', hO']
  have hwf_spec : ∀ β, β.IsOrdinal → β ∈ α →
      ∀ p, p ∈ wfRec step' β ↔ ∃ a ∈ vStageIn V (sOrd β), p = ZFSet.pair a (g a) :=
    ord_ind fun ξ hξO ih hξα ↦ by
      have hξV := TransitiveModel.trans hαV hξα
      have hprev : ∀ p, p ∈ ZFSet.sUnion (ran (wfRecGraph step' ξ)) ↔
          ∃ η ∈ ξ, ∃ a ∈ vStageIn V (sOrd η), p = ZFSet.pair a (g a) := fun p ↦ by
        simp only [ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]
        exact ⟨fun ⟨w, ⟨a, η, hηξ, he⟩, hp⟩ ↦ by
            obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
            exact ⟨η, hηξ, (ih η hηξ (hαO.isTransitive _ hξα hηξ) p).mp (h2 ▸ hp)⟩,
          fun ⟨η, hηξ, ha⟩ ↦ ⟨wfRec step' η, ⟨η, η, hηξ, rfl⟩,
            (ih η hηξ (hαO.isTransitive _ hξα hηξ) p).mpr ha⟩⟩
      have hFa {a : ZFSet.{u}} (ha : a ∈ vStageIn V (sOrd ξ)) :
          F a (ZFSet.sUnion (ran (wfRecGraph step' ξ))) = g a :=
        hFeq a _ (fun b hb ↦ by
          obtain ⟨q, hq⟩ := mem_dom.mp hb
          have hη : b.rank.toZFSet ∈ ξ := by
            rw [← hξO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
            exact ⟨b.rank, lt_of_lt_of_le (rank_lt_of_pair_mem_left hq)
              (Order.lt_succ_iff.mp (hrk ξ ▸ ((mem_vStageIn_iff (insert_mem hξV hξV)
                (ZFSet.isOrdinal_succ hξO)).mp ha).2)), rfl⟩
          have hηV := TransitiveModel.trans hξV hη
          have hbV := (mem_of_pair_mem (TransitiveModel.trans (vStageIn_mem (insert_mem hξV hξV))
            ha) hq).1
          exact (hprev _).mpr ⟨_, hη, b, (mem_vStageIn_iff (insert_mem hηV hηV)
            (ZFSet.isOrdinal_succ (hξO.mem hη))).mpr ⟨hbV, by
              rw [hrk, Ordinal.rank_toZFSet]; exact Order.lt_succ _⟩, rfl⟩)
          (fun _ _ hby ↦ by
            obtain ⟨_, -, _, -, he⟩ := (hprev _).mp hby
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl)
      intro p; rw [wfRec_eq]; simp only [step', hξO, ↓reduceIte, step, ZFSet.mem_sep]
      exact ⟨fun ⟨_, a, ha, he⟩ ↦ ⟨a, ha, he.trans (by rw [hFa ha])⟩,
        fun ⟨a, ha, he⟩ ↦ ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_range.mpr ⟨⟨a, ha⟩, hFa ha⟩⟩,
          a, ha, he.trans (by rw [hFa ha])⟩⟩
  have hmem := (hwf_spec σ.rank.toZFSet (ZFSet.isOrdinal_toZFSet _) (ZFSet.mem_insert _ _) _).mpr
    ⟨σ, (mem_vStageIn_iff hαV hαO).mpr
      ⟨hσV, by rw [hrk, Ordinal.rank_toZFSet]; exact Order.lt_succ _⟩, rfl⟩
  exact (mem_of_pair_mem (wfRec_mem hstep'M hstep'D (rank_toZFSet_mem hσV)) hmem).2

private def restrictName (res τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : {z // z ∈ τ ∧ ∃ σ q, z = ZFSet.pair σ q ∧ q ∈ res} ↦
    ZFSet.pair (restrictName res (Classical.choose p.property.2))
      (Classical.choose (Classical.choose_spec p.property.2))
termination_by τ.rank
decreasing_by
  exact rank_lt_of_pair_mem_left ((Classical.choose_spec (Classical.choose_spec p.property.2)).1 ▸
    p.property.1)

private theorem mem_restrictName {res τ z : ZFSet.{u}} :
    z ∈ restrictName res τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ res ∧
      z = ZFSet.pair (restrictName res σ) q := by
  conv_lhs => unfold restrictName
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨_, hw, hex⟩, he⟩ ↦
      let hsp := Classical.choose_spec (Classical.choose_spec hex)
      ⟨_, _, hsp.1 ▸ hw, hsp.2, he.symm⟩,
    fun ⟨σ, q, hsq, hqr, he⟩ ↦
      let hex : ∃ σ' q', ZFSet.pair σ q = ZFSet.pair σ' q' ∧ q' ∈ res := ⟨σ, q, rfl, hqr⟩
      let ⟨h1, h2⟩ := ZFSet.pair_inj.mp (Classical.choose_spec (Classical.choose_spec hex)).1
      ⟨⟨ZFSet.pair σ q, hsq, hex⟩, (congrArg₂ ZFSet.pair (congrArg (restrictName res) h1.symm)
        h2.symm).trans he.symm⟩⟩

private def φPairMem (x y p : ℕ) : ZFFormula :=
  .ex (.and (.mem 0 (p + 1)) (ZFFormula.isPair (x + 1) (y + 1) 0))

private theorem realize_φPairMem {V : Set ZFSet.{u}} [TransitiveModel V]
    {x y p : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ V) :
    Realize V (φPairMem x y p) ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ p :=
  ⟨fun ⟨_, hzV, hzp, hz⟩ ↦ (ZFFormula.realize_isPair TransitiveModel.trans hzV).mp hz ▸ hzp,
   fun hmem ↦ ⟨_, TransitiveModel.trans hp hmem, hmem,
     (ZFFormula.realize_isPair TransitiveModel.trans (TransitiveModel.trans hp hmem)).mpr rfl⟩⟩

private theorem mem_of_pair_mem_in {V : Set ZFSet.{u}} [TransitiveModel V]
    {a b q : ZFSet.{u}} (ha : a ∈ V) (h : ZFSet.pair b q ∈ a) : b ∈ V ∧ q ∈ V :=
  let hp := TransitiveModel.trans ha h
  let hs := TransitiveModel.trans hp (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  ⟨TransitiveModel.trans hs (ZFSet.mem_insert b {q}),
   TransitiveModel.trans hs (ZFSet.mem_insert_of_mem b (ZFSet.mem_singleton.mpr rfl))⟩

private theorem val_mem_of_sub {U : Set ZFSet.{u}} [TransitiveModel U]
    {gset : ZFSet.{u}} (hgU : gset ∈ U) {σ : ZFSet.{u}} (hσU : σ ∈ U)
    {valF : ZFSet.{u} → ZFSet.{u}}
    (hval_iff : ∀ τ x, x ∈ valF τ ↔ ∃ b q, ZFSet.pair b q ∈ τ ∧ q ∈ gset ∧ x = valF b) :
    valF σ ∈ U := by
  let φZ (z a f g : ℕ) : ZFFormula :=
    .ex (.ex (.and (φPairMem 1 0 (a + 2)) (.and (.mem 0 (g + 2)) (φPairMem 1 (z + 2) (f + 2)))))
  have hZ {z a f g : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ U) (hf : ρ f ∈ U) (hg : ρ g ∈ U) :
      Realize U (φZ z a f g) ρ ↔ ∃ b q, ZFSet.pair b q ∈ ρ a ∧ q ∈ ρ g ∧
        ZFSet.pair b (ρ z) ∈ ρ f :=
    ⟨fun ⟨b, _, q, _, hbq, hqg, hbz⟩ ↦
        ⟨b, q, (realize_φPairMem (x := 1) (y := 0) (p := a + 2) ha).mp hbq, hqg,
          (realize_φPairMem (x := 1) (y := z + 2) (p := f + 2) hf).mp hbz⟩,
     fun ⟨b, q, hbq, hqg, hbz⟩ ↦
        let ⟨hbU, hqU⟩ := mem_of_pair_mem_in ha hbq
        ⟨b, hbU, q, hqU,
          (realize_φPairMem (x := 1) (y := 0) (p := a + 2) ha).mpr hbq, hqg,
          (realize_φPairMem (x := 1) (y := z + 2) (p := f + 2) hf).mpr hbz⟩⟩
  have hStepM {a f : ZFSet.{u}} (ha : a ∈ U) (hf : f ∈ U) :
      ZFSet.sep (fun z ↦ ∃ b q, ZFSet.pair b q ∈ a ∧ q ∈ gset ∧ ZFSet.pair b z ∈ f) (ran f) ∈ U :=
    sep_mem_of_definable
      ⟨φZ 0 1 3 5, fun | 0 => a | 1 => f | 2 => gset | _ => ∅,
       fun k ↦ by rcases k with _ | _ | _ | _; exacts [ha, hf, hgU, empty_mem U],
       fun ρ _ ↦ by
         have h1 := hZ (z := 0) (a := 1) (f := 3) (g := 5) (ρ := interleave ρ
           (fun | 0 => a | 1 => f | 2 => gset | _ => ∅)) ha hf hgU
         simpa [interleave] using h1.symm⟩ (ran_mem hf)
  let φEq : ZFFormula :=
    .not (.ex (.not (.iff (.mem 0 5) (.and (φZ 0 1 3 2) (.ex (φPairMem 0 1 4))))))
  have hDef : Definable3 U fun a f y ↦
      y = ZFSet.sep (fun z ↦ ∃ b q, ZFSet.pair b q ∈ a ∧ q ∈ gset ∧ ZFSet.pair b z ∈ f) (ran f) :=
    ⟨φEq, fun _ ↦ gset, fun _ ↦ hgU, fun ρ hρ ↦ by
      have ha : ρ 0 ∈ U := hρ 0; have hf : ρ 1 ∈ U := hρ 1; have hy : ρ 2 ∈ U := hρ 2
      have hbody (z : ZFSet.{u}) (hz : z ∈ U) :
          Realize U (.iff (.mem 0 5) (.and (φZ 0 1 3 2) (.ex (φPairMem 0 1 4))))
            (envCons z (interleave ρ (fun _ ↦ gset))) ↔
            (z ∈ ρ 2 ↔ (∃ b q, ZFSet.pair b q ∈ ρ 0 ∧ q ∈ gset ∧ ZFSet.pair b z ∈ ρ 1) ∧
              z ∈ ran (ρ 1)) := by
        have hz1 := hZ (z := 0) (a := 1) (f := 3) (g := 2)
          (ρ := envCons z (interleave ρ (fun _ ↦ gset))) ha hf hgU
        have hr1 : Realize U (.ex (φPairMem 0 1 4))
            (envCons z (interleave ρ (fun _ ↦ gset))) ↔ z ∈ ran (ρ 1) := by
          rw [mem_ran]
          exact ⟨fun ⟨b, _, hbz⟩ ↦
              ⟨b, (realize_φPairMem (x := 0) (y := 1) (p := 4) hf).mp hbz⟩,
            fun ⟨b, hbz⟩ ↦ ⟨b, (mem_of_pair_mem_in hf hbz).1,
              (realize_φPairMem (x := 0) (y := 1) (p := 4) hf).mpr hbz⟩⟩
        rw [realize_iff, realize_and, hz1, hr1]; rfl
      refine ⟨fun he ↦ ?_, fun h ↦ ext_in hy (hStepM ha hf) fun z hz ↦ ?_⟩
      · simp only [φEq, realize_not, realize_ex, not_exists, not_and, not_not]
        intro z hz; exact (hbody z hz).mpr (by
          dsimp only at he; rw [he]; simp [ZFSet.mem_sep, and_comm])
      · simp only [φEq, realize_not, realize_ex, not_exists, not_and, not_not] at h
        rw [ZFSet.mem_sep, and_comm]; exact (hbody z hz).mp (h z hz)⟩
  exact rank_rec_mem (V := U) valF
    (fun a f ↦ ZFSet.sep (fun z ↦ ∃ b q, ZFSet.pair b q ∈ a ∧ q ∈ gset ∧ ZFSet.pair b z ∈ f)
      (ran f))
    (fun _ ha _ hf ↦ hStepM ha hf) hDef
    (fun _ _ h1 h2 ↦ ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_sep, mem_ran, hval_iff]
      exact ⟨fun ⟨_, b, q, hbq, hq, hbz⟩ ↦ ⟨b, q, hbq, hq, h2 b z hbz⟩,
        fun ⟨b, q, hbq, hq, hz⟩ ↦ let hb := mem_dom.mpr ⟨q, hbq⟩
          ⟨⟨b, hz ▸ h1 b hb⟩, b, q, hbq, hq, hz ▸ h1 b hb⟩⟩) hσU

private theorem restrictName_mem_of_sub {W : Set ZFSet.{u}} [TransitiveModel W] {res τ : ZFSet.{u}}
    (hres_W : res ∈ W) (hτW : τ ∈ W) : restrictName res τ ∈ W := by
  let φP (p a f r : ℕ) : ZFFormula :=
    .ex (.ex (.ex (.and (φPairMem 2 1 (a + 3)) (.and (.mem 1 (r + 3))
      (.and (φPairMem 2 0 (f + 3)) (ZFFormula.isPair 0 1 (p + 3)))))))
  have hP {p a f r : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ W) (ha : ρ a ∈ W) (hf : ρ f ∈ W) :
      Realize W (φP p a f r) ρ ↔ ∃ b q b', ZFSet.pair b q ∈ ρ a ∧ q ∈ ρ r ∧
        ZFSet.pair b b' ∈ ρ f ∧ ρ p = ZFSet.pair b' q :=
    ⟨fun ⟨b, _, q, _, b', _, hbq, hqr, hbb', hpe⟩ ↦
        ⟨b, q, b', (realize_φPairMem (x := 2) (y := 1) (p := a + 3) ha).mp hbq, hqr,
          (realize_φPairMem (x := 2) (y := 0) (p := f + 3) hf).mp hbb',
          (ZFFormula.realize_isPair TransitiveModel.trans (x := 0) (y := 1) (p := p + 3) hp).mp
            hpe⟩,
     fun ⟨b, q, b', hbq, hqr, hbb', hpe⟩ ↦
        let ⟨hbW, hqW⟩ := mem_of_pair_mem_in ha hbq
        let hb'W := (mem_of_pair_mem_in hf hbb').2
        ⟨b, hbW, q, hqW, b', hb'W,
          (realize_φPairMem (x := 2) (y := 1) (p := a + 3) ha).mpr hbq, hqr,
          (realize_φPairMem (x := 2) (y := 0) (p := f + 3) hf).mpr hbb',
          (ZFFormula.realize_isPair TransitiveModel.trans (x := 0) (y := 1) (p := p + 3) hp).mpr
            hpe⟩⟩
  have hStepM {a f : ZFSet.{u}} (ha : a ∈ W) (hf : f ∈ W) :
      ZFSet.sep (fun p ↦ ∃ b q b', ZFSet.pair b q ∈ a ∧ q ∈ res ∧
        ZFSet.pair b b' ∈ f ∧ p = ZFSet.pair b' q) (ZFSet.prod (ran f) res) ∈ W :=
    sep_mem_of_definable
      ⟨φP 0 1 3 5, fun | 0 => a | 1 => f | 2 => res | _ => ∅,
       fun k ↦ by rcases k with _ | _ | _ | _; exacts [ha, hf, hres_W, empty_mem W],
       fun ρ hρ ↦ by
         have h1 := hP (p := 0) (a := 1) (f := 3) (r := 5) (ρ := interleave ρ
           (fun | 0 => a | 1 => f | 2 => res | _ => ∅)) (hρ 0) ha hf
         simpa [interleave] using h1.symm⟩ (prod_mem (ran_mem hf) hres_W)
  let φEq : ZFFormula :=
    .not (.ex (.not (.iff (.mem 0 5) (φP 0 1 3 2))))
  have hDef : Definable3 W fun a f y ↦
      y = ZFSet.sep (fun p ↦ ∃ b q b', ZFSet.pair b q ∈ a ∧ q ∈ res ∧
        ZFSet.pair b b' ∈ f ∧ p = ZFSet.pair b' q) (ZFSet.prod (ran f) res) :=
    ⟨φEq, fun _ ↦ res, fun _ ↦ hres_W, fun ρ hρ ↦ by
      have ha : ρ 0 ∈ W := hρ 0; have hf : ρ 1 ∈ W := hρ 1; have hy : ρ 2 ∈ W := hρ 2
      have hbody (p : ZFSet.{u}) (hp : p ∈ W) :
          Realize W (.iff (.mem 0 5) (φP 0 1 3 2))
            (envCons p (interleave ρ (fun _ ↦ res))) ↔
            (p ∈ ρ 2 ↔ ∃ b q b', ZFSet.pair b q ∈ ρ 0 ∧ q ∈ res ∧
              ZFSet.pair b b' ∈ ρ 1 ∧ p = ZFSet.pair b' q) := by
        rw [realize_iff, hP (p := 0) (a := 1) (f := 3) (r := 2) hp ha hf]; rfl
      refine ⟨fun he ↦ ?_, fun h ↦ ext_in hy (hStepM ha hf) fun p hp ↦ ?_⟩
      · simp only [φEq, realize_not, realize_ex, not_exists, not_and, not_not]
        intro p hp; exact (hbody p hp).mpr (by
          dsimp only at he; rw [he, ZFSet.mem_sep]
          exact ⟨fun h ↦ h.2, fun ⟨b, q, b', hbq, hqr, hbb', hpe⟩ ↦
            ⟨hpe ▸ ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨b, hbb'⟩, hqr⟩,
              b, q, b', hbq, hqr, hbb', hpe⟩⟩)
      · simp only [φEq, realize_not, realize_ex, not_exists, not_and, not_not] at h
        rw [ZFSet.mem_sep]
        exact ⟨fun h' ↦ let ⟨b, q, b', hbq, hqr, hbb', hpe⟩ := ((hbody p hp).mp (h p hp)).mp h'
            ⟨hpe ▸ ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨b, hbb'⟩, hqr⟩,
              b, q, b', hbq, hqr, hbb', hpe⟩,
          fun h' ↦ ((hbody p hp).mp (h p hp)).mpr h'.2⟩⟩
  exact rank_rec_mem (V := W) (restrictName res)
    (fun a f ↦ ZFSet.sep (fun p ↦ ∃ b q b', ZFSet.pair b q ∈ a ∧ q ∈ res ∧
      ZFSet.pair b b' ∈ f ∧ p = ZFSet.pair b' q) (ZFSet.prod (ran f) res))
    (fun _ ha _ hf ↦ hStepM ha hf) hDef
    (fun _ _ h1 h2 ↦ ZFSet.ext fun p ↦ by
      rw [mem_restrictName, ZFSet.mem_sep]
      exact ⟨fun ⟨_, b, q, b', hbq, hq, hbb', he⟩ ↦
          ⟨b, q, hbq, hq, he.trans (by rw [h2 b b' hbb'])⟩,
        fun ⟨b, q, hbq, hq, he⟩ ↦ let hb := mem_dom.mpr ⟨q, hbq⟩
          ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨b, h1 b hb⟩, hq⟩,
            b, q, _, hbq, hq, h1 b hb, he⟩⟩) hτW

/-- `N[H] = N[G][H]` when `H` is generic for `quotient c hG` and `part P H = G`. -/
theorem quotient_extension_eq {N : CTM.{u}} {P Q : ForcingPoset N.carrier}
    (c : Cut P Q) {G H : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hH : IsGeneric (quotient c hG) H) (hHQ : IsGeneric Q H) (hpart : part P H = G) :
    (N.extend Q hHQ).carrier = ((N.extend P hG).extend (quotient c hG) hH).carrier := by
  let : TransitiveModel N.carrier := N.model
  let W := (N.extend P hG).carrier; let : TransitiveModel W := (N.extend P hG).model
  let U := (N.extend Q hHQ).carrier; let : TransitiveModel U := (N.extend Q hHQ).model
  have hsub_WU : W ⊆ U := by have := c.extension H; rwa [hpart] at this
  have hres_W := residual_mem Q hG
  have hres_spec : ∀ σ, IsName (residual P Q G) (restrictName (residual P Q G) σ) ∧
      val H (restrictName (residual P Q G) σ) = val H σ := by
    have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
        IsName (residual P Q G) (restrictName (residual P Q G) a) ∧
        val H (restrictName (residual P Q G) a) = val H a :=
      ord_ind fun α hαO ih a ha_rk ↦ by
        have ihp {b q : ZFSet.{u}} (hbq : ZFSet.pair b q ∈ a) :=
          ih a.rank.toZFSet (by rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
                                exact ⟨a.rank, ha_rk, rfl⟩) b
            (by rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq)
        exact ⟨isName_iff.mpr fun _ hz ↦ let ⟨_, q, hbq, hq, he⟩ := mem_restrictName.mp hz
            ⟨_, q, he, hq, (ihp hbq).1⟩,
          ZFSet.ext fun _ ↦ by
            simp only [mem_val, mem_restrictName]
            exact ⟨fun ⟨_, q, ⟨b, _, hbq, _, he⟩, hqH, hz⟩ ↦ by
                obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
                rw [h1] at hz; rw [h2] at hqH
                exact ⟨b, _, hbq, hqH, (ihp hbq).2.symm.trans hz⟩,
              fun ⟨b, q, hbq, hqH, hz⟩ ↦
                ⟨_, q, ⟨b, q, hbq, hH.subset hqH, rfl⟩, hqH, (ihp hbq).2.trans hz⟩⟩⟩
    intro σ; exact haux (insert σ.rank.toZFSet σ.rank.toZFSet)
      (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ
      (by rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
          exact Order.lt_succ _)
  exact Set.ext fun x ↦
    ⟨fun ⟨τ, hτN, _, hx⟩ ↦
        ⟨_, restrictName_mem_of_sub hres_W (subset_genericExtension P hG.one_mem hτN),
          (hres_spec τ).1, (hres_spec τ).2.trans hx⟩,
      fun ⟨τ, hτW, _, hx⟩ ↦ hx ▸ val_mem_of_sub (U := U)
        (hgU := genericSet_mem_genericExtension Q hHQ.toIsFilter)
        (hsub_WU hτW) (fun _ _ ↦ by
          simp only [mem_val, mem_genericSet hHQ.subset]
          exact ⟨fun ⟨σ, p, h1, h2, h3⟩ ↦ ⟨σ, p, h1, h2, h3.symm⟩,
            fun ⟨σ, p, h1, h2, h3⟩ ↦ ⟨σ, p, h1, h2, h3.symm⟩⟩)⟩

/-- Transfer `Fits (L.hor hi) θ`, `Fits (L.order hH) θ`, and `binPairs` space membership from
`κ` down to any proper cut `i ∈ κ`. -/
theorem cut_fits_and_binPairs {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {θ : ZFSet.{u}} (hθM : HThetaSize M.carrier θ) (hθN : HThetaSize (M.extend _ hg).carrier θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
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
  have h1W := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hiδ) hH).trans (sd.toSource.first hg)
  have hθW : HThetaSize W.carrier θ :=
    ⟨hsub_MW hθM.mem, isRegularCardinalIn_of_mem_heredCardLtIn N (L.hor hiδ) hθN.mem hθN.regular
      hθN.omega hhor_fits.points hH, h1W ▸ hθM.large⟩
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
  have h1U := (omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hiδ).quiet hH))
    (layout_order_aleph2CC sd hg hX₁ hiδ (by rw [sd.toSource.second hg]; exact hisub) hH) hJ
    ).aleph1.trans h1W
  have hθU : HThetaSize U.carrier θ :=
    ⟨(hsub_MW.trans hsub_WU) hθM.mem, isRegularCardinalIn_of_mem_heredCardLtIn W (L.order hH)
      hθW.mem hθW.regular hθW.omega hord_fits.points hJ, h1U ▸ hθM.large⟩
  let Q := quotient hhor_cut hH
  obtain ⟨H_t, hH_t, -⟩ := exists_generic U (later (W := U.carrier) Q hsub_WU) Q.one_mem_P
  obtain ⟨hH_t_W, hcomm⟩ := prod_generic_comm W (L.order hH) Q hJ (later (W := U.carrier) Q hsub_WU)
    rfl rfl rfl hH_t
  obtain ⟨hH_κ', hpart_eq⟩ := generic_of_quotient_generic hhor_cut hH hH_t_W
  have hW_eq := quotient_extension_eq hhor_cut hH hH_t_W hH_κ' hpart_eq
  have hord_old_eq := hcast_old hH_κ' hH hpart_eq
  let P_old := later (W := (W.extend Q hH_t_W).carrier) (L.order hH)
    (subset_genericExtension Q hH_t_W.one_mem)
  obtain ⟨hJ_old, hU_comm⟩ := hcomm P_old rfl rfl rfl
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
      ((ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ').trans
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
