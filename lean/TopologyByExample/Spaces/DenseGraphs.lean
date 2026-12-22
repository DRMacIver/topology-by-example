/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctionsProperties
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BranchLimits
public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.CrownSheets
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DoubledTowerPoint
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.SpikeSpace
public import TopologyByExample.Spaces.StratifiedStrip
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Spaces.TwinCantor
public import TopologyByExample.Theorems.DenseGraphLaws
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PathlessGraphLaws

/-!
# Graphs on dense sets of particular spaces

The graphs on dense sets, with real edges, with Bernstein edges and with
pathless edges, over spaces that fail a
separation or covering property. Their properties follow from the general laws in
`TopologyByExample.Theorems.DenseGraphLaws` and `TopologyByExample.Theorems.PathlessGraphLaws`. Here
we record that the spaces are not empty, and that the graphs over the strong ultrafilter topology
are not semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

instance : Nonempty ArensSquare := ⟨⟨ArensPlane.mk 0 0, ArensSquare.isArensSet.left_mem⟩⟩

instance : Nonempty Mysior := ⟨Mysior.infty⟩

instance : Nonempty CantorSpike := ⟨.pt fun _ ↦ false⟩

instance : Nonempty FranklinRajagopalanInitial := ⟨FranklinRajagopalanInitial.natPoint 0⟩

instance : Nonempty OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular
    ⟨fun x ↦ isEmptyElim x⟩

/-! ### The strong ultrafilter topology -/

namespace StrongUltrafilter

/-- Uncountably many free ultrafilters contain a given infinite set of natural numbers. -/
theorem exists_free_mem_notMem {B : Set ℕ} (hB : B.Infinite) {S : Set StrongUltrafilter}
    (hS : S.Countable) : ∃ F : Free, B ∈ F.val ∧ free F ∉ S := by
  let g := hB.natEmbedding
  have hg : Function.Injective fun n ↦ (g n : ℕ) := Subtype.val_injective.comp g.injective
  let m (F : Free) : Free := ⟨F.val.map fun n ↦ (g n : ℕ),
    (Filter.map_mono F.property).trans hg.tendsto_cofinite⟩
  have hm : Function.Injective m := by
    intro F H h
    refine Subtype.ext (Ultrafilter.ext fun s ↦ ?_)
    have k : ((fun n ↦ (g n : ℕ)) '' s) ∈ (m F).val ↔ ((fun n ↦ (g n : ℕ)) '' s) ∈ (m H).val := by
      rw [h]
    simpa only [m, Ultrafilter.mem_map, Set.preimage_image_eq _ hg] using k
  by_contra! h
  have hc : (Set.univ : Set Free).Countable :=
    (hS.preimage_of_injOn (free_injective.comp hm).injOn).mono fun F _ ↦
      h (m F) (Ultrafilter.mem_map.mpr (Filter.univ_mem' fun n ↦ (g n).property))
  exact absurd (continuum_le_mk_free.trans (Cardinal.mk_le_aleph0_iff.mpr
    (Set.countable_univ_iff.mp hc))) (not_le.mpr Cardinal.aleph0_lt_continuum)

/-- No graph on a countable set of points of the strong ultrafilter topology is semiregular. -/
theorem not_semiregularSpace_graph {S : Set StrongUltrafilter} (hS : S.Countable) {E G : Type*}
    [TopologicalSpace E] [TopologicalSpace G] (O : EdgeGraph S E G) : ¬SemiregularSpace G := by
  let F0 : Free := ⟨Filter.hyperfilter ℕ, Filter.hyperfilter_le_cofinite⟩
  refine O.not_semiregularSpace (isOpen_insert_free_range_nat F0) (Set.mem_insert _ _)
    fun V hV hF ↦ ?_
  have hB : (nat ⁻¹' V).Infinite := fun h ↦ notMem_of_finite F0 h (hV F0 hF)
  obtain ⟨F, hFB, hFS⟩ := exists_free_mem_notMem hB (hS.insert (free F0))
  refine ⟨free F, free_mem_closure hFB, ?_, fun h ↦ hFS (Set.mem_insert_of_mem _ h), ?_⟩
  · rintro (h | ⟨n, h⟩)
    · exact hFS (h ▸ Set.mem_insert _ _)
    · exact nat_ne_free n F h
  · intro H hH
    rcases hH with h | h
    · rw [free_injective h]
      exact Filter.mem_of_superset hFB fun n hn ↦ Set.mem_insert_of_mem _ hn
    · exact Filter.mem_of_superset (hV H h) fun n hn ↦ Set.mem_insert_of_mem _ hn

theorem not_semiregularSpace_dense : ¬SemiregularSpace (DenseGraph.onDense StrongUltrafilter) :=
  have := separableSpace
  not_semiregularSpace_graph (Set.to_countable _) DenseGraph.edgeGraph

theorem not_semiregularSpace_bernstein :
    ¬SemiregularSpace (DenseBernsteinGraph.onDense StrongUltrafilter) :=
  have := separableSpace
  not_semiregularSpace_graph (Set.to_countable _) DenseBernsteinGraph.edgeGraph

theorem not_semiregularSpace_pathless :
    ¬SemiregularSpace (PathlessGraph.onDense StrongUltrafilter) :=
  have := separableSpace
  not_semiregularSpace_graph (Set.to_countable _) PathlessGraph.edgeGraph

end StrongUltrafilter

end TopologyByExample
