/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Rank
public import TopologyByExample.Theorems.AlphaTriple.Basic
public import Mathlib.Data.Set.Card
import Mathlib.Basic.Denumerable

/-!
# Bounded occupancy on growing finite blocks

Partition the natural numbers into blocks of sizes one, two, three and so on.
The sets meeting each block in at most a fixed number of points form a tall
proper Fσ ideal containing every selector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.RowGraphs

/-- Label each natural number by a block and a position in it. -/
noncomputable def blockEquiv : ℕ ≃ Σ i : ℕ, Fin (i + 1) :=
  Classical.choice inferInstance

/-- The index of the block containing a given point. -/
noncomputable def blockIndex (n : ℕ) : ℕ := (blockEquiv n).1

/-- The points of block `i` are indexed by `Fin (i + 1)`. -/
private theorem block_eq_range (i : ℕ) :
    {n | blockIndex n = i} = range fun k : Fin (i + 1) ↦ blockEquiv.symm ⟨i, k⟩ := by
  refine Subset.antisymm ?_ ?_
  · intro n hn
    change (blockEquiv n).1 = i at hn
    subst i
    exact ⟨(blockEquiv n).2, blockEquiv.symm_apply_apply n⟩
  rintro _ ⟨k, rfl⟩
  rw [mem_ofPred, blockIndex, Equiv.apply_symm_apply]

/-- Every block is finite. -/
theorem finite_block (i : ℕ) : {n | blockIndex n = i}.Finite := by
  rw [block_eq_range]
  exact finite_range _

/-- The block sizes grow by one at each step. -/
theorem ncard_block (i : ℕ) : {n | blockIndex n = i}.ncard = i + 1 := by
  rw [block_eq_range, ncard_range_of_injective, Nat.card_fin]
  exact blockEquiv.symm.injective.comp sigma_mk_injective

/-- Sets with a uniform finite bound on their block intersections. -/
def occupancy : Set (Set ℕ) :=
  {E | ∃ m : ℕ, ∀ i, (E ∩ {n | blockIndex n = i}).ncard ≤ m}

/-- Bounds pass to subsets and add under unions. -/
theorem occupancy_weakLaw : Triple.WeakLaw occupancy where
  lower := by
    rintro A B h ⟨m, hm⟩
    exact ⟨m, fun i ↦ (ncard_le_ncard (inter_subset_inter h Subset.rfl)
      ((finite_block i).inter_of_right B)).trans (hm i)⟩
  union := by
    rintro A B ⟨m, hm⟩ ⟨k, hk⟩
    refine ⟨m + k, fun i ↦ ?_⟩
    rw [union_inter_distrib_right]
    exact (ncard_union_le _ _).trans (Nat.add_le_add (hm i) (hk i))
  finite := fun {A} h ↦ ⟨A.ncard, fun _ ↦ ncard_le_ncard inter_subset_left h⟩

/-- The whole set violates each proposed bound on the block of that index. -/
theorem occupancy_ne_univ : occupancy ≠ univ := by
  intro h
  obtain ⟨m, hm⟩ := show univ ∈ occupancy from h.symm ▸ mem_univ _
  have hle := hm m
  rw [univ_inter, ncard_block] at hle
  exact (Nat.lt_succ_self m).not_ge hle

/-- Every partial selector has bound one. -/
theorem mem_occupancy_of_injOn {A : Set ℕ} (h : InjOn blockIndex A) : A ∈ occupancy := by
  refine ⟨1, fun i ↦ (ncard_le_one ((finite_block i).inter_of_right A)).mpr ?_⟩
  exact fun _ ha _ hb ↦ h ha.1 hb.1 (ha.2.trans hb.2.symm)

/-- An infinite set meets infinitely many blocks. Pick one of its points in each. -/
theorem occupancy_tall : Tall occupancy := by
  intro A ha
  have hs : SurjOn blockIndex A (blockIndex '' A) := Subset.rfl
  obtain ⟨S, hS, hj, he⟩ := hs.exists_subset_injOn_image_eq
  refine ⟨S, hS, ?_, mem_occupancy_of_injOn hj⟩
  intro hf
  have hi := hf.image blockIndex
  rw [he] at hi
  exact ha ((hi.biUnion (fun i _ ↦ finite_block i)).subset fun n hn ↦
    mem_iUnion₂.mpr ⟨blockIndex n, ⟨n, hn, rfl⟩, rfl⟩)

/-- A violation of a fixed bound persists on the open cylinder fixing the
occupied bits of the offending block. -/
theorem occupancy_fSigma : Control.FSigma (codes occupancy) := by
  refine ⟨fun m ↦ {x | ∀ i, (decode x ∩ {n | blockIndex n = i}).ncard ≤ m}, fun m ↦ ?_, ?_⟩
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    obtain ⟨i, hi⟩ := not_forall.mp hx
    have ho := isOpen_set_pi (s := fun _ : ℕ ↦ ({true} : Set Bool))
      ((finite_block i).inter_of_right (decode x)) fun _ _ ↦ isOpen_discrete _
    refine Filter.mem_of_superset (ho.mem_nhds (x := x) (fun _ hn ↦ hn.1)) ?_
    intro y hy h
    apply hi
    refine (ncard_le_ncard ?_ ((finite_block i).inter_of_right (decode y))).trans (h i)
    exact fun n hn ↦ ⟨hy n hn, hn.2⟩
  ext x
  rw [mem_iUnion]
  rfl

/-- A proper Fσ ideal can contain every selector of a partition into finite blocks. -/
theorem block_ideal :
    ∃ (B : Set (Set ℕ)) (d : ℕ → ℕ), Triple.WeakLaw B ∧ B ≠ univ ∧
      Control.FSigma (codes B) ∧ (∀ i, {n | d n = i}.Finite) ∧
      ∀ A, InjOn d A → A ∈ B :=
  ⟨occupancy, blockIndex, occupancy_weakLaw, occupancy_ne_univ, occupancy_fSigma,
    finite_block, fun _ ↦ mem_occupancy_of_injOn⟩

end TopologyByExample.Alpha.RowGraphs
