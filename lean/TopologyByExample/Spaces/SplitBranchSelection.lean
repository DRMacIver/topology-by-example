/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchTopology
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Operators.StrategicMenger

/-!
# The Rothberger game on split branch spaces

On each initial segment with a highest point a single choice leaves
at most countably many points uncovered. Interleave these strategies
along a countable cofinal family of initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SplitBranch

open CoverGames

variable {X : Type*} [Levels X] [Family X]

/-- Every neighbourhood covers all but countably many points at or below
the height of its centre. -/
theorem countable_missed {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ({y | height y ≤ height x} \ U).Countable := by
  obtain ⟨_, ⟨a, s, F, rfl⟩, h, hs⟩ := basis.exists_subset_of_mem_open hx ho
  have hc : (⋃ d ∈ s, d.branch.support).Countable :=
    s.finite_toSet.countable.biUnion fun d _ ↦ d.branch.countable
  refine (F.finite_toSet.countable.union hc).mono ?_
  rintro y ⟨hy, hy'⟩
  by_contra hn
  exact hy' (hs ⟨lt_of_le_of_lt hy h.1, fun hF ↦ hn (.inl hF),
    fun _ hd hd' ↦ (hn (.inr (mem_biUnion hd hd'))).elim⟩)

/-- Interleave single choices on countably many initial segments. -/
theorem strategicallyRothberger : Wins .point .one .history X := by
  choose p hp _ using fun n : ℕ ↦
    Levels.between (X := X) (Nat.cast_nonneg (α := ℝ) n) (lt_add_one _)
  let A := fun n ↦ {x : X | height x ≤ height (p n)}
  apply SumMenger.one_countable_images (by intro h; cases h) (fun i (x : A i) ↦ x.val)
    (fun _ ↦ continuous_subtypeVal)
  · intro x
    obtain ⟨n, hn⟩ := exists_nat_gt (height x)
    exact ⟨n, ⟨x, (hn.trans (hp n)).le⟩, rfl⟩
  intro n
  apply strategic_of_cocountable ⟨p n, (le_refl (height (p n)))⟩
  intro U ho hx
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  refine ((countable_missed (x := p n) hv hx).preimage
    (Subtype.val_injective (p := fun y ↦ y ∈ A n))).mono ?_
  exact fun y hy ↦ ⟨y.property, hy⟩

end TopologyByExample.SplitBranch
