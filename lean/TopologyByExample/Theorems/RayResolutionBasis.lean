/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolution
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.DiscreteSubset
import Mathlib.Data.Rat.Encodable

/-!
# Countable bases on the rays of a poset

A countable base for the height coordinate and positive rational bounds
for the higher rays give a countable local base at every point. A fixed
positive height picks out a closed discrete copy of the set of labels.
Consequently the space is second countable precisely when it is Lindelöf,
and precisely when the set of labels is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

private abbrev Index := countableBasis ℝ × {q : ℚ // 0 < (q : ℝ)}

private instance : Countable Index := by
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  unfold Index
  infer_instance

private theorem region_basis (x : Space P) :
    (𝓝 x).HasBasis (fun b : Index ↦ x.height ∈ b.1.val)
      (fun b ↦ region x.label b.1.val b.2.val) := by
  constructor
  intro U
  constructor
  · intro hU
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp ho x hx
    obtain ⟨B, hb, ht, hi⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hm hv
    obtain ⟨q, hq, hqd⟩ := exists_rat_btwn hd
    refine ⟨(⟨B, hb⟩, ⟨q, hq⟩), ht, fun y hy ↦ hw (hs ?_)⟩
    exact hy.imp (fun h ↦ ⟨h.1, hi h.2⟩) fun h ↦ ⟨h.1, lt_trans h.2 hqd⟩
  rintro ⟨b, hm, hs⟩
  exact mem_of_superset ((isOpen_region (isOpen_of_mem_countableBasis b.1.property)
    b.2.property).mem_nhds (.inl ⟨rfl, hm⟩)) hs

/-- Positive rational tail bounds and real basic neighbourhoods suffice at
each point, without any restriction on the label set. -/
theorem firstCountable : FirstCountableTopology (Space P) :=
  ⟨fun x ↦ HasCountableBasis.isCountablyGenerated ⟨region_basis x, to_countable _⟩⟩

/-- Countably many labels give a countable base. -/
theorem secondCountable [Countable P] : SecondCountableTopology (Space P) := by
  let W (z : P × Index) := region z.1 z.2.1.val z.2.2.val
  apply IsTopologicalBasis.secondCountableTopology (b := range W) _ (countable_range W)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨z, rfl⟩
    exact isOpen_region (isOpen_of_mem_countableBasis z.2.1.property) z.2.2.property
  intro x U hx ho
  obtain ⟨b, hm, hs⟩ := (region_basis x).mem_iff.mp (ho.mem_nhds hx)
  exact ⟨W (x.label, b), mem_range_self _, .inl ⟨rfl, hm⟩, hs⟩

/-- Points at a fixed positive height form a closed set. -/
theorem isClosed_level {r : ℝ} (hr : 0 < r) : IsClosed {x : Space P | x.height = r} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  refine ⟨{r}ᶜ, r, isClosed_singleton.isOpen_compl, hx, hr, ?_⟩
  rintro y (⟨-, hy⟩ | ⟨-, hy⟩)
  · exact hy
  exact hy.ne

/-- A horizontal section is discrete. -/
theorem isDiscrete_level {r : ℝ} (hr : 0 < r) : IsDiscrete {x : Space P | x.height = r} := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨region x.label univ r, isOpen_region isOpen_univ hr, ?_⟩
  ext y
  constructor
  · rintro ⟨(⟨hy, -⟩ | ⟨-, hy⟩), he⟩
    · exact Space.ext hy (he.trans hx.symm)
    exact (hy.ne he).elim
  rintro rfl
  exact ⟨.inl ⟨rfl, mem_univ _⟩, hx⟩

/-- A Lindelöf ray space has countably many labels. -/
theorem countable_of_lindelof [LindelofSpace (Space P)] : Countable P := by
  have hc := (isClosed_level (P := P) zero_lt_one).isLindelof.countable_of_isDiscrete
    (isDiscrete_level zero_lt_one)
  refine countable_univ_iff.mp ((hc.image label).mono ?_)
  exact fun p _ ↦ ⟨⟨p, 1, zero_lt_one⟩, rfl, rfl⟩

/-- Second countability is equivalent to countability of the set of labels. -/
theorem secondCountable_iff : SecondCountableTopology (Space P) ↔ Countable P :=
  ⟨fun _ ↦ countable_of_lindelof, fun _ ↦ secondCountable⟩

/-- Lindelöfness is equivalent to countability of the set of labels. -/
theorem lindelof_iff : LindelofSpace (Space P) ↔ Countable P := by
  refine ⟨fun _ ↦ countable_of_lindelof, fun _ ↦ ?_⟩
  have := secondCountable (P := P)
  infer_instance

end TopologyByExample.RayResolution
