/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointSelection
public import TopologyByExample.Theorems.AdaptiveSelections
import TopologyByExample.Theorems.FreeSelectionWords

/-!
# Instantly avoiding a point with a Menger neighbourhood

Countably many copies of a Menger space are Menger. Playing an adaptive
selection on these copies forces each point to occur at arbitrarily late
stages. In the deformation construction this ensures stabilization at
every positive time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CoverGames

/-- A Menger space permits frequent selections from adaptive increasing covers. -/
theorem adaptive_selection_often {X S : Type*} [TopologicalSpace X]
    (hw : Wins .point .fin .sequence X) (A : S → ℕ → Set X)
    (ho : ∀ s j, IsOpen (A s j)) (hc : ∀ s x, ∃ j, x ∈ A s j)
    (hm : ∀ s, Monotone (A s)) (s₀ : S) (T : S → ℕ → S) :
    ∃ (s : ℕ → S) (j : ℕ → ℕ), s 0 = s₀ ∧
      (∀ n, s (n + 1) = T (s n) (j n)) ∧ ∀ x m, ∃ n ≥ m, x ∈ A (s n) (j n) := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    exact ⟨Nat.rec s₀ (fun _ s ↦ T s 0), fun _ ↦ 0, rfl, fun _ ↦ rfl, isEmptyElim⟩
  | inr h =>
    have hp : Wins .point .fin .sequence (ℕ × X) := by
      refine point_selection_of_iUnion_range (A := fun _ : ℕ ↦ X) (fun n x ↦ (n, x))
        (fun _ ↦ continuous_const.prodMk continuous_id) ?_ (fun _ ↦ hw)
      exact eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p.1, p.2, rfl⟩
    let B (s : S) (j : ℕ) := Iic j ×ˢ A s j
    have hc' (s : S) (p : ℕ × X) : ∃ j, p ∈ B s j := by
      obtain ⟨j, hj⟩ := hc s p.2
      exact ⟨max p.1 j, mem_Iic.mpr (le_max_left p.1 j), hm s (le_max_right p.1 j) hj⟩
    obtain ⟨s, j, hs, ht, hcov⟩ := adaptive_selection hp inferInstance B
      (fun s j ↦ (isOpen_discrete _).prod (ho s j)) hc'
      (fun _ s _ _ hle ↦ prod_mono (Iic_subset_Iic.mpr hle) (hm s hle)) s₀ T
    refine ⟨s, j, hs, ht, fun x m ↦ ?_⟩
    obtain ⟨n, hle, hn⟩ := hcov ((Finset.range m).sup j + 1, x)
    refine ⟨n, le_of_not_gt fun hlt ↦ ?_, hn⟩
    exact (Nat.not_succ_le_self _) (hle.trans (Finset.le_sup (f := j) (Finset.mem_range.mpr hlt)))

end TopologyByExample.CoverGames

namespace TopologyByExample.UnstablePoint

open CoverGames

variable {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] {a : X}

/-- If arbitrarily small pushes are possible, a map can be pushed off the point
instantly whenever a Menger subspace contains the part of its domain near the point. -/
theorem SmallPushes.instantOn_of_menger (h : SmallPushes a) {f : Y → X} (hf : Continuous f)
    {U : Set X} (ho : IsOpen U) (ha : a ∈ U) {K : Set Y} (hk : f ⁻¹' U ⊆ K)
    (hw : Wins .point .fin .sequence K) :
    ∃ G : Y × I → X, Continuous G ∧ (∀ y, G (y, 0) = f y) ∧
      (∀ y ∉ K, ∀ t, G (y, t) = f y) ∧ ∀ y (t : I), 0 < (t : ℝ) → G (y, t) ≠ a :=
  h.instantOn_of_selection hf ho ha hk (adaptive_selection_often hw)

/-- Small and instantaneous pushes are equivalent at a point with a Menger neighbourhood. -/
theorem smallPushes_iff_instantPush_of_menger {K : Set X} (hk : K ∈ 𝓝 a)
    (hw : Wins .point .fin .sequence K) : SmallPushes a ↔ InstantPush a := by
  refine ⟨fun h ↦ ?_, InstantPush.smallPushes⟩
  obtain ⟨U, hu, ho, ha⟩ := mem_nhds_iff.mp hk
  obtain ⟨G, hG, hz, -, hm⟩ := h.instantOn_of_menger continuous_id ho ha hu hw
  exact ⟨G, hG, hz, hm⟩

/-- In particular the neighbourhood may be a countable union of compact sets. -/
theorem smallPushes_iff_instantPush_of_sigmaCompact {K : Set X} (hk : K ∈ 𝓝 a)
    [SigmaCompactSpace K] : SmallPushes a ↔ InstantPush a := by
  let _ : SigmaRelative K := sigmaRelative_of_sigmaCompact
  exact smallPushes_iff_instantPush_of_menger hk markov_of_sigmaRelative.strategic.selection

end TopologyByExample.UnstablePoint
