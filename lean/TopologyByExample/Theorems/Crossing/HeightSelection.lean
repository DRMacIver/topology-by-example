/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Separation.Regular

/-!
# Choosing heights over a compact parameter space

An open subset of a product projecting onto a compact base contains a closed
subset whose interior still projects onto the base. Iterating this gives a
compact relation inside a Gδ with dense vertical sections. Multiple heights
at one parameter are allowed, so the base can have arbitrary dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Crossing

variable {P H : Type*} [TopologicalSpace P] [CompactSpace P] [T2Space P]
  [TopologicalSpace H] [CompactSpace H] [T2Space H]

private theorem exists_closed_with_full_interior_projection {U : Set (P × H)} (ho : IsOpen U)
    (hu : ∀ p, ∃ r, (p, r) ∈ U) :
    ∃ K : Set (P × H), IsClosed K ∧ (∀ p, ∃ r, (p, r) ∈ interior K) ∧ K ⊆ U := by
  choose r hr using hu
  choose F hF hc hsub using fun p ↦ exists_mem_nhds_isClosed_subset (ho.mem_nhds (hr p))
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun p ↦ Prod.fst '' interior (F p)) (fun _ ↦ isOpenMap_fst _ isOpen_interior)
    (fun p _ ↦ mem_iUnion.mpr ⟨p, (p, r p), mem_interior_iff_mem_nhds.mpr (hF p), rfl⟩)
  refine ⟨⋃ p ∈ s, F p, isClosed_biUnion_finset (fun p _ ↦ hc p), ?_,
    iUnion₂_subset (fun p _ ↦ hsub p)⟩
  intro p
  obtain ⟨q, hq, ⟨z, t⟩, ht, rfl⟩ := mem_iUnion₂.mp (hs (mem_univ p))
  exact ⟨t, interior_mono (subset_iUnion₂_of_subset q hq Subset.rfl) ht⟩

/-- A Gδ in a product of compact Hausdorff spaces with dense vertical sections
contains a compact subset still projecting onto the entire base. -/
theorem exists_compact_of_dense_sections [Nonempty H] {G : Set (P × H)} (hg : IsGδ G)
    (hd : ∀ p, Dense {r | (p, r) ∈ G}) :
    ∃ K : Set (P × H), IsCompact K ∧ (∀ p, ∃ r, (p, r) ∈ K) ∧ K ⊆ G := by
  classical
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  let Q := {K : Set (P × H) // IsClosed K ∧ ∀ p, ∃ r, (p, r) ∈ interior K}
  have step (n : ℕ) (K : Q) : ∃ L : Q, L.val ⊆ K.val ∩ U n := by
    have hit (p : P) : ∃ r, (p, r) ∈ interior K.val ∩ U n := by
      have op : IsOpen {r | (p, r) ∈ interior K.val} :=
        isOpen_interior.preimage (continuous_const.prodMk continuous_id)
      obtain ⟨r, hr, hrG⟩ := (hd p).inter_open_nonempty _ op (K.property.2 p)
      exact ⟨r, hr, iInter_subset U n (he ▸ show (p, r) ∈ G from hrG)⟩
    obtain ⟨L, hL, hfull, hsub⟩ :=
      exists_closed_with_full_interior_projection (isOpen_interior.inter (ho n)) hit
    exact ⟨⟨L, hL, hfull⟩, hsub.trans (inter_subset_inter_left _ interior_subset)⟩
  choose advance hnext using step
  let K : ℕ → Q := Nat.rec ⟨univ, isClosed_univ, by simp⟩ advance
  have hstep (n : ℕ) : (K (n + 1)).val ⊆ (K n).val ∩ U n := hnext n (K n)
  refine ⟨⋂ n, (K n).val, (isClosed_iInter (fun n ↦ (K n).property.1)).isCompact, ?_, ?_⟩
  · intro p
    let T (n : ℕ) := (fun r ↦ (p, r)) ⁻¹' (K n).val
    have hc (n : ℕ) : IsClosed (T n) :=
      (K n).property.1.preimage (continuous_const.prodMk continuous_id)
    have hn (n : ℕ) : (T n).Nonempty := by
      obtain ⟨r, hr⟩ := (K n).property.2 p
      exact ⟨r, interior_subset (s := (K n).val) hr⟩
    obtain ⟨r, hr⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
      (fun n _ h ↦ (hstep n h).1) hn (hc 0).isCompact hc
    exact ⟨r, mem_iInter.mpr fun n ↦ mem_iInter.mp hr n⟩
  · rw [he]
    exact subset_iInter fun n _ h ↦ (hstep n (mem_iInter.mp h (n + 1))).2

/-- Avoid a countable union of closed sets of forbidden heights with countable
vertical sections. The resulting compact relation has a height over every point. -/
theorem exists_avoiding_graph {D : Set (P × unitInterval)} (hd : IsGδ Dᶜ)
    (hc : ∀ y, {r | (y, r) ∈ D}.Countable) :
    ∃ K : Set (P × unitInterval), IsCompact K ∧ (∀ y, ∃ r, (y, r) ∈ K) ∧ Disjoint K D := by
  have h (y : P) : Dense {r | (y, r) ∈ Dᶜ} := by
    have hsing (r : unitInterval) : Dense ({r}ᶜ : Set unitInterval) := by
      refine dense_compl_singleton_iff_not_open.mpr fun hr ↦ ?_
      exact singleton_ne_univ r (IsClopen.eq_univ ⟨isClosed_singleton, hr⟩ (singleton_nonempty _))
    have hh := dense_biInter_of_isOpen (f := fun r ↦ ({r}ᶜ : Set unitInterval))
      (fun _ _ ↦ isClosed_singleton.isOpen_compl) (hc y) (fun r _ ↦ hsing r)
    apply hh.mono
    intro r hr he
    have : r ∈ ({r}ᶜ : Set unitInterval) := mem_iInter.mp (mem_iInter.mp hr r) he
    exact this rfl
  obtain ⟨K, hK, hit, hsub⟩ := exists_compact_of_dense_sections hd h
  exact ⟨K, hK, hit, disjoint_left.mpr (fun _ hk ↦ hsub hk)⟩

end TopologyByExample.Crossing
