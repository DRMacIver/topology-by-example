/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchRecursion
public import TopologyByExample.Spaces.SplitBranchProfile

/-!
# Compact subsets and available sequences of open sets

In the split branch topology produced by a detecting family, finite unions
of branches and points are cofinal among compact subsets. A sequence of
open sets is available for tests of simultaneous coverage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] {S : Set (Branch X)} {K : Set X}

theorem Small.not_positive (h : Small S K) : ¬Positive S K := by
  classical
  obtain ⟨s, hs, F, hf⟩ := h
  intro hp
  have hclose (a : ℝ) (ha : 0 < a) : ∃ x ∈ F.erase origin, height x < a := by
    obtain ⟨x, hx, hx', hxa, hav⟩ := hp a ha s hs
    refine ⟨x, Finset.mem_erase.mpr ⟨?_, ?_⟩, hxa⟩
    · exact fun he ↦ hx'.ne ((congrArg height he).trans height_origin).symm
    apply (hf hx).resolve_right
    intro he
    obtain ⟨B, hB, he⟩ := mem_iUnion₂.mp he
    exact hav B hB he
  obtain ⟨x, hx, -⟩ := hclose 1 zero_lt_one
  obtain ⟨y, hy, hmin⟩ := (F.erase origin).exists_min_image height ⟨x, hx⟩
  obtain ⟨z, hz, hlt⟩ := hclose _ (height_pos (Finset.mem_erase.mp hy).1)
  exact hlt.not_ge (hmin z hz)

variable [Family X]

/-- Each open set leaves room for choosing later branches around the height
of any of its points. -/
theorem available_of_isOpen {V : ℕ → Set X} (ho : ∀ n, IsOpen (V n)) :
    Available branches V := by
  classical
  intro n x hx
  obtain ⟨_, ⟨a, s, F, rfl⟩, h, hs⟩ := basis.exists_subset_of_mem_open hx (ho n)
  refine ⟨a, h.1, s.image Deletion.branch, ?_, F, ?_⟩
  · intro B hB
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hB
    exact d.mem
  rintro y ⟨hy, hn⟩
  by_contra hc
  apply hn
  apply hs
  exact ⟨hy, fun hF ↦ hc (.inl hF), fun d hd he ↦
    (hc (.inr (mem_iUnion₂.mpr ⟨d.branch, Finset.mem_image_of_mem _ hd, he⟩))).elim⟩

/-- Finite unions of branch supports and points are compact. -/
theorem compact_carrier {s : Finset (Branch X)} (hs : ↑s ⊆ branches (X := X))
    (F : Finset X) :
    IsCompact (carrier s F) :=
  F.finite_toSet.isCompact.union (s.isCompact_biUnion fun _ hB ↦ compact_support (hs hB))

/-- Detection forces all compacta to lie in these finite unions. -/
theorem Good.compact_small (h : Good (branches (X := X))) (hK : IsCompact K) :
    Small branches K := by
  by_contra hn
  obtain ⟨B, hB, hi, hl, hu⟩ := h.detects K (bounded hK) hn
  obtain ⟨x, hx, hx'⟩ := meets_upper hK hB (hi.mono fun _ hy ↦ ⟨hl hy, .inl hy⟩)
  exact hu hx' hx

end TopologyByExample.ServingBranch
