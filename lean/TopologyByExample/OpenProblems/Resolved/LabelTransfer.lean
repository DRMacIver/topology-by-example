/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LabelStep
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic

/-!
# Labellings of nearby spaces and of components

A labelling of a compact metric space `A` gives labellings of the spaces which have a function to
`A` with small jumps. We deduce that a compact metric space without labelling has a component
without labelling.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.Labels

variable {J : Type} [Finite J] {L : J → Type} {Rel : ∀ v w, L v → L w → Prop}

/-- A labelling of a compact metric space can be pulled back by functions with small jumps. -/
public theorem Lab.transfer {A : Type*} [MetricSpace A] [CompactSpace A] {d : A → J → ℝ}
    (hd : Continuous d) {S : ℝ} (h : Lab Rel d S) : ∃ η : ℝ, 0 < η ∧
      ∀ {B : Type*} [TopologicalSpace B] (e : B → J → ℝ) (s : ℝ) (σ : B → A),
        (∀ b v, e b v ≤ s → d (σ b) v ≤ S) → (∀ b, ∀ᶠ b' in 𝓝 b, dist (σ b') (σ b) < η) →
        Lab Rel e s := by
  obtain ⟨q, h1, h2⟩ := h
  have key : ∀ a, ∃ O : Set A, IsOpen O ∧ a ∈ O ∧
      ∀ v, ∀ y ∈ O, ∀ z ∈ O, d y v ≤ S → d z v ≤ S → q v y = q v z := fun a ↦ by
    have h3 : ∀ᶠ y in 𝓝 a, ∀ v, (d a v ≤ S → d y v ≤ S → q v y = q v a) ∧
        (S < d a v → S < d y v) := Filter.eventually_all.2 fun v ↦ by
      have h4 : Continuous fun z ↦ d z v := by fun_prop
      exact (Filter.eventually_imp_distrib_left.2 fun h ↦ h1 v a h).and
        (Filter.eventually_imp_distrib_left.2 fun h ↦ h4.continuousAt.eventually_const_lt h)
    obtain ⟨O, hO, hOo, haO⟩ := mem_nhds_iff.1 h3
    refine ⟨O, hOo, haO, fun v y hy z hz hyS hzS ↦ ?_⟩
    have h5 : d a v ≤ S := by
      by_contra! h5
      exact absurd hyS (not_le.2 ((hO hy v).2 h5))
    rw [(hO hy v).1 h5 hyS, (hO hz v).1 h5 hzS]
  choose O hOo haO hO using key
  obtain ⟨η, hη, h3⟩ := lebesgue_number_lemma_of_metric isCompact_univ hOo
    fun a _ ↦ mem_iUnion.2 ⟨a, haO a⟩
  refine ⟨η, hη, fun {B} _ e s σ he hσ ↦ ⟨fun v b ↦ q v (σ b), fun v b hb ↦ ?_, fun b v w hv hw ↦
    h2 _ _ _ (he b v hv) (he b w hw)⟩⟩
  filter_upwards [hσ b] with b' hb' hb's
  obtain ⟨a, ha⟩ := h3 (σ b) (mem_univ _)
  exact hO a v _ (ha hb') _ (ha (Metric.mem_ball_self hη)) (he b' v hb's) (he b v hb)

/-- A compact metric space without labelling has a component without labelling. -/
public theorem exists_component {A : Type*} [MetricSpace A] [CompactSpace A] {d : A → J → ℝ}
    (hd : Continuous d) {s S : ℝ} (hs : s < S) (h : ¬ Lab Rel d s) :
    ∃ a, ¬ Lab Rel (fun x : connectedComponent a ↦ d x.val) S := by
  classical
  cases nonempty_fintype J
  by_contra! hcon
  refine h ?_
  have key : ∀ a : A, ∃ O : Set A, IsClopen O ∧ a ∈ O ∧ Lab Rel (fun x : O ↦ d x) s := fun a ↦ by
    have : CompactSpace (connectedComponent a) :=
      isCompact_iff_compactSpace.1 isClosed_connectedComponent.isCompact
    obtain ⟨η, hη, h1⟩ := (hcon a).transfer (hd.comp continuous_subtypeVal)
    obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuous_iff.1
      (CompactSpace.uniformContinuous_of_continuous hd) (S - s) (sub_pos.2 hs)
    have hr : 0 < min δ (η / 3) := by positivity
    obtain ⟨O, hO, haO, hOU⟩ : ∃ O : Set A, IsClopen O ∧ connectedComponent a ⊆ O ∧
        O ⊆ Metric.thickening (min δ (η / 3)) (connectedComponent a) := by
      have h3 := connectedComponent_eq_iInter_isClopen (x := a)
      have h4 : Directed (· ⊇ ·) fun s : {s : Set A // IsClopen s ∧ a ∈ s} ↦ (s : Set A) :=
        fun s t ↦ ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
          inter_subset_left, inter_subset_right⟩
      have : Nonempty {s : Set A // IsClopen s ∧ a ∈ s} := ⟨⟨univ, isClopen_univ, mem_univ a⟩⟩
      obtain ⟨t, ht⟩ := exists_subset_nhds_of_isCompact h4
        (fun s ↦ s.property.1.isClosed.isCompact)
        (U := Metric.thickening (min δ (η / 3)) (connectedComponent a)) (by
          rw [← h3]
          exact Metric.isOpen_thickening.mem_nhdsSet.2 (Metric.self_subset_thickening hr _))
      exact ⟨t.val, t.property.1, h3 ▸ iInter_subset _ t, ht⟩
    refine ⟨O, hO, haO mem_connectedComponent, ?_⟩
    have h3 : ∀ b : O, ∃ c : connectedComponent a, dist (b : A) c < min δ (η / 3) := fun b ↦ by
      obtain ⟨c, hc, hbc⟩ := Metric.mem_thickening_iff.1 (hOU b.property)
      exact ⟨⟨c, hc⟩, hbc⟩
    choose σ hσ using h3
    refine h1 _ s σ (fun b v hb ↦ ?_) fun b ↦ ?_
    · have h4 := (dist_le_pi_dist _ _ v).trans_lt
        (h2 ((hσ b).trans_le (min_le_left _ _)))
      rw [Real.dist_eq, abs_lt] at h4
      change d (σ b) v ≤ S
      change d b v ≤ s at hb
      linarith [h4.1]
    · filter_upwards [Metric.ball_mem_nhds b (by positivity : 0 < η / 3)] with b' hb'
      have h4 := hσ b
      have h5 := hσ b'
      have h6 : dist (b' : A) b < η / 3 := hb'
      have h7 := min_le_right δ (η / 3)
      have h8 := dist_triangle4 (σ b' : A) b' b (σ b)
      rw [dist_comm (σ b' : A) b'] at h8
      change dist (σ b' : A) (σ b) < η
      linarith
  choose O hO haO hOL using key
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover O (fun a ↦ (hO a).isOpen)
    fun a _ ↦ mem_iUnion.2 ⟨a, haO a⟩
  obtain ⟨n, ⟨en⟩⟩ := Finite.exists_equiv_fin t
  have h1 : ∀ x, ∃ i : ℕ, ∃ hi : i < n, x ∈ O (en.symm ⟨i, hi⟩) := fun x ↦ by
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact ⟨en ⟨a, ha⟩, (en ⟨a, ha⟩).isLt, by simpa using hx⟩
  let i : A → ℕ := fun x ↦ Nat.find (h1 x)
  have hi : ∀ x, ∃ hi : i x < n, x ∈ O (en.symm ⟨i x, hi⟩) := fun x ↦ Nat.find_spec (h1 x)
  have hloc : ∀ x, ∀ᶠ y in 𝓝 x, i y = i x := fun x ↦ by
    have h2 : ∀ᶠ y in 𝓝 x, ∀ j : Fin n, y ∈ O (en.symm j) ↔ x ∈ O (en.symm j) :=
      Filter.eventually_all.2 fun j ↦ by
        by_cases hx : x ∈ O (en.symm j)
        · filter_upwards [(hO (en.symm j)).isOpen.mem_nhds hx] with y hy using iff_of_true hy hx
        · filter_upwards [(hO (en.symm j)).isClosed.isOpen_compl.mem_nhds hx] with y hy
            using iff_of_false hy hx
    filter_upwards [h2] with y hy
    refine Nat.find_congr' fun {j} ↦ exists_congr fun hj ↦ hy ⟨j, hj⟩
  choose q hq1 hq2 using hOL
  let c : A → A := fun x ↦ en.symm ⟨i x, (hi x).1⟩
  have hc : ∀ x, x ∈ O (c x) := fun x ↦ (hi x).2
  have hcl : ∀ x, ∀ᶠ y in 𝓝 x, c y = c x := fun x ↦ (hloc x).mono fun y hy ↦ by
    simp only [c, hy]
  have hqc : ∀ x a (h : c x = a) v, q (c x) v ⟨x, hc x⟩ = q a v ⟨x, h ▸ hc x⟩ := by
    rintro x _ rfl v
    rfl
  refine ⟨fun v x ↦ q (c x) v ⟨x, hc x⟩, fun v x hx ↦ ?_, fun x v w hv hw ↦
    hq2 (c x) ⟨x, hc x⟩ v w hv hw⟩
  have h2 := hq1 (c x) v ⟨x, hc x⟩ hx
  rw [nhds_subtype_eq_comap, Filter.eventually_comap] at h2
  filter_upwards [h2, hcl x] with y hy hy' hys
  rw [hqc y (c x) hy' v]
  exact hy ⟨y, _⟩ rfl hys

end TopologyByExample.OpenProblems.Resolved.Labels
