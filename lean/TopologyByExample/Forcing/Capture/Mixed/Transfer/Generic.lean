/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Extension
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Quotient

/-!
# Generic filters for a quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset V} {Q : ForcingPoset V} {G H' : Set ZFSet.{u}} {c u : ZFSet.{u}}

variable {P Q : ForcingPoset M.carrier}

/-- The full generic is generic over the intermediate universe for
the induced order on conditions with a surviving reduction. -/
theorem quotient_generic (c : Cut P Q) (hg : IsGeneric Q G) :
    IsGeneric (quotient c (c.generic hg)) G :=
  (c.inclusion.quotient_generic_iff (c.generic hg)).mpr ⟨hg, (c.part_eq G).symm⟩

/-- A generic for the quotient is generic for the full forcing, and it extends the generic on
the suborder. -/
theorem generic_of_quotient (c : Cut P Q) (hg : IsGeneric P G) (hh : IsGeneric (quotient c hg) H') :
    ∃ _ : IsGeneric Q H', part P H' = G :=
  have h := (c.inclusion.quotient_generic_iff hg).mp hh
  ⟨h.1, (c.part_eq H').trans h.2⟩

/-- The quotient and the original forcing give the same extension. -/
theorem extend_quotient (c : Cut P Q) (hg : IsGeneric P G) (hh : IsGeneric (quotient c hg) H')
    (hh' : IsGeneric Q H') : (M.extend P hg).extend _ hh = M.extend Q hh' :=
  c.inclusion.extend_generic_of_quotient hg hh

end TopologyByExample.Forcing.CaptureMixed
