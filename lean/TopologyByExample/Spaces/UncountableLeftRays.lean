/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Compactness

/-!
# The uncountable cofinite sum of left rays

A nonempty open set includes all but finitely many whole rows. Each
row is a closed copy of the non-Lindelöf left ray on the countable
ordinals. A sequence either visits one row infinitely often or escapes
all finite sets of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UncountableLeftRays

/-- Real-indexed rows of countable ordinals. -/
structure Space where
  /-- The index of the row. -/
  row : ℝ
  /-- The ordinal in this row. -/
  pos : LeftRay

instance : Nontrivial Space :=
  ⟨⟨0, ⊥⟩, ⟨1, ⊥⟩, fun h ↦ zero_ne_one (congrArg Space.row h)⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (Space.mk i ⁻¹' U)) ∧
    (U.Nonempty → ∃ F : Set ℝ, F.Finite ∧ ∀ i ∉ F, ∀ a, Space.mk i a ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨∅, finite_empty, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun h ↦ ?_⟩
    obtain ⟨F, hf, hu'⟩ := hu.2 h.left
    obtain ⟨G, hg, hv'⟩ := hv.2 h.right
    exact ⟨F ∪ G, hf.union hg, fun i hi a ↦
      ⟨hu' i (fun h ↦ hi (.inl h)) a, hv' i (fun h ↦ hi (.inr h)) a⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    obtain ⟨x, U, hu, hx⟩ := h
    obtain ⟨F, hf, hm⟩ := (hs U hu).2 ⟨x, hx⟩
    exact ⟨F, hf, fun i hi a ↦ mem_sUnion.mpr ⟨U, hu, hm i hi a⟩⟩

/-- Every row is closed with its original topology. -/
theorem row_closed (i : ℝ) : IsClosedEmbedding (Space.mk i) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨?_, fun _ _ h ↦ congrArg Space.pos h, fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  · exact continuous_def.mpr fun _ hu ↦ hu.1 i
  refine ⟨fun j ↦ ?_, fun _ ↦ ⟨{i}, finite_singleton _, fun j hj a h ↦ ?_⟩⟩
  · rcases eq_or_ne j i with rfl | h
    · have he : Function.Injective (Space.mk j) := fun _ _ e ↦ congrArg Space.pos e
      rw [preimage_compl, preimage_image_eq _ he]
      exact ha.isOpen_compl
    have he : Space.mk j ⁻¹' (Space.mk i '' A) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro _ ⟨_, _, e⟩
      exact h (congrArg Space.row e.symm)
    rw [preimage_compl, he, compl_empty]
    exact isOpen_univ
  obtain ⟨_, _, e⟩ := h
  exact hj (congrArg Space.row e.symm)

/-- Discrete subsets are finite. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Space := by
  have := LeftRay.artinian
  have hd : NoInfiniteDiscreteSubspace LeftRay := .of_artinian
  constructor
  intro D h
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp h x hx
  obtain ⟨F, hf, hn⟩ := hu.2 ⟨x, (he.ge rfl).1⟩
  let V (i : ℝ) := Space.mk i '' (Space.mk i ⁻¹' D)
  have hfin (i : ℝ) : (V i).Finite :=
    (hd.out _ (h.preimage (row_closed i).continuous.continuousOn
      (row_closed i).injective)).image _
  refine ((hf.biUnion fun i _ ↦ hfin i).insert x).subset ?_
  rintro ⟨i, a⟩ ha
  by_cases hi : i ∈ F
  · exact .inr (mem_iUnion₂.mpr ⟨i, hi, a, ha, rfl⟩)
  exact .inl (he.subset ⟨hn i hi a, ha⟩)

/-- A row occurring infinitely often gives a subsequence. If there is
no such row, the full sequence converges to every point. -/
theorem sequentiallyCompact : SeqCompactSpace Space := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases h : ∃ i, {m | (u m).row = i}.Infinite
  · obtain ⟨i, hi⟩ := h
    obtain ⟨a, ha⟩ := LeftRay.bddAbove_of_countable (countable_range (Space.pos ∘ u))
    refine ⟨⟨i, a⟩, mem_univ _, exists_strictMono_tendsto_of_finite hi ?_⟩
    intro U ho hx
    refine finite_empty.subset ?_
    rintro m ⟨hm, hm'⟩
    change (u m).row = i at hm
    subst i
    exact hm' (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp (ho.1 _)
      (ha (mem_range_self m)) hx)
  have hf (i : ℝ) : {m | (u m).row = i}.Finite := not_not.mp (not_exists.mp h i)
  refine ⟨⟨0, ⊥⟩, mem_univ _, exists_strictMono_tendsto_of_finite infinite_univ ?_⟩
  intro U ho hx
  obtain ⟨F, hF, hn⟩ := ho.2 ⟨_, hx⟩
  refine (hF.biUnion fun i _ ↦ hf i).subset ?_
  rintro m ⟨-, hm⟩
  exact mem_iUnion₂.mpr ⟨(u m).row, by_contra fun h ↦ hm (hn _ h _), rfl⟩

private theorem not_lindelof_nhds {x : Space} {U : Set Space} (hu : U ∈ 𝓝 x) :
    ¬IsLindelof U := by
  intro hl
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hn⟩ := hv.2 ⟨_, hx⟩
  obtain ⟨i, hi⟩ := hf.exists_notMem
  have he : Space.mk i ⁻¹' U = univ := eq_univ_of_forall fun a ↦ hs (hn i hi a)
  have h := (row_closed i).isLindelof_preimage hl
  rw [he] at h
  exact LeftRay.not_lindelofSpace (isLindelof_univ_iff.mp h)

theorem not_locallyLindelof : ¬LocallyLindelofSpace Space := by
  intro h
  obtain ⟨U, hu, hl⟩ := h.out ⟨0, ⊥⟩
  exact not_lindelof_nhds hu hl

theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  constructor
  intro K hk
  exact eq_empty_of_forall_notMem fun _ hx ↦
    not_lindelof_nhds (mem_interior_iff_mem_nhds.mp hx) hk.isLindelof

end TopologyByExample.UncountableLeftRays
