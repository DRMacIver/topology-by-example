/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteRow
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.DiscreteCoversUnions
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.ClosedRefinements

/-!
# Discrete covers and the dense row of a cofinite row extension

A nonempty original space supplies a limit for the added sequence.
The original copy and the isolated singletons form a countable closed cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteRow

variable {X : Type*} [TopologicalSpace X]

/-- Every nonempty open set meets the row. -/
theorem dense_dot : Dense (range (dot : ℕ → CofiniteRow X)) := by
  rintro (x | n)
  · exact mem_closure_of_tendsto (tendsto_dot x) (.of_forall mem_range_self)
  exact subset_closure (mem_range_self n)

/-- Every member of the dense row is isolated. -/
theorem denseIsolatedPoints : DenseIsolatedPoints (CofiniteRow X) :=
  dense_dot.mono (range_subset_iff.mpr fun n ↦ (clopen_dot n).isOpen)

/-- The row together with an original point is compact and dense. -/
theorem compactBounded [Nonempty X] : CompactBoundedSpace (CofiniteRow X) :=
  CompactBoundedSpace.of_compact_dense
    (tendsto_dot (Classical.arbitrary X)).isCompact_insert_range
    (dense_dot.mono (subset_insert _ _))

private theorem dot_subseq [Nonempty X] {u : ℕ → CofiniteRow X} (hu : ∀ n, u n ∈ range dot) :
    ∃ (x : CofiniteRow X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  choose f hf using hu
  rw [show u = dot ∘ f from (funext hf).symm]
  by_cases h : ∃ m, ∃ᶠ i in atTop, f i = m
  · obtain ⟨m, hm⟩ := h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hm
    exact ⟨dot m, φ, hφ, tendsto_const_nhds.congr fun i ↦ congrArg dot (he i).symm⟩
  push Not at h
  have ht : Tendsto f atTop atTop := by
    refine tendsto_atTop.mpr fun m ↦ ?_
    have hm : ∀ᶠ i in atTop, ∀ k ∈ Finset.range m, f i ≠ k :=
      (Finset.eventually_all _).mpr fun k _ ↦ h k
    filter_upwards [hm] with i hi
    by_contra hlt
    exact hi _ (Finset.mem_range.mpr (not_le.mp hlt)) rfl
  exact ⟨_, id, strictMono_id, (tendsto_dot (Classical.arbitrary X)).comp ht⟩

/-- Every sequence of dots has a cluster point in the extension. -/
theorem countablyPracompact [Nonempty X] : CountablyPracompactSpace (CofiniteRow X) := by
  refine ⟨_, dense_dot, fun _ hu ↦ ?_⟩
  obtain ⟨x, φ, hφ, ht⟩ := dot_subseq hu
  exact ⟨x, MapClusterPt.of_comp hφ.tendsto_atTop ht.mapClusterPt⟩

/-- Taking a dot from each nonempty open set gives a convergent subsequence. -/
theorem selectivelySequentiallyPseudocompact [Nonempty X] :
    SelectivelySequentiallyPseudocompactSpace (CofiniteRow X) := by
  intro U ho hn
  choose u hu hm using fun n ↦ dense_dot.inter_open_nonempty _ (ho n) (hn n)
  exact ⟨u, hu, dot_subseq hm⟩

private def piece : ℕ → Set (CofiniteRow X)
  | 0 => range base
  | n + 1 => {dot n}

private theorem closed_piece : ∀ n, IsClosed (piece (X := X) n)
  | 0 => closed_base.isClosed_range
  | n + 1 => (clopen_dot n).isClosed

omit [TopologicalSpace X] in
private theorem cover : (⋃ n, piece (X := X) n) = univ := by
  refine eq_univ_of_forall ?_
  rintro (x | n)
  · exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
  exact mem_iUnion.mpr ⟨n + 1, mem_singleton _⟩

/-- The closed original copy and the singletons give a closed cover by Q-spaces. -/
theorem everySubsetGDelta_iff : EverySubsetGDelta (CofiniteRow X) ↔ EverySubsetGDelta X := by
  refine ⟨EverySubsetGDelta.of_injective continuous_base closed_base.injective, fun h ↦
    EverySubsetGDelta.of_closed_iUnion piece closed_piece ?_ cover⟩
  rintro (_ | n)
  · exact (EverySubsetGDelta.invariant closed_base.isEmbedding.toHomeomorph).mp h
  · change EverySubsetGDelta ({dot n} : Set (CofiniteRow X))
    exact fun _ ↦ (isOpen_discrete _).isGδ

/-- The Δ property passes across the same closed cover. -/
theorem deltaSetSpace_iff : DeltaSetSpace (CofiniteRow X) ↔ DeltaSetSpace X := by
  refine ⟨DeltaSetSpace.of_injective continuous_base closed_base.injective, fun h ↦
    DeltaSetSpace.of_closed_iUnion piece closed_piece ?_ cover⟩
  rintro (_ | n)
  · exact (DeltaSetSpace.invariant closed_base.isEmbedding.toHomeomorph).mp h
  · change DeltaSetSpace ({dot n} : Set (CofiniteRow X))
    exact EverySubsetGDelta.deltaSet fun _ ↦ (isOpen_discrete _).isGδ

/-- The added dots do not affect σ-discreteness. -/
theorem sigmaDiscrete_iff : SigmaDiscreteSpace (CofiniteRow X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective continuous_base closed_base.injective,
    fun h ↦ SigmaDiscreteSpace.of_iUnion piece ?_ cover⟩
  rintro (_ | n)
  · exact (SigmaDiscreteSpace.invariant closed_base.isEmbedding.toHomeomorph).mp h
  · change SigmaDiscreteSpace ({dot n} : Set (CofiniteRow X))
    exact SigmaDiscreteSpace.of_countable

/-- The added dots do not affect σ-closed-discreteness. -/
theorem sigmaClosedDiscrete_iff :
    SigmaClosedDiscreteSpace (CofiniteRow X) ↔ SigmaClosedDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaClosedDiscreteSpace.of_injective continuous_base closed_base.injective,
    fun h ↦ SigmaClosedDiscreteSpace.of_closed_iUnion piece closed_piece ?_ cover⟩
  rintro (_ | n)
  · exact (SigmaClosedDiscreteSpace.invariant closed_base.isEmbedding.toHomeomorph).mp h
  · change SigmaClosedDiscreteSpace ({dot n} : Set (CofiniteRow X))
    exact SigmaClosedDiscreteSpace.of_discrete

/-- Weak σ-discreteness is preserved and reflected. -/
theorem weaklySigmaDiscrete_iff :
    WeaklySigmaDiscreteSpace (CofiniteRow X) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ WeaklySigmaDiscreteSpace.of_injective continuous_base closed_base.injective,
    fun h ↦ WeaklySigmaDiscreteSpace.of_closed_iUnion piece closed_piece ?_ cover⟩
  rintro (_ | n)
  · exact (WeaklySigmaDiscreteSpace.invariant closed_base.isEmbedding.toHomeomorph).mp h
  · change WeaklySigmaDiscreteSpace ({dot n} : Set (CofiniteRow X))
    let : SigmaClosedDiscreteSpace ({dot n} : Set (CofiniteRow X)) :=
      SigmaClosedDiscreteSpace.of_discrete
    exact SigmaClosedDiscreteSpace.weaklySigmaDiscrete

/-- The row itself is one discrete subspace. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (CofiniteRow X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder closed_base.isEmbedding
    (S := (range base)ᶜ) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) (fun _ ↦ (em _).symm)
  rintro (x | n) hx
  · exact (hx (mem_range_self x)).elim
  exact ⟨_, (clopen_dot n).isOpen, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- Pull the diagonal back by the square of the original embedding. -/
theorem gdeltaDiagonal (h : IsGδ (diagonal (CofiniteRow X))) : IsGδ (diagonal X) := by
  have he : Prod.map base base ⁻¹' diagonal (CofiniteRow X) = diagonal X := by
    ext ⟨x, y⟩
    exact closed_base.injective.eq_iff
  exact he ▸ h.preimage (continuous_base.prodMap continuous_base)

/-- The original copy is a closed subspace. -/
theorem submetacompact [SubmetacompactSpace (CofiniteRow X)] : SubmetacompactSpace X :=
  closed_base.submetacompactSpace

end TopologyByExample.CofiniteRow
