/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeHelpers
import TopologyByExample.Forcing.CaptureFinal.Reflect

/-!
# Reflecting `code` and `previousNames` across a `CaptureHull.Bridge`

Uses `CaptureFinal.Reflect` to obtain a single cumulative-hierarchy stage `vStageIn V α`
reflecting both `IsAtCut` and `IsPackTable`, and proves that any `CaptureHull.Bridge V V θ K`
fixing `vStageIn V α` carries `L₁.code i` to `L₂.code i` and `L₁.previousNames i` to
`L₂.previousNames i` (and places both in `K`) for every `i ∈ a ∩ K`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureCanonical CaptureStages CaptureMixed CaptureFormula
open TreePoset ZFFormula

/-- Predicate characterizing `y = CaptureStages.pack i (table Φ hE hT i)`. -/
def IsPackTable (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (E T i y : ZFSet.{u}) : Prop :=
  ∃ t ∈ V, IsFunction t ∧ dom t = i ∧
    (∀ j ∈ i, IsAtCut Φ V E T j (apply t j)) ∧ y = CaptureStages.pack i t

/-- If `ZFSet.pair a b ∈ f` and `f ∈ V`, then `a ∈ V` and `b ∈ V`. -/
private theorem mem_of_pair_mem {V : Set ZFSet.{u}} [TransitiveModel V] {f a b : ZFSet.{u}}
    (hf : f ∈ V) (hp : ZFSet.pair a b ∈ f) : a ∈ V ∧ b ∈ V := by
  have h1 := TransitiveModel.trans hf hp
  have h2 := TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨TransitiveModel.trans h2 (ZFSet.mem_pair.mpr (.inl rfl)),
    TransitiveModel.trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- `IsPackTable Φ` is a uniform formula independent of `V`. -/
theorem isPackTable_uniform (Φ : Recipe.{u}) :
    Uniform.{u} fun V _ ρ ↦ IsPackTable Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hAt : Uniform.{u} fun V _ ρ ↦
      IsAtCut Φ V (ρ 2) (ρ 3) (ρ 0) (apply (ρ 1) (ρ 0)) := by
    have hv : Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 2) (ρ 1) := by
      uform [CaptureFormula.Term.value]
    have h0 : Uniform.{u} fun V _ ρ ↦
        ∃ v ∈ V, v = apply (ρ 1) (ρ 0) ∧ IsAtCut Φ V (ρ 2) (ρ 3) (ρ 0) v :=
      (Uniform.ex (hv.and
        ((isAtCut_uniform Φ).reindex (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | k => k)))).of_iff
        fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply]
    refine h0.of_iff fun V _ ρ hρ ↦ ?_
    exact ⟨fun ⟨_, _, h1, h2⟩ ↦ h1 ▸ h2,
      fun h ↦ ⟨apply (ρ 1) (ρ 0), apply_mem (hρ 1) (hρ 0), rfl, h⟩⟩
  have hFn : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) := by
    have h0 : Uniform.{u} fun V _ ρ ↦
        (∀ p ∈ ρ 0, ∃ x ∈ V, ∃ y ∈ V, p = ZFSet.pair x y) ∧
        (∀ x ∈ V, ∀ y₁ ∈ V, ∀ y₂ ∈ V,
          ZFSet.pair x y₁ ∈ ρ 0 → ZFSet.pair x y₂ ∈ ρ 0 → y₁ = y₂) := by uform
    refine h0.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun p hp ↦ let ⟨x, _, y, _, e⟩ := h1 p hp; ⟨x, y, e⟩,
        fun x y₁ y₂ h₁ h₂ ↦
          let ⟨hx, hy₁⟩ := mem_of_pair_mem (hρ 0) h₁
          let ⟨_, hy₂⟩ := mem_of_pair_mem (hρ 0) h₂
          h2 x hx y₁ hy₁ y₂ hy₂ h₁ h₂⟩
    · rintro ⟨h1, h2⟩
      exact ⟨fun p hp ↦ by
          obtain ⟨x, y, e⟩ := h1 p hp
          obtain ⟨hx, hy⟩ := mem_of_pair_mem (hρ 0) (e ▸ hp)
          exact ⟨x, hx, y, hy, e⟩,
        fun x _ y₁ _ y₂ _ h₁ h₂ ↦ h2 x y₁ y₂ h₁ h₂⟩
  have hDom : Uniform.{u} fun _ _ ρ ↦ dom (ρ 0) = ρ 3 := by
    have h1 : Uniform.{u} fun V _ ρ ↦
        ∀ j ∈ V, (∃ b ∈ V, ZFSet.pair j b ∈ ρ 0) ↔ j ∈ ρ 3 := by uform
    refine h1.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext j; rw [mem_dom]; constructor
      · rintro ⟨b, hb⟩
        obtain ⟨hj, hbV⟩ := mem_of_pair_mem (hρ 0) hb
        exact (h j hj).mp ⟨b, hbV, hb⟩
      · intro hj
        obtain ⟨b, -, hb⟩ := (h j (TransitiveModel.trans (hρ 3) hj)).mpr hj
        exact ⟨b, hb⟩
    · intro h j _; rw [← h, mem_dom]
      exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
        fun ⟨b, hb⟩ ↦ ⟨b, (mem_of_pair_mem (hρ 0) hb).2, hb⟩⟩
  have hPk : Uniform.{u} fun _ _ ρ ↦ ρ 4 = CaptureStages.pack (ρ 3) (ρ 0) :=
    CaptureStages.pack_formula.reindex (fun | 0 => 4 | 1 => 3 | 2 => 0 | k => k)
  have hAll : Uniform.{u} fun V _ ρ ↦ ∀ j ∈ ρ 3, IsAtCut Φ V (ρ 1) (ρ 2) j (apply (ρ 0) j) := by
    have h1 := (Uniform.ex ((CaptureFormula.mem (.var 0) (.var 4)).and hAt.not)).not
    exact h1.of_iff fun V _ ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ, not_exists, not_and, not_not]
      exact ⟨fun h j hj ↦ h j (TransitiveModel.trans (hρ 3) hj) hj, fun h j _ hj ↦ h j hj⟩
  exact (Uniform.ex (hFn.and (hDom.and (hAll.and hPk)))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ, IsPackTable]

