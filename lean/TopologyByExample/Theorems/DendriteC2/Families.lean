/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Members

/-!
# Vietoris families from images and unions

A fixed compact set moved by a jointly continuous map gives a continuous
family. We also use unions, first within a connected piece and then to
assemble the two pieces of a hyperspace member.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X P T : Type*} [TopologicalSpace X] [TopologicalSpace P] [TopologicalSpace T]
  {F G : P → Set X}

/-- Moving a compact set by a jointly continuous map. -/
theorem varies_image {S : Set T} (hs : IsCompact S) {f : P × T → X} (hf : Continuous f) :
    Varies (fun p ↦ (fun t ↦ f (p, t)) '' S) := by
  constructor
  · intro U hu
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    have sub : {p} ×ˢ S ⊆ f ⁻¹' U := by
      rintro ⟨q, t⟩ ⟨h, ht⟩
      change q = p at h
      subst q
      exact hp ⟨t, ht, rfl⟩
    obtain ⟨V, W, hv, -, hpv, hsw, h⟩ :=
      generalized_tube_lemma isCompact_singleton hs (hu.preimage hf) sub
    refine mem_of_superset (hv.mem_nhds (hpv rfl)) ?_
    rintro q hq _ ⟨t, ht, rfl⟩
    exact h ⟨hq, hsw ht⟩
  · intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro p ⟨_, ⟨t, ht, rfl⟩, hu'⟩
    have ho := hu.preimage (hf.comp (continuous_id.prodMk (continuous_const (y := t))))
    exact mem_of_superset (ho.mem_nhds hu') fun _ h ↦ ⟨_, ⟨t, ht, rfl⟩, h⟩

/-- Binary unions preserve continuous variation. -/
theorem varies_union (hf : Varies F) (hg : Varies G) :
    Varies (fun p ↦ F p ∪ G p) := by
  constructor
  · intro U hu
    convert (hf.upper U hu).inter (hg.upper U hu) using 1
    ext p
    simp [union_subset_iff]
  · intro U hu
    convert (hf.lower U hu).union (hg.lower U hu) using 1
    ext p
    simp [hit, union_inter_distrib_right, Set.union_nonempty]

/-- Finite unions preserve continuous variation. -/
theorem varies_iUnion {ι : Type*} [Finite ι] {H : ι → P → Set X}
    (h : ∀ i, Varies (H i)) : Varies (fun p ↦ ⋃ i, H i p) := by
  constructor
  · intro U hu
    convert isOpen_iInter_of_finite (fun i ↦ (h i).upper U hu) using 1
    ext p
    simp [iUnion_subset_iff]
  · intro U hu
    convert isOpen_iUnion (fun i ↦ (h i).lower U hu) using 1
    ext p
    simp only [hit, iUnion_inter, mem_ofPred_eq, Set.Nonempty, mem_iUnion]
    exact exists_comm

/-- A constant family is continuous. -/
theorem varies_const (A : Set X) : Varies (fun _ : P ↦ A) := by
  constructor <;> intro U _
  · by_cases h : A ⊆ U <;> simp [h]
  · by_cases h : (A ∩ U).Nonempty <;> simp [hit, h]

variable [T2Space X]

/-- Combine two families as points of the two-component hyperspace. -/
def combine (hf : Family F) (hg : Family G) (p : P) : Member X :=
  Member.join (F p) (G p) (hf.compact p) (hf.connected p) (hg.compact p) (hg.connected p)

/-- Variation of each piece gives continuity in the hyperspace. -/
theorem continuous_combine (hf : Family F) (hg : Family G) : Continuous (combine hf hg) :=
  Member.continuous_iff.mpr (varies_union hf.toVaries hg.toVaries)

end TopologyByExample.DendriteC2
