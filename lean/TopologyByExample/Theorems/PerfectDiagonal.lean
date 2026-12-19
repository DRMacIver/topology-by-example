/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNetworkTests
public import TopologyByExample.Theorems.SeparationMore

/-!
# Closed networks from the diagonal

A Gδ diagonal in a Lindelöf space gives countably many open sets separating
ordered pairs of points. If the open sets are Fσ we can separate by closed
sets instead. Finite intersections then give a network on compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GDeltaSpace

variable {X : Type*} [TopologicalSpace X] [GDeltaSpace X]

/-- Separate ordered pairs by countably many closed sets. -/
theorem closed_separating [LindelofSpace X] (hd : IsGδ (diagonal X)) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ b ∈ B, IsClosed b) ∧
      ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b := by
  obtain ⟨W, hw, e⟩ := hd.eq_iInter_nat
  have hbox (n : ℕ) (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ×ˢ U ⊆ W n := by
    have h : (x, x) ∈ W n := mem_iInter.mp (e ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨u, hu, v, hv, hsub⟩ := mem_nhds_prod_iff.mp ((hw n).mem_nhds h)
    refine ⟨interior (u ∩ v), isOpen_interior, mem_interior_iff_mem_nhds.mpr (inter_mem hu hv), ?_⟩
    exact (Set.prod_mono (interior_subset.trans inter_subset_left)
      (interior_subset.trans inter_subset_right)).trans hsub
  choose U ho hx hu using hbox
  choose s hs hc using fun n ↦ isLindelof_univ.elim_countable_subcover (U n) (ho n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx n x⟩)
  choose F hf he using fun n x ↦ (out (ho n x).isClosed_compl).eq_iInter_nat
  let C (n : ℕ) (x : X) (m : ℕ) := (F n x m)ᶜ
  have huC (n : ℕ) (x : X) : U n x = ⋃ m, C n x m := by
    rw [← compl_compl (U n x), he, compl_iInter]
  refine ⟨⋃ n, ⋃ x ∈ s n, range (C n x), countable_iUnion fun n ↦
    (hs n).biUnion fun x _ ↦ countable_range _, ?_, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    obtain ⟨x, _, m, rfl⟩ := mem_iUnion₂.mp hn
    exact (hf n x m).isClosed_compl
  intro x y hne
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬ ∀ n, (x, y) ∈ W n from
    fun h ↦ hne (show (x, y) ∈ diagonal X by rw [e]; exact mem_iInter.mpr h))
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hc n (mem_univ x))
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((huC n z) ▸ hxz : x ∈ ⋃ m, C n z m)
  refine ⟨C n z m, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨z, hz, mem_range_self m⟩⟩,
    hm, fun hy ↦ hn (hu n z ⟨hxz, ?_⟩)⟩
  rw [huC]
  exact mem_iUnion.mpr ⟨m, hy⟩

/-- Intersect finitely many separating closed sets with a compact covering. -/
theorem network_of_sigmaCompact_diagonal [SigmaCompactSpace X] (hd : IsGδ (diagonal X)) :
    CountableNetwork X := by
  classical
  obtain ⟨B, hb, hc, he⟩ := closed_separating hd
  have : Countable B := hb
  let N (i : ℕ × Finset B) := compactCovering X i.1 ∩ ⋂ b ∈ i.2, (b : Set X)
  refine ⟨range N, countable_range _, fun x U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp (iUnion_compactCovering X) x
  let I := {b : B // x ∈ b.val}
  have hcov : compactCovering X n ∩ Uᶜ ⊆ ⋃ i : I, i.val.valᶜ := by
    intro y hy
    obtain ⟨b, hb', hxb, hyb⟩ := he x y (fun h ↦ hy.2 (h ▸ hx))
    exact mem_iUnion.mpr ⟨⟨⟨b, hb'⟩, hxb⟩, hyb⟩
  obtain ⟨t, ht⟩ := ((isCompact_compactCovering X n).inter_right hu.isClosed_compl
    ).elim_finite_subcover _ (fun i : I ↦ (hc _ i.val.property).isOpen_compl) hcov
  let s := t.image (fun i : I ↦ i.val)
  refine ⟨N (n, s), mem_range_self _, ⟨hn, mem_iInter₂.mpr ?_⟩, fun y hy ↦ ?_⟩
  · intro b h
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp h
    exact i.property
  by_contra h
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht ⟨hy.1, h⟩)
  exact hyi (mem_iInter₂.mp hy.2 i.val (Finset.mem_image_of_mem _ hi))

/-- The compact tests for tightness only require a network on each compact set. -/
theorem countablyTight_of_k1_diagonal [CompactlyCoherentSpace X] (hd : IsGδ (diagonal X)) :
    CountablyTightSpace X := by
  apply countablyTight_of_compact_tests
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : GDeltaSpace K := of_isInducing (f := ((↑) : K → X)) IsInducing.subtypeVal
  have hdK : IsGδ (diagonal K) := by
    have h : diagonal K = (fun z : K × K ↦ (z.1.val, z.2.val)) ⁻¹' diagonal X := by
      ext z
      exact ⟨fun he ↦ congrArg Subtype.val he, fun he ↦ Subtype.ext he⟩
    rw [h]
    exact hd.preimage (by fun_prop)
  have := network_of_sigmaCompact_diagonal hdK
  have := CountableNetwork.hereditarilySeparable (X := K)
  exact CompactHausdorff.hereditarilySeparable_countablyTight

end TopologyByExample.GDeltaSpace
