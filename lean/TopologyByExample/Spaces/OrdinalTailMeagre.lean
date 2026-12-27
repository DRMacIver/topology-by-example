/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailJumps

/-!
# Arbitrarily many jumps in each nonempty open set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

omit [Uncountable I] in
theorem preserve (x : Space I) : {y : Space I | jumps x.val ⊆ jumps y.val} ∈ 𝓝 x := by
  have h : (⋂ i ∈ jumps x.val, {y : Space I | i ∈ jumps y.val}) ∈ 𝓝 x :=
    (Filter.biInter_mem (finite_jumps x)).mpr (fun i hi ↦ (open_jump i).mem_nhds hi)
  exact mem_of_superset h fun y hy i hi ↦ mem_iInter₂.mp hy i hi

omit [WellFoundedLT I] in
theorem fresh {K : Set (WithTop I)} (hk : K.Countable) :
    ∃ i : active I, addr i ∉ K := by
  by_contra! h
  have he := mk_le_of_injective (show Function.Injective (fun i ↦ (⟨addr i, h i⟩ : K))
    from fun _ _ he ↦ addr_injective (congrArg Subtype.val he))
  exact (aleph0_lt_mk (α := I)).not_ge
    ((active_card I).symm.trans_le (he.trans hk.le_aleph0))

omit [Uncountable I] in
theorem flipped {K : Set (WithTop I)} {i : active I} (hi : addr i ∉ K) (x : Space I) :
    x * single i ∈ box x K := by
  intro t ht
  have hn : t ≠ addr i := fun he ↦ hi (he ▸ ht)
  change t ∈ x.val ∆ {addr i} ↔ _
  simp [mem_symmDiff, hn]

theorem increase (x : Space I) {U : Set (Space I)} (hu : U ∈ 𝓝 x) :
    ∃ y ∈ U, (jumps x.val).ncard < (jumps y.val).ncard := by
  obtain ⟨K, hk, hs⟩ := basic (inter_mem hu (preserve x))
  obtain ⟨i, hi⟩ := fresh (hk.union ((finite_jumps x).countable.image addr))
  have he := hs (flipped (show addr i ∉ K from fun h ↦ hi (Or.inl h)) x)
  have hn : i ∉ jumps x.val := fun h ↦ hi (Or.inr (mem_image_of_mem _ h))
  exact ⟨_, he.1, ncard_lt_ncard ⟨he.2, fun h ↦ hn (h (next_jump hn))⟩ (finite_jumps _)⟩

theorem many (n : ℕ) :
    IsOpen {x : Space I | n ≤ (jumps x.val).ncard} ∧
      Dense {x : Space I | n ≤ (jumps x.val).ncard} := by
  constructor
  · exact isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset (preserve x) fun y hy ↦
      Nat.le_trans hx (ncard_le_ncard hy (finite_jumps y))
  induction n with
  | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
  | succ n ih =>
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨y, hy, he⟩ := mem_closure_iff.mp (ih x) U hu hx
    obtain ⟨z, hz, hn⟩ := increase y (hu.mem_nhds hy)
    exact ⟨z, hz, Nat.succ_le_of_lt (Nat.lt_of_le_of_lt he hn)⟩

theorem not_baire : ¬BaireSpace (Space I) := by
  intro h
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ (many (I := I) n).1)
    (fun n ↦ (many n).2)).nonempty
  exact (Nat.lt_succ_self (jumps x.val).ncard).not_ge (mem_iInter.mp hx _)

end TopologyByExample.OrdinalTail
