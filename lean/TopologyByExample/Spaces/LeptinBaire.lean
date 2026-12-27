/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinGroup
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Data.Set.Card

/-!
# Dense open conditions incompatible with finite support

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type} [Uncountable I]

theorem fresh {S : Set I} (hs : S.Countable) : Sᶜ.Infinite := by
  intro h
  exact not_countable_univ (α := I) (by simpa using hs.union h.countable)

theorem large_rows (j : J) (n : ℕ) :
    IsOpen {x : Power I J | n ≤ (x j).val.ncard} ∧
      Dense {x : Power I J | n ≤ (x j).val.ncard} := by
  classical
  constructor
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    refine mem_of_superset ((window_open x {j} (finite (x j)).countable).mem_nhds
      mem_window) fun y hy ↦ ?_
    exact Nat.le_trans hx (ncard_le_ncard
      (fun i hi ↦ (hy j (Finset.mem_singleton_self _) i hi).mpr hi) (finite (y j)))
  intro x
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨R, A, ha, hs⟩ := small (ho.mem_nhds hu)
  obtain ⟨s, ht, he⟩ := (fresh ha).exists_subset_card_eq n
  let y : Power I J := fun k ↦ ⟨(x k).val ∪ s, (finite (x k)).union s.finite_toSet⟩
  refine ⟨y, hs ?_, ?_⟩
  · exact fun k _ i hi ↦ ⟨fun h ↦ h.resolve_right (fun hi' ↦ ht hi' hi), Or.inl⟩
  exact he.symm.trans_le ((ncard_coe_finset s).symm.trans_le
    (ncard_le_ncard subset_union_right (finite (y j))))

theorem not_baire [Nonempty J] : ¬BaireSpace (Power I J) := by
  intro h
  let j := Classical.arbitrary J
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ (large_rows (I := I) j n).1)
    (fun n ↦ (large_rows j n).2)).nonempty
  exact (Nat.lt_succ_self (x j).val.ncard).not_ge (mem_iInter.mp hx _)

theorem no_gdelta [Nonempty J] (x : Power I J) : ¬IsGδ ({x} : Set (Power I J)) := by
  intro h
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hx : x ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose R A ha hs using fun n ↦ small ((ho n).mem_nhds (mem_iInter.mp hx n))
  let j := Classical.arbitrary J
  obtain ⟨i, hi⟩ := (fresh ((countable_iUnion ha).union (finite (x j)).countable)).nonempty
  let y : Power I J := fun k ↦ ⟨insert i (x k).val, (finite (x k)).insert _⟩
  have hy : y ∈ ({x} : Set (Power I J)) := by
    rw [he]
    refine mem_iInter.mpr fun n ↦ hs n fun k _ a h ↦ ?_
    exact ⟨fun h' ↦ h'.resolve_left (fun e ↦
      hi (Or.inl (mem_iUnion.mpr ⟨n, e ▸ h⟩))), Or.inr⟩
  have hm : i ∈ (y j).val := mem_insert _ _
  rw [show y = x from hy] at hm
  exact hi (Or.inr hm)

end TopologyByExample.Leptin
