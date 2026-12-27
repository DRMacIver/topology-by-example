/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.CompactOuterCharacter

/-!
# Compact sets of uncountable character

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.SparseCube

/-- A countable neighbourhood base of a compact set would force
its image to contain points of uncountable support. -/
theorem Model.no_compact_character {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] [Zero Y] [Nontrivial Y] [Uncountable D] (M : Model X D Y) :
    ¬HasCompactSetOfCountableCharacter X := by
  classical
  rintro ⟨K, ⟨x, hx⟩, hk, hc⟩
  obtain ⟨B, hb⟩ := (𝓝ˢ K).exists_antitone_basis
  have control (n : ℕ) : ∃ F : Finset D, ∀ z, EqOn (M.f z) (M.f x) (↑F) → z ∈ B n := by
    obtain ⟨W, ho, hs, hw⟩ := mem_nhdsSet_iff_exists.mp (hb.mem n)
    obtain ⟨F, hf⟩ := M.control ho (hs hx)
    exact ⟨F, fun z h ↦ hw (hf z h)⟩
  choose F hf using control
  let S := ⋃ n, (F n : Set D)
  have hs : S.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  let y (i : D) := if i ∈ S then M.f x i else v
  have hnot : y ∉ M.f '' K := by
    rintro ⟨z, -, hz⟩
    apply not_countable_univ (α := D)
    refine (hs.union (M.small z)).mono fun i _ ↦ or_iff_not_imp_left.mpr ?_
    intro hi
    exact ((congrFun hz i).trans (ite_eq_right hi)).trans_ne hv
  obtain ⟨U, V, ho, ho', hu, hy, hd⟩ :=
    (hk.image M.embedding.continuous).separation_of_notMem hnot
  obtain ⟨n, hn⟩ := hb.mem_iff.mp
    ((ho.preimage M.embedding.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hu))
  obtain ⟨G, W, hw, hg⟩ := isOpen_pi_iff.mp ho' y hy
  obtain ⟨z, hz⟩ := M.realize y (F n ∪ G)
  refine disjoint_left.mp hd (hn (hf n z ?_)) (hg ?_)
  · intro i hi
    exact (hz (Finset.mem_union_left _ hi)).trans
      (ite_eq_left (show i ∈ S from mem_iUnion.mpr ⟨n, hi⟩))
  intro i hi
  rw [hz (Finset.mem_union_right _ hi)]
  exact (hw i hi).2

end TopologyByExample.SparseCube
