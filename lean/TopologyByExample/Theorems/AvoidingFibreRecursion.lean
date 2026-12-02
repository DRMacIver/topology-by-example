/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenAvoidance
public import TopologyByExample.Theorems.ClopenBackAndForth

/-!
# A clopen recursion with a nowhere dense distinguished fibre

One side is exhausted to obtain a continuous surjection. On the other side,
each nonempty clopen must meet a matched clopen whose source avoids the
distinguished point. These additional requirements make its fibre nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns.AvoidingFibre

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y]

/-- An extension includes its past, the scheduled source clopen, and an avoidance witness. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y) (p : X)
    (U : Clopens X) (B : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧ (∃ V, (U, V) ∈ T.pairs) ∧
    ((B : Set Y).Nonempty → ∃ V W, (V, W) ∈ T.pairs ∧ p ∉ V ∧
      ((W : Set Y) ∩ (B : Set Y)).Nonempty)

/-- The two scheduled requirements can always be added to a coherent countable history. -/
theorem exists_step (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : ∃ T, StepSpec old p U B T := by
  let S := BackAndForth.past old hg
  obtain ⟨V, hV⟩ := S.corresponds.extend_left hS hG S.countable U
  have hpast (b : Iio a) : (old b).pairs ⊆ insert (U, V) S.pairs :=
    (subset_iUnion (BackAndForth.pastSets old) (some b)).trans (subset_insert _ _)
  by_cases hB : (B : Set Y).Nonempty
  · obtain ⟨W, Z, hWZ, hpW, hZB⟩ := hV.extend_avoiding hS hG
      (S.countable.insert _) hp hni B hB
    exact ⟨⟨insert (W, Z) (insert (U, V) S.pairs), (S.countable.insert _).insert _, hWZ⟩,
      fun b ↦ (hpast b).trans (subset_insert _ _),
      ⟨V, mem_insert_of_mem _ (mem_insert _ _)⟩,
      fun _ ↦ ⟨W, Z, mem_insert _ _, hpW, hZB⟩⟩
  · exact ⟨⟨insert (U, V) S.pairs, S.countable.insert _, hV⟩,
      hpast, ⟨V, mem_insert _ _⟩, fun hn ↦ (hB hn).elim⟩

/-- Choose the extension, with an unused empty fallback for incoherent histories. -/
def next (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (B : Clopens Y) : State X Y := by
  classical
  exact if hg : BackAndForth.Good old then (exists_step hS hG hp hni old hg U B).choose
    else State.empty

/-- The chosen step satisfies the specifications on every coherent history. -/
theorem next_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : StepSpec old p U B (next hS hG hp hni a old U B) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hS hG hp hni old hg U B).choose_spec

/-- The constructed sequence of countable correspondences. -/
def stages (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hS hG hp hni a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction validates every step, including limit stages. -/
theorem stages_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hS hG hp hni A B b.val)
      p (A a) (B a) (stages hS hG hp hni A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : BackAndForth.Good (fun b : Iio a ↦ stages hS hG hp hni A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hS hG hp hni a _ hg (A a) (B a)

/-- The full union preserves all finite Boolean patterns. -/
theorem corresponds_union (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hS hG hp hni A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hS hG hp hni A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B a).1 ⟨b, hba⟩

end TopologyByExample.ClopenPatterns.AvoidingFibre
