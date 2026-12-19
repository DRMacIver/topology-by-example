/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Tree

/-!
# Stems and splitting extensions of Miller trees

Starting from the root, the next entry is unique until a node
splits. Such a node must be reached because the root has a splitting
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T s t : ZFSet.{u}}

omit [TransitiveModel M]

/-- Starting at a node comparable with the tree, either it is the
stem or every child remains comparable with the tree. -/
private theorem trunk_child (hT : IsMillerTree M T) (ht : t ∈ T)
    (hc : ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (hn : ¬ MillerSplit T t)
    {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hm : snoc t i ∈ T) :
    ∀ v ∈ T, v ⊆ snoc t i ∨ snoc t i ⊆ v := by
  intro v hv
  by_cases hvt : v ⊆ t
  · exact .inl fun _ hx ↦ subset_snoc _ _ (hvt hx)
  have htv := (hc v hv).resolve_left hvt
  have hne : t ≠ v := fun he ↦ hvt (he ▸ fun _ hx ↦ hx)
  obtain ⟨hd, hs⟩ := exists_snoc_subset_of_ssubset (hT.2.1 ht) (hT.2.1 hv) htv hne
  have hj := finSeqs_apply_mem_omega (hT.2.1 hv) hd
  have hjm := hT.prefix_mem hv (snoc_mem_finSeqs (hT.2.1 ht) hj) hs
  have heq : i = apply v (dom t) := by
    by_contra h
    exact hn (hT.split_of_two ht hi hj h hm hjm)
  exact .inr (heq.symm ▸ hs)

/-- A Miller tree has a stem. -/
theorem IsMillerTree.exists_stem (hT : IsMillerTree M T) : ∃ s, IsMillerStem T s := by
  by_contra h
  have hc (n : ℕ) : ∀ t ∈ T, dom t = zfNat n → ∀ v ∈ T, v ⊆ t ∨ t ⊆ v := by
    induction n with
    | zero =>
      intro t ht hd v _
      refine .inr fun z hz ↦ ?_
      obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 ht)).1 _ hz
      exact (ZFSet.notMem_empty a (hd ▸ mem_dom.mpr ⟨b, hz⟩ : a ∈ zfNat 0)).elim
    | succ n ih =>
      intro t ht hd
      have hf := hT.2.1 ht
      have hn : zfNat n ∈ dom t := by rw [hd]; exact ZFSet.mem_insert _ _
      have hsub : zfNat n ⊆ dom t := (isOrdinal_omega.mem
        (finSeqs_dom_mem_omega hf)).isTransitive _ hn
      have hs := hT.prefix_mem ht (restrict_mem_finSeqs hf hsub (zfNat_mem_omega n))
        (fun _ hp ↦ (mem_restrict.mp hp).1)
      have hcs := ih _ hs (dom_restrict_of_subset hsub)
      have he : snoc (restrict t (zfNat n)) (apply t (zfNat n)) = t := by
        rw [← restrict_succ_eq_snoc hf hn, ← show dom t = insert (zfNat n) (zfNat n) from hd,
          finSeqs_restrict_self hf]
      have hns : ¬ MillerSplit T (restrict t (zfNat n)) :=
        fun hsp ↦ h ⟨_, hs, hcs, hsp⟩
      have hm := trunk_child hT hs hcs hns (finSeqs_apply_mem_omega hf hn) (he.symm ▸ ht)
      rwa [he] at hm
  obtain ⟨s, hs, -, hsp⟩ := hT.exists_split hT.2.2.1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.2.1 hs))
  exact h ⟨s, hs, hc n s hs hn, hsp⟩

/-- Splitting extensions can be found above any prescribed length. -/
theorem IsMillerTree.long_split (hT : IsMillerTree M T) (ht : t ∈ T)
    {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega) :
    ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ N ⊆ dom u := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
  induction n with
  | zero =>
    obtain ⟨u, hu, hs, hsp⟩ := hT.exists_split ht
    exact ⟨u, hu, hs, hsp, ZFSet.empty_subset _⟩
  | succ n ih =>
    obtain ⟨u, hu, hs, hsp, hd⟩ := ih (zfNat_mem_omega n)
    obtain ⟨k, hk, -, hm⟩ := hsp _ ZFSet.omega_zero
    obtain ⟨v, hv, hvu, hvsp⟩ := hT.exists_split hm
    have hle : zfNat (n + 1) ⊆ dom (snoc u k) := by
      rw [dom_snoc (hT.2.1 hu) hk]
      obtain ⟨i, he⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.2.1 hu))
      rw [he] at hd ⊢
      exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hd))
    exact ⟨v, hv, fun _ hx ↦ hvu (subset_snoc _ _ (hs hx)), hvsp,
      fun _ hx ↦ finSeqs_subset_dom_of_subset hvu (hle hx)⟩

end TopologyByExample.Forcing
