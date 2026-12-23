/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Borel hulls and idealized forcing

A condition is a positive Borel set. Strengthening is inclusion modulo
the ideal. Constructing the poset requires no choice of measurable space.
When a Borel measurable space is available, the two notions of Borel set agree.

The definitions were extracted from the Porter–Woods, Monk and set theory
catalogue, written by Antigravity (Google's AI model). Codex (OpenAI's AI
model) extracted them and proved the lemmas here. Both worked under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

universe u

/-- The Borel sets of a topological space `X`: membership in every `σ`-algebra containing all
open subsets of `X`. -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ 𝒮 : Set (Set X), (∀ U : Set X, IsOpen U → U ∈ 𝒮) →
    (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) → (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → B ∈ 𝒮

/-- A proper `σ`-ideal on a set `X`: contains `∅`, omits `univ`, is downward closed, and is closed
under countable unions. -/
abbrev IsSigmaIdealOn {X : Type u} (I : Set (Set X)) : Prop :=
  ∅ ∈ I ∧ univ ∉ I ∧ (∀ A B : Set X, B ∈ I → A ⊆ B → A ∈ I) ∧
  (∀ f : ℕ → Set X, (∀ n, f n ∈ I) → (⋃ n, f n) ∈ I)

/-- A Borel-generated `σ`-ideal on a topological space `X`. -/
abbrev IsBorelSigmaIdeal {X : Type u} [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  IsSigmaIdealOn I ∧ ∀ A ∈ I, ∃ B : Set X, IsBorelSet B ∧ B ∈ I ∧ A ⊆ B

/-- The quotient forcing preorder `P_I` on `I`-positive Borel subsets of a topological space `X`,
ordered by inclusion modulo `I`. -/
abbrev IdealPoset (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Type :=
  {B : Set X // IsBorelSet B ∧ B ∉ I}

/-- Preorder on `IdealPoset X I` given by inclusion modulo `I`. -/
abbrev IdealLe {X : Type} [TopologicalSpace X] {I : Set (Set X)}
    (B₁ B₂ : IdealPoset X I) : Prop :=
  B₁.val \ B₂.val ∈ I

/-- Properness of the idealized forcing `P_I` associated with a `σ`-ideal `I` on `X`. -/
abbrev IsProperIdealForcing (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  let P := IdealPoset X I
  let le := @IdealLe X _ I
  ∀ 𝒟 : Set (Set P),
    (∀ D ∈ 𝒟, (∀ p : P, ∃ d ∈ D, le d p) ∧ (∀ d ∈ D, ∀ q : P, le q d → q ∈ D)) →
    ∃ F : List (P ⊕ Set P) → P ⊕ Set P,
      ∀ M : Set (P ⊕ Set P), M.Countable → (∀ l : List (P ⊕ Set P), (∀ x ∈ l, x ∈ M) → F l ∈ M) →
        ∀ p : P, Sum.inl p ∈ M →
          ∃ q : P, le q p ∧ ∀ D ∈ 𝒟, Sum.inr D ∈ M →
            ∀ r : P, le r q → ∃ d ∈ D, Sum.inl d ∈ M ∧ ∃ w : P, le w r ∧ le w d

/-- The `ω^ω`-bounding property for an idealized forcing `P_I`: every Borel function
`X → (ℕ → ℕ)` is bounded by a single sequence `g : ℕ → ℕ` on some `I`-positive Borel subset
of each `I`-positive Borel set. -/
abbrev IsBoundingIdealForcing (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  ∀ (B : Set X), IsBorelSet B → B ∉ I →
    ∀ f : X → (ℕ → ℕ), (∀ n k, IsBorelSet {x : X | f x n = k}) →
      ∃ C : Set X, IsBorelSet C ∧ C ⊆ B ∧ C ∉ I ∧
        ∃ g : ℕ → ℕ, ∀ x ∈ C, ∀ n, f x n ≤ g n

/-- Every Borel family of subsets of the naturals admits a positive
refinement on which no member splits a fixed infinite set. -/
abbrev AddsNoSplitting (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  ∀ B : Set X, IsBorelSet B → B ∉ I →
    ∀ f : X → Set ℕ, (∀ n, IsBorelSet {x : X | n ∈ f x}) →
      ∃ A : Set ℕ, A.Infinite ∧
        ∃ C : Set X, IsBorelSet C ∧ C ⊆ B ∧ C ∉ I ∧
          (∀ x ∈ C, (A ∩ f x).Finite ∨ (A \ f x).Finite)

variable {X : Type} [tx : TopologicalSpace X]

/-- Convert between the open-set definition and the Borel σ-algebra. -/
theorem borel_iff [MeasurableSpace X] [BorelSpace X] {s : Set X} :
    IsBorelSet s ↔ MeasurableSet s := by
  constructor
  · intro hs
    exact hs {t | MeasurableSet t} (fun _ h ↦ h.measurableSet)
      (fun _ h ↦ MeasurableSet.compl h) (fun _ h ↦ MeasurableSet.iUnion h)
  · intro hs B ho hc hu
    exact MeasurableSet.induction_on_open (C := fun t _ ↦ t ∈ B) ho
      (fun t _ ↦ hc t) (fun f _ _ ↦ hu f) s hs

/-- A Borel uncountable set in a Polish space contains a copy of Cantor space. -/
theorem contains_cantor [PolishSpace X] [MeasurableSpace X] [BorelSpace X] {s : Set X}
    (hs : MeasurableSet s) (hu : ¬s.Countable) :
    ∃ f : (ℕ → Bool) → X, range f ⊆ s ∧ Continuous f ∧ Injective f := by
  obtain ⟨t, ht, htP, hc, _⟩ := hs.isClopenable
  obtain ⟨f, hf, hfc, hfi⟩ := hc.exists_nat_bool_injection_of_not_countable hu
  have hop : ∀ u : Set X, IsOpen[t] u → IsOpen (f ⁻¹' u) := hfc.isOpen_preimage
  let := tx
  exact ⟨f, hf, ⟨fun u hu ↦ hop u (ht u hu)⟩, hfi⟩

/-- Meagre sets form a Borel-generated ideal on every nonempty Baire space. -/
theorem meagre_borel_ideal (X : Type) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    IsBorelSigmaIdeal {A : Set X | IsMeagre A} := by
  let := borel X
  have : BorelSpace X := ⟨rfl⟩
  refine ⟨⟨IsMeagre.empty, not_isMeagre_of_isOpen isOpen_univ univ_nonempty,
    fun _ _ h h' ↦ IsMeagre.mono h' h, fun _ h ↦ isMeagre_iUnion h⟩, ?_⟩
  intro A ha
  obtain ⟨S, hn, hc, hd⟩ := isMeagre_iff_countable_union_isNowhereDense.mp ha
  have : Countable S := hc
  refine ⟨⋃ s : S, closure s.val, borel_iff.mpr
    (MeasurableSet.iUnion fun _ ↦ isClosed_closure.measurableSet),
    isMeagre_iUnion fun s : S ↦ (hn _ s.property).closure.isMeagre, ?_⟩
  intro x hx
  obtain ⟨s, hs, hx'⟩ := hd hx
  exact mem_iUnion.mpr ⟨⟨s, hs⟩, subset_closure hx'⟩

/-- The range of an injection from Cantor space is uncountable. -/
theorem not_countable_cantor_range {α : Type} {g : (ℕ → Bool) → α} (hg : Injective g) :
    ¬(range g).Countable := by
  have : Uncountable (ℕ → Bool) := by
    rw [uncountable_iff_forall_not_surjective]
    intro f hf
    obtain ⟨n, hn⟩ := hf fun m ↦ !(f m m)
    exact (Bool.eq_not_self _).mp (congrFun hn n)
  intro h
  exact not_countable_univ (α := (ℕ → Bool))
    (countable_of_injective_of_countable_image hg.injOn (by rwa [image_univ]))

end TopologyByExample.IdealForcing
