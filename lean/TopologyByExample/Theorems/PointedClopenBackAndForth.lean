/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedClopenCorrespondence

/-!
# The pointed back-and-forth construction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns
namespace PointedBackAndForth

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] {p : X} {q : Y}

/-- Coherence of the underlying unpointed history. -/
def Good {a : OmegaOne} (old : Iio a → PointedState p q) : Prop :=
  BackAndForth.Good (fun b ↦ (old b).toState)

/-- The union of the past retains the distinguished-point invariant. -/
def past {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old) :
    PointedState p q := by
  refine ⟨BackAndForth.past (fun b ↦ (old b).toState) hg, ?_⟩
  intro C hC
  change C ∈ ⋃ i, BackAndForth.pastSets (fun b ↦ (old b).toState) i at hC
  obtain ⟨i, hi⟩ := mem_iUnion.mp hC
  cases i with
  | none => exact hi.elim
  | some b => exact (old b).preservesPoint C hi

/-- A successor contains every earlier pair and satisfies both new clopen requirements. -/
def StepSpec {a : OmegaOne} (old : Iio a → PointedState p q)
    (U : Clopens X) (V : Clopens Y) (T : PointedState p q) : Prop :=
  BackAndForth.StepSpec (fun b ↦ (old b).toState) U V T.toState

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]

/-- The two extension steps preserve the distinguished P-points. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY hp hq U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (BackAndForth.pastSets (fun c ↦ (old c).toState)) (some b)).trans hT

/-- Select the next pointed state for every coherent history. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (U : Clopens X) (V : Clopens Y) :
    PointedState p q := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY hp hq old hg U V).choose
    else PointedState.empty p q

/-- The selected state has its full specification when the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY hp hq a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY hp hq old hg U V).choose_spec

/-- The actual omega-one recursion of pointed correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → PointedState p q :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY hp hq a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction verifies coherence and both requirements at every stage. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY hp hq A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY hp hq a _ hg (A a) (B a)

/-- The union of the constructed correspondences preserves all finite patterns. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY hp hq A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B a).1 ⟨b, hba⟩

/-- The union still agrees at the two distinguished points. -/
theorem preservesPoint_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    PreservesPoint (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) p q := by
  intro C hC
  obtain ⟨a, ha⟩ := mem_iUnion.mp hC
  exact (stages hSX hGX hSY hGY hp hq A B a).preservesPoint C ha

end PointedBackAndForth
end TopologyByExample.ClopenPatterns
