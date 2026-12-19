/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsIff

/-!
# The second factor of a circle product

A homeomorphism between products of connected and totally disconnected
spaces descends uniquely to the second factors. This makes the countable
factor in the classification of groups with a countable dispersion set
and an essential loop intrinsic to the topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The map on totally disconnected factors forced by a homeomorphism. -/
theorem existsUnique_homeomorph_snd {A B Y Z : Type*}
    [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace Y] [TopologicalSpace Z]
    [ConnectedSpace A] [ConnectedSpace B] [TotallyDisconnectedSpace Y]
    [TotallyDisconnectedSpace Z] (e : A × Y ≃ₜ B × Z) :
    ∃! d : Y ≃ₜ Z, ∀ p : A × Y, d p.2 = (e p).2 := by
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  obtain ⟨b⟩ := (inferInstance : Nonempty B)
  have h (y : Y) (x : A) : (e (a, y)).2 = (e (x, y)).2 :=
    TotallyDisconnectedSpace.eq_of_continuous (fun t : A ↦ (e (t, y)).2)
      (e.continuous.comp (continuous_id.prodMk continuous_const)).snd a x
  have k (z : Z) (x : B) : (e.symm (b, z)).2 = (e.symm (x, z)).2 :=
    TotallyDisconnectedSpace.eq_of_continuous (fun t : B ↦ (e.symm (t, z)).2)
      (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).snd b x
  let d : Y ≃ₜ Z := {
    toFun := fun y ↦ (e (a, y)).2
    invFun := fun z ↦ (e.symm (b, z)).2
    left_inv := fun y ↦ (k _ (e (a, y)).1).trans (congrArg Prod.snd (e.symm_apply_apply (a, y)))
    right_inv := fun z ↦ (h _ (e.symm (b, z)).1).trans
      (congrArg Prod.snd (e.apply_symm_apply (b, z)))
    continuous_toFun := (e.continuous.comp (continuous_const.prodMk continuous_id)).snd
    continuous_invFun := (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd }
  exact ⟨d, fun p ↦ h p.2 p.1, fun g hg ↦ Homeomorph.ext fun y ↦ hg (a, y)⟩

namespace DispersionCosets

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  [T2Space G] [HasCountableDispersionSet G]

/-- An essential loop already forces an infinite fundamental group somewhere. -/
theorem hasLoop_iff : HasLoop G ↔ ¬FiniteFundamentalGroupSpace G := by
  refine ⟨fun h ↦ ?_, loop_of_not_finite⟩
  obtain ⟨hc, ht, -⟩ := quotient h
  exact ((countable_products_iff (Z := G)).mpr (by
    exact ⟨G ⧸ Subgroup.pathComponentOne G, inferInstance, ht, hc,
      ⟨inferInstance, inferInstance⟩, circle_product h⟩)).2.2.2

/-- Every totally disconnected factor accompanying a circle is homeomorphic to the coset space. -/
theorem quotient_unique (h : HasLoop G) {Y : Type*} [TopologicalSpace Y]
    [TotallyDisconnectedSpace Y] (e : G ≃ₜ Circle × Y) :
    Nonempty ((G ⧸ Subgroup.pathComponentOne G) ≃ₜ Y) := by
  obtain ⟨_, _, _⟩ := quotient h
  obtain ⟨f⟩ := circle_product h
  obtain ⟨d, -⟩ := existsUnique_homeomorph_snd (f.symm.trans e)
  exact ⟨d⟩

end DispersionCosets

end TopologyByExample
