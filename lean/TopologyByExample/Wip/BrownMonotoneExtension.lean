/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Extending homeomorphisms by the identity

A homeomorphism of an open subspace extends over its ambient space if it fixes
the complement of a closed set contained in the subspace. This is the support
control used for radial engulfing in an increasing union of open cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} [TopologicalSpace X] {U K : Set X}

/-- The underlying permutation extending a subspace homeomorphism by the identity. -/
def extendEquiv (e : U ≃ₜ U) : X ≃ X := by
  classical
  exact e.toEquiv.subtypeCongr (Equiv.refl {x : X // x ∉ U})

/-- On the open subspace, the extended permutation is the given homeomorphism. -/
@[simp] theorem extendEquiv_apply_mem (e : U ≃ₜ U) (x : U) :
    extendEquiv e x = (e x : X) := by
  classical
  exact Equiv.Perm.subtypeCongr.left_apply_subtype _ _ x

/-- Outside the subspace, the extended permutation is the identity. -/
theorem extendEquiv_apply_notMem (e : U ≃ₜ U) {x : X} (hx : x ∉ U) :
    extendEquiv e x = x := by
  classical
  exact Equiv.Perm.subtypeCongr.right_apply _ _ hx

/-- Extending a homeomorphism that fixes the complement of `K` still fixes that complement. -/
theorem extendEquiv_eq_of_notMem (e : U ≃ₜ U)
    (hfix : ∀ x : U, (x : X) ∉ K → e x = x) {x : X} (hx : x ∉ K) :
    extendEquiv e x = x := by
  by_cases hxU : x ∈ U
  · simpa only [extendEquiv_apply_mem, hfix ⟨x, hxU⟩ hx] using
      extendEquiv_apply_mem e ⟨x, hxU⟩
  · exact extendEquiv_apply_notMem e hxU

/-- Support inside a closed subset of an open subspace makes extension continuous. -/
theorem continuous_extendEquiv (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) :
    Continuous (extendEquiv e) := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x ∈ U
  · have hc : ContinuousOn (extendEquiv e) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      change Continuous (fun x : U ↦ extendEquiv e x)
      simp_rw [extendEquiv_apply_mem]
      exact continuous_subtypeVal.comp e.continuous
    exact (hc x hx).continuousAt (hU.mem_nhds hx)
  · have hxK : x ∉ K := fun h ↦ hx (hKU h)
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [hK.isOpen_compl.mem_nhds hxK] with y hy
    exact extendEquiv_eq_of_notMem e hfix hy

/-- A homeomorphism with closed support in an open subspace extends by the identity. -/
def extendHomeomorph (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) : X ≃ₜ X where
  toEquiv := extendEquiv e
  continuous_toFun := continuous_extendEquiv hU hK hKU e hfix
  continuous_invFun := continuous_extendEquiv hU hK hKU e.symm fun x hx ↦ by
    exact e.injective (by simpa using (hfix x hx).symm)

/-- The extension agrees with the original map on the subspace. -/
@[simp] theorem extendHomeomorph_apply_mem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    (x : U) : extendHomeomorph hU hK hKU e hfix x = (e x : X) :=
  extendEquiv_apply_mem e x

/-- The extension fixes every point outside the prescribed support. -/
theorem extendHomeomorph_eq_of_notMem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    {x : X} (hx : x ∉ K) : extendHomeomorph hU hK hKU e hfix x = x :=
  extendEquiv_eq_of_notMem e hfix hx

end TopologyByExample.BrownMonotone
