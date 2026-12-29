/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedSequence
public import TopologyByExample.Theorems.NetworkPointClosures

/-!
# The tails and singleton layers of a shared sequence

Every basic set is a finite union of singletons and at most one tail.
All the singletons off the shared sequence form a locally finite family.
Singleton closures are finite, so countable metacompactness follows from
the network criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SharedSequence

open Space

variable {I : Type} {full : Bool}

/-- Keep the isolated points together and give each twin its own layer. -/
def rank : Space I full → ℕ
  | pt _ => 0
  | joint _ false => 1
  | joint _ true => 2

instance : SigmaDiscreteSpace (Space I full) := by
  refine ⟨fun n ↦ rank ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨rank x, rfl⟩, fun n ↦ ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain rfl : rank x = n := hx
  cases x with
  | pt s => exact ⟨_, isOpen_pt full s, inter_eq_self_of_subset_left (singleton_subset_iff.mpr rfl)⟩
  | joint s b =>
    refine ⟨_, isOpen_block full s 0, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨joint_mem, rfl⟩)⟩
    rintro (t | ⟨t, c⟩) ⟨hy, he⟩
    · cases b <;> cases (show rank (pt t : Space I full) = rank (joint s _ : Space I full) from he)
    obtain rfl := joint_mem_iff.mp hy
    change rank (joint _ c : Space I full) = rank (joint _ b : Space I full) at he
    cases b <;> cases c <;> first | rfl | cases he

/-- The singleton of the nth shared point occurs in layer n. -/
def level : Space I full → ℕ
  | pt (.inl n) => n
  | _ => 0

/-- Tails of the shared sequence. -/
def tail (I : Type) (full : Bool) (n : ℕ) : Set (Space I full) :=
  {x | ∃ m ≥ n, pt (.inl m) = x}

