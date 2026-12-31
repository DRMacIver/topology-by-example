/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Homotopy types of open sets in the row construction

Every open set is homotopy equivalent to its trace on the base. Restricting
the set by a condition on the feet of its points allows an arbitrary smaller
open trace. In particular, local contractibility is equivalent to that of
the base, with no assumptions on the spaces at the two distinguished sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.CoreCube.Space

open LocalHomotopy

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Collapsing to the sites restricts to a homotopy equivalence on every set
which contains the sites of all its points. -/
def traceEquiv {U : Set (Space A S T)} (hU : ∀ x ∈ U, base (foot x) ∈ U) :
    U ≃ₕ ↥(base ⁻¹' U) where
  toFun := ⟨fun x ↦ ⟨foot x.val, hU x.val x.property⟩,
    (continuous_foot.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun y ↦ ⟨base y.val, y.property⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := SpecializationContractions.homotopic_of_specializes
    fun x ↦ (subtype_specializes_iff _ _).mpr (foot_specializes x.val)
  right_inv := Homotopic.refl _

/-- An open set has the homotopy type of its trace on the base. -/
def openTraceEquiv {U : Set (Space A S T)} (hU : IsOpen U) : U ≃ₕ ↥(base ⁻¹' U) :=
  traceEquiv (open_iff.mp hU).site

/-- The full preimage of an arbitrary subset of the base has its homotopy type. -/
def preimageEquiv (W : Set A.B) : ↥((foot : Space A S T → A.B) ⁻¹' W) ≃ₕ W :=
  traceEquiv (U := foot ⁻¹' W) (fun _ h ↦ h)

/-- If an open-set property is determined by the trace, then so is the
existence of a basis of open sets with that property. -/
theorem basis_iff_trace {p : Set (Space A S T) → Prop} {q : Set A.B → Prop}
    (hp : ∀ U, IsOpen U → (p U ↔ q (base ⁻¹' U))) : Basis p ↔ Basis q := by
  constructor
  · intro h b V hV
    obtain ⟨U, hU, ho, hs, hu⟩ := h (base b) _
      (continuous_foot.continuousAt.preimage_mem_nhds hV)
    exact ⟨_, continuous_base.continuousAt.preimage_mem_nhds hU, ho.preimage continuous_base,
      fun _ hx ↦ hs hx, (hp U ho).mp hu⟩
  · intro h x V hV
    obtain ⟨O, hs, ho, hx⟩ := mem_nhds_iff.mp hV
    obtain ⟨W, hw, how, hwo, hq⟩ := h (foot x) _
      ((ho.preimage continuous_base).mem_nhds ((open_iff.mp ho).site x hx))
    have hu := ho.inter (how.preimage continuous_foot)
    refine ⟨_, hu.mem_nhds ⟨hx, show foot x ∈ W from mem_of_mem_nhds hw⟩, hu,
      inter_subset_left.trans hs, (hp _ hu).mpr ?_⟩
    change q ((base ⁻¹' O) ∩ W)
    rwa [inter_eq_self_of_subset_right hwo]

/-- The row space has a basis of contractible open sets exactly when the base does. -/
theorem localContractible_iff :
    LocalContractible (Space A S T) ↔ LocalContractible A.B :=
  basis_iff_trace fun _ ho ↦ (openTraceEquiv ho).contractibleSpace_iff

/-- The row space has a basis of simply connected open sets exactly when the base does. -/
theorem localSimple_iff : LocalSimple (Space A S T) ↔ LocalSimple A.B :=
  basis_iff_trace fun _ ho ↦ (openTraceEquiv ho).simplyConnectedSpace_iff

/-- A contractible neighbourhood at each base point suffices to give one at
each point of the row space. The neighbourhood need not be open. -/
theorem weakLocalContractible (h : WeakLocalContractible A.B) :
    WeakLocalContractible (Space A S T) := by
  intro x
  obtain ⟨W, hw, hc⟩ := h (foot x)
  refine ⟨_, continuous_foot.continuousAt.preimage_mem_nhds hw, ?_⟩
  exact (preimageEquiv W).contractibleSpace_iff.mpr hc

/-- A simply connected neighbourhood at each base point also lifts to one
at each point of the row space. -/
theorem weakLocalSimple (h : WeakLocalSimple A.B) : WeakLocalSimple (Space A S T) := by
  intro x
  obtain ⟨W, hw, hc⟩ := h (foot x)
  refine ⟨_, continuous_foot.continuousAt.preimage_mem_nhds hw, ?_⟩
  exact (preimageEquiv W).simplyConnectedSpace_iff.mpr hc

/-- The relative form of local contractibility is likewise equivalent to its
counterpart in the base. -/
theorem lc_iff : LocallyContractibleSpace (Space A S T) ↔ LocallyContractibleSpace A.B := by
  constructor
  · intro h b V hv
    obtain ⟨U, hUV, hu, hc⟩ := h (base b) _
      (continuous_foot.continuousAt.preimage_mem_nhds hv)
    let i := (⟨base, continuous_base⟩ : C(A.B, Space A S T)).restrictPreimage U
    let r := (⟨foot, continuous_foot⟩ : C(Space A S T, A.B)).restrictPreimage V
    exact ⟨base ⁻¹' U, fun _ hx ↦ hUV hx, continuous_base.continuousAt.preimage_mem_nhds hu,
      (hc.comp_left i).comp_right r⟩
  · intro h x U hu
    obtain ⟨O, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨W, hw, hn, hc⟩ := h (foot x) _
      ((ho.preimage continuous_base).mem_nhds ((open_iff.mp ho).site x hx))
    let V := O ∩ foot ⁻¹' W
    let i : C(V, W) := ⟨fun z ↦ ⟨foot z.val, z.property.2⟩,
      (continuous_foot.comp continuous_subtypeVal).subtype_mk _⟩
    let j : C(↥(base ⁻¹' O), U) := ⟨fun z ↦ ⟨base z.val, hs z.property⟩,
      (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
    obtain ⟨y, hy⟩ := (hc.comp_left i).comp_right j
    refine ⟨V, inter_subset_left.trans hs, Filter.inter_mem (ho.mem_nhds hx)
      (continuous_foot.continuousAt.preimage_mem_nhds hn), y, Homotopic.trans ?_ hy⟩
    exact Homotopic.symm (SpecializationContractions.homotopic_of_specializes
      fun z ↦ (subtype_specializes_iff _ _).mpr (foot_specializes z.val))

end TopologyByExample.CoreCube.Space
