/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.NullHitting
public import TopologyByExample.Theorems.HittingPrinciples

/-!
# Small hitting subfamilies

A family of sets of naturals is hitting if each infinite set meets one of its members in an
infinite set. We consider the principle that every `ω`-hitting family has a hitting subfamily of
size at most `ℵ₁`. It follows from the principle for `ω`-hitting subfamilies. If it fails and
`𝔟 = 𝔠 = ℵ₂`, then some countable space has the property `α₂` but not `α₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Alpha

open CardinalCharacteristics

/-- Each infinite set meets one member of the family in an infinite set. -/
def Hitting {X : Type} (G : Set (Set X)) : Prop :=
  ∀ A : Set X, A.Infinite → ∃ B ∈ G, (A ∩ B).Infinite

/-- Every `ω`-hitting family of infinite sets of naturals has a hitting subfamily of size at most
`ℵ₁`. -/
def SmallHittingSubfamilies : Prop :=
  ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H → ∃ G ⊆ H, #G ≤ ℵ₁ ∧ Hitting G

/-- An `ω`-hitting family is hitting. -/
theorem OmegaHitting.hitting {X : Type} {H : Set (Set X)} (h : OmegaHitting H) : Hitting H :=
  fun A hA ↦
    let ⟨B, hB, hAB⟩ := h (fun _ ↦ A) fun _ ↦ hA
    ⟨B, hB, hAB 0⟩

/-- Small `ω`-hitting subfamilies are small hitting subfamilies. -/
theorem SmallHitting.smallHittingSubfamilies (h : SmallHitting) : SmallHittingSubfamilies :=
  fun H hH hω ↦
    let ⟨G, hG, hc, hh⟩ := h H hH hω
    ⟨G, hG, hc, hh.hitting⟩

/-- **A failure of small hitting subfamilies gives a space with `α₂` but not `α₁`** if
`𝔟 = 𝔠 = ℵ₂`. -/
theorem exists_two_not_one_of_not_smallHittingSubfamilies (hc : Cardinal.continuum.{0} = ℵ_ 2)
    (hb : ℵ₁ < boundingNumber) (h : ¬ SmallHittingSubfamilies) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  have h2 : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  have hbc : boundingNumber = 𝔠 := boundingNumber_le_continuum.antisymm
    ((hc.trans h2).le.trans (Order.succ_le_of_lt hb))
  unfold SmallHittingSubfamilies at h
  push Not at h
  obtain ⟨H, hH, hω, hG⟩ := h
  obtain ⟨B₀, hB₀, -⟩ := hω (fun _ ↦ univ) fun _ ↦ infinite_univ
  have : Nonempty H := ⟨⟨B₀, hB₀⟩⟩
  have hcard : #H ≤ #BoundingIndex := by
    refine (mk_set_le H).trans ?_
    simp [BoundingIndex, hbc]
  obtain ⟨f, hf⟩ : ∃ f : BoundingIndex → H, Function.Surjective f := by
    obtain ⟨g⟩ := hcard
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  refine exists_two_not_one_of_hitting_list (hbc.trans (le_antisymm
    (hbc ▸ boundingNumber_le_dominatingNumber) dominatingNumber_le_continuum)) (fun b ↦ f b)
    (fun Y hY ↦ ?_) fun a ↦ ?_
  · obtain ⟨B, hB, h⟩ := hω Y hY
    obtain ⟨b, hb⟩ := hf ⟨B, hB⟩
    exact ⟨b, fun i ↦ by simpa only [hb] using h i⟩
  · have hs : #((fun b ↦ (f b : Set ℕ)) '' Iio a) ≤ ℵ₁ :=
      Order.lt_succ_iff.mp (mk_image_le.trans_lt ((cardinal_initial_boundingIndex a).trans_eq
        (hbc.trans (hc.trans h2))))
    have := hG _ (by rintro _ ⟨b, -, rfl⟩; exact (f b).property) hs
    unfold Hitting at this
    push Not at this
    obtain ⟨A, hA, h⟩ := this
    exact ⟨A, hA, fun b hb ↦ not_infinite.mp fun hi ↦ by simpa [hi] using h _ ⟨b, hb, rfl⟩⟩

end TopologyByExample.Alpha
