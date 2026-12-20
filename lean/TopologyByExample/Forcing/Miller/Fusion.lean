/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Limit

/-!
# Fusion of Miller trees

Every node eventually lies in the bounded square. Its first splitting
extension then remains protected and retains arbitrarily high children.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {s t u k n : ZFSet.{u}}

namespace MillerChain

theorem child_limit (h : MillerChain M s) (hn : n ∈ ZFSet.omega)
    (hu : MillerProtected n (apply s n) u) (hk : k ∈ ZFSet.omega)
    (hr : MillerReserved n (apply s n) u k) : snoc u k ∈ millerLimit s := by
  apply h.mem_limit
  intro m hm
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn) with hmn | rfl | hnm
  · exact (h.step hm hn ((isOrdinal_omega.mem hn).isTransitive _ hmn)).subset hr.child
  · exact hr.child
  have hl := h.step hn hm ((isOrdinal_omega.mem hm).isTransitive _ hnm)
  exact (hl.2 u hu.mem hu).2 k hk hr

theorem split_limit (h : MillerChain M s) (hn : n ∈ ZFSet.omega)
    (hu : MillerProtected n (apply s n) u) : MillerSplit (millerLimit s) u := by
  intro N hN
  have hN' := ZFSet.omega_succ hN
  have hm := union_mem_of_isOrdinal isOrdinal_omega hn (ZFSet.omega_succ hN')
  have hnm : n ⊆ n ∪ insert (insert N N) (insert N N) :=
    fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have hv := ((h.step hn hm hnm).protect hu).mono hnm
  obtain ⟨k, hk, hnext⟩ := hv.split.next hN'
  exact ⟨k, hk, hnext.1 (ZFSet.mem_insert _ _), h.child_limit hm hv hk
    ⟨insert N N, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), hnext⟩⟩

theorem prefix_mem (h : MillerChain M s) (ht : t ∈ millerLimit s)
    (hu : u ∈ finSeqs ZFSet.omega) (hut : u ⊆ t) : u ∈ millerLimit s :=
  h.mem_limit fun _ hn ↦ (h.tree hn).prefix_mem (h.limit_subset hn ht) hu hut

theorem limit_tree (h : MillerChain M s) (hs : s ∈ M) : IsMillerTree M (millerLimit s) := by
  refine ⟨millerLimit_mem hs, ZFSet.sep_subset, h.mem_limit (fun _ hn ↦ (h.tree hn).2.2.1),
    fun _ ht _ hu ↦ h.prefix_mem ht hu, ?_, ?_⟩
  · intro t ht
    obtain ⟨n, hn, hb⟩ := exists_millerBounded (ZFSet.mem_sep.mp ht).1
    have hm := h.limit_subset hn ht
    obtain ⟨u, hu⟩ := (h.tree hn).firstSplit hm
    have hsp := h.split_limit hn (show MillerProtected n (apply s n) u from ⟨t, hm, hb, hu⟩)
    obtain ⟨k, -, -, hk⟩ := hsp _ ZFSet.omega_zero
    exact ⟨u, h.prefix_mem hk ((h.tree hn).2.1 hu.2.1) (subset_snoc _ _), hu.1, hsp⟩
  intro t ht i hi j hj hne hti htj
  obtain ⟨n, hn, hb⟩ := exists_millerBounded (ZFSet.mem_sep.mp ht).1
  have hm := h.limit_subset hn ht
  exact h.split_limit hn (hb.protected hm ((h.tree hn).split_of_two hm hi hj hne
    (h.limit_subset hn hti) (h.limit_subset hn htj)))

theorem limit_le (h : MillerChain M s) (hs : s ∈ M) (hn : n ∈ ZFSet.omega) :
    MillerLeAt M n (millerLimit s) (apply s n) :=
  ⟨millerPoset_le_iff.mpr ⟨h.limit_tree hs, h.tree hn, h.limit_subset hn⟩,
    fun _ _ hu ↦ ⟨h.split_limit hn hu, fun _ hk ↦ h.child_limit hn hu hk⟩⟩

end MillerChain

/-- Every internal fusion sequence has a simultaneous lower bound
in the appropriate fusion order at each index. -/
theorem miller_fusion (hs : s ∈ M) (hf : ZFSet.IsFunc ZFSet.omega (millerP M) s)
    (hd : ∀ n ∈ ZFSet.omega, MillerLeAt M n (apply s (insert n n)) (apply s n)) :
    ∃ T ∈ millerP M, ∀ n ∈ ZFSet.omega, MillerLeAt M n T (apply s n) :=
  let h : MillerChain M s := ⟨hf, hd⟩
  ⟨_, mem_millerP.mpr (h.limit_tree hs), fun _ hn ↦ h.limit_le hs hn⟩

end TopologyByExample.Forcing
