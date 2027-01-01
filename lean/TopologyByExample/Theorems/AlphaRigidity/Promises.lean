/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Compression

/-!
# Reserving labelled rows during the first-gap construction

Each promise is a set required to be orthogonal to the final traces.
An invariant on finite unions of promises reserves infinitely many points
of some late row over each nonempty open set of labels. If every finite
block of a disjoint sequence is safe, some infinite block is safe. The
almost disjoint family of branches gives continuum many candidates and
each test can rule out at most one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises

open Ellentuck PsiPartitions

/-- A vertical row in the matrix of isolated points. -/
def row (m : ℕ) := range (Nat.pair m)

/-- Every row carries the same dense labelling by Cantor space. -/
def label (p : ℕ) := (FullTree.repr (Nat.unpair p).2).1

/-- Every nonempty open set receives infinitely many labels on each row,
counting multiplicities. -/
theorem infinite_row {U : Set Bits} (ho : IsOpen U) (hu : U.Nonempty) (m : ℕ) :
    (row m ∩ label ⁻¹' U).Infinite := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    ((PrefixIntervals.label_limit x).eventually (ho.mem_nhds hx))
  let f (j : ℕ) := Nat.pair m (prefixCode x (N + j))
  have hi : Injective f := fun _ _ h ↦
    Nat.add_left_cancel (prefixCode_length (Nat.pair_eq_pair.mp h).2)
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨j, rfl⟩
  refine ⟨mem_range_self _, ?_⟩
  simp only [mem_preimage, label, f, Nat.unpair_pair]
  exact hn (N + j) (Nat.le_add_right _ _)

variable {I : Type} {P : I → Set ℕ} {C : Set ℕ}

/-- The union over a block of indices. -/
def block {J : Type} (s : J → Set ℕ) (H : Set J) := ⋃ j ∈ H, s j

/-- A row of remaining points over the open set U, after removing a new
promise C and the finitely many old promises indexed by J. -/
def residual (P : I → Set ℕ) (C : Set ℕ) (U : Set Bits) (J : Finset I) (m : ℕ) :=
  (row m ∩ label ⁻¹' U) \ (C ∪ block P J)

/-- After any finite list of exclusions, every nonempty open set of labels
is still hit infinitely often on arbitrarily late rows. -/
def Rich (P : I → Set ℕ) (C : Set ℕ) : Prop :=
  ∀ U, IsOpen U → U.Nonempty → ∀ (J : Finset I) (k : ℕ),
    ∃ m ≥ k, (residual P C U J m).Infinite

/-- Smaller promises leave more points. -/
theorem Rich.mono (hr : Rich P C) {D : Set ℕ} (h : D ⊆ C) : Rich P D := by
  intro U ho hu J k
  obtain ⟨m, hm, hR⟩ := hr U ho hu J k
  exact ⟨m, hm, hR.mono (sdiff_subset_sdiff Subset.rfl (union_subset_union_left _ h))⟩

private theorem tests_lt {B : Type} [Countable B] (hi : #I < 𝔠) :
    #(B × Finset I × ℕ) < 𝔠 := by
  have hf : #(Finset I) < 𝔠 := by
    cases finite_or_infinite I with
    | inl h => exact (mk_le_aleph0 (α := Finset I)).trans_lt aleph0_lt_continuum
    | inr h => rwa [mk_finset_of_infinite]
  rw [mk_prod, mk_prod, mk_nat, lift_id, lift_id, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_le_continuum
    ((show #B ≤ ℵ₀ from mk_le_aleph0).trans_lt aleph0_lt_continuum)
    (mul_lt_of_lt aleph0_le_continuum hf aleph0_lt_continuum)

variable {s : ℕ → Set ℕ}

private theorem block_inter (hd : Pairwise (Disjoint on s)) (H K : Set ℕ) :
    block s H ∩ block s K ⊆ block s (H ∩ K) := by
  rintro z ⟨hz, hz'⟩
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp hz'
  have he : i = j := by_contra fun h ↦ disjoint_left.mp (hd h) hzi hzj
  exact mem_iUnion₂.mpr ⟨i, ⟨hi, he.symm ▸ hj⟩, hzi⟩

/-- If each finite block can be added without breaking the invariant then
some infinite block can be added. -/
theorem exists_rich_block (hi : #I < 𝔠) (hd : Pairwise (Disjoint on s))
    (h : ∀ H : Set ℕ, H.Finite → Rich P (block s H)) :
    ∃ H : Set ℕ, H.Infinite ∧ Rich P (block s H) := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Bits
  have : Countable B := hc
  let Bad (x : Bits) (t : B × Finset I × ℕ) :=
    t.1.val.Nonempty ∧ ∀ m ≥ t.2.2,
      (residual P (block s (branch x).val) t.1.val t.2.1 m).Finite
  by_contra hn
  have bad (x : Bits) : ∃ t, Bad x t := by
    have hr : ¬ Rich P (block s (branch x).val) :=
      fun h' ↦ hn ⟨_, (branch x).property, h'⟩
    unfold Rich at hr
    push Not at hr
    obtain ⟨U, ho, ⟨z, hz⟩, J, k, hk⟩ := hr
    obtain ⟨V, hv, hz', hV⟩ := hb.exists_subset_of_mem_open hz ho
    exact ⟨(⟨V, hv⟩, J, k), ⟨z, hz'⟩, fun m hm ↦ (hk m hm).subset
      (sdiff_subset_sdiff (inter_subset_inter Subset.rfl (preimage_mono hV)) Subset.rfl)⟩
  choose t ht using bad
  have ht' : Injective t := by
    intro x y he
    by_contra hxy
    obtain ⟨m, hm, hR⟩ := h _ (finite_inter_branch hxy) _ (hb.isOpen (t x).1.property)
      (ht x).1 (t x).2.1 (t x).2.2
    have hty := ht y
    rw [← he] at hty
    refine hR ((((ht x).2 m hm).union (hty.2 m hm)).subset ?_)
    rintro z ⟨hz, hnz⟩
    have hp : z ∉ block P (t x).2.1 := fun hz' ↦ hnz (.inr hz')
    by_cases hx : z ∈ block s (branch x).val
    · exact .inr ⟨hz, fun hy ↦ hnz (.inl (block_inter hd _ _ ⟨hx, hy.resolve_right hp⟩))⟩
    exact .inl ⟨hz, fun hz' ↦ hx (hz'.resolve_right hp)⟩
  have hs := (mk_le_of_injective ht').trans_lt (tests_lt hi)
  exact hs.ne (by simpa only [mk_univ] using cardinality_fullTree)

end TopologyByExample.Alpha.BranchPromises
