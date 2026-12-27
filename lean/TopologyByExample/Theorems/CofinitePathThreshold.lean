/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathCardinality
public import TopologyByExample.Theorems.CompactPartitionReal
public import TopologyByExample.Theorems.CommonLimitHomotopy
public import TopologyByExample.Theorems.Door

/-!
# The exact cardinal threshold for paths in cofinite spaces

A cofinite space has a nonconstant path precisely when its size is at
least the compact partition number. In fact, a dense cofinite subspace of
this size suffices to make the ambient space contractible. A compact
partition of the real line gives a curve with a common limit at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Function Set Filter Topology

namespace TopologyByExample

open CardinalCharacteristics

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v}

namespace CommonLimit

/-- A map with finite inverse images of proper closed sets gives a common
limit curve when the label set is at least the compact partition number. -/
theorem exists_curve_of_finite_preimages {i : Y → X} (h : lift.{v} compactPartitionNumber ≤ #Y)
    (hi : ∀ F : Set X, IsClosed F → F ≠ Set.univ → (i ⁻¹' F).Finite) :
    ∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x) := by
  obtain ⟨p, hp⟩ := CompactPartitions.exists_real h
  let g := i ∘ p
  have hk (F : Set X) (hc : IsClosed F) (hne : F ≠ Set.univ) : IsCompact (g ⁻¹' F) := by
    have he : g ⁻¹' F = ⋃ y ∈ i ⁻¹' F, p ⁻¹' {y} := by ext; simp [g]
    rw [he]
    exact (hi F hc hne).isCompact_biUnion fun y _ ↦ hp y
  have hg : Continuous g := by
    refine continuous_iff_isClosed.mpr fun F hc ↦ ?_
    by_cases he : F = Set.univ
    · simp [he]
    exact (hk F hc he).isClosed
  refine ⟨⟨g, hg⟩, fun x ↦ tendsto_nhds.mpr fun U ho hx ↦ ?_⟩
  obtain ⟨b, hb⟩ := (hk Uᶜ ho.isClosed_compl (compl_ne_univ.mpr ⟨x, hx⟩)).bddAbove
  filter_upwards [eventually_gt_atTop b] with t ht
  exact by_contra fun hn ↦ ht.not_ge (hb hn)

private theorem finite_closed [HasCofiniteTopology X] {F : Set X}
    (hf : IsClosed F) (hn : F ≠ Set.univ) : F.Finite := by
  simpa only [compl_compl] using
    (HasCofiniteTopology.out _).mp hf.isOpen_compl (nonempty_compl.mpr hn)

/-- A dense cofinite subspace of cardinality at least the compact partition
number makes the whole space contractible. -/
theorem contractible_of_dense_cofinite {S : Set X} [HasCofiniteTopology S]
    (hd : Dense S) (h : lift.{u} compactPartitionNumber ≤ #S) : ContractibleSpace X := by
  have hf (F : Set X) (hc : IsClosed F) (hn : F ≠ Set.univ) :
      ((Subtype.val : S → X) ⁻¹' F).Finite := by
    refine finite_closed (hc.preimage continuous_subtypeVal) fun he ↦ ?_
    apply hn
    exact eq_univ_of_forall fun x ↦ closure_minimal
      (fun y (hy : y ∈ S) ↦ he.symm.subset (mem_univ (⟨y, hy⟩ : S))) hc (hd x)
  obtain ⟨_, hg⟩ := exists_curve_of_finite_preimages h hf
  exact contractible hg

end CommonLimit

namespace HasCofiniteTopology

variable [HasCofiniteTopology X]

/-- Every cofinite space of cardinality at least the compact partition
number is contractible. -/
theorem contractible_of_compactPartitionNumber_le
    (h : lift.{u} compactPartitionNumber ≤ #X) : ContractibleSpace X := by
  have : HasCofiniteTopology (Set.univ : Set X) := of_embedding IsEmbedding.subtypeVal
  exact CommonLimit.contractible_of_dense_cofinite (S := Set.univ) dense_univ (by simpa using h)

/-- A cofinite space admits a nonconstant path exactly from the compact
partition number onwards. -/
theorem totallyPathDisconnected_iff_lt_compactPartitionNumber :
    TotallyPathDisconnectedSpace X ↔ #X < lift.{u} compactPartitionNumber := by
  have : T1Space X := t1
  refine ⟨fun hd ↦ lt_of_not_ge fun h ↦ ?_,
    SmallSpaces.totallyPathDisconnected_of_lt_compactPartitionNumber⟩
  have := contractible_of_compactPartitionNumber_le h
  have hs : Subsingleton X := ⟨fun x y ↦ hd.eq_of_joined x y (PathConnectedSpace.joined _ _)⟩
  have ha := aleph0_lt_of_compactPartitionNumber_le h
  exact ha.not_ge ((le_one_iff_subsingleton.mpr hs).trans one_lt_aleph0.le)

end HasCofiniteTopology

end TopologyByExample
