/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongLocalCones
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Specialisation trees in strongly locally homogeneous spaces

The points below any fixed point form a chain. In a connected C-space with
this property any two points have a common lower bound. Fixing one point and
well-ordering its predecessors gives a continuous choice of common lower bounds,
and hence a contraction. This applies in particular to connected strongly locally
homogeneous spaces failing R₀.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StrongLocalTree

variable {X : Type*} [TopologicalSpace X] {x y z : X}

/-- In a strongly locally homogeneous space each point closure is a chain
in the specialisation preorder. -/
theorem chain [StronglyLocallyHomogeneousSpace X] (hx : SpecLE x z) (hy : SpecLE y z) :
    SpecLE x y ∨ SpecLE y x := by
  by_cases h : SpecLE x y
  · exact .inl h
  obtain ⟨U, hu, hxu, hsub, ht⟩ := StronglyLocallyHomogeneousSpace.out x _
    isClosed_closure.isOpen_compl (show x ∉ closure ({y} : Set X) from h)
  have hyu : y ∉ U := fun h' ↦ hsub h' (subset_closure (mem_singleton _))
  obtain ⟨e, he, hfix⟩ := ht z (specLE_iff_forall_isOpen.mp hx U hu hxu) x hxu
  have h' := hy.map e.continuous
  rw [hfix y hyu, he] at h'
  exact .inr h'

private theorem upper_cover [CSpace X] (x : X) :
    ∃ y : X, x ∈ interior {t : X | SpecLE y t} := by
  obtain ⟨y, _, hy⟩ :=
    CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  exact ⟨y, by rwa [saturation_singleton_eq] at hy⟩

private theorem lower (h : x ∈ interior {t : X | SpecLE y t}) : SpecLE y x :=
  show x ∈ {t : X | SpecLE y t} from interior_subset h

/-- A connected C-space in which every point closure is a chain is ultraconnected.
Having a common lower bound is an equivalence relation with open classes. -/
theorem ultraconnected_of_chains [CSpace X] [PreconnectedSpace X]
    (hc : ∀ x y z : X, SpecLE x z → SpecLE y z → SpecLE x y ∨ SpecLE y x) :
    UltraconnectedSpace X := by
  let R (p q : X) := ∃ b : X, SpecLE b p ∧ SpecLE b q
  have ht {p q r : X} (hp : R p q) (hr : R q r) : R p r := by
    obtain ⟨a, hap, haq⟩ := hp
    obtain ⟨b, hbq, hbr⟩ := hr
    rcases hc a b q haq hbq with h | h
    · exact ⟨a, hap, h.trans hbr⟩
    · exact ⟨b, h.trans hap, hbr⟩
  have ho (p : X) : IsOpen {q | R p q} := by
    refine isOpen_iff_mem_nhds.mpr fun q hq ↦ ?_
    obtain ⟨b, hb⟩ := upper_cover q
    exact mem_of_superset (isOpen_interior.mem_nhds hb) fun r hr ↦
      ht hq ⟨b, lower hb, lower hr⟩
  have hr (p : X) : R p p := ⟨p, specLE_refl _, specLE_refl _⟩
  refine ⟨fun p q ↦ ?_⟩
  have hcl : IsClopen {r | R p r} := by
    refine ⟨isOpen_compl_iff.mp ?_, ho p⟩
    refine isOpen_iff_mem_nhds.mpr fun r hpr ↦ ?_
    refine mem_of_superset ((ho r).mem_nhds (hr r)) fun s hrs hps ↦ ?_
    obtain ⟨b, hbr, hbs⟩ := hrs
    exact hpr (ht hps ⟨b, hbs, hbr⟩)
  have he := hcl.eq_univ ⟨p, hr p⟩
  exact (show q ∈ {r | R p r} from he.symm ▸ mem_univ q)

/-- An ultraconnected C-space contracts as soon as the closure of some point
is a chain. A well-order on the candidates selects a continuous common lower bound
of the identity and the constant map. -/
theorem contractible_of_chain [CSpace X] [UltraconnectedSpace X] (a : X)
    (hc : ∀ x y : X, SpecLE x a → SpecLE y a → SpecLE x y ∨ SpecLE y x) :
    ContractibleSpace X := by
  classical
  let U (b : X) := interior {t : X | SpecLE b t}
  let candidates (x : X) := {b : X | SpecLE b a ∧ x ∈ U b}
  have hne (x : X) : (candidates x).Nonempty := by
    obtain ⟨t, hta, htx⟩ := UltraconnectedSpace.closure_inter_closure_nonempty a x
    obtain ⟨b, hb⟩ := upper_cover t
    exact ⟨b, (lower hb).trans hta,
      specLE_iff_forall_isOpen.mp htx (U b) isOpen_interior hb⟩
  let : LinearOrder X := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT X := (WellOrderingRel.isWellOrder (α := X)).wf
  choose c hmem hmin using fun x ↦ wellFounded_lt.has_min (candidates x) (hne x)
  have hca (x : X) : SpecLE (c x) a := (hmem x).1
  have hcx (x : X) : x ∈ U (c x) := (hmem x).2
  have hstep (x t : X) (ht : t ∈ U (c x)) : SpecLE (c x) (c t) := by
    rcases hc _ _ (hca x) (hca t) with h | h
    · exact h
    have hsub : U (c x) ⊆ U (c t) := interior_mono fun _ hy ↦ h.trans hy
    have he : c x = c t := le_antisymm
      (le_of_not_gt (hmin x (c t) ⟨hca t, hsub (hcx x)⟩))
      (le_of_not_gt (hmin t (c x) ⟨hca x, ht⟩))
    rw [he]
    exact specLE_refl _
  have hcont : Continuous c := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    exact mem_of_superset (isOpen_interior.mem_nhds (hcx x)) fun t ht ↦
      specLE_iff_forall_isOpen.mp (hstep x t ht) V hv hx
  let f : C(X, X) := ⟨c, hcont⟩
  have h₁ : (ContinuousMap.id X).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      specLE_iff_specializes.mp (lower (hcx x))
  have h₂ : (ContinuousMap.const X a).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      specLE_iff_specializes.mp (hca x)
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨a, h₁.trans h₂.symm⟩

variable [StronglyLocallyHomogeneousSpace X] [PreconnectedSpace X]

/-- Failure of R₀ in a connected strongly locally homogeneous space forces
ultraconnectedness. -/
theorem ultraconnected (h : ¬R0Space X) : UltraconnectedSpace X := by
  have : OpenOrbitsSpace X := HomeoGroups.slh_openOrbits
  have : HomogeneousSpace X := HomeoGroups.openOrbits_connected_homogeneous
  have : CSpace X := StrongLocalCones.cSpace h
  exact ultraconnected_of_chains fun _ _ _ ↦ chain

/-- A connected strongly locally homogeneous space failing R₀ is contractible. -/
theorem contractible (h : ¬R0Space X) : ContractibleSpace X := by
  have : OpenOrbitsSpace X := HomeoGroups.slh_openOrbits
  have : HomogeneousSpace X := HomeoGroups.openOrbits_connected_homogeneous
  have : CSpace X := StrongLocalCones.cSpace h
  have : UltraconnectedSpace X := ultraconnected h
  cases isEmpty_or_nonempty X with
  | inl hempty => exact (h inferInstance).elim
  | inr hne => exact contractible_of_chain hne.some fun _ _ ↦ chain

end TopologyByExample.StrongLocalTree
