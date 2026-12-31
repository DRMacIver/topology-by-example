/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.AlphaQuotientGame
import TopologyByExample.Theorems.IsolatedRefinements
import TopologyByExample.Theorems.LocalGDelta
import all TopologyByExample.Theorems.PseudoradialSequences

/-!
# Sequentiality on separable closed subspaces

Use countable tightness to reduce closedness to closures of countable
sets. Hereditary paracompactness makes each of these closures hereditarily
Lindelöf. Local Hausdorffness or the R₁ property then suffices to turn
transfinite limits into ordinary sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequentialTraces

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness makes sequentiality on separable closed subspaces sufficient. -/
theorem of_closed_separable [h : CountablyTightSpace X]
    (hs : ∀ C : Set X, IsClosed C → SeparableSpace C → SequentialSpace C) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  obtain ⟨B, hb, hc, hx⟩ := h.out A x hx
  have := hc.to_subtype
  have := hs (closure B) isClosed_closure
    (((denseRange_inclusion_iff (subset_closure (s := B))).mpr Subset.rfl).separableSpace')
  have hclosed : IsClosed (closure B ∩ A) := by
    rw [← Subtype.image_preimage_coe]
    apply isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap
    exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed
  exact (closure_minimal (subset_inter subset_closure hb) hclosed hx).2

/-- On each closed separable subspace, use a Gδ consisting of points specializing
to the proposed limit. -/
theorem of_separable_gdelta [CountablyTightSpace X] [RadialMore.Pseudo X]
    (h : ∀ C : Set X, IsClosed C → SeparableSpace C →
      ∀ x : C, ∃ G : Set C, IsGδ G ∧ x ∈ G ∧ ∀ y ∈ G, y ⤳ x) :
    SequentialSpace X := by
  refine of_closed_separable fun C hc hsep ↦ ?_
  have : RadialMore.Pseudo C := RadialMore.Pseudo.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  constructor
  intro A ha
  apply RadialMore.Pseudo.out
  intro S _ _ _ hs x ht
  by_contra hx
  obtain ⟨G, hg, hxg, hp⟩ := h C hc hsep x
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  choose b hb using fun n ↦ eventually_atTop.mp
    (ht ((ho n).mem_nhds (mem_iInter.mp (he.subset hxg) n)))
  have hcof (i : S) : ∃ n, i < b n := by
    by_contra! hn
    have hy : i.val ∈ G := he.symm.subset (mem_iInter.mpr fun n ↦ hb n i (hn n))
    exact hx (ha (fun _ ↦ hs i.property) (tendsto_const_nhds.mono_right (hp _ hy)))
  obtain ⟨s, -, htop⟩ := SequenceLimits.strictCofinal hcof
  exact hx (ha (fun n ↦ hs (s n).property) (ht.comp htop))

variable [HereditarilyParacompactSpace X] [CountablyTightSpace X] [RadialMore.Pseudo X]

omit [CountablyTightSpace X] [RadialMore.Pseudo X] in
private theorem lindelof (C : Set X) [SeparableSpace C] : HereditarilyLindelofSpace C := by
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact

/-- Local Hausdorffness makes each singleton Gδ on the closed test spaces. -/
theorem local_hausdorff [LocallyHausdorffSpace X] : SequentialSpace X := by
  refine of_separable_gdelta fun C _ _ x ↦ ?_
  have := lindelof C
  have : LocallyHausdorffSpace C := LocallyHausdorffSpace.of_embedding IsEmbedding.subtypeVal
  refine ⟨{x}, Cardinals.gdelta_points_of_locallyHausdorff x, rfl, ?_⟩
  rintro _ rfl
  exact specializes_refl _

/-- Under R₁ use the fibres of the Kolmogorov quotient of each test space. -/
theorem r1 [R1Space X] : SequentialSpace X := by
  refine of_separable_gdelta fun C _ _ x ↦ ?_
  have := lindelof C
  have h := CoverGames.quotient_closedPseudo.gdeltaPoints (SeparationQuotient.mk x)
  refine ⟨_, h.preimage SeparationQuotient.continuous_mk, rfl, fun y hy ↦ ?_⟩
  exact (SeparationQuotient.mk_eq_mk.mp hy).specializes

end TopologyByExample.SequentialTraces
