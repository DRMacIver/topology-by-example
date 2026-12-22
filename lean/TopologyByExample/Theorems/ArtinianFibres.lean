/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Artinian spaces with indistinguishable copies of points

Replacing points by nonempty indiscrete fibres preserves the order on open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology

universe u

namespace TopologyByExample.ArtinianSpace

variable {X I : Type u} [TopologicalSpace X]

/-- A surjective inducing map identifies the two lattices of open sets. -/
theorem iff_of_surjective_inducing {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : IsInducing f) (hs : Function.Surjective f) : ArtinianSpace X ↔ ArtinianSpace Y :=
  ⟨fun _ ↦ of_surjective hf.continuous hs, fun _ ↦ of_isInducing hf⟩

/-- A nonempty indiscrete factor leaves the Artinian property unchanged. -/
theorem indiscrete_prod_iff [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I] :
    ArtinianSpace (X × I) ↔ ArtinianSpace X :=
  (separationQuotient_iff (X := X × I)).symm.trans
    ((invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      separationQuotient_iff)

/-- Duplicating a point leaves the Artinian property unchanged. -/
theorem singlePointBlowUp_iff : ArtinianSpace (SinglePointBlowUp X) ↔ ArtinianSpace X :=
  iff_of_surjective_inducing SinglePointBlowUp.isInducing_retract
    SinglePointBlowUp.retract_surjective

/-- Duplicating a point any number of times leaves the Artinian property unchanged. -/
theorem singlePointBlowUpBy_iff : ArtinianSpace (SinglePointBlowUpBy X I) ↔ ArtinianSpace X :=
  iff_of_surjective_inducing SinglePointBlowUpBy.isInducing_retract
    SinglePointBlowUpBy.retract_surjective

end TopologyByExample.ArtinianSpace
