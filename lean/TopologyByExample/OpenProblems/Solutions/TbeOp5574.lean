/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5574: the connected Eberlein comb is locally path connected

The connected Eberlein comb `ConnectedEberleinComb.Space` carries the topology induced by its
embedding `emb : Space → (Option [0, 1] → ℝ)`. Every basic open product neighbourhood around a
point `x` is path connected: if the coordinate constraint on `some x.base` keeps the height away
from `0`, the entire neighbourhood lies on the single hair over `x.base` and is vertically convex;
otherwise it contains the foot `(x.base, 0)`, and every point in the neighbourhood connects down its
hair to its foot and then along the base to `(x.base, 0)`. A short argument; not claimed as new.

This file was drafted by Claude (Anthropic's AI model) and completed by Gemini (Google DeepMind's
AI model, via Antigravity) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5574

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.ConnectedEberleinComb
  unitInterval Set Filter Topology Metric

private noncomputable def nbhd (x : Space) (J : Set (Option I)) (r : Option I → ℝ) : Set Space :=
  emb ⁻¹' J.pi fun i ↦ ball (emb x i) (r i)

private theorem joinedIn_of_segment {V : Set Space} {φ : ℝ → Space} (hφ : Continuous φ) {a b : ℝ}
    (h : ∀ c ∈ uIcc a b, φ c ∈ V) : JoinedIn V (φ a) (φ b) := by
  have hP : IsPathConnected (φ '' uIcc a b) :=
    ((convex_uIcc a b).isPathConnected nonempty_uIcc).image hφ
  exact (hP.joinedIn _ (mem_image_of_mem φ left_mem_uIcc) _
    (mem_image_of_mem φ right_mem_uIcc)).mono (image_subset_iff.2 h)

private theorem mem_uIcc_unit {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) {c : ℝ}
    (hc : c ∈ uIcc a b) : c ∈ Icc (0 : ℝ) 1 := by
  simp only [mem_uIcc] at hc
  simp only [mem_Icc] at ha hb ⊢
  rcases hc with h | h <;> constructor <;> linarith [h.1, h.2]

private theorem emb_some_self (y : Space) : emb y (some y.base) = y.height := by simp [emb]

private theorem emb_some_of_ne {y : Space} {u : I} (hu : u ≠ y.base) : emb y (some u) = 0 := by
  simp [emb, hu]

private theorem emb_some_of_height {y : Space} (u : I) (hy : (y.height : ℝ) = 0) :
    emb y (some u) = 0 := by
  by_cases hu : u = y.base
  · rw [hu, emb_some_self, hy]
  · exact emb_some_of_ne hu

