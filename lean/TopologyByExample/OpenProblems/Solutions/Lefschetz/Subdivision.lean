/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Basic

/-!
# Size and support of iterated singular subdivision

Subdivision keeps the images of the new simplices inside the original simplex. In a compact
metric space, a sufficiently high subdivision puts each new simplex inside a ball of
any prescribed positive radius.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology Convexity

namespace TopologyByExample.Lefschetz

/-- Every simplex in the subdivision of a single simplex has image in that simplex's image. -/
theorem sd_range {X : Type*} [TopologicalSpace X] {n : ℕ} (s : Simplex X n) (k : ℕ)
    (t : Simplex X n)
    (ht : t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support) :
    Set.range t ⊆ Set.range s := by
  classical
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  rintro _ ⟨p, rfl⟩
  exact ⟨g p, rfl⟩

/-- Iterated subdivision eventually puts each simplex inside a ball of the prescribed radius. -/
theorem eventually_small {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ} (hd : 0 < δ)
    {n : ℕ} (s : Simplex X n) :
    ∀ᶠ k : ℕ in Filter.atTop,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support,
        ∃ x : X, Set.range t ⊆ Metric.ball x δ := by
  classical
  obtain ⟨centers, hcenters⟩ := isCompact_univ.elim_finite_subcover
    (fun x : X => Metric.ball x (δ / 2)) (fun _ => Metric.isOpen_ball)
    (fun x _ => mem_iUnion.mpr ⟨x, Metric.mem_ball_self (half_pos hd)⟩)
  have hcover (x : X) : Metric.ball x δ ∪ (Metric.closedBall x (δ / 2))ᶜ = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ Metric.closedBall x (δ / 2)
    · exact Or.inl (Metric.closedBall_subset_ball (half_lt_self hd) hy)
    · exact Or.inr hy
  choose K hK using fun x : X =>
    exists_sdSingular_pow_small_single ℚ Metric.isOpen_ball Metric.isClosed_closedBall.isOpen_compl
      (hcover x) s
  refine eventually_atTop.mpr ⟨centers.sup K, fun k hk t ht => ?_⟩
  let p : StdSimplex ℝ (Fin (n + 1)) := .single 0
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hcenters (mem_univ (t p)))
  obtain ⟨hxcenters, hxball⟩ := mem_iUnion.mp hx
  have hle : K x ≤ k := (Finset.le_sup hxcenters).trans hk
  have hpow : ((sdSingular ℚ X n) ^ k) (Finsupp.single s 1) =
      ((sdSingular ℚ X n) ^ (k - K x))
        (((sdSingular ℚ X n) ^ (K x)) (Finsupp.single s 1)) := by
    rw [← mul_apply_eq_comp, ← pow_add, Nat.sub_add_cancel hle]
  rw [hpow] at ht
  rcases sdSingular_pow_preserves_small ℚ (k - K x) (hK x) t ht with hin | hout
  · exact ⟨x, hin⟩
  · exact ((hout (mem_range_self p)) (Metric.ball_subset_closedBall hxball)).elim

end TopologyByExample.Lefschetz
