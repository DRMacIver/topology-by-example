/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Order.FixedPoints
import Mathlib.Topology.ContinuousMap.T0Sierpinski
import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# Products with the fixed point property

The product of two spaces with the fixed point property need not have the fixed point property. It
does when the second coordinate of every self-map is constant on each copy of the first factor.
This happens when the first factor is path connected and the second is totally path disconnected
(`fixedPoint_prod`). If moreover the second factor is rigid, every homeomorphism of the product
preserves the second coordinate, so the product is not homogeneous (`not_homogeneous_prod`).

Every power of the Sierpiński space has the fixed point property, by the least fixed point of a
monotone map (`fixedPoint_sierpinski`), and so does its product with a T₁ space with the fixed
point property (`fixedPoint_prod_sierpinski`).

Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov, as part of the solutions
of open problems on spaces with the fixed point property. Claude (Anthropic's AI model) moved it to
a module of its own under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FixedPointProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous self-map of the product of a path connected and a totally path disconnected
space descends to the second factor. -/
theorem snd_eq [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    {f : X × Y → X × Y} (hf : Continuous f) (x x' : X) (y : Y) :
    (f (x, y)).2 = (f (x', y)).2 :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathPreconnectedSpace.joined x x').map
      (hf.snd.comp (continuous_id.prodMk continuous_const)))

/-- Fix the second coordinate first, then restrict to its invariant fiber. -/
theorem fixedPoint_prod [Nonempty X] [PathPreconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] (hx : FixedPointProperty X) (hy : FixedPointProperty Y) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  let x₀ := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x₀, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, y)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  exact ⟨(x, y), Prod.ext hx' ((snd_eq hf x x₀ y).trans hy')⟩

/-- Rigidity of the second factor forces every homeomorphism of the product
to preserve its second coordinate. -/
theorem snd_homeomorph [PathPreconnectedSpace X] [TotallyPathDisconnectedSpace Y]
    (hr : RigidSpace Y) (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) : (e (x, y)).2 = y := by
  let g : Y ≃ₜ Y := {
    toFun := fun z ↦ (e (x, z)).2
    invFun := fun z ↦ (e.symm (x, z)).2
    left_inv := fun z ↦ (snd_eq e.symm.continuous x (e (x, z)).1 (e (x, z)).2).trans
      (congrArg Prod.snd (e.symm_apply_apply (x, z)))
    right_inv := fun z ↦ (snd_eq e.continuous x (e.symm (x, z)).1 (e.symm (x, z)).2).trans
      (congrArg Prod.snd (e.apply_symm_apply (x, z)))
    continuous_toFun := e.continuous.snd.comp (continuous_const.prodMk continuous_id)
    continuous_invFun := e.symm.continuous.snd.comp (continuous_const.prodMk continuous_id) }
  exact DFunLike.congr_fun (hr.out g) y

/-- Distinct path components of the product cannot be interchanged. -/
theorem not_homogeneous_prod [Nonempty X] [PathPreconnectedSpace X] [Nontrivial Y]
    [TotallyPathDisconnectedSpace Y] (hr : RigidSpace Y) : ¬HomogeneousSpace (X × Y) := by
  intro h
  let x := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  obtain ⟨e, he⟩ := h.out (x, y) (x, z)
  exact hyz ((snd_homeomorph hr e x y).symm.trans (congrArg Prod.snd he))

/-- Specialization on a Sierpiński power is reverse pointwise implication. -/
theorem power_specializes {ι : Type*} {u v : ι → Prop} : u ⤳ v ↔ v ≤ u :=
  specializes_pi.trans (forall_congr' fun _ ↦ Topology.IsUpperSet.specializes_iff_le)

/-- Every continuous map of a power of the Sierpiński space is monotone
for the pointwise order, so its least fixed point supplies a witness. -/
theorem fixedPoint_sierpinski (ι : Type*) : FixedPointProperty (ι → Prop) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : (ι → Prop) →o (ι → Prop) := ⟨f, fun _ _ hu ↦
    power_specializes.mp ((power_specializes.mpr hu).map hf)⟩
  exact ⟨g.lfp, g.map_lfp⟩

/-- The top element specializes to every point of a Sierpiński power. The
first coordinate of a self-map is constant on each such fiber when the
first factor is T₁. -/
theorem fixedPoint_prod_sierpinski [T1Space X] (ι : Type*) (h : FixedPointProperty X) :
    FixedPointProperty (X × (ι → Prop)) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ (f (x, ⊤)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨z, hz⟩ := (fixedPoint_sierpinski ι).out (fun z ↦ (f (x, z)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have hs : ⊤ ⤳ z := power_specializes.mpr le_top
  have he := hs.map (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, z), Prod.ext (he.eq.symm.trans hx) hz⟩

/-- Distinct comparable points in one fiber disprove the T₁ property. -/
theorem not_t1_prod_sierpinski [Nonempty X] (ι : Type*) [Nonempty ι] :
    ¬T1Space (X × (ι → Prop)) := by
  intro _
  let x := Classical.choice (inferInstance : Nonempty X)
  have hs : (⊤ : ι → Prop) ⤳ ⊥ := power_specializes.mpr le_top
  exact top_ne_bot (congrArg Prod.snd ((specializes_refl x).prod hs).eq)

end TopologyByExample.FixedPointProducts
