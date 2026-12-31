/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Data.Set.Card

/-!
# Anticompact Lindelöf Σ-spaces

If a countable family approximates a compact set from outside, either a
finite intersection is finite or one can build an infinite compact set.
This works with no separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LindelofSigma

variable {X : Type*} [TopologicalSpace X]

/-- Adjoin finite sets to a compact set, with all but finitely many inside
each neighbourhood. The result is still compact. -/
theorem isCompact_union_iUnion {K : Set X} (hk : IsCompact K)
    {F : ℕ → Set X} (hf : ∀ n, (F n).Finite)
    (ht : ∀ U ∈ 𝓝ˢ K, ∀ᶠ n in Filter.atTop, F n ⊆ U) :
    IsCompact (K ∪ ⋃ n, F n) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (subset_union_left.trans hc)
  have hs' := isOpen_biUnion (s := (s : Set ι)) fun i _ ↦ ho i
  obtain ⟨m, hm⟩ := Filter.eventually_atTop.1 (ht _ (hs'.mem_nhdsSet.mpr hs))
  have hfin := (finite_lt_nat m).biUnion (fun n _ ↦ hf n)
  obtain ⟨t, htc⟩ := hfin.isCompact.elim_finite_subcover U ho
    ((iUnion₂_subset fun n _ ↦ (subset_iUnion F n).trans subset_union_right).trans hc)
  have hss : (⋃ i ∈ s, U i) ⊆ ⋃ i ∈ (s ∪ t : Finset ι), U i :=
    iUnion₂_subset fun i hi ↦ subset_iUnion₂_of_subset i (Finset.mem_union_left t hi) Subset.rfl
  refine ⟨s ∪ t, union_subset (hs.trans hss) (iUnion_subset fun n ↦ ?_)⟩
  rcases lt_or_ge n m with hn | hn
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (htc (mem_iUnion₂.mpr ⟨n, hn, hx⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right s hi, hxi⟩
  · exact (hm n hn).trans hss

variable [AnticompactSpace X]

/-- Some finite intersection of members of the approximating family
contains the compact set and is finite. -/
theorem exists_finite_inter {N : Set (Set X)} (hn : N.Countable) {K : Set X}
    (hk : IsCompact K) (hu : ∀ U ∈ 𝓝ˢ K, ∃ V ∈ N, K ⊆ V ∧ V ⊆ U) :
    ∃ s : Finset N, K ⊆ ⋂ V ∈ s, V.val ∧ (⋂ V ∈ s, V.val).Finite := by
  classical
  let A := {V ∈ N | K ⊆ V}
  have : Countable A := hn.mono fun _ hv ↦ hv.1
  obtain ⟨V, hv, hkv, -⟩ := hu univ Filter.univ_mem
  have : Nonempty A := ⟨⟨V, hv, hkv⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat A
  let g : ℕ → N := fun i ↦ ⟨(e i).val, (e i).property.1⟩
  let s (n : ℕ) := (Finset.range n).image g
  by_contra h
  have hi (n : ℕ) : (⋂ V ∈ s n, V.val).Infinite := by
    refine fun hf ↦ h ⟨s n, subset_iInter₂ fun W hw ↦ ?_, hf⟩
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hw
    exact (e i).property.2
  choose F hF hf hcard using fun n ↦ (hi n).exists_subset_ncard_eq n
  have hc : IsCompact (K ∪ ⋃ n, F n) := by
    refine isCompact_union_iUnion hk hf fun U hU ↦ ?_
    obtain ⟨W, hw, hkw, hwu⟩ := hu U hU
    obtain ⟨i, hi⟩ := he ⟨W, hw, hkw⟩
    filter_upwards [Filter.eventually_gt_atTop i] with n hn
    have hmem : g i ∈ s n := Finset.mem_image_of_mem g (Finset.mem_range.mpr hn)
    have hsub : (g i).val ⊆ U := by
      change (e i).val ⊆ U
      rw [hi]
      exact hwu
    exact (hF n).trans ((iInter₂_subset (g i) hmem).trans hsub)
  have hfin := (AnticompactSpace.finite_of_isCompact _ hc).subset subset_union_right
  have hle (n) := ncard_le_ncard (subset_iUnion F n) hfin
  exact (Nat.not_succ_le_self _)
    ((hcard _).symm.trans_le (hle ((⋃ n, F n).ncard + 1)))

/-- An anticompact Lindelöf Σ-space is countable. -/
theorem countable_of_anticompact (h : LindelofSigma X) : Countable X := by
  obtain ⟨N, hn, h⟩ := h
  have : Countable N := hn.to_subtype
  let I (s : Finset N) := ⋂ V ∈ s, V.val
  have hc := (to_countable {s | (I s).Finite}).biUnion fun s hs ↦
    (show (I s).Finite from hs).countable
  refine countable_univ_iff.mp (hc.mono fun x _ ↦ ?_)
  obtain ⟨K, hx, hk, hu⟩ := h x
  obtain ⟨s, hs, hf⟩ := exists_finite_inter hn hk hu
  exact mem_iUnion₂.mpr ⟨s, hf, hs hx⟩

end TopologyByExample.LindelofSigma
