/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Ignoring
public import TopologyByExample.Forcing.Capture.Localize.Borel.Step

/-!
# Projecting a countable family of prefix names

A name for a set of tuples on the iteration is also a name on the
augmented order, which ignores the unused patterns. The recurrence for
a countable union of augmented names therefore applies to prefix names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureLocate CaptureRecurrence
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

export CaptureBorel (orders back back_mem def_back)

/-- A projected event ignoring the unused patterns at its upper cut. -/
def projected (K : C.Iter f δ) (i T E : ZFSet.{u}) :=
  C.rho f i δ T (plain K.poset (C.sys.tail K.mem) T E)

/-- Extension by unused patterns is an operation of the model. -/
theorem plain_internal (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    CohenSymmetry.Internal M.carrier (plain K.poset (C.sys.tail K.mem) T) where
  mem := plain_mem _ _ ht
  definable := by zfdef [plain_def K.poset (C.sys.tail K.mem) ht]

/-- Projected events are uniformly definable. -/
theorem def_lower (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    Definable3 M.carrier fun Y j F ↦ Y = projected K j T F :=
  CaptureBorel.def_lower K (plain_internal K ht) ht

/-- Projected events are internal. -/
theorem projected_mem (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    ∀ j ∈ M.carrier, ∀ F ∈ M.carrier, projected K j T F ∈ M.carrier :=
  CaptureBorel.lower_mem K (plain_internal K ht) ht

/-- The recurrence for the projections of a countable family of prefix names. -/
abbrev step (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (hd : D ∈ M.carrier) : Step M.carrier :=
  CaptureBorel.step K h (plain_internal K ht) ht hd

end TopologyByExample.Forcing.CaptureProjection
