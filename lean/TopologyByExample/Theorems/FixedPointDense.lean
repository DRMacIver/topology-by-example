/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDenseChart
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.FixedPointBoxes
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Small isotopies moving closed sets with empty interior

Start with fixed points confined to finitely many arbitrarily small
disjoint boxes. Conjugate the whole isotopy by a homeomorphism which
compresses the fixed points of each box into the prescribed dense open
set. Disjointness bounds the displacement by the mesh of the boxes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

/-- Combine finitely many homeomorphisms with pairwise disjoint supports.
On each supporting set the result agrees with the given homeomorphism. -/
theorem combine_supported {ι X : Type*} [TopologicalSpace X] {W : ι → Set X}
    (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    {φ : ι → X ≃ₜ X} (hφ : ∀ i x, x ∉ W i → φ i x = x) (s : Finset ι) :
    ∃ ψ : X ≃ₜ X, (∀ x, (∀ i ∈ s, x ∉ W i) → ψ x = x) ∧
      ∀ i ∈ s, ∀ x ∈ W i, ψ x = φ i x := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨.refl X, fun _ _ ↦ rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert i s hi ih =>
    obtain ⟨ψ, ho, hw⟩ := ih
    have hd' (j) (hj : j ∈ s) := disjoint_left.mp
      (hd i j (fun he ↦ hi (he.symm ▸ hj)))
    refine ⟨(φ i).trans ψ, fun x hx ↦ ?_, fun j hj x hx ↦ ?_⟩
    · change ψ (φ i x) = x
      rw [hφ i x (hx i (Finset.mem_insert_self ..))]
      exact ho x (fun j hj ↦ hx j (Finset.mem_insert_of_mem hj))
    · change ψ (φ i x) = φ j x
      rcases Finset.mem_insert.mp hj with hj | hj
      · subst j
        have hz : φ i x ∈ W i :=
          (image_of_supported (φ i) (hφ i)).le (mem_image_of_mem _ hx)
        exact ho _ (fun j hj ↦ hd' j hj hz)
      · rw [hφ i x (fun hh ↦ hd' j hj hh hx)]
        exact hw j hj x hx

variable {X : Type} [MetricSpace X] [CompactSpace X] {m : ℕ} [NeZero m]
local notation "V" => Fin m → ℝ

/-- A compact metric manifold of positive dimension admits arbitrarily small
isotopies whose endpoint fixed points all lie in any specified dense open set. -/
theorem small_isotopy_dense_open (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {U : Set X} (hu : IsOpen U) (hd : Dense U) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x, H.map 1 x = x → x ∈ U := by
  classical
  have hδ := half_pos (half_pos hε)
  obtain ⟨G, hG, n, e, p, r, he, hdis, hm, -, hf⟩ := small_isotopy_boxes hc hδ
  let W (i) := e i '' ball (p i) (r i)
  have hw (i) : W i ⊆ e i '' closedBall (p i) (r i) := image_mono ball_subset_closedBall
  have hD (i j) (hij : i ≠ j) : Disjoint (W i) (W j) :=
    (hdis i j hij).mono (hw i) (hw j)
  have hb (i) (x) (hx : x ∈ sphere (p i) (r i)) : G.map 1 (e i x) ≠ e i x := by
    intro hh
    obtain ⟨j, hj⟩ := hf _ hh
    by_cases hij : i = j
    · subst j
      have h := (he i).1.injective.mem_set_image.mp hj
      exact (mem_ball.mp h).ne (mem_sphere.mp hx)
    · exact disjoint_left.mp (hdis i j hij)
        (mem_image_of_mem _ (sphere_subset_closedBall hx)) (hw j hj)
  choose φ hφ hmove using fun i ↦ compress_box_to_dense (he i).1 (p i) (he i).2.1
    hu hd (G.map 1).continuous (hb i)
  obtain ⟨ψ, ho, hi⟩ := combine_supported hD hφ Finset.univ
  have hψ (x) : dist (ψ x) x < ε / 2 / 2 := by
    by_cases hx : ∃ i, x ∈ W i
    · obtain ⟨i, hx⟩ := hx
      have hy : ψ x ∈ W i := by
        rw [hi i (Finset.mem_univ _) x hx]
        exact (image_of_supported (φ i) (hφ i)).le (mem_image_of_mem _ hx)
      obtain ⟨y, hyb, heq⟩ := hw i hy
      obtain ⟨z, hz, rfl⟩ := hw i hx
      rw [← heq]
      exact hm i y hyb z hz
    · rw [ho x (fun i _ hh ↦ hx ⟨i, hh⟩), dist_self]
      exact hδ
  refine ⟨G.conjugate ψ, fun t y ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨z, rfl⟩ := ψ.surjective y
    change dist (ψ (G.map t (ψ.symm (ψ z)))) (ψ z) < ε
    rw [ψ.symm_apply_apply]
    have h := dist_triangle (ψ (G.map t z)) (G.map t z) (ψ z)
    linarith only [h, dist_triangle_right (G.map t z) (ψ z) z, hψ (G.map t z), hG t z, hψ z, hε]
  · obtain ⟨y, rfl⟩ := ψ.surjective x
    change ψ (G.map 1 (ψ.symm (ψ y))) = ψ y at hx
    rw [ψ.symm_apply_apply] at hx
    obtain ⟨i, hy⟩ := hf y (ψ.injective hx)
    rw [hi i (Finset.mem_univ _) y hy]
    exact hmove i y hy (ψ.injective hx)

/-- An arbitrarily small isotopy moves every point of a prescribed nowhere
dense set, including its closure, at the final time. -/
theorem small_isotopy_nowhere_dense (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {K : Set X} (hK : IsNowhereDense K) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x ∈ closure K, H.map 1 x ≠ x := by
  obtain ⟨H, hd, hm⟩ := small_isotopy_dense_open hc isClosed_closure.isOpen_compl
    (interior_eq_empty_iff_dense_compl.mp hK) hε
  exact ⟨H, hd, fun x hx he ↦ hm x he hx⟩

assert_standard_axioms small_isotopy_dense_open
assert_standard_axioms small_isotopy_nowhere_dense

end TopologyByExample.FixedPointIndex
