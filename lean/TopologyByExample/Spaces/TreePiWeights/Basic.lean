/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Small bases and Rudin–Keisler incomparability

We record size bounds on cofinal families of filter members and transport them by images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.TreePiWeights

open Cardinal

variable {α β : Type} {κ : Cardinal.{0}}

/-- A base of size at most `κ` for the filter, ordered by actual inclusion. -/
def SmallBase (F : Filter α) (κ : Cardinal.{0}) : Prop :=
  ∃ B : Set (Set α), #B ≤ κ ∧ (∀ b ∈ B, b ∈ F) ∧ ∀ A ∈ F, ∃ b ∈ B, b ⊆ A

/-- Images of the members of a base suffice for an image filter. -/
theorem SmallBase.map {F : Filter α} (h : SmallBase F κ) (f : α → β) :
    SmallBase (F.map f) κ := by
  obtain ⟨B, hb, hm, hr⟩ := h
  let b (s : B) := f '' s.val
  refine ⟨range b, mk_range_le.trans hb, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact image_mem_map (hm _ s.property)
  intro A hA
  obtain ⟨s, hs, hu⟩ := hr _ (mem_map.mp hA)
  exact ⟨_, mem_range_self ⟨s, hs⟩, image_subset_iff.mpr hu⟩

/-- No map takes one ultrafilter onto a different member of this sequence. -/
def RKIncomparable (p : ℕ → Ultrafilter α) : Prop :=
  ∀ i j, i ≠ j → ∀ f : α → α, (p i).map f ≠ p j

/-- Pairwise incomparability rules out principal members. -/
theorem RKIncomparable.free {p : ℕ → Ultrafilter α} (hp : RKIncomparable p) (i : ℕ) :
    (p i : Filter α) ≤ cofinite := by
  rcases (p i).le_cofinite_or_eq_pure with h | ⟨a, ha⟩
  · exact h
  exfalso
  apply hp (i + 1) i (Nat.succ_ne_self _) (fun _ ↦ a)
  rw [ha]
  apply Ultrafilter.eq_of_le
  exact le_pure_iff.mpr (mem_map.mpr (univ_mem' fun _ ↦ rfl))

/-- Recoding by maps that admit a common decoder preserves incomparability. -/
theorem RKIncomparable.encode {p : ℕ → Ultrafilter α} (hp : RKIncomparable p)
    (f : ℕ → α → β) (g : β → α) (h : ∀ i, LeftInverse g (f i)) :
    RKIncomparable (fun i ↦ (p i).map (f i)) := by
  intro i j hij a he
  apply hp i j hij (g ∘ a ∘ f i)
  have he' := congrArg (Ultrafilter.map g) he
  change (((p i).map (f i)).map a).map g = ((p j).map (f j)).map g at he'
  rw [Ultrafilter.map_map, Ultrafilter.map_map, Ultrafilter.map_map,
    (h j).id, Ultrafilter.map_id] at he'
  exact he'

/-- Countably many pairwise incomparable free ultrafilters of small character. -/
def HasSmallIncomparables (κ : Cardinal.{0}) : Prop :=
  ∃ p : ℕ → Ultrafilter ℕ, RKIncomparable p ∧ ∀ i, SmallBase (p i : Filter ℕ) κ

end TopologyByExample.TreePiWeights
