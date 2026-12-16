/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NagataSmirnov

/-!
# Pseudometrization by a σ-locally finite k-network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NetworkMetric

variable {X : Type*} [TopologicalSpace X]

private def hits (A : Set (Set X)) (S : Set X) := {a ∈ A | (a ∩ S).Nonempty}

private def levels (B : ℕ → Set (Set X)) (n : ℕ) :=
  ⋃ i ≤ n, closure '' B i

private theorem local_hits {B : ℕ → Set (Set X)}
    (hf : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))) (n : ℕ) (x : X) :
    ∃ S ∈ 𝓝 x, (hits (levels B n) S).Finite := by
  choose U hu hfu using fun i ↦ (hf i).closure x
  refine ⟨⋂ i ∈ Iic n, U i, (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hu i, ?_⟩
  refine ((finite_Iic n).biUnion fun i _ ↦
    (hfu i).image (fun b : B i ↦ closure (b : Set X))).subset ?_
  rintro a ⟨ha, y, hy, hys⟩
  obtain ⟨i, hi, b, hb, rfl⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨i, hi, ⟨b, hb⟩, ⟨y, hy, mem_iInter₂.mp hys i hi⟩, rfl⟩

private theorem near [RegularSpace X] [FirstCountableTopology X]
    {B : ℕ → Set (Set X)} (h : IsKNetwork (⋃ n, B n)) (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ n, ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} ∈ 𝓝 x := by
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have pick (n : ℕ) : ∃ y ∈ V n ∩ interior K,
      y ∉ ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} := by
    by_contra! he
    exact hn n (mem_of_superset (inter_mem (hv.mem n) (interior_mem_nhds.mpr hk))
      (fun y hy ↦ he y hy))
  choose y hy he using pick
  have ht := hv.tendsto (φ := y) fun n ↦ (hy n).1
  obtain ⟨F, hb, hf, hcov, hsub⟩ := h _ ht.isCompact_insert_range _ isOpen_interior
    (insert_subset (mem_interior_iff_mem_nhds.mpr hk) (range_subset_iff.mpr fun n ↦ (hy n).2))
  have avoid : ∀ᶠ n in atTop, ∀ a ∈ F, y n ∉ a := by
    refine (eventually_all_finite hf).mpr fun a ha ↦ ?_
    by_cases hx : x ∈ closure a
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hb ha)
      filter_upwards [eventually_ge_atTop i] with n hn' hyn
      exact he n (mem_sUnion.mpr ⟨closure a,
        ⟨mem_iUnion₂.mpr ⟨i, hn', a, hi, rfl⟩, hx,
          (closure_minimal ((subset_sUnion_of_mem ha).trans
            (hsub.trans interior_subset)) hc).trans hku⟩, subset_closure hyn⟩)
    · filter_upwards [ht.eventually (isClosed_closure.isOpen_compl.eventually_mem hx)]
        with n hn' hyn
      exact hn' (subset_closure hyn)
  obtain ⟨n, hn'⟩ := avoid.exists
  obtain ⟨a, ha, hya⟩ := mem_sUnion.mp (hcov (Or.inr (mem_range_self n)))
  exact hn' a ha hya

private def patch (A D F : Set (Set X)) :=
  interior (⋃₀ F) ∩ interior (⋃₀ {d ∈ D | (hits A d).Finite ∧ F ⊆ hits A d})

private theorem patches {A D : Set (Set X)} (hd : ∀ x : X, ∃ S ∈ 𝓝 x, (hits D S).Finite) :
    LocallyFinite (patch A D) := by
  intro x
  obtain ⟨S, hs, hf⟩ := hd x
  have hfin : {d ∈ hits D S | (hits A d).Finite}.Finite := hf.subset fun _ h ↦ h.1
  refine ⟨S, hs, (hfin.biUnion fun d h ↦ h.2.powerset).subset ?_⟩
  rintro F ⟨y, ⟨_, hy⟩, hys⟩
  obtain ⟨d, ⟨hD, hdf, hdF⟩, hyd⟩ := mem_sUnion.mp (interior_subset hy)
  exact mem_iUnion₂.mpr ⟨d, ⟨⟨hD, y, hyd, hys⟩, hdf⟩, hdF⟩

/-- First countability upgrades a σ-locally finite k-network in a regular space to a base. -/
theorem pseudo [RegularSpace X] [FirstCountableTopology X] [SigmaLocallyFiniteKNetwork X] :
    PseudoMetrizableSpace X := by
  obtain ⟨B, h, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  let W (p : ℕ) := patch (levels B p.unpair.1) (levels B p.unpair.2)
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨fun p ↦ range (W p), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun p ↦ (patches (A := levels B p.unpair.1) (local_hits hf p.unpair.2)).on_range⟩⟩
  · intro u hu
    obtain ⟨p, F, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_interior.inter isOpen_interior
  · intro x U hx hu
    obtain ⟨n, hn⟩ := near h x (hu.mem_nhds hx)
    let F := {a ∈ levels B n | x ∈ a ∧ a ⊆ U}
    obtain ⟨S, hs, hsf⟩ := local_hits hf n x
    obtain ⟨m, hm⟩ := near h x hs
    refine ⟨patch (levels B n) (levels B m) F,
      mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, ⟨mem_interior_iff_mem_nhds.mpr hn,
        mem_interior_iff_mem_nhds.mpr (mem_of_superset hm (sUnion_mono ?_))⟩,
      inter_subset_left.trans (interior_subset.trans (sUnion_subset fun a ha ↦ ha.2.2))⟩
    · simp only [W, Nat.unpair_pair]
      exact mem_range_self F
    · rintro d ⟨hd, hxd, hds⟩
      exact ⟨hd, hsf.subset (fun a ha ↦ ⟨ha.1, ha.2.mono (inter_subset_inter_right _ hds)⟩),
        fun a ha ↦ ⟨ha.1, x, ha.2.1, hxd⟩⟩

end TopologyByExample.NetworkMetric
