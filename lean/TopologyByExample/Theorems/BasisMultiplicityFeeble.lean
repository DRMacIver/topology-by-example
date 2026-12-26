/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.GenericPoints

/-!
# Feebly compact spaces with locally finite bases

Finiteness of a basis can be detected at a generic point, or from
feeble compactness and local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite basis generates only finitely many open sets. -/
theorem finite_opens_of_finite_basis {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hf : B.Finite) : Finite (Opens X) := by
  let f : Opens X → Set B := fun U ↦ {V | (V : Set X) ⊆ U}
  have hs (U V : Opens X) (h : f U = f V) : U ≤ V := by
    intro x hx
    obtain ⟨W, hw, hxw, hs⟩ := hb.mem_nhds_iff.mp (U.isOpen.mem_nhds hx)
    have hm : (⟨W, hw⟩ : B) ∈ f V := h ▸ (show (⟨W, hw⟩ : B) ∈ f U from hs)
    exact (show W ⊆ V from hm) hxw
  have := hf.to_subtype
  exact Finite.of_injective f fun U V h ↦ le_antisymm (hs U V h) (hs V U h.symm)

/-- A point-finite basis in a space with a generic point must be finite. -/
theorem HasPointFiniteBase.finite_opens [HasGenericPoint X] (h : HasPointFiniteBase X) :
    Finite (Opens X) := by
  obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
  obtain ⟨B, hb, hf⟩ := h
  refine finite_opens_of_finite_basis hb (((hf p).insert ∅).subset ?_)
  intro U hu
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  exact Or.inr ⟨hu, mem_of_mem_nhds ((hp x) ((hb.isOpen hu).mem_nhds hx))⟩

namespace FeeblyCompactSpace

/-- A locally finite family of open sets in a feebly compact space is finite. -/
theorem finite_family (h : FeeblyCompactSpace X) {B : Set (Set X)}
    (ho : ∀ U ∈ B, IsOpen U) (hl : LocallyFinite (fun U : B ↦ (U : Set X))) :
    B.Finite := by
  have hf := h.finite_nonempty hl fun U ↦ ho _ U.property
  refine (((hf.image Subtype.val).insert ∅).subset ?_)
  intro U hu
  rcases U.eq_empty_or_nonempty with he | hn
  · exact Or.inl he
  exact Or.inr ⟨⟨U, hu⟩, hn, rfl⟩

/-- A locally finite basis and feeble compactness force a finite topology. -/
theorem finite_opens (h : FeeblyCompactSpace X) (hb : HasLocallyFiniteBase X) :
    Finite (Opens X) := by
  obtain ⟨B, ho, hl⟩ := hb
  exact finite_opens_of_finite_basis ho (h.finite_family (fun _ ↦ ho.isOpen) hl)

/-- A σ-locally finite basis and feeble compactness force second countability. -/
theorem secondCountable (h : FeeblyCompactSpace X) [hb : SigmaLocallyFiniteBase X] :
    SecondCountableTopology X := by
  obtain ⟨B, ho, hl⟩ := hb.exists_basis
  exact ho.secondCountableTopology (countable_iUnion fun n ↦
    (h.finite_family (fun _ hu ↦ ho.isOpen (mem_iUnion_of_mem n hu)) (hl n)).countable)

end FeeblyCompactSpace

end TopologyByExample
