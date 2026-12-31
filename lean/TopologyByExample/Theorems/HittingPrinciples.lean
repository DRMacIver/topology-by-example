/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Tactic.TypeStar

/-!
# Small ω-hitting subfamilies and the bounding number

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

/-- One member meets all the infinite test sets in infinitely many points. -/
def OmegaHitting {X : Type*} (H : Set (Set X)) : Prop :=
  ∀ A : ℕ → Set X, (∀ i, (A i).Infinite) → ∃ B ∈ H, ∀ i, (A i ∩ B).Infinite

/-- Every ω-hitting family of infinite subsets of ℕ has an ω-hitting
subfamily of size at most ℵ₁. -/
def SmallHitting : Prop :=
  ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H →
    ∃ G ⊆ H, #G ≤ aleph 1 ∧ OmegaHitting G

/-- Each infinite set meets one member of the family in an infinite set. -/
def Hitting {X : Type*} (G : Set (Set X)) : Prop :=
  ∀ A : Set X, A.Infinite → ∃ B ∈ G, (A ∩ B).Infinite

/-- Every `ω`-hitting family of infinite sets of naturals has a hitting subfamily of size at most
`ℵ₁`. -/
def SmallHittingSubfamilies : Prop :=
  ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H → ∃ G ⊆ H, #G ≤ ℵ₁ ∧ Hitting G

/-- An `ω`-hitting family is hitting. -/
theorem OmegaHitting.hitting {X : Type*} {H : Set (Set X)} (h : OmegaHitting H) : Hitting H :=
  fun A hA ↦
    let ⟨B, hB, hAB⟩ := h (fun _ ↦ A) fun _ ↦ hA
    ⟨B, hB, hAB 0⟩

/-- Small `ω`-hitting subfamilies are small hitting subfamilies. -/
theorem SmallHitting.smallHittingSubfamilies (h : SmallHitting) : SmallHittingSubfamilies :=
  fun H hH hω ↦
    let ⟨G, hG, hc, hh⟩ := h H hH hω
    ⟨G, hG, hc, hh.hitting⟩

/-- Every `ω`-hitting family of infinite sets of naturals has a hitting subfamily of size
strictly less than the bounding number. -/
def HittingBelowBounding : Prop :=
  ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H →
    ∃ G ⊆ H, #G < CardinalCharacteristics.boundingNumber ∧ Hitting G

/-- The small hitting principle gives a subfamily below `𝔟` when `𝔟` is large. -/
theorem SmallHittingSubfamilies.hittingBelowBounding (h : SmallHittingSubfamilies)
    (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) : HittingBelowBounding := by
  intro H hH hω
  obtain ⟨G, hg, hc, hh⟩ := h H hH hω
  exact ⟨G, hg, hc.trans_lt hb, hh⟩

/-- Select a hitting subfamily by its indices. Finite members can be discarded. -/
theorem selectHitting {p : Cardinal.{0} → Prop}
    (h : ∀ H : Set (Set ℕ), (∀ B ∈ H, B.Infinite) → OmegaHitting H →
      ∃ G ⊆ H, p (#G) ∧ Hitting G)
    {ι : Type*} {H : ι → Set ℕ} (hh : OmegaHitting (range H)) :
    ∃ (I : Type), p (#I) ∧ ∃ f : I → ι, ∀ A : Set ℕ, A.Infinite →
      ∃ i, (A ∩ H (f i)).Infinite := by
  have hω : OmegaHitting {B ∈ range H | B.Infinite} := by
    intro Y hY
    obtain ⟨B, hB, hi⟩ := hh Y hY
    exact ⟨B, ⟨hB, (hi 0).mono inter_subset_right⟩, hi⟩
  obtain ⟨G, hG, hc, hg⟩ := h {B ∈ range H | B.Infinite} (fun _ hB ↦ hB.2) hω
  choose f hf using fun B : G ↦ (hG B.property).1
  refine ⟨G, hc, f, fun A hA ↦ ?_⟩
  obtain ⟨B, hB, hi⟩ := hg A hA
  exact ⟨⟨B, hB⟩, by simpa only [hf] using hi⟩

/-- Select a small hitting subfamily by its indices. Finite members can be discarded. -/
theorem SmallHittingSubfamilies.select (h : SmallHittingSubfamilies)
    {ι : Type*} {H : ι → Set ℕ} (hh : OmegaHitting (range H)) :
    ∃ (I : Type), #I ≤ ℵ₁ ∧ ∃ f : I → ι, ∀ A : Set ℕ, A.Infinite →
      ∃ i, (A ∩ H (f i)).Infinite :=
  selectHitting (p := fun c ↦ c ≤ ℵ₁) h hh

/-- Bound a cardinal by producing an `ω`-hitting family whose subfamilies of cardinality below
that cardinal admit an infinite set almost disjoint from all their members. -/
theorem SmallHittingSubfamilies.le_of_omegaHitting (h : SmallHittingSubfamilies)
    {κ : Cardinal.{0}} {ι : Type*} {H : ι → Set ℕ} (hh : OmegaHitting (range H))
    (ha : ∀ {I : Type}, #I < κ → ∀ f : I → ι, ∃ A : Set ℕ, A.Infinite ∧
      ∀ i, (A ∩ H (f i)).Finite) : κ ≤ ℵ₁ := by
  obtain ⟨I, hI, f, hf⟩ := h.select hh
  by_contra! hlt
  obtain ⟨A, hA, hfin⟩ := ha (hI.trans_lt hlt) f
  obtain ⟨i, hi⟩ := hf A hA
  exact hi (hfin i)

/-- The two hypotheses from the Laver iteration used in Dow's theorem. -/
def LaverPrinciples : Prop :=
  SmallHitting ∧ ¬ CardinalCharacteristics.boundingNumber = aleph 1

/-- The size bound on the chosen family is strictly below the bounding number. -/
theorem LaverPrinciples.not_boundingNumber_eq_aleph_one (h : LaverPrinciples) :
    ¬ CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 :=
  h.2

end TopologyByExample.Alpha