/-- All private singletons occur in layer zero. There is one tail per layer. -/
def layer (I : Type) (full : Bool) (n : ℕ) : Set (Set (Space I full)) :=
  insert (tail I full n) ((fun x ↦ {x}) '' (level ⁻¹' {n}))

theorem singleton_mem (x : Space I full) : {x} ∈ ⋃ n, layer I full n :=
  mem_iUnion.mpr ⟨level x, Or.inr ⟨x, rfl, rfl⟩⟩

private theorem finite_hits (x : Space I full) (n : ℕ) :
    ∃ U ∈ 𝓝 x, (U ∩ level ⁻¹' ({n} : Set ℕ)).Finite := by
  cases x with
  | pt s => exact ⟨_, (isOpen_pt full s).mem_nhds rfl, (finite_singleton _).inter_of_left _⟩
  | joint s b =>
    refine ⟨_, (isOpen_block full s (n + 1)).mem_nhds joint_mem, (finite_fixed full s).subset ?_⟩
    rintro _ ⟨h | ⟨_, m, hm, rfl⟩, he⟩
    · exact h
    exact False.elim (Nat.ne_of_gt hm (show m = n from he))

theorem locallyFinite_layer (I : Type) (full : Bool) (n : ℕ) :
    LocallyFinite fun b : layer I full n ↦ b.val := by
  intro x
  obtain ⟨V, hv, hf⟩ := finite_hits x n
  have h := (hf.image (fun y ↦ ({y} : Set (Space I full)))).insert (tail I full n)
  refine ⟨V, hv,
    (h.preimage (Subtype.val_injective (p := fun U ↦ U ∈ layer I full n)).injOn).subset ?_⟩
  rintro ⟨U, hU⟩ ⟨y, hy, hx⟩
  rcases hU with rfl | ⟨z, hz, rfl⟩
  · exact Or.inl rfl
  obtain rfl : y = z := hy
  exact Or.inr ⟨y, ⟨hx, hz⟩, rfl⟩

theorem block_union (full : Bool) (s : Index I) (k : ℕ) :
    ∃ A ⊆ ⋃ n, layer I full n, A.Finite ∧ ⋃₀ A = block full s k := by
  let A := (fun x ↦ ({x} : Set (Space I full))) '' fixed full s
  have ha : ⋃₀ A = fixed full s := by ext; simp [A]
  have hs : A ⊆ ⋃ n, layer I full n := image_subset_iff.mpr fun x _ ↦ singleton_mem x
  have hf : A.Finite := (finite_fixed _ _).image _
  by_cases h : attached full s
  · refine ⟨insert (tail I full k) A, insert_subset
      (mem_iUnion.mpr ⟨k, Or.inl rfl⟩) hs, hf.insert _, ?_⟩
    rw [sUnion_insert, ha, union_comm]
    simp only [block, h, true_and, tail]
  exact ⟨A, hs, hf, by simp [ha, block, h]⟩

theorem finite_unions {U : Set (Space I full)} (ho : IsOpen U) {x : Space I full} (hx : x ∈ U) :
    ∃ A ⊆ ⋃ n, layer I full n, A.Finite ∧ IsOpen (⋃₀ A) ∧ x ∈ ⋃₀ A ∧ ⋃₀ A ⊆ U := by
  cases x with
  | pt s =>
    refine ⟨{{pt s}}, singleton_subset_iff.mpr (singleton_mem _), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨isOpen_pt _ _, rfl, singleton_subset_iff.mpr hx⟩
  | joint s b =>
    obtain ⟨k, hk⟩ := ho s b hx
    obtain ⟨A, ha, hf, he⟩ := block_union full s k
    exact ⟨A, ha, hf, he.symm ▸ isOpen_block full s k, he.symm ▸ joint_mem, he.symm ▸ hk⟩

instance : SigmaLocallyFiniteKNetwork (Space I full) := by
  refine ⟨layer I full, ?_, locallyFinite_layer I full⟩
  intro K hk U ho hku
  choose A ha hf hop hm hs using fun x : K ↦ finite_unions ho (hku x.property)
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover (fun x : K ↦ ⋃₀ A x) hop
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
  refine ⟨⋃ x ∈ F, A x, iUnion₂_subset fun x _ ↦ ha x,
    F.finite_toSet.biUnion fun x _ ↦ hf x, ?_⟩
  rw [sUnion_iUnion]
  simp only [sUnion_iUnion]
  exact ⟨hF, iUnion₂_subset fun x _ ↦ hs x⟩

/-- Every point has at most two indices for which it can be the other point. -/
private theorem finite_other (t : Index I) : {s | other s = t}.Finite := by
  rcases t with n | ⟨i, b⟩
  · refine (finite_singleton (Sum.inl (n - 1) : Index I)).subset ?_
    rintro (m | ⟨_, _⟩) h
    · have hm : m + 1 = n := Sum.inl.inj h
      rw [← hm, Nat.add_sub_cancel]
      exact rfl
    cases h
  refine (finite_range (fun c ↦ (Sum.inr (i, c) : Index I))).subset ?_
  rintro (n | ⟨j, c⟩) h
  · cases h
  obtain rfl : j = i := (Prod.mk.inj (Sum.inr.inj h)).1
  exact mem_range_self c

private theorem finite_joint_indices (x : Space I full) : {s | x ∈ fixed full s}.Finite := by
  cases x with
  | pt t =>
    refine ((finite_other t).insert t).subset ?_
    rintro s ((h | h) | ⟨_, h⟩)
    · exact Or.inl (pt.inj h).symm
    · exact Or.inr (pt.inj h).symm
    cases h
  | joint t b =>
    refine (finite_singleton t).subset ?_
    rintro s ((h | h) | ⟨_, h⟩)
    · cases h
    · cases h
    exact (joint.inj h).1

/-- A specialization at a joint must already come from the finite part of its blocks. -/
theorem mem_fixed_of_specializes {x : Space I full} {s : Index I} {b : Bool}
    (h : x ⤳ joint s b) : x ∈ fixed full s := by
  rcases h.mem_open (isOpen_block full s (level x + 1)) joint_mem with hx | ⟨_, m, hm, rfl⟩
  · exact hx
  exact (Nat.not_succ_le_self m hm).elim

theorem finite_closure_singleton (x : Space I full) : (closure {x}).Finite := by
  refine (((finite_joint_indices x).biUnion
    (fun s _ ↦ finite_range (joint s : Bool → Space I full))).insert x).subset ?_
  intro y hy
  have h := specializes_iff_mem_closure.mpr hy
  cases y with
  | pt t => exact Or.inl (show x = pt t from h.mem_open (isOpen_pt _ _) rfl).symm
  | joint s b =>
    exact Or.inr (mem_iUnion₂.mpr ⟨s, mem_fixed_of_specializes h, mem_range_self b⟩)

instance : CountablyMetacompactSpace (Space I full) := by
  have : SigmaLocallyFiniteNetwork (Space I full) := SigmaLocallyFiniteKNetwork.network
  exact SigmaDiscreteSpace.countablyMetacompact_iff.mpr
    fun x ↦ (finite_closure_singleton x).isCompact

end TopologyByExample.SharedSequence
