/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.2: the bounding number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. Here `ω₁` is
`Cardinal.aleph 1` and `𝔟` is the glossary definition `boundingNumber`, the least cardinality of an unbounded
family of functions `ω → ω`. The glossary proves that an unbounded family exists (`ω^ω` itself), so the minimum is
not a junk value and the inequality has its intended meaning. No degenerate-case hypothesis is added and no
hypothesis about the continuum is needed.

The proof shows that a countable family of functions is dominated by a single function, which makes the family
bounded; that argument is carried out inside the proof of the main theorem and is not stated as a separate claim. The item has no
other claim, and nothing in it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.2. The first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. -/
theorem aleph_one_le_boundingNumber : Cardinal.aleph 1 ≤ boundingNumber := by
  unfold boundingNumber
  refine le_csInf ⟨_, Set.univ, isUnboundedFamily_univ, rfl⟩ ?_
  rintro κ ⟨B, hB, rfl⟩
  rw [Cardinal.aleph_one_le_iff, ← not_le]
  intro hle
  have hc : B.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle
  have hne : B.Nonempty := by
    obtain ⟨g, hg, _⟩ := hB 0
    exact ⟨g, hg⟩
  obtain ⟨g, rfl⟩ := hc.exists_eq_range hne
  -- the dominating candidate: beyond index `k`, bounded by the maximum of the first `k + 1` enumerated functions
  obtain ⟨g', hg', hnot⟩ := hB (fun k => (Finset.range (k + 1)).sup (fun i => g i k) + 1)
  obtain ⟨n, rfl⟩ := Set.mem_range.mp hg'
  exact hnot ⟨n, fun k hk => Nat.lt_succ_of_le
    (Finset.le_sup (f := fun i => g i k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)))⟩

end Halbeisen
