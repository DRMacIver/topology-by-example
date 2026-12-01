/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenCorrespondence
public import TopologyByExample.Theorems.ClopenHomeomorphism
public import TopologyByExample.Spaces.OmegaOne

/-!
# Back-and-forth on countable clopen correspondences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable partial matching, retaining all finite Boolean pattern information. -/
structure State (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The matched clopen pairs. -/
  pairs : Set (Clopens X × Clopens Y)
  /-- Only countably many pairs have been used. -/
  countable : pairs.Countable
  /-- Every finite Boolean pattern is preserved. -/
  corresponds : Corresponds pairs

namespace State

variable [Nonempty X] [Nonempty Y]

/-- The initial empty partial correspondence. -/
def empty : State X Y := ⟨∅, countable_empty, corresponds_empty⟩

omit [Nonempty X] [Nonempty Y] in
/-- Two successive extension steps include one prescribed clopen on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (S : State X Y) (U : Clopens X) (V : Clopens Y) :
    ∃ T : State X Y, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV'⟩ := S.corresponds.extend_left hSY hGY S.countable U
  obtain ⟨U', hU'⟩ := hV'.extend_right hSX hGX (S.countable.insert _) V
  refine ⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end State

namespace BackAndForth

variable [Nonempty X] [Nonempty Y]

/-- A history is coherent when each later state contains the earlier states. -/
def Good {a : OmegaOne} (old : Iio a → State X Y) : Prop :=
  ∀ b c, b.val < c.val → (old b).pairs ⊆ (old c).pairs

/-- Include an empty state so that the family preceding stage zero is inhabited. -/
def pastSets {a : OmegaOne} (old : Iio a → State X Y) :
    Option (Iio a) → Set (Clopens X × Clopens Y) :=
  fun i ↦ i.elim ∅ (fun b ↦ (old b).pairs)

omit [Nonempty X] [Nonempty Y] in
/-- A coherent history gives a directed family of partial correspondences. -/
theorem directed_past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) :
    Directed (· ⊆ ·) (pastSets old) := by
  intro i j
  cases i with
  | none => exact ⟨j, empty_subset _, subset_rfl⟩
  | some b =>
    cases j with
    | none => exact ⟨some b, subset_rfl, empty_subset _⟩
    | some c =>
      rcases lt_trichotomy b.val c.val with hbc | hbc | hcb
      · exact ⟨some c, hg b c hbc, subset_rfl⟩
      · have he : b = c := Subtype.ext hbc
        subst c
        exact ⟨some b, subset_rfl, subset_rfl⟩
      · exact ⟨some b, subset_rfl, hg c b hcb⟩

/-- The union of a coherent countable history is again a countable state. -/
def past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) : State X Y := by
  let := (OmegaOne.countable_Iio a).to_subtype
  refine ⟨⋃ i, pastSets old i, countable_iUnion ?_, Corresponds.iUnion ?_ (directed_past old hg)⟩
  · intro i
    cases i with
    | none => exact countable_empty
    | some b => exact (old b).countable
  · intro i
    cases i with
    | none => exact corresponds_empty
    | some b => exact (old b).corresponds

/-- An extension contains the past and includes the scheduled clopen on each side. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y)
    (U : Clopens X) (V : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧
    (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs)

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]

/-- Every coherent history can be extended to satisfy both scheduled requirements. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (pastSets old) (some b)).trans hT

/-- Choose the next state for a coherent history, with an irrelevant fallback otherwise. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (V : Clopens Y) : State X Y := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY old hg U V).choose else State.empty

/-- The chosen extension has its full specification whenever the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY old hg U V).choose_spec

/-- The actual omega-one sequence of partial correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Transfinite induction verifies the entire construction; the fallback is never used. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY a _ hg (A a) (B a)

/-- The union of all stages preserves every finite pattern. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B a).1 ⟨b, hba⟩

end BackAndForth

/-- Two compact zero-dimensional spaces with the countable extension properties
and omega-one enumerations of their clopens are homeomorphic. -/
theorem nonempty_homeomorph_of_enumerations [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) : Nonempty (X ≃ₜ Y) := by
  let R := ⋃ a, (BackAndForth.stages hSX hGX hSY hGY A B a).pairs
  have hr : Corresponds R := BackAndForth.corresponds_union hSX hGX hSY hGY A B
  apply hr.samePatterns.nonempty_homeomorph
  · intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  · intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩

end TopologyByExample.ClopenPatterns
