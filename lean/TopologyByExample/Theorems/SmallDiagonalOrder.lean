/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties

/-!
# Specialization and small diagonals

Only countably many points of a small diagonal space occur
in nontrivial specialization pairs. In an Alexandrov space
all other points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- All nontrivial specialization pairs are supported on one countable set. -/
theorem countable_support (h : SmallDiagonal X) :
    ∃ A : Set X, A.Countable ∧ ∀ x y : X, x ≠ y → x ⤳ y → x ∈ A ∧ y ∈ A := by
  let D := {p : X × X | p.1 ≠ p.2 ∧ ∃ x, p ⤳ (x, x)}
  have hc : D.Countable := countable_specializing h
  refine ⟨_, (hc.image Prod.fst).union (hc.image Prod.snd), fun x y hn hs ↦ ?_⟩
  have hd : (x, y) ∈ D :=
    ⟨hn, y, hs.map (continuous_id.prodMk (continuous_const (y := y)))⟩
  exact ⟨.inl (mem_image_of_mem Prod.fst hd), .inr (mem_image_of_mem Prod.snd hd)⟩

/-- With a generic point the small diagonal condition forces countability. -/
theorem countable_of_generic [HasGenericPoint X] (h : SmallDiagonal X) : Countable X := by
  obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
  obtain ⟨A, hc, hs⟩ := countable_support h
  refine countable_univ_iff.mp ((hc.insert p).mono fun x _ ↦ ?_)
  exact or_iff_not_imp_left.mpr fun hn ↦ (hs p x (Ne.symm hn) (hp x)).2

/-- The same countability bound with a focal point. -/
theorem countable_of_focal [HasFocalPoint X] (h : SmallDiagonal X) : Countable X := by
  obtain ⟨p, hp⟩ := HasFocalPoint.out (X := X)
  obtain ⟨A, hc, hs⟩ := countable_support h
  refine countable_univ_iff.mp ((hc.insert p).mono fun x _ ↦ ?_)
  exact or_iff_not_imp_left.mpr fun hn ↦ (hs x p hn (hp x)).1

/-- An uncountable homogeneous space with small diagonal is T₁. -/
theorem t1_of_homogeneous [HomogeneousSpace X] (h : SmallDiagonal X) (hu : ¬ Countable X) :
    T1Space X := by
  obtain ⟨A, hc, hs⟩ := countable_support h
  refine t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_
  by_contra hn
  refine hu (countable_univ_iff.mp (hc.mono fun z _ ↦ ?_))
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out x z
  exact (hs _ _ (e.injective.ne hn) (hxy.map e.continuous)).1

variable [AlexandrovDiscrete X]

/-- In an Alexandrov space there is a countable open set containing
all nonisolated points. -/
theorem countable_open (h : SmallDiagonal X) :
    ∃ A : Set X, A.Countable ∧ IsOpen A ∧ ∀ x ∉ A, IsOpen ({x} : Set X) := by
  obtain ⟨A, hc, hs⟩ := countable_support h
  refine ⟨A, hc, isOpen_iff_forall_specializes.mpr fun x y hxy hy ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases he : x = y
    · exact he ▸ hy
    exact (hs x y he hxy).1
  refine isOpen_iff_forall_specializes.mpr fun z y hzy hy ↦ ?_
  rw [mem_singleton_iff] at hy
  subst y
  exact show z = x by
    by_contra hn
    exact hx (hs z x hn hzy).2

/-- An Alexandrov space with small diagonal is locally countable. -/
theorem locallyCountable (h : SmallDiagonal X) : LocallyCountableSpace X where
  out x := by
    obtain ⟨A, hc, ho, hs⟩ := countable_open h
    by_cases hx : x ∈ A
    · exact ⟨A, ho.mem_nhds hx, hc⟩
    exact ⟨{x}, (hs x hx).mem_nhds rfl, countable_singleton _⟩

/-- An Alexandrov space with small diagonal is σ-discrete. -/
theorem sigmaDiscrete (h : SmallDiagonal X) : SigmaDiscreteSpace X := by
  obtain ⟨A, hc, -, hs⟩ := countable_open h
  have := hc.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat A
  let B : ℕ → Set X := fun n ↦ Nat.casesOn n Aᶜ fun k ↦ Subtype.val '' (f ⁻¹' {k})
  refine ⟨B, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ A
    · exact mem_iUnion.mpr ⟨f ⟨x, hx⟩ + 1, ⟨x, hx⟩, rfl, rfl⟩
    exact mem_iUnion.mpr ⟨0, hx⟩
  cases n with
  | zero =>
    exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, hs x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  | succ k => exact ((subsingleton_singleton.preimage hf).image _).isDiscrete

/-- Separable Alexandrov spaces with small diagonal are countable. -/
theorem countable_of_separable [SeparableSpace X] (h : SmallDiagonal X) : Countable X := by
  obtain ⟨A, hc, -, hs⟩ := countable_open h
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  refine countable_univ_iff.mp ((hc.union hd).mono fun x _ ↦ or_iff_not_imp_left.mpr ?_)
  intro hx
  obtain ⟨y, he, hy⟩ := hD.inter_open_nonempty {x} (hs x hx) ⟨x, rfl⟩
  exact (show y = x from he) ▸ hy

/-- Without isolated points, an Alexandrov space with small diagonal
is countable. -/
theorem countable_of_no_isolated (h : SmallDiagonal X) (hn : ¬ HasIsolatedPoint X) :
    Countable X := by
  obtain ⟨A, hc, -, hs⟩ := countable_open h
  refine countable_univ_iff.mp (hc.mono fun x _ ↦ ?_)
  by_contra hx
  exact hn ⟨x, hs x hx⟩

end TopologyByExample.SmallDiagonal
