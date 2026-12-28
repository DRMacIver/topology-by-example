/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchHull

/-!
# The trace of a restricted projection

A test on the other factor can be replaced by a sufficient observation
at a visible node with only finitely many exceptions. The resulting
projection has exactly the direction numbers obtained from the joined
relation. This is where both coordinates use the same countable selection.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting (Code Rows numbers SplitsImage)

variable {X N T ι : Type}

/-- All tests in a finite family hold. -/
def Holds (r : X → N × T → Prop) (x : X) (F : Finset (N × T)) : Prop :=
  ∀ q ∈ F, r x q

/-- Directions that can be read using only the selected observations. -/
def outputs (R : Set ((N × T) × ℕ)) (r : X → N × T → Prop) (C : Set X) (K : Set N) :
    Set ℕ := {n | ∃ q, (q, n) ∈ R ∧ q.1 ∈ K ∧ ∃ x ∈ C, r x q}

/-- The simultaneous conclusions about the labels on an infinite image. -/
structure Bright (ρ : Ink) (A : Set ℕ) : Prop where
  /-- Binary values occur infinitely often. -/
  bits : A.Infinite → ∀ e, {n ∈ A | ρ 0 n = e}.Infinite
  /-- Interval values are approximated on plateaus. -/
  levels : A.Infinite → ∀ (e : unitInterval) (ε : ℝ), 0 < ε →
    {n ∈ A | 1 ≤ n ∧ ∃ v : unitInterval, dist v e < ε ∧
      IntervalSplitting.labOf ρ (n - 1) = v ∧ IntervalSplitting.labOf ρ n = v ∧
      IntervalSplitting.labOf ρ (n + 1) = v}.Infinite

/-- A finite set of nodes is visible if all tests use nodes in the subtree. -/
def Visible (K : Set N) (F : Finset (N × T)) : Prop := ∀ q ∈ F, q.1 ∈ K

/-- Each pair is indexed so that either coordinate can be read first. -/
def occurs (r : X → N × T → Prop) (x : Bool → ι → X) : Occurs ι N T :=
  fun b i z ↦ r (x b i) z.1 ∧ Holds r (x (!b) i) z.2

/-- Finite tests with sufficient visible observations on the other side. -/
def keeps (d : Plan N T) (g : N → Ink) (r : X → N × T → Prop) (K : Set N)
    (F : Finset (N × T)) (y : X) : Prop :=
  ∃ w ∈ d.covers g F, Visible K w ∧ Holds r y w

variable {r : X → N × T → Prop} {x : Bool → ι → X} {C : Set ι} {K : Set N}

/-- Exact agreement between the two descriptions of the directions. -/
theorem restricted {p : Pack N T} {a : ((Bool × N) × ℕ) ↪ Code}
    {cone : N → Set N} {mark : ι → ι → Set N} {seed : Finset N → Set ι} {L : Set Code}
    (h : Hull p (occurs r x) a cone mark seed C K L) (d : Plan N T)
    (f g : N → Ink) (t : N) (F : Finset (N × T)) (b : Bool) :
    numbers (d.joined p f g t F) (observed p (occurs r x) b ∩ L) =
      outputs (d.dir f t) r (x b '' {i ∈ C | keeps d g r K F (x (!b) i)}) K := by
  ext n
  constructor
  · rintro ⟨c, hc, o, w, ho, hw, he⟩
    change p (o, w) = c at he
    subst c
    obtain ⟨hk, i, hi, hi₁, hi₂⟩ := (h.trace b _).mp hc
    have hv : Visible K w := fun q hq ↦ hk (Or.inr (mem_image_of_mem _ hq))
    exact ⟨o, ho, hk (Or.inl rfl), x b i, ⟨i, ⟨hi, w, hw, hv, hi₂⟩, rfl⟩, hi₁⟩
  · rintro ⟨o, ho, hk, _, ⟨i, ⟨hi, w, hw, hv, hi₂⟩, rfl⟩, hi₁⟩
    refine ⟨p (o, w), (h.trace b _).mpr ⟨?_, i, hi, hi₁, hi₂⟩, o, w, ho, hw, rfl⟩
    rintro _ (h | ⟨q, hq, rfl⟩)
    · exact h ▸ hk
    exact hv q hq

/-- Two selected branches have all their marked nodes in the subtree. -/
def Marked (mark : X → X → Set N) (Y : Set X) (K : Set N) :=
  ∀ y ∈ Y, ∀ z ∈ Y, mark y z ⊆ K

/-- Sufficient observations imply the test, and miss only finitely many
points of any selected set where the test holds. -/
structure Adequate (d : Plan N T) (g : N → Ink) (r test : X → N × T → Prop)
    (mark : X → X → Set N) : Prop where
  /-- Sufficiency. -/
  sound : ∀ q u, u ∈ d.safe g q → ∀ y, r y u → test y q
  /-- Exceptions are finite. -/
  ample : ∀ Y K, Marked mark Y K → ∀ q,
    {y ∈ Y | test y q ∧ ¬ ∃ u ∈ d.safe g q, u.1 ∈ K ∧ r y u}.Finite

variable {d : Plan N T} {g : N → Ink} {test : X → N × T → Prop} {mark : X → X → Set N}

/-- A covered point passes every test. -/
theorem Adequate.passes (h : Adequate d g r test mark)
    {F : Finset (N × T)} {y : X} (hy : keeps d g r K F y) : Holds test y F := by
  obtain ⟨w, hw, _, hr⟩ := hy
  intro q hq
  obtain ⟨u, hu, hs⟩ := hw.1 q hq
  exact h.sound q u hs y (hr u hu)

/-- Only finitely many indices passing all tests are lost. -/
theorem Adequate.loss (h : Adequate d g r test mark) {y : ι → X} (hy : Injective y)
    (hm : Marked mark (y '' C) K) (F : Finset (N × T)) :
    {i ∈ C | Holds test (y i) F ∧ ¬ keeps d g r K F (y i)}.Finite := by
  classical
  apply ((F.finite_toSet.biUnion fun q _ ↦ h.ample _ _ hm q).preimage hy.injOn).subset
  rintro i ⟨hi, ht, hk⟩
  by_contra hn
  have hw (q) (hq : q ∈ F) : ∃ u ∈ d.safe g q, u.1 ∈ K ∧ r (y i) u := by
    by_contra ha
    exact hn (mem_iUnion₂.mpr ⟨q, hq, mem_image_of_mem _ hi, ht q hq, ha⟩)
  choose u hu hv hr using hw
  let w := F.attach.image fun q ↦ u q.val q.property
  apply hk
  refine ⟨w, ⟨fun q hq ↦ ⟨_, Finset.mem_image.mpr
    ⟨⟨q, hq⟩, Finset.mem_attach _ _, rfl⟩, hu q hq⟩, ?_⟩, ?_, ?_⟩
  · intro z hz
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨q.val, q.property, hu _ _⟩
  · intro z hz
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hz
    exact hv _ _
  · intro z hz
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hz
    exact hr _ _

end TopologyByExample.OpenProblems.Resolved.CohenProducts
