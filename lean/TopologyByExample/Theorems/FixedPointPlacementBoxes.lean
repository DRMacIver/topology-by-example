/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFinitePlacement
public import TopologyByExample.Theorems.FixedPointPlacementLimit
import TopologyByExample.Theorems.FixedPointDense

/-!
# Finite placement within disjoint chart boxes

Localise the allowed perturbation by placing points only in boxes meeting
the perfect target. Small inverse images of these boxes control the change
of the inverse homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] {K P : Set X}
local notation "V" => Fin m → ℝ

/-- Small disjoint boxes meeting the target suffice for finite placement if
the preimages of the boxes are also small. -/
theorem finitePlacement_of_boxes (hm : 1 < m) (hp : Perfect P) {ε : ℝ} (hε : 0 < ε)
    {g : X ≃ₜ X} {e : Fin n → (V) → X}
    (he : ∀ i, IsOpenEmbedding (e i))
    (hd : ∀ i j, i ≠ j → Disjoint (e i '' ball 0 1) (e j '' ball 0 1))
    (hb : ∀ i, ∀ x ∈ e i '' ball 0 1, ∀ y ∈ e i '' ball 0 1,
      dist x y < ε ∧ dist (g.symm x) (g.symm y) < ε)
    (hc : ∀ x ∈ K, ∃ i, g x ∈ e i '' ball 0 1 ∧ e i 0 ∈ P) :
    FinitePlacement K P g ε := by
  classical
  let W (i) := e i '' ball 0 1
  let U := ⋃ i, ⋃ _ : e i 0 ∈ P, g ⁻¹' W i
  have hu : IsOpen U :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      ((he i).isOpenMap _ isOpen_ball).preimage g.continuous
  refine ⟨U, hu, fun x hx ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨i, hi, hP⟩ := hc x hx
    exact mem_iUnion₂.mpr ⟨i, hP, hi⟩
  have h (i) : ∃ φ : X ≃ₜ X, (∀ z, z ∉ W i → φ z = z) ∧
      (e i 0 ∈ P → ∀ z ∈ g '' s, z ∈ W i → φ z ∈ P) := by
    by_cases hi : e i 0 ∈ P
    · obtain ⟨φ, ho, hφ⟩ := move_finite_in_chart_box hm (he i) hp
        ⟨e i 0, ⟨0, mem_ball_self one_pos, rfl⟩, hi⟩ (hs.image g)
      exact ⟨φ, ho, fun _ ↦ hφ⟩
    · exact ⟨.refl X, fun _ _ ↦ rfl, fun h ↦ (hi h).elim⟩
  choose φ ho hm' using h
  obtain ⟨ψ, hψ, heq⟩ := combine_supported hd ho Finset.univ
  have hsmall (x) : dist (ψ x) x < ε ∧ dist (g.symm (ψ x)) (g.symm x) < ε := by
    by_cases hx : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := hx
      rw [heq i (Finset.mem_univ _) x hi]
      exact hb i _ ((image_of_supported (φ i) (ho i)).le (mem_image_of_mem _ hi)) x hi
    · rw [hψ x (fun i _ hi ↦ hx ⟨i, hi⟩), dist_self, dist_self]
      exact ⟨hε, hε⟩
  refine ⟨g.trans ψ, (mapPair_dist_lt_iff hε).mpr ⟨fun x ↦ (hsmall (g x)).1,
    fun y ↦ ?_⟩, fun x hx ↦ ?_⟩
  · obtain ⟨x, rfl⟩ := ψ.surjective y
    change dist (g.symm (ψ.symm (ψ x))) (g.symm (ψ x)) < ε
    rw [ψ.symm_apply_apply, dist_comm]
    exact (hsmall x).2
  · obtain ⟨i, hP, hi⟩ := mem_iUnion₂.mp hx.2
    change ψ (g x) ∈ P
    rw [heq i (Finset.mem_univ _) _ hi]
    exact hm' i hP _ (mem_image_of_mem _ hx.1) hi

end TopologyByExample.FixedPointIndex
