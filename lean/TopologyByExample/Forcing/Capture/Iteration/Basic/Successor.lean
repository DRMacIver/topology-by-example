/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastDense

/-!
# Splitting and assembling successor generics

A generic filter at the successor is determined by its projection and
a generic filter of trees over the corresponding prefix extension.
Both descriptions give exactly the same generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {G H K : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

/-- The projection of a generic at the successor cut to the immediate prefix. -/
theorem Iter.prev_generic (I : C.Iter f (insert j j)) (hH : IsGeneric I.poset H) :
    IsGeneric I.prev.poset (C.project j H) :=
  I.project_generic I.prev (sub_succ j) hH

namespace Link

variable (L : Link I m U X)

/-- The generic filter of trees obtained from a successor generic. -/
def trees (hH : IsGeneric I.poset H) : Set ZFSet.{u} :=
  (L.dense (I.prev_generic hH)).image H

/-- Genericity of the tree filter over the prefix extension. -/
theorem generic (hH : IsGeneric I.poset H) :
    IsGeneric (L.system (I.prev_generic hH)).poset (L.trees hH) :=
  (L.dense (I.prev_generic hH)).image_generic (I.quotient_generic I.prev (sub_succ j) hH)

/-- The extension by the successor and the iterated extension coincide. -/
theorem extension (hH : IsGeneric I.poset H) :
    (M.extend _ hH).carrier =
      ((M.extend _ (I.prev_generic hH)).extend _ (L.generic hH)).carrier :=
  (I.quotient_extension I.prev (sub_succ j) hH).trans
    ((L.dense (I.prev_generic hH)).extension (I.quotient_generic I.prev (sub_succ j) hH))

/-- Test membership by looking at the prefix and reading the final tree. -/
theorem mem_iff (hH : IsGeneric I.poset H) (hp : C.Valid (insert j j) p) :
    p ∈ H ↔ restrict p j ∈ C.project j H ∧ lastTree (C.project j H) X j p ∈ L.trees hH := by
  have hG := I.prev_generic hH
  have he := (L.dense hG).inverse_image (I.quotient_generic I.prev (sub_succ j) hH)
  have h : p ∈ H ↔ p ∈ (L.dense hG).inverse (L.trees hH) := by
    unfold trees
    rw [he]
  rw [h]
  change p ∈ (remaining I hG).P ∧ _ ↔ _
  rw [I.mem_quotient I.prev hG]
  exact and_congr_left fun _ ↦ ⟨And.right, fun h ↦ ⟨hp, h⟩⟩

/-- The membership test for an explicitly specified last entry. -/
theorem push_mem_iff (hH : IsGeneric I.poset H) (hp : C.Valid j p)
    (he : e ∈ entries M.carrier wide) :
    push j p e ∈ H ↔ p ∈ C.project j H ∧ val (C.project j H) (apply X e) ∈ L.trees hH := by
  rw [L.mem_iff hH (hp.push I.last_mem he), push_cut hp, lastTree_push hp I.last_mem he]

/-- Assemble a successor filter from a prefix filter and a tree filter. -/
def assemble (hG : IsGeneric I.prev.poset G) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (L.dense hG).inverse K

/-- The assembled filter is generic. -/
theorem assemble_generic (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (L.system hG).poset K) :
    IsGeneric I.poset (L.assemble hG K) :=
  I.from_quotient I.prev (sub_succ j) hG ((L.dense hG).inverse_generic hK)

/-- Projection of an assembled filter recovers the prefix filter. -/
theorem project_assemble (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (L.system hG).poset K) :
    C.project j (L.assemble hG K) = G :=
  I.project_from_quotient I.prev (sub_succ j) hG ((L.dense hG).inverse_generic hK)

/-- Membership in an assembled filter. -/
theorem mem_assemble (hG : IsGeneric I.prev.poset G) :
    p ∈ L.assemble hG K ↔ C.Valid (insert j j) p ∧ restrict p j ∈ G ∧ lastTree G X j p ∈ K := by
  change p ∈ (remaining I hG).P ∧ _ ↔ _
  rw [I.mem_quotient I.prev hG, and_assoc]

/-- Reading the last tree from an assembled filter recovers the tree filter. -/
theorem trees_assemble (hG : IsGeneric I.prev.poset G) (hK : IsGeneric (L.system hG).poset K) :
    L.trees (L.assemble_generic hG hK) = K := by
  let A := L.assemble hG K
  have he : C.project j A = G := L.project_assemble hG hK
  have same (G' : Set ZFSet.{u}) (h' : IsGeneric I.prev.poset G') (e : G' = G) :
      (L.dense h').image A = (L.dense hG).image A := by subst G'; rfl
  have h' := same _ (I.prev_generic (L.assemble_generic hG hK)) he
  exact h'.trans ((L.dense hG).image_inverse hK)

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
