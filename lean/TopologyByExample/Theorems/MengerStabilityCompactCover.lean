/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerStabilityTree
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering the image by compact response kernels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MengerStability

open CoverGames SatE Cardinals

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] [RegularSpace X] [T2Space Z]
  {κ : Cardinal.{0}} {f : X → Z}

/-- Compact subsets of the domain suffice to cover the image and their
number is bounded by the network weight of the target. -/
theorem image_cover (h : Wins .point .fin .history X)
    (hk : ℵ₀ ≤ κ) (hz : networkWeight Z ≤ κ) (hf : Continuous f) :
    ∃ C : Set (Set X), #C ≤ κ ∧ (∀ K ∈ C, IsCompact K) ∧
      ∀ x, ∃ K ∈ C, f x ∈ f '' K := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, by simp, by simp, fun x ↦ isEmptyElim x⟩
  have : LindelofSpace X := menger_lindelof h.selection
  obtain ⟨F, hF, hw⟩ := h.out
  have hc (n : ℕ) (p : Run X) : IsCompact (kset F p.val n) :=
    isCompact_kset hX (fun U hU ↦ (hw U hU).1) (fun i _ ↦ p.property i)
  choose next hs ht using fun n p ↦ continuations hk hz hf n p (hc n p)
  let initial : Run X := ⟨fun _ ↦ range (fun _ : X ↦ Set.univ),
    fun _ ↦ legal_range hX (fun _ ↦ isOpen_univ) (fun _ ↦ mem_univ _)⟩
  let K (n : ℕ) (p : Run X) := kset F p.val n
  let C (n : ℕ) := K n '' level initial next n
  have hm (n : ℕ) : #(C n) ≤ κ := mk_image_le.trans (level_bound hk initial next hs n)
  refine ⟨⋃ n, C n, (mk_iUnion_le C).trans ((mul_le_mul'
    (mk_nat.trans_le hk) (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_, ?_⟩
  · intro T hT
    obtain ⟨n, p, _, rfl⟩ := mem_iUnion.mp hT
    exact hc n p
  intro x
  by_contra! hx
  obtain ⟨u, hu⟩ := follow initial next (Avoids F x) fun n p hp ↦
    ht n p x (hx _ (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hp⟩))
  let V (i : ℕ) := (u (i + 1)).val i
  obtain ⟨A, ha, hxA⟩ := (hw V (fun i ↦ (u (i + 1)).property i)).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  have he := hF V (u (n + 1)).val n (fun i hi ↦ diagonal hu n i hi)
  exact (hu n).2 ⟨A, he ▸ hn, hxA rfl⟩

end TopologyByExample.MengerStability
