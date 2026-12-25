/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Transport

/-!
# Asking about an intermediate extension

A bounded question can ask whether the generic meets an internal
Boolean value. Apply this to the image of the joint value of requests
at an earlier stage. Even unbounded questions are then evaluated in
their original intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open TransitiveModel ForcingPoset CompleteEmbedding

variable {M N : CTM.{u}} {P Q : ForcingPoset M.carrier} {R : ForcingPoset N.carrier}
  {G H : Set ZFSet.{u}}

namespace Request

/-- Ask if the generic filter meets the actual ground code of a Boolean value. -/
def detect (a : P.completion) : Request P where
  sign := true
  formula := .bex 0 (.mem 0 2)
  env := envCons (gDot P.P P.one) (fun _ => check P.one (P.openCode a.val))
  mem
    | 0 => gDot_mem P
    | _ + 1 => check_mem P.one_mem (mem_completion.mp a.property)
  name
    | 0 => isName_gDot P.one_mem_P
    | _ + 1 => isName_check P.one_mem_P _

theorem detect_delta0 (a : P.completion) : ZFFormula.IsDelta0Formula (detect a).formula :=
  .bex 0 (.mem 0 2)

theorem detect_holds (a : P.completion) (hg : IsGeneric P G) :
    (detect a).Holds G ↔ hg.point a := by
  let ρ := val G ∘ (detect a).env
  have h0 : ρ 0 = genericSet P G := val_gDot hg.toIsFilter
  have h1 : ρ 1 = P.openCode a.val := val_check hg.one_mem _
  have hm : ρ 0 ∈ genericExtension M.carrier P.P G :=
    h0.symm ▸ genericSet_mem_genericExtension P hg.toIsFilter
  change Realize (genericExtension M.carrier P.P G) (.bex 0 (.mem 0 2)) ρ ↔ _
  rw [realize_bex_of_transitive
    (isTransitiveClass_genericExtension TransitiveModel.trans _ _) hm]
  change (∃ p ∈ ρ 0, p ∈ ρ 1) ↔ _
  rw [h0, h1, hg.point_apply, hits]
  exact exists_congr fun _ => and_congr_left' (mem_genericSet hg.subset)

theorem detect_value (a : P.completion) : (detect a).value = a := by
  apply eq_of_point
  intro G hg
  rw [Request.point_value _ hg, detect_holds _ hg]

end Request

variable (i : CompleteEmbedding P Q) (rs : List (Request P))

/-- Ask in the larger forcing about the answers in a smaller extension.
Only the code of the transported truth value is used. -/
def observe : Request Q := Request.detect (i.internalHom (value rs))

theorem observe_value : (observe i rs).value = i.internalHom (value rs) :=
  Request.detect_value _

theorem observe_holds (hh : IsGeneric Q H) :
    (observe i rs).Holds H ↔ Holds rs (i.preimage H) := by
  rw [observe, Request.detect_holds _ hh, ← point_value rs (i.preimage_isGeneric hh)]
  exact i.evaluates_values hh _

/-- The observation method still works after enlarging the ground.
The observed answers belong to the original ground's extension. -/
theorem detect_transport_holds {h : M.carrier ⊆ N.carrier} (j : CompleteEmbedding (P.over h) R)
    (hh : IsGeneric R H) :
    (Request.detect (j.transport (value rs))).Holds H ↔ Holds rs (j.preimage H) := by
  rw [Request.detect_holds _ hh, j.point_transport _ hh]
  exact point_value rs (j.preimage_isGeneric hh).ground

end TopologyByExample.Forcing.Joint
