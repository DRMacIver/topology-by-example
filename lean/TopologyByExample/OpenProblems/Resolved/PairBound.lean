/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairImages
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.PairImages
import all TopologyByExample.OpenProblems.Resolved.ThreePoints
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import all TopologyByExample.OpenProblems.Resolved.Descent
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# The images of pairs with a vertex have at most two elements

Let `Φ` be a homeomorphism of `F_3(X)` onto `F_3(Y)` for dendrites `X` and `Y`, and let `r` be a
vertex of a simple triod in `X`. We show that the images of the sets `{r, x}` have at most two
elements (`ncard_image_pair_le`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n c d : ℕ}

omit [TopologicalSpace X] in
theorem range_pair (a b : X) : range ![a, b] = {a, b} := by
  simp only [Matrix.range_cons, Matrix.range_empty, union_empty]
  rfl

omit [TopologicalSpace X] in
theorem injective_pair {a b : X} (h : a ≠ b) : Function.Injective ![a, b] := fun i j hij ↦ by
  fin_cases i <;> fin_cases j
  · rfl
  · exact (h hij).elim
  · exact (h hij.symm).elim
  · rfl

/-- The local data at the image: small sets which consist of one vertex and two other
points correspond to triples with the element `r`. -/
public theorem eventually_triple [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3) {r x₀ : X} (hr : IsVertex r)
    (hx : r ≠ x₀) (hxv : ¬ IsVertex x₀) {A : SymmetricProductSpace X 3} (hA : pts A = {r, x₀})
    {k' : Fin 3 → ℕ} {ℓ' : ∀ j, Fin (k' j) → ℝ → Y} {y : Fin 3 → Y} (h' : IsFanSystem ℓ' y)
    (hyi : Function.Injective y) (hy : range y = pts (Φ A)) (hy0 : IsVertex (y 0))
    (hy1 : IsVertex (y 1)) (hy2 : ¬ IsVertex (y 2)) {W : Set X} (hW : IsOpen W) (hAW : pts A ⊆ W)
    {o o' : Fin (k' 2)} (ho : o ≠ o') :
    ∃ ε > 0, ∀ e e' : Fin 3, e ≠ e' → e ≠ 2 → e' ≠ 2 → ∀ i u v, 0 < u → u < ε → |v| < ε →
      r ∈ pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v])) ∧
      (pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v]))).ncard = 3 ∧
      pts (Φ.symm (tuple ![y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v])) ⊆ W := by
  have := hX.1
  have := hX.2.1
  have := hY.1
  have := hY.2.1
  have hyv : ∀ e : Fin 3, e ≠ 2 → IsVertex (y e) := fun e he ↦ by
    fin_cases e
    · exact hy0
    · exact hy1
    · exact (he rfl).elim
  have hΨA : Φ.symm (Φ A) = A := Φ.symm_apply_apply A
  have hA' : pts A = range ![r, x₀] := hA.trans (range_pair r x₀).symm
  have hc : IsLarge 3 3 := Or.inl rfl
  have hΨ : Tendsto Φ.symm (𝓝 (Φ A)) (𝓝 A) := by
    have h1 := Φ.symm.continuous.tendsto (Φ A)
    rwa [hΨA] at h1
  obtain ⟨k₂, ℓ₂, h₂, hT⟩ := exists_image_fans hX Φ.symm h' hy.symm hc (injective_pair hx)
    (by rw [hΨA, hA'])
  have hc2 : IsLarge 2 3 := Or.inr ⟨rfl, le_rfl⟩
  have hev : ∀ᶠ C in 𝓝 (Φ A), _ := hT.and
    ((eventually_vertex (m := 2) lineEmbeds_two hX Φ.symm h' hy.symm hc).and
    ((hΨ.eventually (eventually_not_single hX hY Φ h₂ hA' hc2)).and
    ((hΨ.eventually (h₂.eventually_meets hA')).and
      (hΨ.eventually ((isOpen_subset hW).mem_nhds hAW)))))
  let G' : ∀ e e' : Fin 3, Fin (k' e') → ℝ × ℝ → SymmetricProductSpace Y 3 := fun e e' i z ↦
    tuple ![y e, ℓ' e' i z.1, fanArc (ℓ' 2) o o' z.2]
  have hJ := (h'.fan 2).isArcAt ho
  have hG' : ∀ e e' i, Continuous (G' e e' i) := fun e e' i ↦ by
    refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
    fin_cases l
    · exact continuous_const
    · exact ((h'.fan e').continuous _).comp continuous_fst
    · exact hJ.continuous.comp continuous_snd
  have hy' : ∀ j, y j ∈ pts (Φ A) := fun j ↦ hy ▸ mem_range_self j
  have hG0 : ∀ e e' i, e ≠ e' → e ≠ 2 → e' ≠ 2 → G' e e' i 0 = Φ A := fun e e' i h1 h2 h3 ↦ by
    change tuple ![y e, ℓ' e' i 0, fanArc (ℓ' 2) o o' 0] = Φ A
    rw [(h'.fan e').zero, hJ.zero]
    exact eq_tuple₃ (hyi.ne h1) (hyi.ne h2) (hyi.ne h3) (hy' _) (hy' _) (hy' _)
  have hev' : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), ∀ e e' : Fin 3, e ≠ e' → e ≠ 2 → e' ≠ 2 →
      ∀ i : Fin (k' e'), _ :=
    eventually_all.2 fun e ↦ eventually_all.2 fun e' ↦ eventually_imp_distrib_left.2 fun h1 ↦
      eventually_imp_distrib_left.2 fun h2 ↦ eventually_imp_distrib_left.2 fun h3 ↦
        eventually_all.2 fun i ↦ ((hG0 e e' i h1 h2 h3 ▸ (hG' e e' i).tendsto 0 :
          Tendsto (G' e e' i) (𝓝 0) (𝓝 (Φ A)))).eventually hev
  obtain ⟨ε, hε, hεG⟩ := Metric.eventually_nhds_iff.1 hev'
  refine ⟨ε, hε, fun e e' h1 h2 h3 i u v hu huε hv ↦ ?_⟩
  obtain ⟨g1, g2, g3, g4, g5⟩ := hεG (y := (u, v)) (by
    rw [dist_zero_right, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hu]
    exact max_lt huε hv) e e' h1 h2 h3 i
  obtain ⟨U', hU', hℓU', hd'⟩ := h'.sep
  have hyU : ∀ j, y j ∈ U' j := fun j ↦
    (h'.fan j).zero ⟨0, by have := h'.two j; omega⟩ ▸ hℓU' j _ 0
  have hpts : pts (G' e e' i (u, v)) = {y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v} := pts_tuple₃ _ _ _
  have hGℓ : pts (G' e e' i (u, v)) ⊆ ⋃ j, legs (ℓ' j) := by
    rw [hpts]
    refine insert_subset ?_ (insert_subset ?_ (singleton_subset_iff.2 ?_))
    · exact mem_iUnion.2 ⟨e, ⟨0, by have := h'.two e; omega⟩, 0, le_rfl, (h'.fan e).zero _⟩
    · exact mem_iUnion.2 ⟨e', i, u, hu.le, rfl⟩
    · refine mem_iUnion.2 ⟨2, ?_⟩
      rcases le_total 0 v with hv0 | hv0
      · exact ⟨o, v, hv0, (fanArc_of_nonneg hv0).symm⟩
      · refine ⟨o', -v, neg_nonneg.2 hv0, ?_⟩
        rw [← (h'.fan 2).fanArc_neg (i := o) (neg_nonneg.2 hv0), neg_neg]
  have hrC : r ∈ pts (Φ.symm (G' e e' i (u, v))) := by
    obtain ⟨w, hw, hwv, hwC⟩ := g2 hGℓ e (hyv e h2) (hpts ▸ Or.inl rfl)
    rw [hΨA, hA] at hw
    rcases hw with rfl | hw
    · exact hwC
    · exact (hxv ((mem_singleton_iff.1 hw) ▸ hwv)).elim
  refine ⟨hrC, ?_, g5⟩
  by_contra hcard
  have hC2 := g1 hGℓ
  obtain ⟨i', t', ht', hi'⟩ := g4 hC2 1
  have hru : r ≠ ℓ₂ 1 i' t' := fun h4 ↦ by
    obtain ⟨U₂, -, hℓU₂, hd₂⟩ := h₂.sep
    have h5 : ℓ₂ 0 ⟨0, by have := h₂.two 0; omega⟩ 0 = r := (h₂.fan 0).zero _
    exact disjoint_left.1 (hd₂ 0 1 (by decide)) (hℓU₂ 0 _ _) (h5.trans h4 ▸ hℓU₂ 1 i' t')
  have hle := pts_ncard (Φ.symm (G' e e' i (u, v)))
  have hB : pts (Φ.symm (G' e e' i (u, v))) = {r, r, ℓ₂ 1 i' t'} := by
    rw [insert_eq_of_mem (mem_insert _ _)]
    refine (eq_of_subset_of_ncard_le (insert_subset hrC (singleton_subset_iff.2 hi')) ?_
      (pts_finite _)).symm
    rw [ncard_pair hru]
    have h6 : (pts (Φ.symm (G' e e' i (u, v)))).ncard ≠ 3 := hcard
    omega
  have hΦΨ : Φ (Φ.symm (G' e e' i (u, v))) = G' e e' i (u, v) := Φ.apply_symm_apply _
  have h7 := g3 hC2 0 0 1 _ hr hr (by decide) (by decide) ⟨i', t', ht', rfl⟩ hB
  rw [hΦΨ, hpts] at h7
  have hne : ∀ j, j ≠ e → j ≠ 2 → y j ∉ ({y e, ℓ' e' i u, fanArc (ℓ' 2) o o' v} : Set Y) := by
    rintro j hje hj2 (h8 | h8 | h8)
    · exact hje (hyi h8)
    · by_cases hj : j = e'
      · subst hj
        exact hu.ne' ((h'.fan j).inj i i u 0 hu.le le_rfl (h8.symm.trans
          ((h'.fan j).zero i).symm)).1
      · exact disjoint_left.1 (hd' j e' hj) (hyU j) (h8 ▸ hℓU' _ _ _)
    · have h9 : y j = fanArc (ℓ' 2) o o' v := h8
      exact disjoint_left.1 (hd' j 2 hj2) (hyU j) (by rw [h9]; exact fanArc_mem (hℓU' 2) _)
  obtain ⟨a', ha', ha'v, ha'C, ha'e⟩ := h7 (ncard_triple
    (fun h8 ↦ disjoint_left.1 (hd' e e' h1) (hyU e) (by rw [h8]; exact hℓU' _ _ _))
    (fun h8 ↦ disjoint_left.1 (hd' e 2 h2) (hyU e) (by rw [h8]; exact fanArc_mem (hℓU' 2) _))
    (fun h8 ↦ disjoint_left.1 (hd' e' 2 h3) (hℓU' e' i u)
      (by rw [h8]; exact fanArc_mem (hℓU' 2) _))) (y e) (hy' e) (hyv e h2) (Or.inl rfl)
  obtain ⟨j, rfl⟩ := hy ▸ ha'
  exact hne j (fun h8 ↦ ha'e (h8 ▸ rfl)) (fun h8 ↦ hy2 (h8 ▸ ha'v)) ha'C

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
