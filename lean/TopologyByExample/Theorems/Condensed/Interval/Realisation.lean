/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Spatial
public import TopologyByExample.Theorems.Condensed.Interval.Morphisms
public import Mathlib.Topology.Sets.Opens

/-!
# Realising the three condensed intervals

The admissible probes determine the realisation. When they generate the usual interval
topology, the realisation is the interval, so all three examples have the same frame
of opens. An isomorphism of condensed sets induces a bijection of points preserving
admissible probes in both directions. This distinguishes the three sheaves. Only the full
family can give the condensed set of a topological space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite Set unitInterval TopologicalSpace Topology

namespace TopologyByExample.CondensedTopology.Interval

namespace Compactology

variable (F : Compactology)

/-- If the stages generate the usual topology, evaluation identifies the realisation
with the interval. -/
def realization (hF : IsCoherentWith F.stages) : condensedSetToTopCat.obj F.condensed ≃ₜ I where
  toEquiv := F.pointEquiv.symm
  continuous_toFun := by
    let f : condensedSetToTopCat.obj F.condensed ⟶ TopCat.of (ULift.{1} I) :=
      condensedSetToTopCat.map F.inclusion ≫ CondensedSet.topCatAdjunctionCounit _
    exact continuous_uliftDown.comp f.hom.continuous
  continuous_invFun := by
    refine continuous_def.mpr fun U hU ↦
      (F.isOpen_iff_of_isCoherentWith hF _).mpr fun K _ _ _ f hf ↦ ?_
    let g : C(K, condensedSetToTopCat.obj F.condensed) :=
      (CondensedSet.topCatAdjunctionUnit F.condensed).hom.app (op (CompHaus.of K))
        (F.sectionEquiv (CompHaus.of K) ⟨f, hf⟩)
    exact hU.preimage g.continuous

/-- The frame of opens of the realisation is the usual interval frame whenever the stages
generate the interval topology. -/
def opensIso (hF : IsCoherentWith F.stages) :
    Opens (condensedSetToTopCat.obj F.condensed) ≃o Opens I :=
  (F.realization hF).opensCongr

variable {F}

/-- Once the whole interval is a stage, all compact subsets are stages. -/
theorem eq_allCompacts_of_univ_mem (h : univ ∈ F.stages) : F = allCompacts := by
  have hs : F.stages = allCompacts.stages :=
    Set.Subset.antisymm (fun _ ht ↦ F.compact ht) (fun _ ht ↦ F.subset h (subset_univ _) ht)
  cases F
  unfold allCompacts at hs ⊢
  congr

/-- An isomorphism with the full compactology forces the whole interval to be a stage,
since it transports the identity probe to a surjection. -/
theorem eq_allCompacts_of_iso (e : F.Iso allCompacts) : F = allCompacts := by
  have h : allCompacts.Admissible (id : I → I) :=
    allCompacts.admissible_iff.mpr ⟨continuous_id, isCompact_range continuous_id⟩
  have hm : range e.toEquiv.symm ∈ F.stages := (F.admissible_iff.mp (e.inv h)).2
  rw [e.toEquiv.symm.surjective.range_eq] at hm
  exact eq_allCompacts_of_univ_mem hm

/-- If the stages generate the usual topology, the sheaf comes from a space exactly
when every compact subset is admissible. The spaces tested here range over all of
`TopCat.{1}`, the full domain of Mathlib's ordinary condensation functor. -/
theorem mem_essImage_iff (hF : IsCoherentWith F.stages) :
    topCatToCondensedSet.essImage F.condensed ↔ F = allCompacts := by
  constructor
  · intro h
    have := (Ordinary.isIso_unit_iff_mem_essImage _).mpr h
    let e : condensedSetToTopCat.obj F.condensed ≅ TopCat.of (ULift.{1} I) :=
      TopCat.isoOfHomeo ((F.realization hF).trans Homeomorph.ulift.symm)
    exact eq_allCompacts_of_iso (isoOfCondensedIso
      (asIso (CondensedSet.topCatAdjunction.unit.app F.condensed) ≪≫
        topCatToCondensedSet.mapIso e ≪≫ allCompactsIso.symm))
  · rintro rfl
    exact ⟨_, ⟨allCompactsIso.symm⟩⟩

end Compactology

/-- The countable and nowhere dense condensed intervals have isomorphic frames of opens. -/
def countableNowhereDenseOpensIso :
    Opens (condensedSetToTopCat.obj countableCompacts.condensed) ≃o
      Opens (condensedSetToTopCat.obj nowhereDenseCompacts.condensed) :=
  (countableCompacts.opensIso isCoherentWith_countableCompacts).trans
    (nowhereDenseCompacts.opensIso isCoherentWith_nowhereDenseCompacts).symm

/-- The nowhere dense and full condensed intervals have isomorphic frames of opens. -/
def nowhereDenseAllOpensIso :
    Opens (condensedSetToTopCat.obj nowhereDenseCompacts.condensed) ≃o
      Opens (condensedSetToTopCat.obj allCompacts.condensed) :=
  (nowhereDenseCompacts.opensIso isCoherentWith_nowhereDenseCompacts).trans
    (allCompacts.opensIso isCoherentWith_allCompacts).symm

/-- The countable and nowhere dense examples are distinguished by Cantor injections. -/
theorem countable_not_iso_nowhereDense_condensed :
    ¬Nonempty (countableCompacts.condensed ≅ nowhereDenseCompacts.condensed) :=
  fun ⟨e⟩ ↦ countable_not_iso_nowhereDense ⟨Compactology.isoOfCondensedIso e⟩

/-- The countable and full examples are distinguished by Cantor injections. -/
theorem countable_not_iso_all_condensed :
    ¬Nonempty (countableCompacts.condensed ≅ allCompacts.condensed) :=
  fun ⟨e⟩ ↦ countable_not_iso_all ⟨Compactology.isoOfCondensedIso e⟩

/-- The nowhere dense and full examples are distinguished by nonconstant paths. -/
theorem nowhereDense_not_iso_all_condensed :
    ¬Nonempty (nowhereDenseCompacts.condensed ≅ allCompacts.condensed) :=
  fun ⟨e⟩ ↦ nowhereDense_not_iso_all ⟨Compactology.isoOfCondensedIso e⟩

/-- No topological space has the condensed set of the countable compactology. -/
theorem countable_not_mem_essImage :
    ¬topCatToCondensedSet.essImage countableCompacts.condensed := by
  rw [Compactology.mem_essImage_iff isCoherentWith_countableCompacts]
  exact fun h ↦ not_hasPath_countableCompacts (h.symm ▸ hasPath_allCompacts)

/-- No topological space has the condensed set of the nowhere dense compactology. -/
theorem nowhereDense_not_mem_essImage :
    ¬topCatToCondensedSet.essImage nowhereDenseCompacts.condensed := by
  rw [Compactology.mem_essImage_iff isCoherentWith_nowhereDenseCompacts]
  exact fun h ↦ not_hasPath_nowhereDenseCompacts (h.symm ▸ hasPath_allCompacts)

end TopologyByExample.CondensedTopology.Interval
