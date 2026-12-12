/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# A compact-valued upper semicontinuous restriction of an open map

Shrink an open section inside itself at successively smaller metric scales. The
locally finite covers in the base ensure that points in later sections close to a
specified fiber lie close to the preceding section on that fiber. Compactness of
each fiber then gives both a nonempty intersection and upper semicontinuity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Metric TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {f : X → Y}

/-- Thin an open section at one metric scale, keeping its closure in the old section. -/
private theorem thin (hf : Continuous f) (ho : IsOpenMap f) {G : Set X}
    (hG : IsOpen G) (hs : f '' G = univ) {ε : ℝ} (he : 0 < ε) :
    ∃ H : Set X, IsOpen H ∧ f '' H = univ ∧ closure H ⊆ G ∧
      ∀ y : Y, ∀ᶠ z in 𝓝 y, ∀ x ∈ H, f x = z →
        ∃ u ∈ G, f u = y ∧ dist x u < ε := by
  classical
  have ha (y : Y) : ∃ x ∈ G, f x = y := by
    change y ∈ f '' G
    rw [hs]
    trivial
  choose a hag haf using ha
  have hr (y : Y) : ∃ r : ℝ, 0 < r ∧ ball (a y) r ⊆ G :=
    (isOpen_iff.mp hG) _ (hag y)
  choose r hr hrg using hr
  let rad (y : Y) := min (r y / 2) (ε / 3)
  let D (y : Y) := ball (a y) (rad y)
  have pos (y : Y) : 0 < rad y := lt_min (half_pos (hr y)) (by positivity)
  have hD (y : Y) : closure (D y) ⊆ G :=
    closure_ball_subset_closedBall.trans <| (closedBall_subset_ball (by
      dsimp [rad]; have := hr y; linarith [min_le_left (r y/2) (ε/3)])).trans (hrg y)
  have hO (y : Y) : f '' D y ∈ 𝓝 y :=
    (ho _ isOpen_ball).mem_nhds ⟨a y,mem_ball_self (pos y),haf y⟩
  choose W hWo hy hcl using fun y ↦ isCompact_singleton.exists_isOpen_closure_subset
    (show f '' D y ∈ 𝓝ˢ ({y} : Set Y) by simpa using hO y)
  obtain ⟨V,hV,hcov,hfin,hsub⟩ := precise_refinement W hWo
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,hy y (mem_singleton _)⟩)
  let P (y : Y) := D y ∩ f ⁻¹' V y
  have hl : LocallyFinite P := (hfin.preimage_continuous hf).subset
    (fun _ ↦ inter_subset_right)
  refine ⟨⋃ i, P i,isOpen_iUnion (fun i ↦ isOpen_ball.inter ((hV i).preimage hf)),?_,?_,?_⟩
  · apply eq_univ_of_forall
    intro y
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov y
    obtain ⟨x,hx,heq⟩ := hcl i (subset_closure (hsub i hi))
    exact ⟨x,mem_iUnion.mpr ⟨i,hx,show f x ∈ V i by rw [heq]; exact hi⟩,heq⟩
  · rw [hl.closure_iUnion]
    exact iUnion_subset fun i ↦ (closure_mono inter_subset_left).trans (hD i)
  · intro y
    filter_upwards [hfin.closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) y] with z hz
    rintro x hx rfl
    obtain ⟨i,hd,hi⟩ := mem_iUnion.mp hx
    have hyi : y ∈ closure (V i) := by
      by_contra hn
      exact mem_iInter₂.mp hz i hn (subset_closure hi)
    obtain ⟨u,hu,hfu⟩ := hcl i (closure_mono (hsub i) hyi)
    refine ⟨u,hD i (subset_closure hu),hfu,?_⟩
    have hx' : dist x (a i) < rad i := hd
    have hu' : dist u (a i) < rad i := hu
    linarith [dist_triangle_right x u (a i), min_le_right (r i/2) (ε/3)]

/-- An open surjection between metric spaces with compact fibers has an upper
semicontinuous compact-valued section inside any prescribed open section. -/
theorem compact_section (hf : Continuous f) (ho : IsOpenMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) {G : Set X} (hG : IsOpen G) (hs : f '' G = univ) :
    ∃ K : Y → Set X, (∀ y, IsCompact (K y) ∧ (K y).Nonempty ∧ K y ⊆ G ∩ f ⁻¹' {y}) ∧
      ∀ U : Set X, IsOpen U → IsOpen {y | K y ⊆ U} := by
  classical
  let S := {H : Set X // IsOpen H ∧ f '' H = univ}
  let ε (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  choose small hops him hcl hnear using fun (n : ℕ) (v : S) ↦
    thin hf ho v.property.1 v.property.2 (ε := ε n) (by dsimp [ε]; positivity)
  let s : ℕ → S := Nat.rec (⟨G,hG,hs⟩ : S)
    (fun n v ↦ ⟨small n v,hops n v,him n v⟩)
  let D (y : Y) (n : ℕ) := (f ⁻¹' {y}) ∩ closure (s n).val
  have hD (y : Y) : Antitone (D y) := antitone_nat_of_succ_le fun n ↦
    inter_subset_inter_right _ ((hcl n (s n)).trans subset_closure)
  have hK (y : Y) (n : ℕ) : IsCompact (D y n) := (hk y).inter_right isClosed_closure
  have hc (y : Y) (n : ℕ) : IsClosed (D y n) :=
    (isClosed_singleton.preimage hf).inter isClosed_closure
  let K (y : Y) := ⋂ n, D y n
  refine ⟨K,fun y ↦ ?_,?_⟩
  · refine ⟨(hK y 0).of_isClosed_subset (isClosed_iInter (hc y)) (iInter_subset _ 0),
      IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (D y)
        (fun n ↦ hD y (Nat.le_succ n)) (fun n ↦ ?_) (hK y 0) (hc y),?_⟩
    · obtain ⟨x,hx,hxy⟩ := (eq_univ_iff_forall.mp (s n).property.2 y)
      exact ⟨x,hxy,subset_closure hx⟩
    · intro x hx
      have h := mem_iInter.mp hx 1
      exact ⟨hcl 0 (s 0) h.2,h.1⟩
  · intro U hU
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨m,hm⟩ := exists_subset_nhds_of_isCompact' (hD y).directed_ge (hK y) (hc y)
      (hU.mem_nhdsSet.mpr hy)
    obtain ⟨δ,hδ,hd⟩ := (hK y m).exists_thickening_subset_open hU hm
    obtain ⟨k,hk'⟩ := exists_nat_one_div_lt hδ
    let n := max k m
    have he : ε n < δ := by
      apply lt_of_le_of_lt _ hk'
      dsimp [ε]
      apply one_div_le_one_div_of_le (by positivity)
      exact add_le_add_left (Nat.cast_le.mpr (le_max_left k m)) 1
    filter_upwards [hnear n (s n) y] with z hz
    intro x hx
    have h2 := mem_iInter.mp hx (n+2)
    obtain ⟨u,hu,hfu,hxu⟩ := hz x (hcl (n+1) (s (n+1)) h2.2) h2.1
    apply hd
    apply mem_thickening_iff.mpr
    exact ⟨u,hD y (le_max_right k m) ⟨hfu,subset_closure hu⟩,hxu.trans he⟩

end TopologyByExample.OpenProblems.Solutions.Bula
