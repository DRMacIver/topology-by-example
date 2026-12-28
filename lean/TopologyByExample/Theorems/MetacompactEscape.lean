/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Tactic.TypeStar

/-!
# Choosing a sequence escaping compact sets

A point-finite refinement lets us avoid all the members of an open cover
that meet earlier terms of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- If the image filter has no cluster point in a metacompact space, a decreasing
sequence of large sets admits a selection eventually leaving each compact set. -/
theorem MetacompactSpace.select_escaping {Z Y : Type*} [TopologicalSpace Y]
    [MetacompactSpace Y] {F : Filter Z} [F.NeBot] {g : Z → Y}
    (h : ¬ ∃ y, ClusterPt y (map g F)) {A : ℕ → Set Z}
    (hd : Antitone A) (ha : ∀ n, A n ∈ F) :
    ∃ a : ℕ → Z, (∀ n, a n ∈ A n) ∧ ∀ K : Set Y, IsCompact K → ∀ᶠ n in atTop, g (a n) ∉ K := by
  classical
  let U := {u : Set Y | IsOpen u ∧ ∀ᶠ z in F, g z ∉ u}
  have hU : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_contra hy
    apply h
    refine ⟨y, clusterPt_iff_frequently.mpr fun s hs hn ↦ hy ?_⟩
    obtain ⟨u, hus, hu, hyu⟩ := mem_nhds_iff.mp hs
    have he : ∀ᶠ z in F, g z ∉ s := hn
    exact mem_sUnion.mpr ⟨u, ⟨hu, he.mono fun z hz hz' ↦ hz (hus hz')⟩, hyu⟩
  obtain ⟨V, ho, hc, hp, href⟩ := MetacompactSpace.pointFinite_refinement U
    (fun _ hu ↦ hu.1) hU
  have miss (x : Z) : ∀ᶠ z in F, ∀ v : V, g x ∈ v.val → g z ∉ v.val := by
    refine (eventually_all_finite (hp (g x))).mpr fun v _ ↦ ?_
    obtain ⟨u, hu, hsub⟩ := href _ v.property
    exact hu.2.mono fun z hz hz' ↦ hz (hsub hz')
  obtain ⟨b, hb, hsep⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Z ↦ p.2 ∈ A p.1)
    (fun p q ↦ p.1 < q.1 ∧ ∀ v : V, g p.2 ∈ v.val → g q.2 ∉ v.val) fun s _ ↦ by
      let i := s.sup Prod.fst + 1
      have hrow : ∀ᶠ z in F, z ∈ A i := ha i
      obtain ⟨z, hz, he⟩ := (hrow.and
        ((eventually_all_finset s).mpr fun p _ ↦ miss p.2)).exists
      exact ⟨(i, z), hz, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), he _ hp⟩⟩
  have hmono : StrictMono fun n ↦ (b n).1 := fun _ _ hlt ↦ (hsep _ _ hlt).1
  refine ⟨fun n ↦ (b n).2, fun n ↦ hd (hmono.id_le n) (hb n), fun K hK ↦ ?_⟩
  have hv (v : V) : ∀ᶠ n in atTop, g (b n).2 ∉ v.val := by
    have hs : {n | g (b n).2 ∈ v.val}.Subsingleton := by
      intro n hn m hm
      rcases lt_trichotomy n m with hlt | rfl | hlt
      · exact ((hsep n m hlt).2 v hn hm).elim
      · rfl
      · exact ((hsep m n hlt).2 v hm hn).elim
    rw [← Nat.cofinite_eq_atTop]
    exact hs.finite.compl_mem_cofinite
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun v : V ↦ v.val)
    (fun v ↦ ho _ v.property) (by rw [iUnion_subtype, ← sUnion_eq_biUnion, hc]; exact subset_univ _)
  filter_upwards [(eventually_all_finset t).mpr fun v _ ↦ hv v] with n hn hmem
  obtain ⟨v, hvt, hnv⟩ := mem_iUnion₂.mp (ht hmem)
  exact hn v hvt hnv

end TopologyByExample
