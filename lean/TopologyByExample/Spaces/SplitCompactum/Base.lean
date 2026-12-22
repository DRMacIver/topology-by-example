/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import Mathlib.Topology.Separation.Regular

/-!
# A splitting family nested modulo finite sets

Visit every infinite set of naturals once. Split it by a subset only when no
earlier choice already splits it. Each new subset then lies almost entirely
inside or outside each earlier choice. The compactum records membership in
the chosen subsets and in the finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SplitCompactum

/-- The two sides cut out by the second set are both infinite. -/
@[expose] def Splits (B A : Set ℕ) : Prop := (B ∩ A).Infinite ∧ (B \ A).Infinite

private theorem split {B : Set ℕ} (h : B.Infinite) : ∃ A ⊆ B, Splits B A := by
  let e := h.natEmbedding
  let f (n : ℕ) := (e (2 * n)).val
  let g (n : ℕ) := (e (2 * n + 1)).val
  have fi : Function.Injective f := by
    intro x y hxy
    have := e.injective (Subtype.ext hxy : e (2 * x) = e (2 * y))
    omega
  have gi : Function.Injective g := by
    intro x y hxy
    have := e.injective (Subtype.ext hxy : e (2 * x + 1) = e (2 * y + 1))
    omega
  have sub : range f ⊆ B := by rintro _ ⟨n, rfl⟩; exact (e _).property
  refine ⟨range f, sub, (infinite_range_of_injective fi).mono (subset_inter sub Subset.rfl),
    (infinite_range_of_injective gi).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  refine ⟨(e _).property, ?_⟩
  rintro ⟨m, hm⟩
  have := e.injective (Subtype.ext hm : e (2 * m) = e (2 * n + 1))
  omega

open Classical in
private def step (B : Set ℕ) (f : ∀ A, WellOrderingRel A B → Set ℕ) : Set ℕ :=
  if h : B.Infinite then
    if ∃ A, ∃ h : WellOrderingRel A B, Splits B (f A h) then ∅ else (split h).choose
  else B

/-- One coordinate set for each subset of the naturals. -/
def coord : Set ℕ → Set ℕ :=
  WellOrderingRel.isWellOrder.wf.fix (C := fun _ ↦ Set ℕ) step

private theorem coord_eq (B : Set ℕ) : coord B = step B (fun A _ ↦ coord A) :=
  WellFounded.fix_eq _ step B

/-- Finite sets supply their own coordinates. -/
theorem coord_finite {A : Set ℕ} (h : A.Finite) : coord A = A := by
  rw [coord_eq]
  simp [step, h.not_infinite]

/-- Every infinite subset is split by a coordinate. -/
theorem splits {B : Set ℕ} (h : B.Infinite) : ∃ A, Splits B (coord A) := by
  by_cases hs : ∃ A, ∃ _ : WellOrderingRel A B, Splits B (coord A)
  · obtain ⟨A, _, ha⟩ := hs
    exact ⟨A, ha⟩
  refine ⟨B, ?_⟩
  rw [coord_eq]
  simp only [step, dite_eq_left h, ite_eq_right hs]
  exact (split h).choose_spec.2

/-- Coordinates are nested or disjoint up to finitely many exceptions. -/
theorem nested {A B : Set ℕ} (hab : WellOrderingRel A B) :
    (coord B ∩ coord A).Finite ∨ (coord B \ coord A).Finite := by
  by_cases h : B.Infinite
  · by_cases hs : ∃ i, ∃ _ : WellOrderingRel i B, Splits B (coord i)
    · have he : coord B = ∅ := by
        rw [coord_eq]
        simp only [step, dite_eq_left h, ite_eq_left hs]
      simp [he]
    have sub : coord B ⊆ B := by
      rw [coord_eq]
      simp only [step, dite_eq_left h, ite_eq_right hs]
      exact (split h).choose_spec.1
    by_contra! hn
    exact hs ⟨A, hab, hn.1.mono (inter_subset_inter_left _ sub),
      hn.2.mono (sdiff_subset_sdiff sub Subset.rfl)⟩
  rw [coord_finite (not_infinite.mp h)]
  exact Or.inl ((not_infinite.mp h).inter_of_left _)

/-- Record membership of all coordinates in an ultrafilter. -/
def record (u : Ultrafilter ℕ) (i : Set ℕ) : Bool :=
  {v : Ultrafilter ℕ | coord i ∈ v}.boolIndicator u

/-- Membership is tested by the corresponding coordinate. -/
theorem record_true (u : Ultrafilter ℕ) (i : Set ℕ) : record u i = true ↔ coord i ∈ u := by
  exact (Set.mem_iff_boolIndicator _ _).symm

/-- Each coordinate is the indicator of a basic clopen set. -/
theorem continuous_record : Continuous record := by
  refine continuous_pi fun i ↦ (continuous_boolIndicator_iff_isClopen _).mpr ?_
  exact ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩

/-- The compact image of the ultrafilter space. -/
@[expose] def Point := ↥(range record)

instance : TopologicalSpace Point := inferInstanceAs (TopologicalSpace (range record))
instance : T2Space Point := inferInstanceAs (T2Space (range record))
instance : CompactSpace Point := isCompact_iff_compactSpace.mp (isCompact_range continuous_record)
instance : TotallyDisconnectedSpace Point :=
  inferInstanceAs (TotallyDisconnectedSpace (range record))

/-- A compact Hausdorff subspace of a Boolean power has a clopen base. -/
theorem zeroDimensional : ZeroDimensionalSpace Point := inferInstance

/-- The map from the naturals to their compactification. -/
@[expose] def principal (n : ℕ) : Point := ⟨record (pure n), mem_range_self _⟩

instance : Nonempty Point := ⟨principal 0⟩

/-- There are at most continuum many Boolean coordinates. -/
theorem cardinal : #Point ≤ 2 ^ continuum := by
  have h : #Point ≤ #(Set ℕ → Bool) := Cardinal.mk_set_le _
  rwa [mk_arrow, mk_bool, mk_set, mk_nat, two_power_aleph0, lift_id, lift_id] at h

end TopologyByExample.SplitCompactum
