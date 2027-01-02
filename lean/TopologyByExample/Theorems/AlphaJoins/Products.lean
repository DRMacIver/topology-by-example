/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.FusionRows
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProducts

/-!
# Products of α₂ and α₃ spaces below the tower number

The projection test makes the simultaneous thinning theorem
applicable without assumptions on separation or injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
    {k : Kind}

/-- The properties α₂ and α₃ are preserved by products of fewer
than 𝔱 factors. -/
theorem two_three_pi_of_lt_tower (hi : #I < towerNumber) (hk : k = .two ∨ k = .three)
    (h : ∀ i, Space k (Y i)) : Space k (∀ i, Y i) := by
  constructor
  intro x s hs _
  let F (i) := {V : Set (∀ i, Y i) | ∃ U ∈ 𝓝 (x i), V = eval i ⁻¹' U}
  have hf (i) : ∀ U ∈ F i, ∀ n, (s n \ U).Finite := by
    rintro _ ⟨U, hu, rfl⟩ n
    exact (hs n).2.2 _ ((continuous_apply i).continuousAt.preimage_mem_nhds hu)
  have hh (i) (r) (hr : Fusion.Refines r s) :
      ∃ C, Captures r C k ∧ ∀ U ∈ F i, (C \ U).Finite := by
    have hr' (n) : (r n).Countable ∧ (r n).Infinite ∧ Converges x (r n) := by
      obtain ⟨hn, j, hj⟩ := hr n
      exact ⟨(hs j).1.mono hj, hn, fun U hu ↦
        ((hs j).2.2 U hu).subset (sdiff_subset_sdiff hj Subset.rfl)⟩
    obtain ⟨C, -, -, hu, hc⟩ := capture_projection (hk.imp_right Or.inl)
      (h i) (continuous_apply i) x r hr'
    refine ⟨C, hc, ?_⟩
    rintro _ ⟨U, hU, rfl⟩
    exact hu U hU
  obtain ⟨A, ha, hc, hin, hA, hh⟩ := Fusion.combine hi hk (fun n ↦ (hs n).2.1) F hf hh
  exact ⟨A, ha, hc, hin, converges_pi (fun i U hu ↦ hh i _ ⟨U, hu, rfl⟩), hA⟩

end TopologyByExample.Alpha
