/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Cofinal representatives for colouring small subsets

For comparable subsets of a well-order, equality of order types implies equality
of downward closures. A fixed small representative of the common downward closure
gives a list of shorter initial segments which detect every difference.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

namespace LowerSets

open scoped Ordinal

variable {X : Type} [LinearOrder X] {s t : Set X}

/-- The downward closure. -/
def below (s : Set X) : Set X := {b | ∃ x ∈ s, b ≤ x}

/-- A chosen small representative of a downward closure when one exists. -/
def rep (κ : Cardinal.{0}) (U : Set X) : Set X := by
  classical
  exact if h : ∃ V : Set X, #V ≤ κ ∧ below V = U then h.choose else ∅

theorem mk_rep (κ : Cardinal.{0}) (U : Set X) : #(rep κ U) ≤ κ := by
  unfold rep
  split
  · exact (by assumption : ∃ V : Set X, #V ≤ κ ∧ below V = U).choose_spec.1
  · simp

theorem below_rep {κ : Cardinal.{0}} (hs : #s ≤ κ) : below (rep κ (below s)) = below s := by
  have h : ∃ V : Set X, #V ≤ κ ∧ below V = below s := ⟨s, hs, rfl⟩
  unfold rep
  rw [dite_eq_left h]
  exact h.choose_spec.2

variable [WellFoundedLT X]

theorem shorter (h : s ⊆ t) {b : X} (hb : b ∈ t) (hs : ∀ x ∈ s, x < b) :
    typeLT s < typeLT t := by
  let y : t := ⟨b, hb⟩
  let f (x : s) : Iio y := ⟨⟨x, h x.property⟩, hs x x.property⟩
  have hm : StrictMono f := fun _ _ h ↦ h
  have ht : typeLT s ≤ typeLT (Iio y) :=
    (RelEmbedding.ofMonotone f (fun _ _ h ↦ hm h)).ordinal_type_le
  exact ht.trans_lt (Ordinal.typein_lt_type (· < ·) y)

theorem shorter_restriction {b : X} (hb : b ∈ below s) : typeLT ↥(s ∩ Iio b) < typeLT s := by
  obtain ⟨x, hx, hle⟩ := hb
  exact shorter (s := s ∩ Iio b) inter_subset_left hx (fun _ h ↦ lt_of_lt_of_le h.2 hle)

theorem below_eq (h : s ⊆ t) (he : typeLT s = typeLT t) : below s = below t := by
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨x, hx, hle⟩
    exact ⟨x, h hx, hle⟩
  · rintro b ⟨y, hy, hby⟩
    by_contra hn
    exact he.not_lt (shorter h hy fun x hx ↦ lt_of_not_ge fun hle ↦
      hn ⟨x, hx, hby.trans hle⟩)

omit [WellFoundedLT X] in
theorem eq_of_restrictions {κ : Cardinal.{0}} (hs : #s ≤ κ) (h : s ⊆ t)
    (he : below s = below t) (hr : ∀ b ∈ rep κ (below s), s ∩ Iio b = t ∩ Iio b) :
    s = t := by
  refine h.antisymm fun y hy ↦ ?_
  have hys : y ∈ below s := by rw [he]; exact ⟨y, hy, le_rfl⟩
  obtain ⟨x, hx, hyx⟩ := hys
  rcases hyx.eq_or_lt with rfl | hlt
  · exact hx
  have hxr : x ∈ below (rep κ (below s)) := by rw [below_rep hs]; exact ⟨x, hx, le_rfl⟩
  obtain ⟨b, hb, hxb⟩ := hxr
  have hyt : y ∈ s ∩ Iio b := by rw [hr b hb]; exact ⟨hy, hlt.trans_le hxb⟩
  exact hyt.1

end LowerSets

end TopologyByExample.NoetherianBase
