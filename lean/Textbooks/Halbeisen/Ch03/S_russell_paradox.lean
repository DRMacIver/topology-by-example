/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.russell_paradox: Russell's paradox

The item argues that the collection of all good sets, where a set is good when it is not a member of
itself, cannot be gathered into a set, and remarks that a theory must then say which collections are
sets. The formal content is the paradox itself: no set has exactly the good sets as its members, and
the class of good sets is not a set. The remark about giving reasons for a collection being a set or
not is informal and is not formalized. The good sets are the glossary class `goodSets`, and "is a set"
is `IsSetClass`. The statements are about arbitrary sets of the universe `ZFSet.{u}`, with no added
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.russell_paradox. No set has as its members exactly the sets that are not members of
themselves. -/
theorem not_exists_set_of_nonmembers :
    ¬ ∃ C : ZFSet.{u}, ∀ x : ZFSet.{u}, x ∈ C ↔ x ∉ x := by
  rintro ⟨C, hC⟩
  have h := hC C
  have hnot : C ∉ C := fun hm => h.1 hm hm
  exact hnot (h.2 hnot)

/-- Halbeisen 3.S.russell_paradox. The class of good sets is not a set: the collection that the
argument shows cannot be gathered into a set. -/
theorem goodSets_not_isSet : ¬ IsSetClass.{u} (goodSets.{u}) := by
  rintro ⟨x, hx⟩
  have key : ∀ y : ZFSet.{u}, y ∈ x ↔ IsGood y := by
    intro y
    have h1 : y ∈ (x : ZFClass.{u}) ↔ y ∈ x := SetLike.mem_coe
    rw [hx, mem_goodSets_iff] at h1
    exact h1.symm
  have hxx := key x
  unfold IsGood at hxx
  tauto

end Halbeisen
