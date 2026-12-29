/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphValues
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending graph shifts with support close to a prescribed compactum

Extend the height of a graph over an injective projection. Extend the
change of height with a cutoff keeping its support inside any prescribed
open set containing the original graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex

/-- Extend the height and its prescribed change on a graph. The extension
can only change height where the extended graph is in the allowed open set. -/
theorem local_graph_values {X E : Type*} [TopologicalSpace X] [CompactSpace X]
    [NormedAddCommGroup E] {z : X → E} (hz : Continuous z) (hi : Function.Injective z)
    {u w : X → ℝ} (hu : Continuous u) (hw : Continuous w)
    {A : ℝ} (hA : 0 ≤ A) (hb : ∀ x, |w x| ≤ A)
    {U : Set (ℝ × E)} (ho : IsOpen U) (hs : ∀ x, (u x, z x) ∈ U) :
    ∃ s v : E → ℝ, Continuous s ∧ Continuous v ∧ (∀ y, |v y| ≤ A) ∧
      (∀ y, (s y, y) ∉ U → v y = 0) ∧
      ∀ x, s (z x) = u x ∧ v (z x) = w x := by
  obtain ⟨s, hs'⟩ := ContinuousMap.exists_extension' (hz.isClosedEmbedding hi)
    (⟨u, hu⟩ : C(X, ℝ))
  have he (x) : s (z x) = u x := congrFun hs' x
  obtain ⟨d, hd, hd', hd''⟩ := extend_clamped (hz.isClosedEmbedding hi) hw hA
  let W := {y | (s y, y) ∈ U}
  have hW : IsOpen W := ho.preimage (s.continuous.prodMk continuous_id)
  have hsub : range z ⊆ W := range_subset_iff.mpr fun x ↦ by
    change (s (z x), z x) ∈ U
    rw [he]
    exact hs x
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed hW.isClosed_compl
    (isCompact_range hz).isClosed (disjoint_left.mpr fun _ h h' ↦ h (hsub h'))
  refine ⟨s, fun y ↦ β y * d y, s.continuous, β.continuous.mul hd, fun y ↦ ?_,
    fun y hy ↦ ?_, fun x ↦ ⟨he x, ?_⟩⟩
  · rw [abs_mul, abs_of_nonneg (hr y).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hr y).2).trans (hd' y)
  · dsimp only
    rw [show β y = 0 from h₀ hy, zero_mul]
  · dsimp only
    rw [show β (z x) = 1 from h₁ (mem_range_self x), one_mul, hd'' x (hb x)]

end TopologyByExample.FixedPointIndex