/-- `IsPackTable Φ V E T i y` holds iff `y = CaptureStages.pack i (table Φ hE hT i)`. -/
theorem isPackTable_iff (Φ : Recipe.{u}) {V : Set ZFSet.{u}} [TransitiveModel V]
    {E T i y : ZFSet.{u}} (hE : E ∈ V) (hT : T ∈ V) (hi : i ∈ V) :
    IsPackTable Φ V E T i y ↔ y = CaptureStages.pack i (table Φ hE hT i) := by
  constructor
  · rintro ⟨t, -, htf, htd, hta, rfl⟩
    have hteq : t = table Φ hE hT i := by
      ext p; constructor
      · intro hp
        obtain ⟨j, b, rfl⟩ := htf.1 p hp
        have hj : j ∈ i := htd ▸ mem_dom.mpr ⟨b, hp⟩
        have hb : b = atCut Φ hE hT j :=
          (isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mp
            ((apply_eq_of_mem htf hp).symm ▸ hta j hj)
        exact mem_wfRecGraph.mpr ⟨j, hj, hb ▸ rfl⟩
      · intro hp
        obtain ⟨j, hj, rfl⟩ := mem_wfRecGraph.mp hp
        have hjd : j ∈ dom t := htd.symm ▸ hj
        obtain ⟨b, hb⟩ := mem_dom.mp hjd
        have hbeq : b = atCut Φ hE hT j :=
          (isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mp
            ((apply_eq_of_mem htf hb).symm ▸ hta j hj)
        change ZFSet.pair j (atCut Φ hE hT j) ∈ t
        rwa [← hbeq]
    rw [hteq]
  · rintro rfl
    refine ⟨table Φ hE hT i, table_mem Φ hE hT hi, csIter_isFunction_wfRecGraph _ _, ?_, ?_, rfl⟩
    · ext j; rw [mem_dom]; constructor
      · rintro ⟨b, hb⟩
        obtain ⟨k, hk, he⟩ := mem_wfRecGraph.mp hb
        exact (ZFSet.pair_inj.mp he).1 ▸ hk
      · intro hj; exact ⟨atCut Φ hE hT j, mem_wfRecGraph.mpr ⟨j, hj, rfl⟩⟩
    · intro j hj
      rw [table_apply Φ hE hT hj]
      exact (isAtCut_iff Φ hE hT (TransitiveModel.trans hi hj)).mpr rfl

/-- Helper: relativize any `ZFFormula` to `ρ s` inside `space V θ`. -/
private theorem relativize_formula_space {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (h₀ : Pane V θ K) (χ : ZFFormula) (s : ℕ) :
    ∃ ψ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, ρ s ∈ space V θ →
      (Realize (space V θ) ψ ρ ↔ Realize { z | z ∈ ρ s } χ ρ) := by
  induction χ generalizing s with
  | eq j k => exact ⟨.eq j k, fun _ _ ↦ Iff.rfl⟩
  | mem j k => exact ⟨.mem j k, fun _ _ ↦ Iff.rfl⟩
  | and _ _ ih₁ ih₂ =>
    obtain ⟨ψ₁, h₁⟩ := ih₁ s; obtain ⟨ψ₂, h₂⟩ := ih₂ s
    exact ⟨.and ψ₁ ψ₂, fun ρ hρ ↦ and_congr (h₁ ρ hρ) (h₂ ρ hρ)⟩
  | not _ ih =>
    obtain ⟨ψ, h⟩ := ih s
    exact ⟨.not ψ, fun ρ hρ ↦ not_congr (h ρ hρ)⟩
  | ex _ ih =>
    obtain ⟨ψ, h⟩ := ih (s + 1)
    exact ⟨.ex ((ZFFormula.mem 0 (s + 1)).and ψ), fun ρ hρ ↦
      ⟨fun ⟨x, _, hxs, hxR⟩ ↦ ⟨x, hxs, (h (envCons x ρ) hρ).mp hxR⟩,
       fun ⟨x, hxs, hxR⟩ ↦ ⟨x, h₀.down hρ hxs, hxs, (h (envCons x ρ) hρ).mpr hxR⟩⟩⟩

/-- Any `Bridge V V θ K` fixing a reflecting stage `vStageIn V α` puts any uniquely defined
element `y₁ ∈ vStageIn V α` into `K` and maps it to the corresponding `y₂`. -/
theorem bridge_mem_and_map_of_reflect {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (b : Bridge V V θ K) {φ : ZFFormula}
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
    (hy₁A : y₁ ∈ vStageIn V α) (hy₁H : y₁ ∈ space V θ)
    (hP₁ : P E₁ T₁ i y₁) (huniq₁ : ∀ z ∈ V, P E₁ T₁ i z → z = y₁)
    (huniq₂ : ∀ z ∈ V, P E₂ T₂ i z → z = y₂) :
    y₁ ∈ K ∧ b.map y₁ = y₂ := by
  let s := max 4 φ.freeBound
  have hs0 : 0 ≠ s := by omega
  have hs1 : 1 ≠ s := by omega
  have hs2 : 2 ≠ s := by omega
  have hs3 : 3 ≠ s := by omega
  have h0A : ∅ ∈ vStageIn V α :=
    (mem_vStageIn_iff hαV hαO).mpr ⟨empty_mem _, by
      have hαne : α ≠ ∅ := by
        intro he; subst he
        have := ((mem_vStageIn_iff hαV hαO).mp hiA).2; simp at this
      have h0a : ∅ ∈ α :=
        (ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hαO).mp (ZFSet.empty_subset _)
          |>.resolve_left (Ne.symm hαne)
      simpa using ZFSet.rank_lt_of_mem h0a⟩
  let ρ : ℕ → ZFSet.{u} := fun k ↦
    if k = 0 then E₁ else if k = 1 then T₁ else if k = 2 then i
    else if k = s then vStageIn V α else ∅
  have hρs : ρ s = vStageIn V α := by
    simp [ρ, hs0.symm, hs1.symm, hs2.symm]
  have hρK : ∀ k, ρ k ∈ K := fun k ↦ by
    simp only [ρ]; split_ifs
    exacts [hE₁K, hT₁K, hiK, hVαK, b.source.empty]
  -- Find `y₁ ∈ K` via `elemSubmodel_witness` on the relativized formula for `φ`.
  let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | k => k + 1
  obtain ⟨ψ, hψ⟩ := relativize_formula_space b.source (φ.reindex sh) (s + 1)
  have hsat : ∃ y ∈ space V θ,
      Realize (space V θ) ((ZFFormula.mem 0 (s + 1)).and ψ) (envCons y ρ) := by
    refine ⟨y₁, hy₁H, by change y₁ ∈ ρ s; rwa [hρs], ?_⟩
    refine (hψ (envCons y₁ ρ) (by change ρ s ∈ _; rw [hρs]; exact b.source.member hVαK)).mpr ?_
    change Realize { z | z ∈ ρ s } (φ.reindex sh) (envCons y₁ ρ)
    rw [hρs, realize_reindex]
    let ρ₀ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else envCons y₁ ρ (sh k)
    have hρ₀A : ∀ k, ρ₀ k ∈ vStageIn V α := fun k ↦ by
      by_cases hk : k = s
      · simp [ρ₀, hk, h0A]
      · simp only [ρ₀, hk, ↓reduceIte]
        rcases k with _ | _ | _ | _ | m
        · exact hE₁A
        · exact hT₁A
        · exact hiA
        · exact hy₁A
        · change ρ (m + 4) ∈ vStageIn V α
          simp only [ρ, show m + 4 ≠ 0 by omega, show m + 4 ≠ 1 by omega,
            show m + 4 ≠ 2 by omega, hk, ↓reduceIte]; exact h0A
    have heq0 : Realize { z | z ∈ vStageIn V α } φ (envCons y₁ ρ ∘ sh) ↔
        Realize { z | z ∈ vStageIn V α } φ ρ₀ :=
      realize_congr fun k hk ↦ by
        have hks : k ≠ s := by omega
        simp [ρ₀, hks]
    refine heq0.mpr ((hrefl ρ₀ hρ₀A).mpr ((hφ ρ₀ (fun k ↦
      TransitiveModel.trans (vStageIn_mem hαV) (hρ₀A k))).mpr ?_))
    simpa [ρ₀, ρ, sh, hs0, hs1, hs2, hs3] using hP₁
  obtain ⟨y, hyK, hyA, hyR⟩ := elemSubmodel_witness b.source.elem hρK hsat
  have hyA' : y ∈ vStageIn V α := by
    change y ∈ ρ s at hyA; rwa [hρs] at hyA
  have hPy : P E₁ T₁ i y := by
    have h1 := (hψ (envCons y ρ) (by change ρ s ∈ _; rw [hρs]; exact b.source.member hVαK)).mp hyR
    change Realize { z | z ∈ ρ s } (φ.reindex sh) (envCons y ρ) at h1
    rw [hρs, realize_reindex] at h1
    let ρ₀ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else envCons y ρ (sh k)
    have hρ₀A : ∀ k, ρ₀ k ∈ vStageIn V α := fun k ↦ by
      by_cases hk : k = s
      · simp [ρ₀, hk, h0A]
      · simp only [ρ₀, hk, ↓reduceIte]
        rcases k with _ | _ | _ | _ | m
        · exact hE₁A
        · exact hT₁A
        · exact hiA
        · exact hyA'
        · change ρ (m + 4) ∈ vStageIn V α
          simp only [ρ, show m + 4 ≠ 0 by omega, show m + 4 ≠ 1 by omega,
            show m + 4 ≠ 2 by omega, hk, ↓reduceIte]; exact h0A
    have heq0 := realize_congr (M := { z | z ∈ vStageIn V α }) (φ := φ)
      (ρ₁ := envCons y ρ ∘ sh) (ρ₂ := ρ₀) fun k hk ↦ by
        have hks : k ≠ s := by omega
        simp [ρ₀, hks]
    have h2 := (hφ ρ₀ (fun k ↦ TransitiveModel.trans (vStageIn_mem hαV) (hρ₀A k))).mp
      ((hrefl ρ₀ hρ₀A).mp (heq0.mp h1))
    simpa [ρ₀, ρ, sh, hs0, hs1, hs2, hs3] using h2
  have hy_eq : y = y₁ := huniq₁ y (b.source.inside hyK) hPy
  subst hy_eq
  refine ⟨hyK, ?_⟩
  have htr := (b.transfer ψ (envCons y ρ) (fun k ↦ by
    cases k <;> [exact hyK; exact hρK _])).mp hyR
  have hcomp : b.map ∘ envCons y ρ = envCons (b.map y) (b.map ∘ ρ) := funext fun k ↦ by
    cases k <;> rfl
  rw [hcomp] at htr
  have hms : (b.map ∘ ρ) s = vStageIn V α := by
    change b.map (ρ s) = vStageIn V α; rw [hρs, hmap_Vα]
  have h1 := (hψ (envCons (b.map y) (b.map ∘ ρ))
    (by change (b.map ∘ ρ) s ∈ _; rw [hms]; exact b.target.sub (b.image hVαK) |> fun _ ↦
      by rw [← hmap_Vα]; exact b.image hVαK)).mp htr
  change Realize { z | z ∈ (b.map ∘ ρ) s } (φ.reindex sh) (envCons (b.map y) (b.map ∘ ρ)) at h1
  rw [hms, realize_reindex] at h1
  let ρ₁ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else envCons (b.map y) (b.map ∘ ρ) (sh k)
  have hρ₁A : ∀ k, ρ₁ k ∈ vStageIn V α := fun k ↦ by
    by_cases hk : k = s
    · simp [ρ₁, hk, h0A]
    · simp only [ρ₁, hk, ↓reduceIte]
      rcases k with _ | _ | _ | _ | m
      · change b.map E₁ ∈ vStageIn V α; rw [← hmap_Vα]; exact (b.mem hE₁K hVαK).mp hE₁A
      · change b.map T₁ ∈ vStageIn V α; rw [← hmap_Vα]; exact (b.mem hT₁K hVαK).mp hT₁A
      · change b.map i ∈ vStageIn V α; rw [← hmap_Vα]; exact (b.mem hiK hVαK).mp hiA
      · change b.map y ∈ vStageIn V α; rw [← hmap_Vα]; exact (b.mem hyK hVαK).mp hyA'
      · change b.map (ρ (m + 4)) ∈ vStageIn V α
        simp only [ρ, show m + 4 ≠ 0 by omega, show m + 4 ≠ 1 by omega,
          show m + 4 ≠ 2 by omega, hk, ↓reduceIte, b.empty]; exact h0A
  have heq1 := realize_congr (M := { z | z ∈ vStageIn V α }) (φ := φ)
    (ρ₁ := envCons (b.map y) (b.map ∘ ρ) ∘ sh) (ρ₂ := ρ₁) fun k hk ↦ by
      have hks : k ≠ s := by omega
      simp [ρ₁, hks]
  have h2 := (hφ ρ₁ (fun k ↦ TransitiveModel.trans (vStageIn_mem hαV) (hρ₁A k))).mp
    ((hrefl ρ₁ hρ₁A).mp (heq1.mp h1))
  have hP₂ : P E₂ T₂ i (b.map y) := by
    simpa [ρ₁, ρ, sh, hs0, hs1, hs2, hs3, hmapE, hmapT, hmapi] using h2
  exact huniq₂ (b.map y) (b.target.sub (b.image hyK)) hP₂

/-- Bundle of both `code` and `previousNames` transfer from a single reflecting stage. -/
theorem bridge_maps_code_and_prev {N : CTM.{u}} {θ K a : ZFSet.{u}}
    {L₁ L₂ : Layout N} (hr_eq : L₁.recipe = L₂.recipe)
    (b : Bridge N.carrier N.carrier θ K)
    {φ₁ φ₂ : ZFFormula}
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
    (hEK : L₁.E ∈ K) (hTK : L₁.T ∈ K)
    (hmapE : b.map L₁.E = L₂.E) (hmapT : b.map L₁.T = L₂.T)
    (hEA : L₁.E ∈ vStageIn N.carrier α) (hTA : L₁.T ∈ vStageIn N.carrier α)
    (haA : a ∈ vStageIn N.carrier α)
    (hcodeA : ∀ i ∈ a, L₁.code i ∈ vStageIn N.carrier α)
    (hcodeH : ∀ i ∈ a, L₁.code i ∈ space N.carrier θ)
    (hprevA : ∀ i ∈ a, L₁.previousNames i ∈ vStageIn N.carrier α)
    (hprevH : ∀ i ∈ a, L₁.previousNames i ∈ space N.carrier θ)
    (haκ : a ∈ aleph2In N.carrier) :
    (∀ i ∈ a, i ∈ K → L₁.code i ∈ K ∧ b.map (L₁.code i) = L₂.code i) ∧
    (∀ i ∈ a, i ∈ K →
      L₁.previousNames i ∈ K ∧ b.map (L₁.previousNames i) = L₂.previousNames i) := by
  have hiA {i : ZFSet.{u}} (hi : i ∈ a) : i ∈ vStageIn N.carrier α :=
    (mem_vStageIn_iff hαV hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαV) haA) hi,
        lt_trans (ZFSet.rank_lt_of_mem hi) ((mem_vStageIn_iff hαV hαO).mp haA).2⟩
  refine ⟨fun i hia hiK ↦ ?_, fun i hia hiK ↦ ?_⟩
  · have hiV := TransitiveModel.trans (vStageIn_mem hαV) (hiA hia)
    have hmapi := b.ordinal hiK (isOrdinal_aleph2In.mem_trans hia haκ)
    refine bridge_mem_and_map_of_reflect b hφ₁ hαV hαO hVαK hmap_Vα hrefl₁
      hEK hTK hiK hmapE hmapT hmapi hEA hTA (hiA hia) (hcodeA i hia) (hcodeH i hia)
      ((isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mpr rfl)
      (fun _ _ hz ↦ (isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mp hz)
      (fun _ _ hz ↦ (isAtCut_iff L₂.recipe L₂.horizontal L₂.patterns hiV).mp (hr_eq ▸ hz))
  · have hiV := TransitiveModel.trans (vStageIn_mem hαV) (hiA hia)
    have hmapi := b.ordinal hiK (isOrdinal_aleph2In.mem_trans hia haκ)
    refine bridge_mem_and_map_of_reflect b hφ₂ hαV hαO hVαK hmap_Vα hrefl₂
      hEK hTK hiK hmapE hmapT hmapi hEA hTA (hiA hia) (hprevA i hia) (hprevH i hia)
      ((isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mpr rfl)
      (fun _ _ hz ↦ (isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns hiV).mp hz)
      (fun _ _ hz ↦ (isPackTable_iff L₂.recipe L₂.horizontal L₂.patterns hiV).mp (hr_eq ▸ hz))

end TopologyByExample.Forcing.CaptureFinal
