/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.OmegaResolvable
public import Mathlib.Data.Set.Card

/-!
# Disjoint dense sets in sparse products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    [Nontrivial Y] [Infinite D] (M : Model X D Y)

/-- Finite supports of arbitrarily high prescribed size occur in every open cylinder. -/
theorem prescribe (x : X) (F : Finset D) (n : ℕ) :
    ∃ y : X, EqOn (M.f y) (M.f x) (↑F) ∧ (support (M.f y)).ncard.unpair.1 = n := by
  classical
  let S := support (M.f x) ∩ (↑F : Set D)
  have hs : S.Finite := F.finite_toSet.inter_of_right _
  obtain ⟨T, ht, htf, htc⟩ := (infinite_univ.sdiff F.finite_toSet).exists_subset_ncard_eq
    (Nat.pair n S.ncard - S.ncard)
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  let u (i : D) := if i ∈ F then M.f x i else if i ∈ T then v else 0
  have he : support u = S ∪ T := by
    ext i
    by_cases hi : i ∈ F
    · have hn : i ∉ T := fun h ↦ (ht h).2 hi
      simp [S, u, hi, hn]
    simp [S, u, hi, hv]
  obtain ⟨y, hy⟩ := M.finite u (he.symm ▸ hs.union htf)
  have hd : Disjoint S T :=
    disjoint_left.mpr fun _ h h' ↦ (ht h').2 h.2
  refine ⟨y, hy.symm ▸ (show EqOn u (M.f x) (↑F) from fun _ h ↦ ite_eq_left h), ?_⟩
  rw [hy, he, ncard_union_eq hd hs htf, htc, add_tsub_cancel_of_le (Nat.right_le_pair _ _),
    Nat.unpair_pair]

include M in
/-- Colouring finite supports by the first component of their unpaired size. -/
theorem omega_resolvable : OmegaResolvableSpace X := by
  let c := fun x ↦ (support (M.f x)).ncard.unpair.1
  refine ⟨fun n ↦ {x | c x = n}, fun n x ↦ mem_closure_iff.mpr ?_, ?_⟩
  · intro U ho hx
    obtain ⟨F, hf⟩ := M.control ho hx
    obtain ⟨y, hy, he⟩ := M.prescribe x F n
    exact ⟨y, hf y hy, he⟩
  intro i j hij
  exact disjoint_left.mpr fun x hi hj ↦ hij ((show c x = i from hi).symm.trans hj)

end Model

end TopologyByExample.SparseCube
