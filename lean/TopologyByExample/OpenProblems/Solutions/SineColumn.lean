/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.FixedPointProducts
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Operators.Product

/-!
# A meagre anticompact fixed point space without pseudocompactness

Start with the noncompact chain of closed topologist's sine curves. The
column refinement preserves its fixed point property. An unbounded continuous
real function on the original space stays continuous in the refinement.
Products with the real projective plane supply the homotopy obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SineColumn

open TopologyByExample.FixedPointProducts ColumnRefinement FrontierMined
open Spaces.TopologistsSineCurveChain

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  nonempty : Nonempty X
  fixed : FixedPointProperty X
  anti : AnticompactSpace X
  submetric : SubmetrizableSpace X
  nonpseudo : ¬PseudocompactSpace X
  semi : ¬SemiregularSpace X
  countMeta : ¬CountablyMetacompactSpace X
  meagre : IsMeagre (univ : Set X)

private theorem example_space : ∃ (X : Type) (_ : TopologicalSpace X), Profile X := by
  have := fixedPoint
  have := separableSpace
  have : Nontrivial Space := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact not_compact inferInstance
  have : PreconnectedSpace Space := PolishSpaces.fixedPointProperty_preconnected
  have : ConnectedSpace Space := { toNonempty := inferInstance }
  have hn : ¬PseudocompactSpace Space := by
    intro _
    have : CountablyCompactSpace Space :=
      countablyCompactSpace_of_limitPointCompact
        limitPointCompact_of_normalSpace_of_pseudocompactSpace
    exact not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace
  obtain ⟨R, hr, hd⟩ := exists_countable_dense Space
  obtain ⟨p, -⟩ := Frame.exists_frame hr hd
  refine ⟨Space, p.topology, @Profile.mk Space p.topology inferInstance p.fixedPointProperty
    p.anticompact p.submetrizableSpace ?_ p.not_semiregular p.not_countablyMetacompact p.meagre⟩
  intro hp
  exact hn (@PseudocompactSpace.of_surjective Space Space p.topology _ hp id
    (continuous_id_of_le p.finer) Function.surjective_id)

private theorem product_space : ∃ (X : Type) (_ : TopologicalSpace X),
    FixedPointProperty X ∧ ¬PseudocompactSpace X ∧
    ¬TorsionFreeFundamentalGroupSpace X ∧ ¬AsphericalSpace X := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  have := h.submetric
  have := h.anti
  have := RealProjectivePlane.nonempty
  have := RealProjectivePlane.pathPreconnectedSpace
  refine ⟨RealProjectivePlane × X, inferInstance,
    fixedPoint_prod PolishSpaces.realProjectivePlane_fixedPointProperty h.fixed, ?_,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical⟩
  exact fun _ ↦ h.nonpseudo (pseudocompactSpace_of_prod_right (X := RealProjectivePlane))

public section

/-- TBE-OP-8753. Fixed-point property, neither Baire nor pseudocompact. -/
theorem op8753 : Curated100Frontier8753 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.nonempty
  exact ⟨X, t, h.fixed, fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre,
    h.nonpseudo⟩

/-- TBE-OP-9330. A meagre fixed-point space without pseudocompactness. -/
theorem op9330 : Curated100Frontier9330 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, not_not_intro h.meagre⟩

/-- TBE-OP-9752. A sequentially discrete fixed-point space without pseudocompactness. -/
theorem op9752 : Curated100Frontier9752 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  have := h.anti
  exact ⟨X, t, h.fixed, AnticompactSpace.sequentiallyDiscreteSpace, h.nonpseudo⟩

/-- TBE-OP-10223. The fundamental group can have torsion in this class. -/
theorem op10223 : Curated100Frontier10223 := by
  obtain ⟨X, t, hf, hn, ht, -⟩ := product_space
  exact ⟨X, t, hf, hn, ht⟩

/-- TBE-OP-10232. Asphericity can also fail. -/
theorem op10232 : Curated100Frontier10232 := by
  obtain ⟨X, t, hf, hn, -, ha⟩ := product_space
  exact ⟨X, t, hf, ha, hn⟩

/-- TBE-OP-10545. An anticompact fixed-point space without pseudocompactness. -/
theorem op10545 : Curated100Frontier10545 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.anti, h.fixed, h.nonpseudo⟩

/-- TBE-OP-10591. The same example fails metacompactness. -/
theorem op10591 : Curated100Frontier10591 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10636. The same example fails countable paracompactness. -/
theorem op10636 : Curated100Frontier10636 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.nonpseudo⟩

/-- TBE-OP-10673. Nontrivial convergent sequences are absent. -/
theorem op10673 : Curated100Frontier10673 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.anti
  exact ⟨X, t, h.fixed, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.nonpseudo⟩

/-- TBE-OP-10705. The same example fails countable metacompactness. -/
theorem op10705 : Curated100Frontier10705 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.countMeta, h.nonpseudo⟩

/-- TBE-OP-10993. The same example fails normality. -/
theorem op10993 : Curated100Frontier10993 := by
  obtain ⟨X, t, h⟩ := example_space
  have := h.submetric
  exact ⟨X, t, h.fixed, fun _ ↦ h.semi inferInstance, h.nonpseudo⟩

/-- TBE-OP-10994. The same example fails semiregularity. -/
theorem op10994 : Curated100Frontier10994 := by
  obtain ⟨X, t, h⟩ := example_space
  exact ⟨X, t, h.fixed, h.nonpseudo, h.semi⟩

end

end TopologyByExample.OpenProblems.Solutions.SineColumn
