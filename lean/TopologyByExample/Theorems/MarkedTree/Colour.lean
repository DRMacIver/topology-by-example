/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Words
public import TopologyByExample.Theorems.QSetExtent

/-!
# Reading sets of heights on finite words

Below the pseudointersection number the set of codes is a Q-set. In its branch
space, separate the two sets of tips according to membership of the corresponding
height. The neighborhoods of those tips give the desired eventual test on words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MarkedTree.Labels

open Set Cardinal CardinalCharacteristics MrowkaQSetConstruction MrowkaQSet

/-- Every set of heights can be read eventually from the binary prefixes. -/
theorem exists_colour (T : Labels) (hp : ℵ₁ < pseudoIntersectionNumber) (A : Set Height) :
    ∃ W : Set (List Bool), ∀ e, ∃ k, ∀ n ≥ k, branchPrefix (T.code e) n ∈ W ↔ e ∈ A := by
  let Q := range T.code
  have hQ : IsQSubset Q :=
    isQSubset_of_lt_pseudoIntersectionNumber (mk_range_le.trans_lt (card_height.trans_lt hp))
  have : CompletelyNormalSpace (MrowkaQSet Q) := completelyNormalSpace_of_relative_fSigma hQ
  let p (e : Height) := tip (Q := Q) ⟨T.code e, mem_range_self e⟩
  have hi : Function.Injective p := fun _ _ he ↦ T.code_injective
    (congrArg Subtype.val (tip.inj he))
  have hc (S : Set Height) : IsClosed (p '' S) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_tip]
    intro q hq
    refine ⟨0, fun x hx h ↦ ?_⟩
    obtain ⟨e, he, rfl⟩ := h
    exact hq ⟨e, he, congrArg tip ((mem_basicNbhd_tip_iff _ _ _).mp hx)⟩
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ :=
    normal_separation (hc A) (hc Aᶜ) (disjoint_image_of_injective hi disjoint_compl_right)
  refine ⟨node ⁻¹' U, fun e ↦ ?_⟩
  by_cases h : e ∈ A
  · obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hu _ (hs (mem_image_of_mem _ h))
    exact ⟨k, fun n hn ↦ iff_of_true (hk ((mem_basicNbhd_node_iff _ _ _).mpr
      ⟨n, hn, rfl⟩)) h⟩
  · obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hv _ (ht (mem_image_of_mem _ h))
    exact ⟨k, fun n hn ↦ iff_of_false (fun h' ↦ disjoint_left.mp hd h'
      (hk ((mem_basicNbhd_node_iff _ _ _).mpr ⟨n, hn, rfl⟩))) h⟩

end TopologyByExample.MarkedTree.Labels
