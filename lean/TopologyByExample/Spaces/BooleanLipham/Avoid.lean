/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Spaces.BooleanLipham.Wall

/-!
# Avoidance on Polish spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

/-- Simultaneous dense open conditions on a Polish space. -/
theorem avoid_dense (hm : meagreCoveringNumber = 𝔠)
    {M I : Type} [TopologicalSpace M] [PolishSpace M] [Nonempty M]
    (hI : #I < 𝔠) (F : I → Set M) (ho : ∀ i, IsOpen (F i))
    (ht : ∀ i, ∀ U : Set M, IsOpen U → U.Nonempty → (U ∩ F i).Nonempty) :
    ∃ x : M, ∀ i, x ∈ F i := by
  by_cases hp : HasIsolatedPoint M
  · obtain ⟨x, hx⟩ := hp.exists_isOpen_singleton
    refine ⟨x, fun i ↦ ?_⟩
    obtain ⟨_, rfl, h⟩ := ht i {x} hx (singleton_nonempty x)
    exact h
  let A (i) := (F i)ᶜ
  have hF (i) : IsMeagre (A i) := by
    apply IsNowhereDense.isMeagre
    rw [(ho i).isClosed_compl.isNowhereDense_iff]
    by_contra! h
    obtain ⟨x, hx, hz⟩ := ht i _ isOpen_interior h
    exact interior_subset hx hz
  have hh : ⋃₀ range A ≠ Set.univ :=
    sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish hp (by rintro _ ⟨i,rfl⟩; exact hF i)
      (mk_range_le.trans_lt (hI.trans_eq hm.symm))
  obtain ⟨x, hx⟩ :=
    ssubset_univ_iff_nonempty_compl.mp (ssubset_of_subset_of_ne (subset_univ _) hh)
  exact ⟨x, fun i ↦ Classical.byContradiction fun he ↦
    hx (mem_sUnion.mpr ⟨_, mem_range_self i, he⟩)⟩

end TopologyByExample.BooleanLipham
