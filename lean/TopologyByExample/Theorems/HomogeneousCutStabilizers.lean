/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutOrbits
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.SparseTwin042

/-!
# Point stabilizers in separable countable dense homogeneous spaces

Assume that each component with a cut point is strongly 2-homogeneous.
A point stabilizer acts transitively on the rest of its component, and
outside that component its orbits are exactly the traces of the global orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

open PolishSpaces CdhStabilizer OpenProblems.Solutions.ClopenTranslationSwap

/-- A homeomorphism preserves and reflects membership in a component. -/
theorem map_component_iff (e : X ≃ₜ X) (x p : X) :
    e x ∈ connectedComponent (e p) ↔ x ∈ connectedComponent p := by
  refine ⟨fun hx ↦ ?_, fun hx ↦ e.continuous.mapsTo_connectedComponent p hx⟩
  simpa using e.symm.continuous.mapsTo_connectedComponent _ hx

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- Outside the fixed point's component the only obstruction to a motion
fixing that point is belonging to different global orbits. -/
theorem move_outside {p x y : X} (hx : x ∉ connectedComponent p)
    (hy : y ∉ connectedComponent p) (e : X ≃ₜ X) (he : e x = y) :
    ∃ g : X ≃ₜ X, g p = p ∧ g x = y := by
  by_cases hxy : y ∈ connectedComponent x
  · obtain ⟨g, hg, h⟩ := move_off {p} isPreconnected_connectedComponent (by
      rw [Finset.coe_singleton]
      exact fun _ hz h ↦ hx ((mem_singleton_iff.mp h) ▸
        connectedComponent_eq_iff_mem.mp (connectedComponent_eq hz)))
      mem_connectedComponent hxy
    exact ⟨g, hg p (Finset.mem_singleton_self _), h⟩
  obtain ⟨A, ha, hxa, hya⟩ := exists_isClopen_of_notMem_connectedComponent hxy
  obtain ⟨B, hb, hpb, hxb⟩ := exists_isClopen_of_notMem_connectedComponent hx
  obtain ⟨C, hc, hpc, hyc⟩ := exists_isClopen_of_notMem_connectedComponent hy
  let D := (A ∩ Bᶜ) ∩ e ⁻¹' (Aᶜ ∩ Cᶜ)
  have hd : IsClopen D := (ha.inter hb.compl).inter ((ha.compl.inter hc.compl).preimage
    e.continuous)
  have hxd : x ∈ D :=
    ⟨⟨hxa, hxb⟩, show e x ∈ Aᶜ ∩ Cᶜ by rw [he]; exact ⟨hya, hyc⟩⟩
  have dis : ∀ z ∈ D, e z ∉ D := fun _ hz hz' ↦ hz.2.1 hz'.1.1
  refine ⟨clopenSwap e D hd dis, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxd).trans he⟩
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ h.1.2 hpb
  · intro h
    exact h.2.2 (by rw [e.apply_symm_apply]; exact hpc)

/-- Inside the fixed point's component no global orbit hypothesis is needed.
Only the case of a cut there requires any additional assumption. -/
theorem move_inside {p x y : X}
    (hc : HasCutPoint (connectedComponent p) → StronglyTwoHomogeneousSpace (connectedComponent p))
    (hx : x ∈ connectedComponent p) (hy : y ∈ connectedComponent p)
    (hxp : x ≠ p) (hyp : y ≠ p) : ∃ g : X ≃ₜ X, g p = p ∧ g x = y := by
  let a : connectedComponent p := ⟨p, mem_connectedComponent⟩
  let b : connectedComponent p := ⟨x, hx⟩
  let c : connectedComponent p := ⟨y, hy⟩
  by_cases hs : IsPreconnected ({a}ᶜ : Set (connectedComponent p))
  · obtain ⟨g, hg, h⟩ := move_off {p} (hs.image _ continuous_subtypeVal.continuousOn) (by
      rw [Finset.coe_singleton]
      rintro _ ⟨z, hz, rfl⟩ he
      exact hz (Subtype.ext (mem_singleton_iff.mp he)))
      (show x ∈ _ from ⟨b, fun h ↦ hxp (congrArg Subtype.val (mem_singleton_iff.mp h)), rfl⟩)
      (show y ∈ _ from ⟨c, fun h ↦ hyp (congrArg Subtype.val (mem_singleton_iff.mp h)), rfl⟩)
    exact ⟨g, hg p (Finset.mem_singleton_self _), h⟩
  have : ConnectedSpace (connectedComponent p) :=
    isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have := hc ⟨⟨a, hs⟩⟩
  obtain ⟨g, hg, h⟩ := StronglyTwoHomogeneousSpace.out a b a c
    (fun h ↦ hxp (congrArg Subtype.val h.symm)) (fun h ↦ hyp (congrArg Subtype.val h.symm))
  have ho : IsClopen (connectedComponent p) :=
    isClopen_component ⟨x, hx, p, mem_connectedComponent, hxp⟩
  refine ⟨extendClopenHomeomorph ho g, ?_, ?_⟩
  · simp only [extendClopenHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      mem_connectedComponent, ↓reduceDIte]
    exact congrArg Subtype.val hg
  simp only [extendClopenHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hx,
    ↓reduceDIte]
  exact congrArg Subtype.val h

/-- The orbit criterion for one point stabilizer only needs the cut-point
hypothesis in the component of the fixed point. -/
theorem stabilizer_of_component {p x y : X}
    (hc : HasCutPoint (connectedComponent p) → StronglyTwoHomogeneousSpace (connectedComponent p))
    (hxp : x ≠ p) (hyp : y ≠ p) :
    (∃ g : X ≃ₜ X, g p = p ∧ g x = y) ↔
      (∃ e : X ≃ₜ X, e x = y) ∧ (x ∈ connectedComponent p ↔ y ∈ connectedComponent p) := by
  constructor
  · rintro ⟨e, hp, he⟩
    exact ⟨⟨e, he⟩, by simpa [hp, he] using (map_component_iff e x p).symm⟩
  rintro ⟨⟨e, he⟩, hm⟩
  by_cases hx : x ∈ connectedComponent p
  · exact move_inside hc hx (hm.mp hx) hxp hyp
  exact move_outside hx (mt hm.mpr hx) e he

end TopologyByExample.HomogeneousCut
