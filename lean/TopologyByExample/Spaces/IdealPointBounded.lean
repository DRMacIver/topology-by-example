/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHeights

/-!
# Pointwise bounds on digits bound the length of a descent

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

/-- A finite choice of digits at each step bounds the length of descent. -/
theorem bounded_from (a : OmegaOne) (u : ℕ → ℕ) (h : OmegaOne) (i : ℕ) :
    ∃ N : ℕ, i < N ∧ ∀ f : ℕ → ℕ, height a f i = h → Desc a f N →
      (∀ t < N, f t ≤ u t) → False := by
  classical
  induction h using WellFoundedLT.induction generalizing i with
  | ind h ih =>
    let F := {j ∈ Iic (u i) | (entry a j).val < h}
    have hf : F.Finite := (finite_Iic (u i)).subset fun _ hj ↦ hj.1
    have hm (j) (hj : j ∈ F) : ∃ N : ℕ, i + 1 < N ∧
        ∀ f : ℕ → ℕ, height a f (i + 1) = (entry a j).val → Desc a f N →
          (∀ t < N, f t ≤ u t) → False := ih _ hj.2 (i + 1)
    choose! m _ he using hm
    obtain ⟨b, hb⟩ := (hf.image m).bddAbove
    have hlt : i < max (i + 1) b := (Nat.lt_succ_self i).trans_le (le_max_left _ _)
    refine ⟨max (i + 1) b, hlt, ?_⟩
    intro f hh hd hu
    have hj : f i ∈ F := ⟨hu i hlt, (hd i hlt).trans_eq hh⟩
    have hle : m (f i) ≤ max (i + 1) b :=
      (hb (mem_image_of_mem _ hj)).trans (le_max_right _ _)
    exact he _ hj f rfl (fun t ht ↦ hd _ (ht.trans_le hle))
      (fun t ht ↦ hu _ (ht.trans_le hle))

/-- A uniform bound for all descents respecting a given sequence of digit bounds. -/
theorem bounded (a : OmegaOne) (u : ℕ → ℕ) :
    ∃ N : ℕ, ∀ f : ℕ → ℕ, Desc a f N → (∀ t < N, f t ≤ u t) → False := by
  obtain ⟨N, _, h⟩ := bounded_from a u (succ a) 0
  exact ⟨N, fun f ↦ h f rfl⟩

end Ranked.Tree

end TopologyByExample.IdealPoint
