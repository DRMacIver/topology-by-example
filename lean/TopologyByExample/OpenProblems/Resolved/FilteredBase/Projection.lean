/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Words
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import Mathlib.Tactic

/-!
# The open projection recording one word at each level

The active labels are those of the subbasic sets at the point. Each label
is either required at some level or already belongs to a point-finite test.
The possible changes of required labels permit an open map from the space
of words. Only a finite number of tests need be respected at one time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

/-- A subbasis with labels, and one partial assignment of labels at each level. -/
structure Marking (Y J : Type) [t : TopologicalSpace Y] where
  /-- Active labels. -/
  active : Y → Set J
  /-- The required label at a level, if specified. -/
  demand : Y → ℕ → Option J
  /-- Point-finite tests. -/
  test : ℕ → J → Set Y
  /-- The labelled subbasis. -/
  sub : ℕ → Option J → Set Y
  active_open : ∀ a, IsOpen {y | a ∈ active y}
  required_active : ∀ y n a, demand y n = some a → a ∈ active y
  avoid : ∀ n a, IsOpen {y | a ∈ active y ∧ demand y n ≠ some a}
  free : ∀ n, IsOpen {y | demand y n = none}
  test_open : ∀ n a, IsOpen (test n a)
  point_finite : ∀ y n, {a | y ∈ test n a}.Finite
  cover : ∀ y a, a ∈ active y → (∃ n, demand y n = some a) ∨ ∃ n, y ∈ test n a
  sub_active : ∀ n a y, y ∈ sub n (some a) → a ∈ active y
  generates : t = generateFrom (range fun i : ℕ × Option J ↦ sub i.1 i.2)

variable {Y J : Type} [tY : TopologicalSpace Y] (m : Marking Y J)

/-- The space of points decorated by a word at each level. -/
@[ext]
structure Stage where
  /-- The point being decorated. -/
  pt : Y
  /-- One word or a compactification point per level. -/
  line : ℕ → Option (Word J)
  valid : ∀ n, Valid (m.active pt) (m.demand pt n) (line n)

variable {m}

/-- A test succeeds when all of its letters are active and the given
word satisfies the comparison. -/
def window (m : Marking Y J) (n : ℕ) (p : Probe J) : Set (Stage m) :=
  {z | p.names ⊆ m.active z.pt ∧ p.Holds (m.demand z.pt n) (z.line n)}

