/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Euclidean charts with boundary

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

variable {X M N : Type*} [TopologicalSpace X] [TopologicalSpace M] [TopologicalSpace N]

private theorem change_open {x : X} (hx : At x M) {f : M → N} (hf : IsOpenEmbedding f) :
    At x N := by
  obtain ⟨e, he⟩ := hx
  have : Nonempty M := ⟨e x⟩
  exact ⟨e.trans (hf.toOpenPartialHomeomorph f), by simp [he]⟩

private theorem ray_embedding : ∃ f : ℝ → Ici (0 : ℝ), IsOpenEmbedding f := by
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  exact ⟨_, hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding⟩

/-- A real chart is a chart into the interior of the closed ray. -/
theorem charts_ray (h : Charts X ℝ) : Charts X (Ici (0 : ℝ)) := by
  obtain ⟨_, hf⟩ := ray_embedding
  exact ⟨fun x ↦ change_open (h.out x) hf⟩

private theorem boundary_at {x : X} {n : ℕ} (hx : ModelAt false x n) : ModelAt true x n := by
  cases n with
  | zero => exact hx
  | succ k =>
    obtain ⟨_, hf⟩ := ray_embedding
    change At x (Fin (k + 1) → ℝ) at hx
    change At x ((Fin k → ℝ) × Ici (0 : ℝ))
    exact change_open (hx.change (Fin.appendHomeomorph k 1).symm)
      (IsOpenEmbedding.id.prodMap (hf.comp (Homeomorph.funUnique (Fin 1) ℝ).isOpenEmbedding))

/-- Allowing boundary preserves each chart dimension. -/
theorem Fixed.withBoundary (h : Fixed false X) : Fixed true X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, fun x ↦ boundary_at (hn x)⟩

/-- The conversion to half-space charts works point by point. -/
theorem Variable.withBoundary (h : Variable false X) : Variable true X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, boundary_at hn⟩

/-- A manifold can be regarded as a manifold with boundary. -/
theorem Manifold.withBoundary (h : Manifold false X) : Manifold true X :=
  ⟨h.1.withBoundary, h.2⟩

/-- A discrete space admits charts of dimension zero. -/
theorem fixed_zero [DiscreteTopology X] : Fixed false X := by
  refine ⟨0, fun x ↦ ?_⟩
  let y : ({x} : Set X) := ⟨x, rfl⟩
  have h : At y (Fin 0 → ℝ) := (self y).change (Homeomorph.homeomorphOfUnique _ _)
  exact h.push (isOpen_discrete _).isOpenEmbedding_subtypeVal

/-- The empty space has real charts vacuously. -/
theorem empty_charts [IsEmpty X] : Charts X ℝ := ⟨fun x ↦ isEmptyElim x⟩

private theorem ray_not_isolated (z : Ici (0 : ℝ)) : ¬IsOpen ({z} : Set (Ici (0 : ℝ))) := by
  have : PreconnectedSpace (Ici (0 : ℝ)) := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_Ici
  intro hz
  have he := (show IsClopen ({z} : Set (Ici (0 : ℝ))) from
    ⟨isClosed_singleton, hz⟩).eq_univ (singleton_nonempty _)
  obtain ⟨w, hw⟩ := exists_ne z
  exact hw (mem_singleton_iff.mp (he ▸ mem_univ w : w ∈ ({z} : Set (Ici (0 : ℝ)))))

private theorem image_isolated {x : X} (hx : IsOpen ({x} : Set X)) (h : At x M) :
    ∃ y : M, IsOpen ({y} : Set M) := by
  obtain ⟨e, he⟩ := h
  exact ⟨e x, by simpa using e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he)⟩

/-- Even the endpoint of a half-line is not isolated. -/
theorem charts_no_isolated (h : Charts X (Ici (0 : ℝ))) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := image_isolated hx (h.out x)
  exact ray_not_isolated y hy

/-- An isolated point forces the common chart dimension to be zero. -/
theorem Fixed.discrete_of_isolated (h : Fixed true X) [HasIsolatedPoint X] :
    DiscreteTopology X := by
  obtain ⟨n, hn⟩ := h.out
  cases n with
  | zero =>
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hn x)
    have eq : e.source = {x} := Set.Subset.antisymm
      (fun y hy ↦ e.injOn hy he (Subsingleton.elim _ _)) (singleton_subset_iff.mpr he)
    exact eq ▸ e.open_source
  | succ k =>
    obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    obtain ⟨y, hy⟩ := image_isolated hx (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hn x)
    exact (ray_not_isolated y.2 (by simpa using isOpenMap_snd _ hy)).elim

