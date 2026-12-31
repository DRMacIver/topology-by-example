/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingTransfer
public import TopologyByExample.Spaces.AlphaRoot
import TopologyByExample.Theorems.FrechetSequentialSets

/-!
# A countable homogeneous Fréchet space without the third α-property

Read the first changed coordinate using the labels of the slice example.
The fourth α-property lifts, while the third fails in every dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Alpha.LeadingSlice

/-- The exceptional point of the labelled family. -/
def root : Slice.Point := (0 : ℕ)

/-- Enumerate the points different from the root. -/
def code : ℕ ≃ {x : Slice.Point // x ≠ root} where
  toFun n := ⟨(n + 1 : ℕ), Nat.succ_ne_zero n⟩
  invFun a := (show ℕ from a.val) - 1
  left_inv _ := rfl
  right_inv a := Subtype.ext (Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr a.property))

/-- The countable free abelian group with labelled coordinates. -/
abbrev Carrier := Leading.Group code

/-- Every positive label is isolated. -/
theorem isolated (x : Slice.Point) (h : x ≠ root) : IsOpen {x} :=
  fun he ↦ (h (mem_singleton_iff.mp he).symm).elim

/-- The fourth α-property lifts from the label space. -/
theorem alpha_four : Space .four Carrier := by
  have := Slice.separation.1
  exact Leading.lift (by simp) Slice.four code

/-- Every dense subspace satisfies the fourth α-property but fails the third. -/
theorem dense_profile {D : Set Carrier} (hd : Dense D) :
    Space .four D ∧ ¬Space .three D := by
  have := Slice.separation.1
  have := alpha_four
  exact ⟨of_embedding IsEmbedding.subtypeVal, fun h ↦
    Slice.not_three ((Leading.dense_iff (k := .three) isolated hd (by simp)).mp h)⟩

/-- The third α-property fails. -/
theorem not_alpha_three : ¬Space .three Carrier :=
  fun _ ↦ (dense_profile (dense_univ : Dense (univ : Set Carrier))).2
    (of_embedding IsEmbedding.subtypeVal)

/-- The group fails the Ramsey property. -/
theorem not_ramsey : ¬Ramsey Carrier := fun h ↦ not_alpha_three h.three

end TopologyByExample.Alpha.LeadingSlice
