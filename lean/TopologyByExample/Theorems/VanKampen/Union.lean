/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Free
public import TopologyByExample.Theorems.FreeProductGroups
import TopologyByExample.Theorems.SimplyConnectedAttachment
import Mathlib.Tactic.TypeStar

/-!
# Binary free products on fundamental groups

The isomorphism from the fundamental group of a union over a simply
connected intersection identifies the two inclusion maps. In particular
adjoining a simply connected open set this way preserves the fundamental
group at every old basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Monoid
open scoped Monoid.Coprod

namespace TopologyByExample.VanKampen

variable {X : Type*} [TopologicalSpace X] {U V : Set X} {r : X}

/-- When the intersection is simply connected, the two inclusion maps give
exactly the two embeddings into a binary free product. -/
theorem coprod [PathConnectedSpace U] [PathConnectedSpace V]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (hi : IsSimplyConnected (U ∩ V))
    (hr : r ∈ U ∩ V) :
    ∃ A : FundamentalGroup X r ≃* (FundamentalGroup U ⟨r, hr.1⟩ ∗ FundamentalGroup V ⟨r, hr.2⟩),
      A.toMonoidHom.comp (inclusion hr.1) = Coprod.inl ∧
      A.toMonoidHom.comp (inclusion hr.2) = Coprod.inr := by
  let W (i : Bool) := bif i then V else U
  have ho (i) : IsOpen (W i) := by cases i <;> assumption
  have hm (i) : r ∈ W i := by
    cases i
    · exact hr.1
    · exact hr.2
  have hp (i) : IsPathConnected (W i) := by
    rw [isPathConnected_iff_pathConnectedSpace]
    cases i <;> assumption
  let G (i) := FundamentalGroup (W i) ⟨r, hm i⟩
  obtain ⟨A, hA⟩ := binaryFreeProduct (G := G) ho hc hm hp hi (fun _ ↦ MulEquiv.refl _)
  refine ⟨A.trans (GroupTheory.binaryCoprod G), ?_, ?_⟩
  · refine MonoidHom.ext fun x ↦ ?_
    exact congrArg (GroupTheory.binaryCoprod G) (DFunLike.congr_fun (hA false) x)
  · refine MonoidHom.ext fun x ↦ ?_
    exact congrArg (GroupTheory.binaryCoprod G) (DFunLike.congr_fun (hA true) x)

/-- The free product formula with independent choices of basepoints. -/
theorem fundamentalGroup [PathConnectedSpace U] [PathConnectedSpace V] [PathConnectedSpace X]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (hi : IsSimplyConnected (U ∩ V))
    (x : X) (u : U) (v : V) :
    Nonempty (FundamentalGroup X x ≃* (FundamentalGroup U u ∗ FundamentalGroup V v)) := by
  obtain ⟨r, hr⟩ := hi.nonempty
  obtain ⟨A, -⟩ := coprod hu hv hc hi hr
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x r).trans
    (A.trans ((FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ u).coprodCongr
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ v)))⟩

/-- Inclusion induces an isomorphism when the added open set and the overlap
are simply connected. No local hypotheses on either space are needed. -/
theorem inclusion_bijective [PathConnectedSpace U] [SimplyConnectedSpace V]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (hi : IsSimplyConnected (U ∩ V))
    (x : U) : Function.Bijective (FundamentalGroup.map
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) x) := by
  rw [union_comm] at hc
  rw [inter_comm] at hi
  obtain ⟨r, hr⟩ := hi.nonempty
  obtain ⟨A, -, he⟩ := coprod hv hu hc hi hr
  apply bijective_fundamentalGroup_map_of_joined _
    (PathConnectedSpace.joined (⟨r, hr.2⟩ : U) x)
  apply (Function.Bijective.of_comp_iff' A.bijective _).mp
  change Function.Bijective (A.toMonoidHom.comp (inclusion hr.2))
  rw [he]
  exact GroupTheory.coprod_inr_bijective _ _

end TopologyByExample.VanKampen
