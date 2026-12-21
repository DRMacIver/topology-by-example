/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Simply connected neighbourhoods around the added points

Maps from spheres project continuously to the original space. Composing the
projection with the inclusion gives a map specialising pointwise to the original
sphere map. This transfers weak contractibility to preimages of charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Anchor

variable {X : Type} [TopologicalSpace X] (o : X) [T2Space X] [SequentialSpace X]

/-- Every weakly contractible subspace has weakly contractible preimage under the
projection sending all new points to the anchor. -/
theorem weakContractible_preimage {T : Set X} (h : LocalHomotopy.WeakContractible T) :
    LocalHomotopy.WeakContractible ↥(down o ⁻¹' T) := by
  let i : C(T, ↥(down o ⁻¹' T)) :=
    ⟨fun t ↦ ⟨old o t.val, t.property⟩,
      ((old_embedding o).continuous.comp continuous_subtypeVal).subtype_mk fun t ↦ t.property⟩
  refine ⟨h.1.map i, fun n f ↦ ?_⟩
  let g : C(EuclSphere n, T) := ⟨fun u ↦ ⟨down o (f u).val, (f u).property⟩,
    (continuous_down o (continuous_subtypeVal.comp f.continuous)).subtype_mk
      fun u ↦ (f u).property⟩
  have hs : (i.comp g).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun u ↦
      (subtype_specializes_iff (i (g u)) (f u)).mpr (specializes o (f u).val)
  obtain ⟨y, hy⟩ := (h.2 n g).comp_right i
  exact ⟨y, hs.symm.trans hy⟩

/-- If each nonempty countable set lies in a contractible open chart, every point
of the extension has a simply connected neighbourhood. -/
theorem weakLocalSimple (charts : ∀ D : Set X, D.Countable → D.Nonempty →
    ∃ T : Set X, IsOpen T ∧ D ⊆ T ∧ ContractibleSpace T) :
    LocalHomotopy.WeakLocalSimple (Space o) := by
  have simple (T : Set X) (ht : ContractibleSpace T) :
      SimplyConnectedSpace ↥(down o ⁻¹' T) :=
    LocalHomotopy.simplyConnected_of_weak
      (weakContractible_preimage o LocalHomotopy.weakContractible_of_contractible)
  intro z
  cases z with
  | inl x =>
    obtain ⟨T, ho, hs, ht⟩ := charts {o, x} ((countable_singleton x).insert o)
      (insert_nonempty _ _)
    have hx : old o x ∈ old o '' T := mem_image_of_mem _ (hs (Or.inr rfl))
    refine ⟨_, Filter.mem_of_superset (((old_embedding o).isOpenMap _ ho).mem_nhds hx) ?_,
      simple T ht⟩
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  | inr D =>
    obtain ⟨T, ho, hs, ht⟩ := charts (insert o D.val) (D.property.insert o)
      (insert_nonempty _ _)
    exact ⟨_, nhds_tip o D ho (hs (mem_insert _ _)) ((subset_insert _ _).trans hs), simple T ht⟩

end TopologyByExample.Anchor
