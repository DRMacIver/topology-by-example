/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Resolved.MarkerCover
import TopologyByExample.OpenProblems.Resolved.MarkerTight
import TopologyByExample.OpenProblems.Resolved.MarkerProduct

/-!
# Countable o-tightness can be destroyed by a countable factor

This answers Problems 5.5.1 and 5.5.2 of Arhangel'skii and Tkachenko,
*Topological Groups and Related Structures* (2008). Both groups are
Boolean. One is countably tight and the other is countable.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Function Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.Marker

/-- A countable group suffices as the second factor. -/
public theorem pair :
    ∃ (P Q : Type) (_ : Group P) (_ : TopologicalSpace P) (_ : Group Q)
      (_ : TopologicalSpace Q), IsTopologicalGroup P ∧ T2Space P ∧ CountablyTightSpace P ∧
        IsTopologicalGroup Q ∧ T2Space Q ∧ Countable Q ∧ ¬ IsCountablyOTight (P × Q) := by
  obtain ⟨X, _, Y, I, J, U, V, R, hL, _, ho, hu, hv, hc, hd⟩ := cover
  exact ⟨G U, G V, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    hausdorff hu, tight U ho hL, inferInstance, hausdorff hv, inferInstance,
    obstruction U V R hu hv hc hd⟩

-- The selection argument of TbeOp0473.o_tight_of_tight, without the group construction.
private theorem of_tight {P : Type} [TopologicalSpace P] (h : CountablyTightSpace P) :
    IsCountablyOTight P := by
  intro U x _ hx
  obtain ⟨A, ha, hc, he⟩ := h.out _ _ hx
  choose f hf hmem using fun a : A ↦ mem_sUnion.mp (ha a.property)
  have := hc.to_subtype
  refine ⟨range f, range_subset_iff.mpr hf, countable_range f, closure_mono ?_ he⟩
  exact fun a h ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨a, h⟩ : A), hmem ⟨a, h⟩⟩

/-- TBE-OP-2352. The product can fail countable o-tightness with a σ-compact group. -/
public theorem op2352 : ¬ At551ProductOTightAndSigmaCompactGroupOTight := by
  intro h
  obtain ⟨P, Q, _, _, _, _, hp, h₂, ht, hq, h₃, _, bad⟩ := pair
  obtain ⟨f, hf⟩ := exists_surjective_nat Q
  refine bad (h P Q hp h₂ (of_tight ht) hq h₃ ?_)
  exact SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨fun n ↦ {f n}, fun _ ↦ isCompact_singleton, by rw [← range_eq_iUnion, hf.range_eq]⟩

/-- TBE-OP-2791. The same example works with a Lindelöf Σ-group. -/
public theorem op2791 : ¬ At552ProductOTightAndLindelofSigmaGroupOTight := by
  intro h
  obtain ⟨P, Q, _, _, _, _, hp, h₂, ht, hq, h₃, _, bad⟩ := pair
  obtain ⟨f, hf⟩ := exists_surjective_nat Q
  refine bad (h P Q hp h₂ (of_tight ht) hq h₃ ?_)
  have : CompletelyRegularSpace Q := CompletelyRegularSpace.of_exists_uniformSpace
    ⟨IsTopologicalGroup.rightUniformSpace Q, TopologicalSpace.ext rfl⟩
  refine ⟨⟨⟩, Unit, ℕ, inferInstance, inferInstance, univ, fun p ↦ f p.val.2, inferInstance,
    inferInstance, inferInstance, inferInstance, isClosed_univ,
    (continuous_of_discreteTopology (f := f)).comp (continuous_snd.comp continuous_subtypeVal), ?_⟩
  intro y
  obtain ⟨n, rfl⟩ := hf y
  exact ⟨⟨((), n), mem_univ _⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Marker