/-- Pullbacks of labelled sets together with tests on individual words. -/
def subbasis (m : Marking Y J) : Set (Set (Stage m)) :=
  (range fun i : ℕ × Option J ↦ Stage.pt ⁻¹' m.sub i.1 i.2) ∪
    (range fun i : ℕ × Probe J ↦ window m i.1 i.2)

instance : TopologicalSpace (Stage m) := generateFrom (subbasis m)

theorem window_open (m : Marking Y J) (n : ℕ) (p : Probe J) : IsOpen (window m n p) :=
  isOpen_generateFrom_of_mem (Or.inr ⟨(n, p), rfl⟩ : window m n p ∈ subbasis m)

theorem sub_open (m : Marking Y J) (n : ℕ) (a : Option J) : IsOpen (m.sub n a) := by
  apply (congrArg (fun t ↦ IsOpen[t] (m.sub n a)) m.generates).mpr
  exact isOpen_generateFrom_of_mem
    (show m.sub n a ∈ range (fun i : ℕ × Option J ↦ m.sub i.1 i.2) from ⟨(n, a), rfl⟩)

theorem continuous_pt (m : Marking Y J) : Continuous (Stage.pt : Stage m → Y) := by
  apply (show Continuous[_, generateFrom (range fun i : ℕ × Option J ↦ m.sub i.1 i.2)]
    (Stage.pt : Stage m → Y) → Continuous (Stage.pt : Stage m → Y) by
      intro h
      exact (congrArg (fun t ↦ @Continuous (Stage m) Y _ t Stage.pt) m.generates).mpr h)
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ ⟨i, rfl⟩
  exact isOpen_generateFrom_of_mem (Or.inl ⟨i, rfl⟩ : _ ∈ subbasis m)

theorem surjective_pt (m : Marking Y J) : Function.Surjective (Stage.pt : Stage m → Y) :=
  fun y ↦ ⟨⟨y, fun _ ↦ none, fun _ _ h ↦ nomatch h⟩, rfl⟩

theorem visible_active (z : Stage m) (i : ℕ) :
    visible (m.demand z.pt i) (z.line i) ⊆ m.active z.pt := by
  intro a ha
  cases h : z.line i with
  | none =>
    rw [h] at ha
    exact m.required_active _ _ _ ha
  | some w =>
    rw [h] at ha
    exact (z.valid i w h).1 ha

/-- Only a bounded set of levels and tags is relevant in an open neighbourhood. -/
def Keeps (N : ℕ) (z z' : Stage m) : Prop :=
  ∀ i < N, ∀ p : Probe J, p.tag < N → p.Holds (m.demand z.pt i) (z.line i) →
    p.Holds (m.demand z'.pt i) (z'.line i)

theorem Keeps.mono {N M : ℕ} {z z' : Stage m} (h : Keeps N z z') (hl : M ≤ N) :
    Keeps M z z' := fun i hi p hp ↦ h i (hi.trans_le hl) p (hp.trans_le hl)

private theorem locality (S : Set (Stage m)) (hs : IsOpen S) :
    ∀ z ∈ S, ∃ N : ℕ, ∀ᶠ y in 𝓝 z.pt, ∀ z' : Stage m, z'.pt = y → Keeps N z z' → z' ∈ S := by
  change GenerateOpen (subbasis m) S at hs
  induction hs with
  | basic s hs =>
    rcases hs with ⟨⟨i, a⟩, rfl⟩ | ⟨⟨i, p⟩, rfl⟩
    · intro z hz
      refine ⟨0, ?_⟩
      filter_upwards [(sub_open m i a).mem_nhds (show z.pt ∈ m.sub i a from hz)]
        with y hy z' he _
      exact (show z'.pt ∈ m.sub i a from he.symm ▸ hy)
    intro z hz
    change z ∈ window m i p at hz
    refine ⟨max i p.tag + 1, ?_⟩
    have ha : ∀ᶠ y in 𝓝 z.pt, p.names ⊆ m.active y :=
      (eventually_all_finite p.finite).mpr fun a h ↦
        (m.active_open a).mem_nhds (show a ∈ m.active z.pt from hz.1 h)
    filter_upwards [ha] with y hy z' he hk
    exact ⟨he.symm ▸ hy, hk i (by omega) p (by omega) hz.2⟩
  | univ => exact fun _ _ ↦ ⟨0, Eventually.of_forall fun _ _ _ _ ↦ trivial⟩
  | inter s t _ _ ih it =>
    intro z hz
    obtain ⟨n, hn⟩ := ih z hz.1
    obtain ⟨k, hk⟩ := it z hz.2
    refine ⟨max n k, ?_⟩
    filter_upwards [hn, hk] with y hy hy' z' he h
    exact ⟨hy z' he (h.mono (le_max_left _ _)), hy' z' he (h.mono (le_max_right _ _))⟩
  | sUnion s _ ih =>
    rintro z ⟨t, ht, hz⟩
    obtain ⟨n, hn⟩ := ih t ht z hz
    refine ⟨n, ?_⟩
    filter_upwards [hn] with y hy z' he h
    exact mem_sUnion_of_mem (hy z' he h) ht

private theorem lift_level (z : Stage m) (N i : ℕ) :
    ∀ᶠ y in 𝓝 z.pt, ∃ v, Valid (m.active y) (m.demand y i) v ∧
      ∀ p : Probe J, p.tag < N → p.Holds (m.demand z.pt i) (z.line i) →
        p.Holds (m.demand y i) v := by
  have h₀ : ∀ᶠ y in 𝓝 z.pt, m.demand z.pt i = none → m.demand y i = none := by
    by_cases h : m.demand z.pt i = none
    · filter_upwards [(m.free i).mem_nhds h] with y hy _ using hy
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  have h₁ : ∀ᶠ y in 𝓝 z.pt, ∀ a ∈ visible (m.demand z.pt i) (z.line i),
      a ∈ m.active y ∧ (m.demand z.pt i ≠ some a → m.demand y i ≠ some a) := by
    refine (eventually_all_finite (visible_finite _ _)).mpr fun a ha ↦ ?_
    have hy := visible_active z i ha
    by_cases h : m.demand z.pt i = some a
    · filter_upwards [(m.active_open a).mem_nhds hy] with y hb
      exact ⟨hb, fun h' ↦ (h' h).elim⟩
    filter_upwards [(m.avoid i a).mem_nhds ⟨hy, h⟩] with y hb
    exact ⟨hb.1, fun _ ↦ hb.2⟩
  filter_upwards [h₀, h₁] with y hy ha
  exact lift_tests (z.valid i) (m.required_active y i) hy ha N

/-- Forgetting the words is open. Only a finite number of levels need lifting. -/
theorem open_pt (m : Marking Y J) : IsOpenMap (Stage.pt : Stage m → Y) := by
  intro S hs
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨N, hw⟩ := locality S hs z hz
  have hl := (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦ lift_level z N i
  filter_upwards [hl, hw] with y hy hw'
  have ex (i : ℕ) : ∃ v, Valid (m.active y) (m.demand y i) v ∧
      (i < N → ∀ p : Probe J, p.tag < N → p.Holds (m.demand z.pt i) (z.line i) →
        p.Holds (m.demand y i) v) := by
    by_cases hi : i < N
    · obtain ⟨v, hv, hp⟩ := hy i hi
      exact ⟨v, hv, fun _ ↦ hp⟩
    exact ⟨none, fun _ h ↦ (nomatch h), fun hi' ↦ (hi hi').elim⟩
  choose line hv hp using ex
  exact ⟨⟨y, line, hv⟩, hw' _ rfl hp, rfl⟩

end TopologyByExample.OpenProblems.Resolved.FilteredBase
