/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Alternative
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing full transversals by countable powers

On any power with at least two coordinates the full dichotomy forces
the unrestricted form on the base. This suffices below 𝔥.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Cardinal hiding univ
open CardinalCharacteristics

variable {I : Type} {X : Type*} [TopologicalSpace X]

/-- Each factor of a nontrivial power must pass the test with overlaps. -/
theorem FullTransversalDichotomy.unrestricted_of_power [Nontrivial I]
    (h : FullTransversalDichotomy (I → X)) : UnrestrictedFullTransversalDichotomy X := by
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun x ↦ isEmptyElim x⟩
  rcases h.pi_alternative (Y := fun _ : I ↦ X) with hu | ⟨i, -, hs⟩
  · exact hu (Classical.arbitrary I)
  refine (space_one_iff_two_unrestrictedFull.mp (of_no_sequence ?_)).2
  rintro ⟨s, x, hi, ht⟩
  obtain ⟨j, hj⟩ := exists_ne i
  exact hs ⟨fun n _ ↦ s n, fun _ ↦ x, fun _ _ he ↦ hi (congrFun he ⟨j, hj⟩),
    tendsto_pi_nhds.mpr fun _ ↦ ht⟩

/-- The exact power criterion below the distributivity number. -/
theorem full_power_iff [Nontrivial I] (hi : #I < distributivityNumber) :
    FullTransversalDichotomy (I → X) ↔ UnrestrictedFullTransversalDichotomy X :=
  ⟨fun h ↦ h.unrestricted_of_power, fun h ↦
    (unrestrictedFull_pi_of_small (Y := fun _ : I ↦ X) hi fun _ ↦ h).full⟩

/-- The countable power tests exactly the unrestricted form. -/
theorem full_power_nat_iff :
    FullTransversalDichotomy (ℕ → X) ↔ UnrestrictedFullTransversalDichotomy X :=
  full_power_iff (mk_nat.trans_lt aleph0_lt_distributivityNumber)

/-- Testing the square suffices for the entire countable power. -/
theorem full_power_nat_iff_square :
    FullTransversalDichotomy (ℕ → X) ↔ FullTransversalDichotomy (X × X) :=
  full_power_nat_iff.trans full_square_iff_unrestricted.symm

/-- On α₂ spaces this is an exact test for α₁. -/
theorem full_power_nat_iff_one (h : Space .two X) :
    FullTransversalDichotomy (ℕ → X) ↔ Space .one X := by
  rw [full_power_nat_iff, space_one_iff_two_unrestrictedFull, and_iff_right h]

end TopologyByExample.Alpha
