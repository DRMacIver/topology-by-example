/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.ConeExtension
public import TopologyByExample.Forcing.Boolean.Joint.Semantics
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality

/-!
# The canonical forcing for simultaneous answers

For a nonzero meet, restrict the positive Boolean presentation to
the cone below its code. The generics of this ground poset correspond
bijectively to the original generics giving every requested answer.
Each pair yields the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p : ZFSet.{u}}
  {G : Set ZFSet.{u}} (rs ts : List (Request P))

open ForcingPoset CompleteEmbedding

/-- An arbitrary simultaneous forcing condition already gives a ground
poset whose every generic produces a witness. -/
theorem holds_below (hp : Forced rs p) {H} (hh : IsGeneric (P.below hp.1) H) :
    Holds rs (P.belowLift H) :=
  (forced_iff_generics rs hp.1).mp hp _ (belowLift_generic hp.1 hh) (belowLift_mem hp.1 hh)

/-- The actual regular open coding the conjunction. -/
def code : ZFSet.{u} := P.openCode (value rs).val

theorem code_mem (h : value rs ≠ ⊥) : code rs ∈ P.positive :=
  P.mem_positive.mpr ⟨_, (value rs).property, fun he => h (Subtype.ext he), rfl⟩

variable (h : value rs ≠ ⊥) {H : Set ZFSet.{u}}

/-- The canonical forcing obtained by keeping the positive values
below the meet. It is defined before choosing any realizing generic. -/
def restrict : ForcingPoset M.carrier := P.booleanPoset.below (code_mem rs h)

/-- Pull a filter on the restricted Boolean conditions back to the
original forcing. -/
def recover (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  P.booleanEmbedding.preimage (P.booleanPoset.belowLift H)

/-- The filter corresponding to an original generic realizing the questions. -/
def select (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  P.booleanPoset.belowTrace (code rs) (P.booleanEmbedding.push G)

include h in
theorem code_in_push_iff (hg : IsGeneric P G) :
    code rs ∈ P.booleanEmbedding.push G ↔ Holds rs G :=
  (mem_boolean_push hg (code_mem rs h)).trans (point_value rs hg)

theorem recover_generic (hh : IsGeneric (restrict rs h) H) : IsGeneric P (recover P H) :=
  P.booleanEmbedding.preimage_isGeneric (belowLift_generic (code_mem rs h) hh)

theorem recover_holds (hh : IsGeneric (restrict rs h) H) : Holds rs (recover P H) := by
  apply (code_in_push_iff rs h (recover_generic rs h hh)).mp
  rw [recover, P.booleanEmbedding_dense.push_preimage (belowLift_generic (code_mem rs h) hh)]
  exact belowLift_mem (code_mem rs h) hh

theorem select_generic (hg : IsGeneric P G) (hs : Holds rs G) :
    IsGeneric (restrict rs h) (select rs G) :=
  belowTrace_generic (code_mem rs h) (P.booleanEmbedding_dense.push_isGeneric hg)
    ((code_in_push_iff rs h hg).mpr hs)

theorem select_recover (hh : IsGeneric (restrict rs h) H) : select rs (recover P H) = H := by
  rw [select, recover, P.booleanEmbedding_dense.push_preimage
    (belowLift_generic (code_mem rs h) hh), belowTrace_lift (code_mem rs h) hh]

include h in
theorem recover_select (hg : IsGeneric P G) (hs : Holds rs G) : recover P (select rs G) = G := by
  rw [recover, select, belowLift_trace (P.booleanEmbedding_dense.push_isGeneric hg)
    ((code_in_push_iff rs h hg).mpr hs), P.booleanEmbedding_dense.preimage_push hg]

/-- The canonical restriction represents exactly the realizing generics. -/
def genericEquiv :
    {H // IsGeneric (restrict rs h) H} ≃ {G // IsGeneric P G ∧ Holds rs G} where
  toFun H := ⟨_, recover_generic rs h H.property, recover_holds rs h H.property⟩
  invFun G := ⟨_, select_generic rs h G.property.1 G.property.2⟩
  left_inv H := Subtype.ext (select_recover rs h H.property)
  right_inv G := Subtype.ext (recover_select rs h G.property.1 G.property.2)

/-- Recovery preserves the actual extension, as an equality of CTMs. -/
theorem extend_recover (hh : IsGeneric (restrict rs h) H) :
    M.extend (restrict rs h) hh = M.extend P (recover_generic rs h hh) :=
  (extend_belowLift (code_mem rs h) hh).trans
    (P.booleanEmbedding_dense.extend_preimage (belowLift_generic (code_mem rs h) hh)).symm

theorem extend_select (hg : IsGeneric P G) (hs : Holds rs G) :
    M.extend (restrict rs h) (select_generic rs h hg hs) = M.extend P hg :=
  (extend_belowTrace (code_mem rs h) (P.booleanEmbedding_dense.push_isGeneric hg)
    ((code_in_push_iff rs h hg).mpr hs)).trans (P.booleanEmbedding_dense.extend_push hg)

end TopologyByExample.Forcing.Joint
