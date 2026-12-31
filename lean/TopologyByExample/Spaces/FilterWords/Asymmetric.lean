/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.OrderTopology
public import TopologyByExample.Theorems.FilterWords.Intersections
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Filter.Cocardinal

/-!
# Words with left cofinality ω₁ and right coinitiality ω

The left alphabet gives an uncountable family of child cones whose
countable subfamilies can be avoided. The right alphabet gives
convergent sequences, including a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

open Sided

namespace Asymmetric

/-- Countable ordinals on the left, natural numbers on the right. -/
abbrev Letter := OmegaOne ⊕ ℕ

/-- Tail requirements on both sides. -/
abbrev F : Filter Letter := tails OmegaOne ℕ

/-- The corresponding linearly ordered space of finite words. -/
abbrev Space := Tree F

/-- The inclusion of the long side. -/
def long : OmegaOne ↪ Letter := ⟨Sum.inl,Sum.inl_injective⟩

/-- Every filter member omits only countably many letters. -/
theorem cocountable_le : cocountable ≤ F := by
  intro A ha
  obtain ⟨a,h⟩ := eventually_atTop.mp (mem_tails.mp ha).1
  refine mem_cocountable.mpr (((OmegaOne.countable_Iio a).image long).union
    (countable_range (Sum.inr : ℕ → Letter)) |>.mono ?_)
  rintro (b | n) hb
  · exact Or.inl (mem_image_of_mem _ (lt_of_not_ge fun hh ↦ hb (h b hh)))
  exact Or.inr (mem_range_self n)

/-- A tail on the left avoids any prescribed countable set. -/
theorem left_avoids {D : Set Letter} (hd : D.Countable) :
    ∀ᶠ i : OmegaOne in atTop, Sum.inl i ∉ D := by
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (hd.preimage long.injective)
  filter_upwards [eventually_gt_atTop a] with i hi
  exact fun he ↦ hi.not_ge (ha (show i ∈ long ⁻¹' D from he))

/-- No sequence on the long side tends to the two-tail filter. -/
theorem long_no_limit (g : ℕ → OmegaOne) : ¬ Tendsto (long ∘ g) atTop F := by
  let D := range (long ∘ g)
  have h : Dᶜ ∈ F := by
    refine mem_tails.mpr ⟨left_avoids (countable_range _),?_⟩
    exact Eventually.of_forall fun _ ⟨_,he⟩ ↦ Sum.inl_ne_inr he
  intro ht
  obtain ⟨n,hn⟩ := (ht.eventually (show ∀ᶠ i in F, i ∉ D from h)).exists
  exact hn (mem_range_self n)

/-- In contrast the right letters form a convergent sequence. -/
theorem short_limit : Tendsto (Sum.inr : ℕ → Letter) atTop F :=
  tendsto_def.mpr fun _ h ↦ (mem_tails.mp h).2

/-- Even countably many allowed sets have a common left label. -/
theorem centred : CountablyCentred F := by
  intro A ha
  have hc := countable_iUnion fun i ↦ mem_cocountable.mp (cocountable_le (ha i))
  obtain ⟨a,h⟩ := (left_avoids hc).exists
  exact ⟨.inl a,fun i ↦ by_contra fun hn ↦ h (mem_iUnion.mpr ⟨i,hn⟩)⟩

/-- The countable right alphabet is a positive set of labels. -/
theorem pi : CountablePiCharacter Space :=
  countable_pi_character (countable_range (Sum.inr : ℕ → Letter)) fun h ↦ by
    obtain ⟨n,hn⟩ := (mem_tails.mp h).2.exists
    exact hn (mem_range_self n)

/-- No singleton is a countable intersection of open sets. -/
theorem no_gdelta (x : Space) : ¬ IsGδ ({x} : Set Space) := no_gdelta_point centred x

/-- The order with the terminator between the alphabets works. -/
theorem linear : ∃ o : LinearOrder Space, @OrderTopology _ _ o.toPreorder := orderable

end Asymmetric

end TopologyByExample.FilterTree
