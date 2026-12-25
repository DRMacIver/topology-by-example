/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Topology.Homeomorph.Defs
import TopologyByExample.OpenProblems.Resolved.Invariance
import Mathlib.Tactic

/-!
# Books

An `(m+1)`-dimensional book in a space is an embedded copy of the product of a simple triod and an
`m`-cell. The centre of a book is the point which corresponds to the vertex of the triod and the
centre of the cell. By invariance of domain there are no `(m+1)`-dimensional books in `ℝᵐ⁺¹`
(`not_isBookCenter_of_injOn`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {F F' : Type} [TopologicalSpace F] [TopologicalSpace F'] {m : ℕ}

/-- The three pages `β i` of a book with centre `p`: half cells, given by `0 ≤ z 0`, which have
exactly the points with `z 0 = 0` in common. -/
public structure IsBook (β : Fin 3 → (Fin (m + 1) → ℝ) → F) (p : F) : Prop where
  /-- The pages are continuous. -/
  continuous : ∀ i, Continuous (β i)
  /-- The centre. -/
  zero : ∀ i, β i 0 = p
  /-- The pages agree on the spine. -/
  spine : ∀ i j z, z 0 = 0 → β i z = β j z
  /-- The pages are embedded and have only the spine in common. -/
  inj : ∀ i j z w, 0 ≤ z 0 → 0 ≤ w 0 → ‖z‖ ≤ 1 → ‖w‖ ≤ 1 → β i z = β j w →
    z = w ∧ (i = j ∨ z 0 = 0)

/-- The point `p` is the centre of an `(m+1)`-dimensional book in the set `W`. -/
@[expose] public def IsBookCenter (m : ℕ) (W : Set F) (p : F) : Prop :=
  ∃ β : Fin 3 → (Fin (m + 1) → ℝ) → F, IsBook β p ∧ ∀ i z, β i z ∈ W

/-- A map of the space to a small half ball. -/
noncomputable def shrinkMap (r : ℝ) (z : Fin (m + 1) → ℝ) : Fin (m + 1) → ℝ :=
  (r / (1 + ‖z‖)) • Function.update z 0 |z 0|

theorem one_add_norm_pos (z : Fin (m + 1) → ℝ) : 0 < 1 + ‖z‖ := by positivity

theorem continuous_shrinkMap (r : ℝ) : Continuous (shrinkMap (m := m) r) := by
  have h1 : Continuous fun z : Fin (m + 1) → ℝ ↦ Function.update z 0 |z 0| :=
    continuous_id.update 0 (continuous_apply 0).abs
  exact (continuous_const.div (continuous_const.add continuous_norm)
    fun z ↦ (one_add_norm_pos z).ne').smul h1

theorem shrinkMap_of_nonneg (r : ℝ) {z : Fin (m + 1) → ℝ} (hz : 0 ≤ z 0) :
    shrinkMap r z = (r / (1 + ‖z‖)) • z := by
  rw [shrinkMap, abs_of_nonneg hz, Function.update_eq_self]

theorem shrinkMap_zero (r : ℝ) : shrinkMap r (0 : Fin (m + 1) → ℝ) = 0 := by
  rw [shrinkMap_of_nonneg r (le_refl 0), smul_zero]

theorem shrinkMap_nonneg {r : ℝ} (hr : 0 < r) (z : Fin (m + 1) → ℝ) : 0 ≤ shrinkMap r z 0 := by
  rw [shrinkMap, Pi.smul_apply, Function.update_self, smul_eq_mul]
  exact mul_nonneg (div_nonneg hr.le (one_add_norm_pos z).le) (abs_nonneg _)

theorem norm_shrinkMap_le {r : ℝ} (hr : 0 < r) (z : Fin (m + 1) → ℝ) : ‖shrinkMap r z‖ < r := by
  have h1 : ‖Function.update z 0 |z 0|‖ ≤ ‖z‖ := by
    refine (pi_norm_le_iff_of_nonneg (norm_nonneg z)).2 fun i ↦ ?_
    by_cases hi : i = 0
    · subst hi
      rw [Function.update_self, Real.norm_eq_abs, abs_abs]
      exact norm_le_pi_norm z 0
    · rw [Function.update_of_ne hi]
      exact norm_le_pi_norm z i
  have h2 := one_add_norm_pos z
  rw [shrinkMap, norm_smul, Real.norm_of_nonneg (div_nonneg hr.le h2.le), div_mul_eq_mul_div,
    div_lt_iff₀ h2]
  nlinarith

theorem shrink_injective {r : ℝ} (hr : 0 < r) {z w : Fin (m + 1) → ℝ}
    (h : (r / (1 + ‖z‖)) • z = (r / (1 + ‖w‖)) • w) : z = w := by
  have hz := one_add_norm_pos z
  have hw := one_add_norm_pos w
  have h1 : ‖z‖ = ‖w‖ := by
    have h2 := congrArg norm h
    rw [norm_smul, norm_smul, Real.norm_of_nonneg (div_nonneg hr.le hz.le),
      Real.norm_of_nonneg (div_nonneg hr.le hw.le), div_mul_eq_mul_div, div_mul_eq_mul_div,
      div_eq_div_iff hz.ne' hw.ne'] at h2
    have h3 : r * (‖z‖ - ‖w‖) = 0 := by linarith
    exact sub_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hr.ne')
  rw [h1] at h
  exact smul_right_injective _ (div_pos hr hw).ne' h

/-- A book can be shrunk to a set which contains a neighbourhood of the centre in each page. -/
public theorem IsBook.isBookCenter {β : Fin 3 → (Fin (m + 1) → ℝ) → F} {p : F} (h : IsBook β p)
    {W : Set F} (hW : ∀ i, ∀ᶠ z in 𝓝 0, 0 ≤ z 0 → β i z ∈ W) : IsBookCenter m W p := by
  obtain ⟨r, hr, h1⟩ := Metric.eventually_nhds_iff.1 (eventually_all.2 hW)
  obtain ⟨s, hs, hsr, hs1⟩ : ∃ s > 0, s ≤ r ∧ s ≤ 1 :=
    ⟨min r 1, lt_min hr one_pos, min_le_left _ _, min_le_right _ _⟩
  refine ⟨fun i z ↦ β i (shrinkMap s z), ⟨fun i ↦ (h.continuous i).comp (continuous_shrinkMap s),
    fun i ↦ by rw [shrinkMap_zero, h.zero], fun i j z hz ↦ h.spine i j _ ?_,
    fun i j z w hz hw _ _ hzw ↦ ?_⟩, fun i z ↦ h1 ?_ i (shrinkMap_nonneg hs z)⟩
  · rw [shrinkMap_of_nonneg s hz.ge, Pi.smul_apply, hz, smul_zero]
  · obtain ⟨h2, h3⟩ := h.inj i j _ _ (shrinkMap_nonneg hs z) (shrinkMap_nonneg hs w)
      ((norm_shrinkMap_le hs z).le.trans hs1) ((norm_shrinkMap_le hs w).le.trans hs1) hzw
    rw [shrinkMap_of_nonneg s hz, shrinkMap_of_nonneg s hw] at h2
    refine ⟨shrink_injective hs h2, h3.imp_right fun h4 ↦ ?_⟩
    rw [shrinkMap_of_nonneg s hz, Pi.smul_apply, smul_eq_mul] at h4
    exact (mul_eq_zero.1 h4).resolve_left (div_pos hs (one_add_norm_pos z)).ne'
  · rw [dist_zero_right]
    exact (norm_shrinkMap_le hs z).trans_le hsr

/-- A book can be shrunk to a neighbourhood of its centre. -/
public theorem IsBookCenter.inter_nhds {W N : Set F} {p : F} (h : IsBookCenter m W p)
    (hN : N ∈ 𝓝 p) : IsBookCenter m (W ∩ N) p := by
  obtain ⟨β, hβ, hW⟩ := h
  refine hβ.isBookCenter fun i ↦ ?_
  have h1 : β i ⁻¹' N ∈ 𝓝 0 := (hβ.continuous i).continuousAt.preimage_mem_nhds
    ((hβ.zero i).symm ▸ hN)
  filter_upwards [h1] with z hz _
  exact ⟨hW i z, hz⟩

public theorem IsBookCenter.mono {W W' : Set F} {p : F} (h : IsBookCenter m W p) (hW : W ⊆ W') :
    IsBookCenter m W' p :=
  let ⟨β, hβ, h1⟩ := h
  ⟨β, hβ, fun i z ↦ hW (h1 i z)⟩

/-- Books are preserved by injective continuous maps. -/
public theorem IsBookCenter.map {W : Set F} {p : F} (h : IsBookCenter m W p) {ψ : F → F'}
    (hψ : ContinuousOn ψ W) (hi : InjOn ψ W) : IsBookCenter m (ψ '' W) (ψ p) := by
  obtain ⟨β, hβ, hW⟩ := h
  refine ⟨fun i z ↦ ψ (β i z), ⟨fun i ↦ hψ.comp_continuous (hβ.continuous i) (hW i),
    fun i ↦ congrArg ψ (hβ.zero i), fun i j z hz ↦ congrArg ψ (hβ.spine i j z hz),
    fun i j z w hz hw hz1 hw1 h ↦ hβ.inj i j z w hz hw hz1 hw1 (hi (hW i z) (hW j w) h)⟩,
    fun i z ↦ mem_image_of_mem ψ (hW i z)⟩

/-- Two pages of a book form a cell. -/
@[expose] public noncomputable def fold (β : Fin 3 → (Fin (m + 1) → ℝ) → F) (i j : Fin 3)
    (z : Fin (m + 1) → ℝ) : F :=
  if 0 ≤ z 0 then β i z else β j (Function.update z 0 (-z 0))

omit [TopologicalSpace F] in
public theorem fold_of_nonneg {β : Fin 3 → (Fin (m + 1) → ℝ) → F} {i j : Fin 3}
    {z : Fin (m + 1) → ℝ} (hz : 0 ≤ z 0) : fold β i j z = β i z := ite_eq_left hz

omit [TopologicalSpace F] in
public theorem fold_mem {β : Fin 3 → (Fin (m + 1) → ℝ) → F} {W : Set F} (h : ∀ i z, β i z ∈ W)
    (i j : Fin 3) (z : Fin (m + 1) → ℝ) : fold β i j z ∈ W := by
  unfold fold
  split_ifs
  · exact h _ _
  · exact h _ _

public theorem IsBook.continuous_fold {β : Fin 3 → (Fin (m + 1) → ℝ) → F} {p : F}
    (h : IsBook β p) (i j : Fin 3) : Continuous (fold β i j) := by
  refine continuous_if_le continuous_const (continuous_apply 0) (h.continuous i).continuousOn
    ((h.continuous j).comp (continuous_id.update 0 (continuous_apply 0).neg)).continuousOn ?_
  intro z hz
  rw [h.spine i j z hz.symm, ← hz, neg_zero]
  congr 1
  rw [Function.eq_update_self_iff]
  exact hz.symm

public theorem IsBook.injOn_fold {β : Fin 3 → (Fin (m + 1) → ℝ) → F} {p : F} (h : IsBook β p)
    {i j : Fin 3} (hij : i ≠ j) : InjOn (fold β i j) (Metric.closedBall 0 1) := by
  have hn : ∀ z : Fin (m + 1) → ℝ, ‖z‖ ≤ 1 → ‖Function.update z 0 (-z 0)‖ ≤ 1 := by
    intro z hz
    refine (pi_norm_le_iff_of_nonneg zero_le_one).2 fun k ↦ ?_
    by_cases hk : k = 0
    · subst hk
      rw [Function.update_self, norm_neg]
      exact (norm_le_pi_norm z 0).trans hz
    · rw [Function.update_of_ne hk]
      exact (norm_le_pi_norm z k).trans hz
  have key : ∀ z w : Fin (m + 1) → ℝ, 0 ≤ z 0 → ¬ 0 ≤ w 0 → ‖z‖ ≤ 1 → ‖w‖ ≤ 1 →
      β i z ≠ β j (Function.update w 0 (-w 0)) := by
    intro z w hz hw hz1 hw1 hzw
    rw [not_le] at hw
    obtain ⟨h1, h2⟩ := h.inj i j _ _ hz (by rw [Function.update_self]; linarith) hz1 (hn w hw1) hzw
    have h3 := h2.resolve_left hij
    rw [h1, Function.update_self] at h3
    linarith
  intro z hz w hw hzw
  rw [mem_closedBall_zero_iff] at hz hw
  unfold fold at hzw
  split_ifs at hzw with h1 h2 h2
  · exact (h.inj i i _ _ h1 h2 hz hw hzw).1
  · exact (key z w h1 h2 hz hw hzw).elim
  · exact (key w z h2 h1 hw hz hzw.symm).elim
  · rw [not_le] at h1 h2
    have h3 := (h.inj j j _ _ (by rw [Function.update_self]; linarith)
      (by rw [Function.update_self]; linarith) (hn z hz) (hn w hw) hzw).1
    funext k
    have h4 := congrFun h3 k
    by_cases hk : k = 0
    · subst hk
      rw [Function.update_self, Function.update_self] at h4
      exact neg_injective h4
    · rwa [Function.update_of_ne hk, Function.update_of_ne hk] at h4

/-- There are no `(m+1)`-dimensional books in Euclidean space of dimension `m+1`. -/
theorem not_isBookCenter (p : Fin (m + 1) → ℝ) : ¬ IsBookCenter m univ p := by
  rintro ⟨β, hβ, -⟩
  let σ : (Fin (m + 1) → ℝ) → Fin (m + 1) → ℝ := fun z ↦ (1 / (1 + ‖z‖)) • z
  have hσ : Continuous σ := (continuous_const.div (continuous_const.add continuous_norm)
    fun z ↦ (one_add_norm_pos z).ne').smul continuous_id
  have hσ1 : ∀ z, ‖σ z‖ ≤ 1 := fun z ↦ by
    have h2 := one_add_norm_pos z
    rw [norm_smul, Real.norm_of_nonneg (div_nonneg zero_le_one h2.le), div_mul_eq_mul_div,
      div_le_one h2]
    linarith
  have hop := Invariance.isOpenMap_of_injective ((hβ.continuous_fold 0 1).comp hσ)
    fun z w h ↦ shrink_injective one_pos (hβ.injOn_fold (by decide)
      (mem_closedBall_zero_iff.2 (hσ1 z)) (mem_closedBall_zero_iff.2 (hσ1 w)) h)
  have h0 : (fold β 0 1 ∘ σ) 0 = p := by
    have : σ 0 = 0 := smul_zero _
    rw [Function.comp_apply, this, fold_of_nonneg (le_refl 0), hβ.zero]
  let e : ℝ → Fin (m + 1) → ℝ := fun t ↦ Pi.single 0 t
  have he : Continuous e := continuous_single (A := fun _ : Fin (m + 1) ↦ ℝ) 0
  have he0 : β 2 (e 0) = p := by
    have : e 0 = 0 := Pi.single_zero 0
    rw [this, hβ.zero]
  have h1 : ∀ᶠ t in 𝓝 (0 : ℝ), β 2 (e t) ∈ range (fold β 0 1 ∘ σ) :=
    ((hβ.continuous 2).comp he).continuousAt.preimage_mem_nhds
      (hop.isOpen_range.mem_nhds ⟨0, h0.trans he0.symm⟩)
  obtain ⟨r, hr, h2⟩ := Metric.eventually_nhds_iff.1 h1
  obtain ⟨t, ht, htr, ht1⟩ : ∃ t > 0, t < r ∧ t ≤ 1 :=
    ⟨min (r / 2) 1, lt_min (half_pos hr) one_pos,
      (min_le_left _ _).trans_lt (half_lt_self hr), min_le_right _ _⟩
  obtain ⟨z, hz⟩ := h2 (y := t) (by rw [dist_zero_right, Real.norm_of_nonneg ht.le]; exact htr)
  have he1 : ‖e t‖ ≤ 1 := by rw [Pi.norm_single, Real.norm_of_nonneg ht.le]; exact ht1
  have het : e t 0 = t := by simp only [e, Pi.single_eq_same]
  rw [Function.comp_apply] at hz
  by_cases h3 : 0 ≤ σ z 0
  · rw [fold_of_nonneg h3] at hz
    have h4 := (hβ.inj 2 0 _ _ (by rw [het]; exact ht.le) h3 he1 (hσ1 z) hz.symm).2
    rcases h4 with h4 | h4
    · exact absurd h4 (by decide)
    · exact ht.ne' (het ▸ h4)
  · have h5 : fold β 1 0 (Function.update (σ z) 0 (-σ z 0)) = fold β 0 1 (σ z) := by
      rw [fold_of_nonneg (by rw [Function.update_self]; linarith), fold, ite_eq_right h3]
    have h6 : 0 ≤ Function.update (σ z) 0 (-σ z 0) 0 := by rw [Function.update_self]; linarith
    rw [← h5, fold_of_nonneg h6] at hz
    have h7 : ‖Function.update (σ z) 0 (-σ z 0)‖ ≤ 1 := by
      refine (pi_norm_le_iff_of_nonneg zero_le_one).2 fun k ↦ ?_
      by_cases hk : k = 0
      · subst hk
        rw [Function.update_self, norm_neg]
        exact (norm_le_pi_norm (σ z) 0).trans (hσ1 z)
      · rw [Function.update_of_ne hk]
        exact (norm_le_pi_norm (σ z) k).trans (hσ1 z)
    have h4 := (hβ.inj 2 1 _ _ (by rw [het]; exact ht.le) h6 he1 h7 hz.symm).2
    rcases h4 with h4 | h4
    · exact absurd h4 (by decide)
    · exact ht.ne' (het ▸ h4)

/-- A set which embeds in `ℝᵐ⁺¹` contains no `(m+1)`-dimensional book. -/
public theorem not_isBookCenter_of_injOn {W : Set F} {ψ : F → Fin (m + 1) → ℝ}
    (hψ : ContinuousOn ψ W) (hi : InjOn ψ W) (p : F) : ¬ IsBookCenter m W p := fun h ↦
  not_isBookCenter _ ((h.map hψ hi).mono (subset_univ _))

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