private theorem isPathConnected_nbhd (x : Space) (J : Set (Option I)) (r : Option I → ℝ)
    (hr : ∀ i, 0 < r i) : IsPathConnected (nbhd x J r) := by
  have hc : ∀ i, emb x i ∈ ball (emb x i) (r i) := fun i ↦ mem_ball_self (hr i)
  have hconv : ∀ i, ∀ a b : ℝ, a ∈ ball (emb x i) (r i) → b ∈ ball (emb x i) (r i) →
      ∀ c ∈ uIcc a b, c ∈ ball (emb x i) (r i) := by
    intro i a b ha hb c hcab
    rw [Real.ball_eq_Ioo] at ha hb ⊢
    exact ordConnected_Ioo.uIcc_subset ha hb hcab
  have hhair : ∀ b : I, Continuous fun c : ℝ ↦ hairMap b (projIcc 0 1 zero_le_one c) :=
    fun b ↦ (continuous_hairMap b).comp continuous_projIcc
  have hbase : Continuous fun c : ℝ ↦ baseMap (projIcc 0 1 zero_le_one c) :=
    continuous_baseMap.comp continuous_projIcc
  have hvert : ∀ (b : I) (a a' : I), (∀ u, u ≠ b → some u ∈ J →
      (0 : ℝ) ∈ ball (emb x (some u)) (r (some u))) →
      (none ∈ J → (b : ℝ) ∈ ball (emb x none) (r none)) →
      (some b ∈ J → (a : ℝ) ∈ ball (emb x (some b)) (r (some b))) →
      (some b ∈ J → (a' : ℝ) ∈ ball (emb x (some b)) (r (some b))) →
      JoinedIn (nbhd x J r) (hairMap b a) (hairMap b a') := by
    intro b a a' hoff hnone ha ha'
    have h := joinedIn_of_segment (V := nbhd x J r) (hhair b) (a := a) (b := a')
      fun c hcu i hi ↦ by
        have hc01 := mem_uIcc_unit a.property a'.property hcu
        cases i with
        | none => exact hnone hi
        | some u =>
          by_cases hu : u = b
          · subst hu
            have := emb_some_self (hairMap u (projIcc 0 1 zero_le_one c))
            simp only [hairMap, projIcc_of_mem _ hc01] at this ⊢
            rw [this]
            exact hconv _ _ _ (ha hi) (ha' hi) c hcu
          · have := emb_some_of_ne (y := hairMap b (projIcc 0 1 zero_le_one c)) hu
            simp only [hairMap] at this ⊢
            rw [this]; exact hoff u hu hi
    simpa only [projIcc_val] using h
  by_cases hA : some x.base ∈ J ∧ r (some x.base) ≤ x.height
  · have hbase_eq : ∀ y ∈ nbhd x J r, y.base = x.base := by
      intro y hy
      by_contra hne
      have h := hy _ hA.1
      rw [mem_ball, emb_some_of_ne (Ne.symm hne), emb_some_self, Real.dist_eq,
        zero_sub, abs_neg, abs_of_nonneg x.height.property.1] at h
      exact absurd hA.2 (not_le.2 h)
    have hoff : ∀ u, u ≠ x.base → some u ∈ J → (0 : ℝ) ∈ ball (emb x (some u)) (r (some u)) :=
      fun u hu _ ↦ by rw [emb_some_of_ne hu]; exact mem_ball_self (hr _)
    refine ⟨x, fun i _ ↦ hc i, fun y hy ↦ ?_⟩
    have hb := hbase_eq y hy
    have h := hvert x.base x.height y.height hoff (fun _ ↦ hc none)
      (fun _ ↦ by rw [← emb_some_self x]; exact hc _)
      (fun hi ↦ by
        have h1 : emb y (some x.base) ∈ ball (emb x (some x.base)) (r (some x.base)) := hy _ hi
        rw [← hb] at h1 ⊢
        rwa [emb_some_self] at h1)
    have hx : hairMap x.base x.height = x := rfl
    have hy' : hairMap x.base y.height = y := by cases y; simp only at hb; subst hb; rfl
    rwa [hx, hy'] at h
  · have h0 : ∀ u : I, some u ∈ J → (0 : ℝ) ∈ ball (emb x (some u)) (r (some u)) := by
      intro u hJ
      by_cases hu : u = x.base
      · subst hu
        rw [emb_some_self, mem_ball, Real.dist_eq, zero_sub, abs_neg,
          abs_of_nonneg x.height.property.1]
        exact lt_of_not_ge fun h ↦ hA ⟨hJ, h⟩
      · rw [emb_some_of_ne hu]; exact mem_ball_self (hr _)
    have hb0 : baseMap x.base ∈ nbhd x J r := by
      intro i hi
      cases i with
      | none => exact hc none
      | some u => rw [emb_some_of_height u (by simp [baseMap])]; exact h0 u hi
    refine ⟨baseMap x.base, hb0, fun y hy ↦ ?_⟩
    have hseg1 : JoinedIn (nbhd x J r) (baseMap x.base) (baseMap y.base) := by
      have h := joinedIn_of_segment (V := nbhd x J r) hbase (a := x.base) (b := y.base)
        fun c hcu i hi ↦ by
          have hc01 := mem_uIcc_unit x.base.property y.base.property hcu
          cases i with
          | none =>
            change ((projIcc 0 1 zero_le_one c : I) : ℝ) ∈ _
            rw [projIcc_of_mem _ hc01]
            exact hconv none _ _ (hc none) (hy _ hi) c hcu
          | some u =>
            rw [emb_some_of_height u (by simp [baseMap])]; exact h0 u hi
      simpa only [projIcc_val] using h
    have hseg2 : JoinedIn (nbhd x J r) (baseMap y.base) y := by
      have h := hvert y.base 0 y.height (fun u _ hi ↦ h0 u hi) (fun hi ↦ hy _ hi)
        (fun hi ↦ by simpa using h0 _ hi)
        (fun hi ↦ by have := hy _ hi; rwa [emb_some_self] at this)
      exact h
    exact hseg1.trans hseg2

/-- TBE-OP-5574: the connected Eberlein comb is locally path connected. -/
theorem proved : FrontierMined.PartialMatchConnectedEberleinCombHasLocallyPathConnected := by
  refine ⟨fun x ↦ ?_⟩
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    rw [isEmbedding_emb.nhds_eq_comap, mem_comap] at hU
    rcases hU with ⟨V, hV, hVU⟩
    rw [nhds_pi, Filter.mem_pi'] at hV
    rcases hV with ⟨J, t, ht, hJt⟩
    have hr : ∀ i, ∃ r : ℝ, 0 < r ∧ ball (emb x i) r ⊆ t i :=
      fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose r hrpos hrt using hr
    refine ⟨nbhd x (J : Set (Option I)) r, ⟨?_, isPathConnected_nbhd x J r hrpos⟩, ?_⟩
    · refine ((isOpen_set_pi J.finite_toSet fun i _ ↦ isOpen_ball).preimage continuous_emb).mem_nhds
        fun i _ ↦ mem_ball_self (hrpos i)
    · refine Subset.trans ?_ hVU
      intro y hy
      exact hJt fun i hi ↦ hrt i (hy i hi)
  · rintro ⟨V, ⟨hV, _⟩, hVU⟩
    exact mem_of_superset hV hVU

end TopologyByExample.OpenProblems.Solutions.TbeOp5574
