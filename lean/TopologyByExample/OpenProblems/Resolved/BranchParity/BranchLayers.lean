/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchBoxes

/-!
# Discrete families from path tests

Separate a support at a fixed level. Its nonzero parities persist along every
support branch. If the boxes of two vectors intersect and one has separated
support, this persistence forces the same branches into the other support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

/-- The support is separated at the indicated level. -/
def layer (n : ℕ) : Set G := {x | InjOn (node n) (vec x).support}

theorem cover : ⋃ n, layer n = univ :=
  iUnion_eq_univ_iff.mpr fun x ↦ separate (vec x).support

/-- Test every branch in the support. -/
def core (n : ℕ) (x : G) := box x n (vec x).support

theorem mem_core (n : ℕ) (x : G) : x ∈ core n x := center ..

theorem core_open (n : ℕ) (x : G) : IsOpen (core n x) := (clopen_box ..).isOpen

theorem support_hit {n : ℕ} {x y : G} (hx : x ∈ layer n)
    (hh : (core n x ∩ core n y).Nonempty) : (vec x).support ⊆ (vec y).support := by
  classical
  obtain ⟨z, hz, hz'⟩ := hh
  intro i hi
  have hx' (m : ℕ) (hm : n ≤ m) : bit m (vec x) i = vec x i :=
    read fun _ ha he ↦ hx ha hi (truncate hm he)
  have hp (m : ℕ) (hm : n ≤ m) : bit m (vec y) i = vec x i := by
    induction m, hm using Nat.le_induction with
    | base =>
      have he := (hz'.1 n le_rfl).symm.trans (hz.1 n le_rfl)
      rw [← hx' n le_rfl, bit, bit, he]
    | succ m hm ih =>
      obtain ⟨j, hj, he⟩ := source (ne_of_eq_of_ne ih (Finsupp.mem_support_iff.mp hi))
      exact ((hz'.2 j hj).2 m i he.symm).symm.trans
        (((hz.2 i hi).2 m i rfl).trans (hx' _ (Nat.le_succ_of_le hm)))
  obtain ⟨m, hm⟩ := separate (insert i (vec y).support)
  have he := hp (max m n) (le_max_right _ _)
  obtain ⟨j, hj, h⟩ := source (ne_of_eq_of_ne he (Finsupp.mem_support_iff.mp hi))
  have hji : j = i := hm (Finset.mem_insert_of_mem hj) (Finset.mem_insert_self ..)
    (truncate (le_max_left _ _) h)
  exact hji ▸ hj

theorem hit {n : ℕ} {x y : G} (hx : x ∈ layer n)
    (hh : (core n x ∩ core n y).Nonempty) : y ∈ core n x := by
  have hs := support_hit hx hh
  obtain ⟨z, hz, hz'⟩ := hh
  exact chain hz (reverse (shrink y le_rfl hs hz'))

theorem same_layer {n : ℕ} {x z : G} (hx : x ∈ layer n) (hz : z ∈ layer n)
    (hh : (core n x ∩ core n z).Nonempty) : x = z := by
  classical
  have hs := support_hit hz (inter_comm _ _ ▸ hh)
  apply ext
  intro i
  by_cases hi : i ∈ (vec x).support
  · exact ((hit hx hh).2 i hi).1.symm
  · exact (Finsupp.notMem_support_iff.mp hi).trans
      (Finsupp.notMem_support_iff.mp (fun h ↦ hi (hs h))).symm

theorem finite_layer (n : ℕ) : LocallyFinite fun x : layer n ↦ core n x := by
  intro y
  refine ⟨core n y, (core_open n y).mem_nhds (mem_core n y), Set.Subsingleton.finite ?_⟩
  exact fun x hx z hz ↦ Subtype.ext (same_layer x.property z.property
    ⟨y, hit x.property hx, hit z.property hz⟩)

theorem closed_discrete (n : ℕ) : IsClosed (layer n) ∧ IsDiscrete (layer n) := by
  constructor
  · have hf : LocallyFinite fun x : layer n ↦ ({x.val} : Set G) :=
      (finite_layer n).subset fun x ↦ singleton_subset_iff.mpr (mem_core n x)
    have he : (⋃ x : layer n, ({x.val} : Set G)) = layer n := by
      ext y
      simp
    exact he ▸ hf.isClosed_iUnion fun _ ↦ isClosed_singleton
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨core n y, core_open n y, Subset.antisymm (fun x hx ↦ ?_)
        (singleton_subset_iff.mpr ⟨mem_core .., hy⟩)⟩
    exact same_layer hx.2 hy ⟨x, mem_core .., hx.1⟩

end TopologyByExample.OpenProblems.Resolved.BranchParity
