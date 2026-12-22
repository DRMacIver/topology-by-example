/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Semilocal contractibility and products

Pair the two contracting homotopies on a product neighbourhood.
A section and a retraction recover the corresponding property of a factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Neighbourhoods contracting in each coordinate give a product neighbourhood
contracting in the ambient product, even when a factor is empty. -/
theorem SemiContractible.prod (hx : SemiContractible X) (hy : SemiContractible Y) :
    SemiContractible (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, a, ha⟩ := hx x
  obtain ⟨V, hv, b, hb⟩ := hy y
  let i : C(↥(U ×ˢ V), U × V) :=
    ⟨fun z ↦ (⟨z.val.1, z.property.1⟩, ⟨z.val.2, z.property.2⟩),
      (continuous_subtypeVal.fst.subtype_mk _).prodMk (continuous_subtypeVal.snd.subtype_mk _)⟩
  exact ⟨_, prod_mem_nhds hu hv, (a, b), (ha.prodMap hb).comp (.refl i)⟩

/-- Pull a contracting neighbourhood back along a section. -/
theorem SemiContractible.retract {i : X → Y} {r : Y → X} (h : SemiContractible Y)
    (hi : Continuous i) (hr : Continuous r) (hri : Function.LeftInverse r i) :
    SemiContractible X := by
  intro x
  obtain ⟨U, hu, hU⟩ := h (i x)
  let j : C(↥(i ⁻¹' U), U) :=
    ⟨fun z ↦ ⟨i z.val, z.property⟩, (hi.comp continuous_subtypeVal).subtype_mk _⟩
  refine ⟨_, hi.continuousAt.preimage_mem_nhds hu, ?_⟩
  have e : ((⟨r, hr⟩ : C(Y, X)).comp
      ((⟨Subtype.val, continuous_subtypeVal⟩ : C(U, Y)).comp j)) =
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(↥(i ⁻¹' U), X)) :=
    ContinuousMap.ext fun z ↦ hri z.val
  change (⟨Subtype.val, continuous_subtypeVal⟩ : C(↥(i ⁻¹' U), X)).Nullhomotopic
  rw [← e]
  exact (hU.comp_left j).comp_right _

/-- For a nonempty product both factor conditions are necessary and sufficient. -/
theorem semiContractible_prod_iff [Nonempty X] [Nonempty Y] :
    SemiContractible (X × Y) ↔ SemiContractible X ∧ SemiContractible Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨fun h ↦ ⟨h.retract (continuous_id.prodMk (continuous_const (y := y)))
    continuous_fst (fun _ ↦ rfl), h.retract ((continuous_const (y := x)).prodMk continuous_id)
    continuous_snd (fun _ ↦ rfl)⟩, fun h ↦ h.1.prod h.2⟩

end TopologyByExample.LocalHomotopy
