/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedSetCollapse
public import TopologyByExample.Theorems.CollapseQuotient

/-!
# The canonical collapse quotient as a one-point compactification

The one-point model used for a compact closed-set collapse is identified
with the existing quotient carrier, with the quotient maps commuting.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

/-- The collapse function factors through the canonical quotient relation. -/
def fromQuotient (F : Set X) : Collapse F → Space F :=
  Quotient.lift (collapse F) (by
    rintro x y (rfl | ⟨hx, hy⟩)
    · rfl
    · simp only [collapse, dite_eq_left hx, dite_eq_left hy])

omit [TopologicalSpace X] in
/-- The factorization commutes with the quotient map. -/
theorem fromQuotient_mk (F : Set X) (x : X) :
    fromQuotient F (Collapse.mk F x) = collapse F x := rfl

/-- The canonical quotient and the one-point complement model are homeomorphic. -/
def homeomorphQuotient [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) : Collapse F ≃ₜ Space F := by
  let := locallyCompact_compl hF
  have hi : Function.Injective (fromQuotient F) := by
    intro a b hab
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk a
    obtain ⟨y, rfl⟩ := Collapse.surjective_mk b
    change collapse F x = collapse F y at hab
    by_cases hx : x ∈ F
    · have hy : y ∈ F := by
        rw [← preimage_infty F]
        change collapse F y = ∞
        rw [← hab]
        simp [collapse, hx]
      exact Collapse.mk_eq_mk_of_mem hx hy
    · have he : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp
        (hab.symm.trans (collapse_compl F ⟨x, hx⟩))
      exact congrArg (Collapse.mk F) he.symm
  have hs : Function.Surjective (fromQuotient F) := by
    intro y
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨Collapse.mk F x, rfl⟩
  have hc : Continuous (fromQuotient F) :=
    Collapse.isQuotientMap_mk.continuous_iff.mpr (continuous hF)
  exact (Equiv.ofBijective (fromQuotient F) ⟨hi, hs⟩).toHomeomorphOfContinuousClosed
    hc hc.isClosedMap

/-- The homeomorphism preserves the collapse of every ambient point. -/
theorem homeomorphQuotient_mk [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) (x : X) :
    homeomorphQuotient hF hn (Collapse.mk F x) = collapse F x := rfl

end TopologyByExample.ClosedSetCollapse
