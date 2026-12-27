/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPairActions
public import TopologyByExample.Spaces.IdealPointStabilizers
public import TopologyByExample.Theorems.SparseCubeModel

/-!
# Changing the target of an ideal point function space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

/-- A product of targets gives a product of pointwise function spaces. -/
def targetProduct (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    I.Functions (Y × Z) ≃ₜ I.Functions Y × I.Functions Z where
  toFun f := (⟨fun x ↦ (f.val x).1, f.property.fst⟩, ⟨fun x ↦ (f.val x).2, f.property.snd⟩)
  invFun z := ⟨fun x ↦ (z.1.val x, z.2.val x), z.1.property.prodMk z.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := Continuous.prodMk
    (Continuous.subtype_mk (continuous_pi fun d ↦ (I.continuous_eval d).fst) _)
    (Continuous.subtype_mk (continuous_pi fun d ↦ (I.continuous_eval d).snd) _)
  continuous_invFun := Continuous.subtype_mk (continuous_pi fun d ↦
    ((I.continuous_eval d).comp continuous_fst).prodMk
      ((I.continuous_eval d).comp continuous_snd)) _

theorem reflect_connected [PreconnectedSpace (I.Functions Y)] : PreconnectedSpace Y :=
  (show Surjective fun f : I.Functions Y ↦ f.val I.star from
    fun y ↦ ⟨⟨fun _ ↦ y, continuous_const⟩, rfl⟩).denseRange.preconnectedSpace
      (I.continuous_eval I.star)

theorem reflect_pathless [TotallyPathDisconnectedSpace (I.Functions Y)] :
    TotallyPathDisconnectedSpace Y := by
  let f (y : Y) : I.Functions Y := ⟨fun _ ↦ y, continuous_const⟩
  have hf : Continuous f := Continuous.subtype_mk (continuous_pi fun _ ↦ continuous_id) _
  refine ⟨fun a b h ↦ ?_⟩
  exact congrArg (fun u : I.Functions Y ↦ u.val I.star)
    (TotallyPathDisconnectedSpace.eq_of_joined (f a) (f b) (h.map hf))

theorem pathless [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (I.Functions Y) :=
  ⟨fun _ _ h ↦ Subtype.ext (funext fun d ↦ TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map (I.continuous_eval d)))⟩

theorem local_reflect [Infinite I.Domain] [AddGroup Y] [IsTopologicalAddGroup Y]
    [FirstCountableTopology Y] [T1Space Y] [LocallyConnectedSpace (I.Functions Y)] :
    PreconnectedSpace Y := by
  let M := I.functionModel Y
  obtain ⟨x, _⟩ := M.origin
  let W := connectedComponent x
  obtain ⟨F, hF⟩ := M.free (W := W) isOpen_connectedComponent ⟨x, mem_connectedComponent⟩
  obtain ⟨d, hd⟩ := F.finite_toSet.exists_notMem
  have h : (fun z ↦ M.f z d) '' W = univ := eq_univ_of_forall (hF d hd)
  exact ⟨h ▸ isPreconnected_connectedComponent.image _ (M.eval d).continuousOn⟩

end System

end TopologyByExample.IdealPoint