private theorem exists_interior_chart {x : X} {n : ℕ} (h : ModelAt true x n) :
    ∃ y : X, At y (Fin n → ℝ) := by
  cases n with
  | zero => exact ⟨x, h⟩
  | succ k =>
    obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from h)
    obtain ⟨y, hy, hp⟩ : ∃ y ∈ e.target, 0 < y.2.val := by
      by_contra! hn
      let z : Ici (0 : ℝ) := ⟨0, le_rfl⟩
      have hz (y) (hy : y ∈ e.target) : Prod.snd y = z :=
        Subtype.ext (le_antisymm (hn y hy) y.2.property)
      have heq : Prod.snd '' e.target = {z} :=
        Set.Subset.antisymm (image_subset_iff.mpr hz)
          (singleton_subset_iff.mpr ⟨_, e.map_source he, hz _ (e.map_source he)⟩)
      exact ray_not_isolated z (heq ▸ isOpenMap_snd _ e.open_target)
    let a : Ioi (0 : ℝ) := ⟨y.2.val, hp⟩
    have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
      (isOpen_Ioi.preimage continuous_subtypeVal)
    have hr : At y.2 (Fin 1 → ℝ) := ((self a).change
      (Real.expOrderIso.toHomeomorph.symm.trans (Homeomorph.funUnique (Fin 1) ℝ).symm)).push hi
    obtain ⟨g, hg⟩ := ((self y.1).prod hr).change (Fin.appendHomeomorph k 1)
    refine ⟨e.symm y, e.trans g, ?_⟩
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨e.map_target hy, by simpa only [mem_preimage, e.right_inv hy] using hg⟩

/-- Transport a chart at an interior point to every point using homogeneity. -/
theorem Variable.fixed_of_homogeneous (h : Variable true X) [HomogeneousSpace X] :
    Fixed false X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨0, fun x ↦ isEmptyElim x⟩
  | inr he =>
    obtain ⟨x⟩ := he
    obtain ⟨n, hn⟩ := h.out x
    obtain ⟨z, hz⟩ := exists_interior_chart hn
    refine ⟨n, fun y ↦ ?_⟩
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out z y
    exact hz.map e

private theorem chart_base [SecondCountableTopology M] {x : X} (h : At x M) :
    ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ SecondCountableTopology U := by
  obtain ⟨e, he⟩ := h
  exact ⟨_, he, e.open_source, e.toHomeomorphSourceTarget.secondCountableTopology⟩

/-- Countably many chart domains suffice in a Lindelöf space. -/
theorem Variable.second_countable (h : Variable true X) [LindelofSpace X] :
    SecondCountableTopology X := by
  have step (x : X) : ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ SecondCountableTopology U := by
    obtain ⟨n, hn⟩ := h.out x
    cases n <;> simp only [ModelAt, ↓reduceIte] at hn <;> exact chart_base hn
  choose U hx ho hb using step
  obtain ⟨s, hs, hc⟩ := isLindelof_iff_countable_subcover.mp isLindelof_univ U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have := hs.to_subtype
  have : ∀ i : s, SecondCountableTopology (U i) := fun i ↦ hb i
  apply secondCountableTopology_of_countable_cover (U := fun i : s ↦ U i) (fun i ↦ ho i)
  simpa only [iUnion_subtype] using eq_univ_of_univ_subset hc

private theorem compact_at [LocallyCompactSpace M] {x : X} (h : At x M)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ K ∈ 𝓝 x, K ⊆ U ∧ IsCompact K := by
  obtain ⟨e, he⟩ := h
  have hm := e.image_mem_nhds he (Filter.inter_mem hu (e.open_source.mem_nhds he))
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds hm
  have ht : K ⊆ e.target := fun _ hy ↦ by
    obtain ⟨z, hz, rfl⟩ := hs hy
    exact e.map_source hz.2
  refine ⟨_, ?_, ?_, hc.image_of_continuousOn (e.continuousOn_symm.mono ht)⟩
  · simpa only [e.left_inv he] using e.symm.image_mem_nhds (e.map_source he) hk
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hs hy
    rw [e.left_inv hz.2]
    exact hz.1

/-- Compact neighbourhoods in the models give compact neighbourhood bases in the space. -/
theorem Variable.locally_compact (h : Variable true X) : LocallyCompactSpace X := by
  have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
  constructor
  intro x U hu
  obtain ⟨n, hn⟩ := h.out x
  cases n <;> simp only [ModelAt, ↓reduceIte] at hn <;> exact compact_at hn hu

end TopologyByExample.LocalModels
