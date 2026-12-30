/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OmegaResolvablePi
import TopologyByExample.Theorems.Resolvability
import Mathlib.Order.Preorder.Finite
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Tactic.TypeStar

/-!
# Resolvability from specialisation and open orbits

If every nonempty open set contains an upper cone of a preorder, density in the upper
set topology implies density in the original topology. Applying this to specialisation
and to its opposite gives resolvability criteria in the absence of closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private def ContainsCones (r : X → X → Prop) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x : X, ∀ y, r x y → y ∈ U

private theorem dense_of_cones [Preorder X] (hc : ContainsCones (· ≤ · : X → X → Prop))
    {D : Set X} (hd : @Dense X (upperSet X) D) : Dense D := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx⟩ := hc U hu hn
  have ho : @IsOpen X (upperSet X) (Ici x) := IsUpperSet.Ici x
  obtain ⟨y, hy, hd⟩ := (@dense_iff_inter_open X (upperSet X) D).mp hd _ ho ⟨x, le_rfl⟩
  exact ⟨y, hx y hy, hd⟩

private theorem resolvable_of_cones [Preorder X] (hc : ContainsCones (· ≤ · : X → X → Prop))
    (hs : ∀ x : X, ∃ y ≠ x, x ≤ y) : ResolvableSpace X := by
  have hr : @ResolvableSpace X (upperSet X) := by
    let : TopologicalSpace X := upperSet X
    have : CountablePiCharacter X := CountablePiCharacter.of_first
    apply ResolvableSpace.of_countablePiCharacter
    rintro ⟨x, hx⟩
    change IsUpperSet ({x} : Set X) at hx
    obtain ⟨y, hne, hy⟩ := hs x
    exact hne (hx hy rfl)
  obtain ⟨A, B, ha, hb, hab⟩ := hr
  exact ⟨A, B, dense_of_cones hc ha, dense_of_cones hc hb, hab⟩

private theorem omegaResolvable_of_cones [PartialOrder X]
    (hc : ContainsCones (· ≤ · : X → X → Prop))
    (hs : ∀ x : X, ∃ y ≠ x, x ≤ y) : OmegaResolvableSpace X := by
  have hr : @OmegaResolvableSpace X (upperSet X) := by
    let : TopologicalSpace X := upperSet X
    have : CountablePiCharacter X := CountablePiCharacter.of_first
    refine OmegaResolvableSpace.iff_infinite_open.mpr fun U hu hn hf ↦ ?_
    change IsUpperSet U at hu
    obtain ⟨x, hx, hm⟩ := hf.exists_maximal hn
    obtain ⟨y, hne, hy⟩ := hs x
    exact hne (le_antisymm (hm (hu hy hx) hy) hy)
  obtain ⟨D, hd, hdis⟩ := hr
  exact ⟨D, fun n ↦ dense_of_cones hc (hd n), hdis⟩

private theorem other_specialisation (h : ¬ HasClosedPoint X) (x : X) :
    ∃ y ≠ x, x ⤳ y := by
  by_contra! hn
  apply h
  refine ⟨x, closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)⟩
  intro y hy
  by_contra hne
  exact hn y hne (specializes_iff_mem_closure.mpr hy)

private theorem cones_of_quasiRegular (h : QuasiRegularSpace X) :
    ContainsCones (Specializes : X → X → Prop) := by
  intro U hu hn
  obtain ⟨V, -, ⟨x, hx⟩, hv⟩ := h U hu hn
  exact ⟨x, fun _ hy ↦ hv (hy.mem_closed isClosed_closure (subset_closure hx))⟩

private theorem generalisation_cones : ContainsCones (fun x y : X ↦ y ⤳ x) := by
  rintro U hu ⟨x, hx⟩
  exact ⟨x, fun _ hy ↦ hy.mem_open hu hx⟩

private theorem other_generalisation [OpenOrbitsSpace X] (h : ¬ HasClosedPoint X) (x : X) :
    ∃ y ≠ x, y ⤳ x := by
  obtain ⟨z, hne, hz⟩ := other_specialisation h x
  obtain ⟨e, he⟩ := hz.mem_open (OpenOrbitsSpace.out z) ⟨Homeomorph.refl X, rfl⟩
  refine ⟨e x, fun hx ↦ hne (e.injective (he.trans hx.symm)), ?_⟩
  simpa only [he] using hz.map e.continuous

/-- An R₀ space without closed points is resolvable. -/
theorem ResolvableSpace.of_r0_noClosed [R0Space X] (h : ¬ HasClosedPoint X) :
    ResolvableSpace X := by
  let : Preorder X := specializationPreorder X
  apply resolvable_of_cones generalisation_cones
  intro x
  obtain ⟨y, hne, hy⟩ := other_specialisation h x
  exact ⟨y, hne, hy.symm⟩

/-- A quasi-regular space without closed points is resolvable. -/
theorem QuasiRegularSpace.resolvable_of_noClosed (hq : QuasiRegularSpace X)
    (h : ¬ HasClosedPoint X) : ResolvableSpace X := by
  let : Preorder X := Preorder.lift (fun x : X ↦ 𝓝 x)
  exact resolvable_of_cones (cones_of_quasiRegular hq) (other_specialisation h)

/-- A quasi-regular T₀ space without closed points is ω-resolvable. -/
theorem QuasiRegularSpace.omegaResolvable_of_noClosed [T0Space X] (hq : QuasiRegularSpace X)
    (h : ¬ HasClosedPoint X) : OmegaResolvableSpace X := by
  let : PartialOrder X := PartialOrder.lift (fun x : X ↦ 𝓝 x) nhds_injective
  exact omegaResolvable_of_cones (cones_of_quasiRegular hq) (other_specialisation h)

/-- Open orbits and the absence of closed points imply resolvability. -/
theorem OpenOrbitsSpace.resolvable_of_noClosed [OpenOrbitsSpace X]
    (h : ¬ HasClosedPoint X) : ResolvableSpace X := by
  let : Preorder X := specializationPreorder X
  exact resolvable_of_cones generalisation_cones (other_generalisation h)

/-- A T₀ space with open orbits and no closed points is ω-resolvable. -/
theorem OpenOrbitsSpace.omegaResolvable_of_noClosed [OpenOrbitsSpace X] [T0Space X]
    (h : ¬ HasClosedPoint X) : OmegaResolvableSpace X := by
  let : PartialOrder X := specializationOrder X
  exact omegaResolvable_of_cones generalisation_cones (other_generalisation h)

end TopologyByExample
