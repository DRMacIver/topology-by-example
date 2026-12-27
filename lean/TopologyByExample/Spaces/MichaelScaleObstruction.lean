/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleFamilies
public import TopologyByExample.Theorems.ProductivelyLindelof

/-!
# Closed projections obstruct Lindelöf products with Michael families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open MichaelModification ScaleSets

namespace Family

variable {X : Type*} [TopologicalSpace X]

/-- A Lindelöf product sees only countably many isolated enumerations below
the values of any map with open coordinate sublevels. -/
theorem countable_dominated (A : Family) [LindelofSpace (X × A.space)] {f : X → ℕ → ℕ}
    (hf : ∀ n k, IsOpen {x | f x n ≤ k}) :
    {g ∈ A.members | ∃ x, ∀ n, g n ≤ f x n}.Countable := by
  let C := {z : X × A.space | Within (f z.1) (out z.2)}
  have hc : IsClosed C := closed_within (f := fun z ↦ f z.1)
    (fun n k ↦ (hf n k).preimage continuous_fst) (continuous_out.comp continuous_snd)
  have hd : IsDiscrete (Prod.snd '' C) := by
    apply discrete_of_subset
    rintro _ ⟨z, hz, rfl⟩
    exact Within.infinite hz
  have hl := (hc.isLindelof.image continuous_snd).countable_of_isDiscrete hd
  refine MapsTo.countable_of_injOn (f := rangeCode) ?_
    (A.inj.mono (fun _ h ↦ h.1)) (hl.image out)
  rintro g ⟨hg, x, hx⟩
  let a : A.space := point (rangeCode g) (.inr ⟨g, hg, rfl⟩)
  exact ⟨a, ⟨(x, a), within_rangeCode (A.increasing g hg) hx, rfl⟩, rfl⟩

/-- The projection is uncountable if every isolated enumeration is dominated. -/
theorem obstruction (A : Family) (hu : ¬A.members.Countable) (hl : LindelofSpace A.space)
    {f : X → ℕ → ℕ} (hf : ∀ n k, IsOpen {x | f x n ≤ k})
    (hd : ∀ g ∈ A.members, ∃ x, ∀ n, g n ≤ f x n) : ¬ProductivelyLindelof X := by
  intro h
  have : LindelofSpace (X × A.space) := h.prod_lindelof
  have ht := A.countable_dominated (f := f) hf
  apply hu
  refine Set.Countable.mono ?_ ht
  intro g hg
  exact ⟨hg, hd g hg⟩

end Family

end TopologyByExample.MichaelScale
