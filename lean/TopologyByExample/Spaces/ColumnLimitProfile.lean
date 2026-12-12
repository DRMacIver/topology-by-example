/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Spaces.ColumnLimitGrid

/-!
# Scatteredness and local character of the column-limit grid

An isolated point of an irreducible closed set is generic. This gives sobriety for
scattered T₀ spaces, including the grid and its one-point compactification.
A diagonal meeting every member of a proposed countable base at infinity gives
a closed compact obstruction to that base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every scattered T₀ space is sober. -/
theorem soberSpace_of_scatteredSpace [T0Space X] [h : ScatteredSpace X] : SoberSpace X where
  toT0Space := inferInstance
  sober {F} hir hc := by
    obtain ⟨x, hx, V, hv, hsub⟩ := scatteredSpace_iff_exists_isolated.mp h F hir.nonempty
    obtain ⟨W, hwv, hw, hxw⟩ := mem_nhds_iff.mp hv
    refine ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
    intro y hy
    apply mem_closure_iff.mpr
    intro U hu hyu
    obtain ⟨z, hz, hzu, hzw⟩ := hir.isPreirreducible U W hu hw ⟨y, hy, hyu⟩ ⟨x, hx, hxw⟩
    exact ⟨z, hzu, hsub ⟨hwv hzw, hz⟩⟩

/-- Coherence passes to open subspaces. -/
theorem coherentSpace_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    [CoherentSpace Y] : CoherentSpace X where
  isCompact_inter A B ha ha' hb hb' := by
    have hs (K : Set X) (hk : IsSaturated K) : IsSaturated (f '' K) := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro _ ⟨x, hx, rfl⟩ y hy
      obtain ⟨z, rfl⟩ := specLE_iff_forall_isOpen.mp hy (range f) hf.isOpen_range
        (mem_range_self x)
      exact mem_image_of_mem f (isSaturated_iff_forall_specLE.mp hk x hx z
        (specLE_iff_specializes.mpr (hf.isInducing.specializes_iff.mp
          (specLE_iff_specializes.mp hy))))
    rw [hf.isEmbedding.isCompact_iff, Set.image_inter hf.injective]
    exact CoherentSpace.isCompact_inter _ _ (ha.image hf.continuous) (hs A ha')
      (hb.image hf.continuous) (hs B hb')

/-- Coherence of a one-point compactification implies coherence of the original space. -/
theorem coherentSpace_of_onePoint (h : CoherentSpace (OnePoint X)) : CoherentSpace X :=
  coherentSpace_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

namespace ColumnLimitGrid

/-- Once the isolated grid is removed the remaining subspace is discrete. -/
theorem scatteredSpace : ScatteredSpace ColumnLimitGrid := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro A hA
  by_cases h : ∃ p, grid p ∈ A
  · obtain ⟨p, hp⟩ := h
    exact ⟨_, hp, _, (isolated p).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hA
  have ho : IsOpen (insert x (range grid)) :=
    ⟨fun _ ↦ Eventually.of_forall fun _ ↦ Or.inr (mem_range_self _),
      fun _ _ ↦ Eventually.of_forall fun _ ↦ Or.inr (mem_range_self _)⟩
  refine ⟨x, hx, _, ho.mem_nhds (mem_insert _ _), ?_⟩
  rintro y ⟨(rfl | ⟨p, rfl⟩), hy⟩
  · rfl
  · exact (h ⟨p, hy⟩).elim

/-- No countable family of neighbourhoods is a basis at infinity. -/
theorem not_firstCountableTopology_onePoint :
    ¬FirstCountableTopology (OnePoint ColumnLimitGrid) := by
  intro h
  have := h.nhds_generated_countable (∞ : OnePoint ColumnLimitGrid)
  obtain ⟨B, hb⟩ := Filter.exists_antitone_basis (𝓝 (∞ : OnePoint ColumnLimitGrid))
  choose U hsub ho hinf using fun i ↦ mem_nhds_iff.mp (hb.mem i)
  let O := fun i ↦ ((↑) : ColumnLimitGrid → OnePoint ColumnLimitGrid) ⁻¹' U i
  have hc (i : ℕ) : IsCompact (O i)ᶜ := ((OnePoint.isOpen_iff_of_mem' (hinf i)).mp (ho i)).1
  have hop (i : ℕ) : IsOpen (O i) := (ho i).preimage OnePoint.continuous_coe
  have hdiag (m : ℕ) : ∃ k, ∀ i ≤ m, col m ∈ O i → grid (m, k) ∈ O i := by
    have hall : ∀ᶠ k in (cofinite : Filter ℕ), ∀ i ∈ Iic m,
        col m ∈ O i → grid (m, k) ∈ O i := by
      apply (eventually_all_finite (finite_Iic m)).mpr
      intro i _
      by_cases hmi : col m ∈ O i
      · exact ((hop i).2 m hmi).mono fun _ hk _ ↦ hk
      · exact Eventually.of_forall fun _ h ↦ (hmi h).elim
    exact hall.exists
  choose k hk using hdiag
  let D := (fun n ↦ (n, k n)) '' univ
  let C := insert corner (grid '' D)
  have hw : IsOpen (((↑) : ColumnLimitGrid → OnePoint ColumnLimitGrid) '' C)ᶜ :=
    OnePoint.isOpen_compl_image_coe.mpr
      ⟨closedDiagonal k univ, compactCone grid corner (fun _ h ↦ h.1) D⟩
  obtain ⟨i, hi⟩ := hb.mem_iff.mp (hw.mem_nhds OnePoint.infty_notMem_image_coe)
  obtain ⟨m, hm, hmi⟩ := ((finiteColumns (hc i)).union (finite_Iio i)).exists_notMem.imp
    fun _ hh ↦ not_or.mp hh
  have hcol : col m ∈ O i := not_not.mp hm
  exact hi (hsub i (hk m i (le_of_not_gt hmi) hcol))
    ⟨_, Or.inr ⟨_, ⟨m, trivial, rfl⟩, rfl⟩, rfl⟩

end ColumnLimitGrid

end TopologyByExample
