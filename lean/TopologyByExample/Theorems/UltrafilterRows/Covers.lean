/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Closure
public import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Refining countable covers by clopen partitions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open scoped Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [SecondCountableTopology Y]
  {e : X → Y}

namespace CommonClosure

/-- Pull back clopens from the coordinate space. The uncovered part is
countable, so a countable family of clopens suffices there too. -/
theorem clopen_cover (h : CommonClosure e) (hi : Function.Injective e)
    (he : Continuous e) (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hc : ⋃ n, U n = univ) :
    ∃ S : Set (Set X), S.Countable ∧ ⋃₀ S = univ ∧
      ∀ V ∈ S, IsClopen V ∧ ∃ n, V ⊆ U n := by
  let W (n : ℕ) := (closure (e '' (U n)ᶜ))ᶜ
  let P := {V : Set Y | IsClopen V ∧ ∃ n, V ⊆ W n}
  obtain ⟨T, ht, hs, ht'⟩ := isOpen_sUnion_countable P fun _ hv ↦ hv.1.isOpen
  let D := (e ⁻¹' ⋃₀ T)ᶜ
  have hd : D.Countable := by
    have hf := h.residual hi (fun n ↦ (U n)ᶜ) (fun n ↦ (ho n).isClosed_compl)
      (by rw [← compl_iUnion, hc, compl_univ])
    refine (hf.preimage hi).mono ?_
    intro x hx
    change e x ∈ ⋂ n, closure (e '' (U n)ᶜ)
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hn
    have hob : IsOpen (W n) := isClosed_closure.isOpen_compl
    obtain ⟨V, ⟨hv, hvx⟩, hvw⟩ := (nhds_basis_isClopen (e x)).mem_iff.mp
      (hob.mem_nhds (show e x ∈ W n from hn))
    apply hx
    change e x ∈ ⋃₀ T
    rw [ht']
    exact mem_sUnion.mpr ⟨V, ⟨hv, n, hvw⟩, hvx⟩
  have patch (x : X) : ∃ V : Set X, x ∈ V ∧ IsClopen V ∧ ∃ n, V ⊆ U n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, U n by rw [hc]; trivial)
    obtain ⟨V, ⟨hv, hx⟩, hs⟩ := (nhds_basis_isClopen x).mem_iff.mp ((ho n).mem_nhds hn)
    exact ⟨V, hx, hv, n, hs⟩
  choose V hv hv' using patch
  refine ⟨Set.preimage e '' T ∪ V '' D, (ht.image _).union (hd.image _), ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ D
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hx), hv x⟩
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp (show e x ∈ ⋃₀ T from by_contra hx)
    exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ ha), hxa⟩
  · rintro _ (⟨A, ha, rfl⟩ | ⟨x, _, rfl⟩)
    · obtain ⟨hA, n, hn⟩ := hs ha
      refine ⟨hA.preimage he, n, fun x hx ↦ ?_⟩
      by_contra hnot
      exact hn hx (subset_closure (mem_image_of_mem _ hnot))
    · exact hv' x

/-- Assign a point to the first member of the clopen refinement
containing it. -/
theorem partition (h : CommonClosure e) (hi : Function.Injective e)
    (he : Continuous e) (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hc : ⋃ n, U n = univ) :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ ⋃ n, V n = univ ∧
      Pairwise (Disjoint on V) ∧ ∀ n, ∃ i, V n ⊆ U i := by
  obtain ⟨S, hs, hcov, href⟩ := h.clopen_cover hi he U ho hc
  obtain ⟨W, hw⟩ := (hs.insert ∅).exists_eq_range (insert_nonempty _ _)
  have prop (n : ℕ) : IsClopen (W n) ∧ ∃ i, W n ⊆ U i := by
    have hmem : W n ∈ insert (∅ : Set X) S := by rw [hw]; exact mem_range_self _
    rcases mem_insert_iff.mp hmem with hn | hn
    · exact ⟨hn.symm ▸ isClopen_empty, 0, hn.symm ▸ empty_subset _⟩
    exact href _ hn
  refine ⟨disjointed W, ConnectedCuts.disjointed_clopen (fun n ↦ (prop n).1),
    ?_, disjoint_disjointed W, fun n ↦ ?_⟩
  · rw [iUnion_disjointed, ← sUnion_range, ← hw, sUnion_insert, empty_union, hcov]
  · obtain ⟨i, hi⟩ := (prop n).2
    exact ⟨i, (disjointed_subset W n).trans hi⟩

end CommonClosure

end

end TopologyByExample.UltrafilterRows
