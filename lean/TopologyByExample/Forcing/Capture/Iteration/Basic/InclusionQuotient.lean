/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Quotient
public import TopologyByExample.Forcing.Boolean.Quotient.CCC
public import TopologyByExample.Forcing.Boolean.Equality

/-!
# Quotients of guided iterations

A prefix restriction is a reduction along the prefix inclusion.
Consequently the condition-level quotient of a guided iteration is
the usual quotient by the complete embedding. The chain condition of
the entire forcing alone therefore suffices for quotient ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Iter

open TransitiveModel CapturePatterns.System

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f p : ZFSet.{u}} {G : Set ZFSet.{u}} (J : C.Iter f j) (I : C.Iter f i)
  (hi : i ⊆ j)

/-- The restriction to an earlier cut is a reduction. -/
theorem restrict_reduces (hp : p ∈ J.poset.P) :
    (J.inclusion I hi).Reduces (restrict p i) p := by
  have hv := J.mem_iff.mp hp
  refine ⟨I.mem_iff.mpr (hv.cut I.mem), fun q hq hl ↦ ?_⟩
  change J.poset.Compat (apply (idFunc I.poset.P) q) p
  rw [apply_idFunc hq]
  exact J.restriction_compat I hi hv hl

/-- Surviving a complete embedding is equivalent to having the restriction
in the earlier generic. -/
theorem mem_inclusion_quotient (hg : IsGeneric I.poset G) :
    p ∈ ((J.inclusion I hi).quotient hg).P ↔ p ∈ (J.quotient I hg).P := by
  rw [J.mem_quotient I hg]
  constructor
  · intro hp
    have hv := J.mem_iff.mp (((J.inclusion I hi).mem_quotient hg).mp hp).1
    have hc := I.mem_iff.mpr (hv.cut I.mem)
    refine ⟨hv, ((J.inclusion I hi).mem_quotientSet_apply_iff hg hc).mp ?_⟩
    change apply (idFunc I.poset.P) (restrict p i) ∈ _
    rw [apply_idFunc hc]
    exact (J.inclusion I hi).quotientSet_upward hg hp (J.le_cut I hi hv)
  rintro ⟨hv, hp⟩
  exact ((J.inclusion I hi).mem_quotientSet_iff_reduces hg).mpr
    ⟨_, hp, J.restrict_reduces I hi (J.mem_iff.mpr hv)⟩

/-- Identification of the two quotient posets. -/
theorem quotient_eq_inclusion (hg : IsGeneric I.poset G) :
    J.quotient I hg = (J.inclusion I hi).quotient hg := by
  refine ForcingPoset.ext_le (ZFSet.ext fun _ ↦ (J.mem_inclusion_quotient I hi hg).symm)
    rfl fun p q ↦ ?_
  rw [J.quotient_le I hg, (J.inclusion I hi).quotient_le_iff hg,
    J.mem_inclusion_quotient I hi hg]
  refine ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
  exact (J.mem_inclusion_quotient I hi hg).mp
    ((J.inclusion I hi).quotientSet_upward hg
      ((J.mem_inclusion_quotient I hi hg).mpr h.1) h.2)

include hi in
/-- Quotient ccc follows from ccc of the upper cut at either guide width. -/
theorem quotient_ccc_of_ccc (hg : IsGeneric I.poset G) (hc : HasCCC M.carrier J.poset) :
    HasCCC (M.extend _ hg).carrier (J.quotient I hg) := by
  rw [J.quotient_eq_inclusion I hi hg]
  exact (J.inclusion I hi).quotient_hasCCC hg hc

end TopologyByExample.Forcing.CaptureIteration.Plan.Iter
