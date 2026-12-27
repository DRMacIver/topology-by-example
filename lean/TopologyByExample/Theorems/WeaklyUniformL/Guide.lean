/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Guess

/-!
# Lists of finite answers with sparse upper parts

Raise the bound in each query before answering it. The union of the parts
above the new bounds meets each shorter initial segment in only finitely
many labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

/-- The queries visible below a given stage. -/
def queries (a : Stage) : Set Query := {q | fits q (below a) ∧ q.2 < a}

/-- A set of labels approaching the cut from below. -/
structure SparseBelow (a : Stage) (D : Set Label) : Prop where
  below_cut : D ⊆ below a
  finite : ∀ i < a, (D ∩ through i).Finite

/-- Increase the bounds so that only finitely many queries get a bound
strictly below any given earlier point. -/
theorem raise_bounds (a : Stage) :
    ∃ b : Query → Stage, (∀ q ∈ queries a, q.2 ≤ b q ∧ b q < a) ∧
      ∀ i < a, {q ∈ queries a | b q < i}.Finite := by
  classical
  have hq : (queries a).Countable := fits_countable (below_countable a) (countable_Iio a)
  obtain ⟨n, hn⟩ := numbering _ hq
  obtain ⟨m, hm⟩ := numbering _ (countable_Iio a)
  have hex (q : Query) : ∃ b, q ∈ queries a →
      q.2 ≤ b ∧ b < a ∧ ∀ i < a, m i ≤ n q → i ≤ b := by
    by_cases h : q ∈ queries a
    · let B := insert q.2 {i ∈ Iio a | m i ≤ n q}
      have hf : B.Finite := (hm _).insert _
      obtain ⟨b, hb, hmax⟩ := hf.exists_maximal ⟨q.2, mem_insert _ _⟩
      have ht : ∀ i ∈ B, i ≤ b := fun i hi ↦ le_of_not_gt fun he ↦ he.not_ge (hmax hi he.le)
      refine ⟨b, fun _ ↦ ⟨ht _ (mem_insert _ _), ?_, fun i hi he ↦ ht _ (.inr ⟨hi, he⟩)⟩⟩
      rcases hb with rfl | hb
      · exact h.2
      · exact hb.1
    exact ⟨q.2, fun e ↦ (h e).elim⟩
  choose b hb using hex
  refine ⟨b, fun q h ↦ ⟨(hb q h).1, (hb q h).2.1⟩, fun i hi ↦ (hn (m i)).subset ?_⟩
  intro q h
  exact ⟨h.1, le_of_not_gt fun he ↦ h.2.not_ge ((hb q h.1).2.2 i hi he.le)⟩

/-- The list of responses and the union of the permitted new labels. -/
structure Guide (a : Stage) where
  /-- Listed answers to the queries below this cut. -/
  answers : Set (Set Label)
  /-- The union of the upper parts of the listed answers. -/
  extra : Set Label
  sparse : SparseBelow a extra

/-- At a correct guess, answers on this list are actual answers, and any
query may be raised to get a listed answer with sparse upper part. -/
def Represents {a : Stage} (u : Guide a) (F : Query → Packet) : Prop :=
  (Iio a).Nonempty ∧
  (∀ s ∈ u.answers, s ⊆ below a ∧ ∃ q, s = (F q).val) ∧
  ∀ q ∈ queries a, ∃ i < a, q.2 ≤ i ∧
    (F (q.1, i)).val ∈ u.answers ∧ (F (q.1, i)).val \ through i ⊆ u.extra

theorem make_guide (a : Stage) (G : Query → Packet) :
    ∃ u : Guide a, ∀ F, Correct F G a → Represents u F := by
  obtain ⟨b, hb, hf⟩ := raise_bounds a
  let part (q : Query) := ((G (q.1, b q)).val ∩ below a) \ through (b q)
  let D := ⋃ q ∈ queries a, part q
  have hd : SparseBelow a D := by
    constructor
    · intro p hp
      obtain ⟨q, _, h⟩ := mem_iUnion₂.mp hp
      exact h.1.2
    intro i hi
    have ht (q : Query) : (part q).Finite :=
      (G _).property.subset (sdiff_subset.trans inter_subset_left)
    refine ((hf i hi).biUnion fun q _ ↦ ht q).subset ?_
    rintro p ⟨hp, hpi⟩
    obtain ⟨q, hq, h⟩ := mem_iUnion₂.mp hp
    have hlt : b q < i := lt_of_not_ge fun hle ↦ h.2 (through_mono hle hpi)
    exact mem_iUnion₂.mpr ⟨q, ⟨hq, hlt⟩, h⟩
  let u : Guide a := ⟨(fun q ↦ (G q).val) '' queries a, D, hd⟩
  refine ⟨u, fun F h ↦ ⟨h.1, ?_, ?_⟩⟩
  · rintro _ ⟨q, hq, rfl⟩
    obtain ⟨he, hs⟩ := h.2 q hq.1 hq.2
    rw [he] at hs
    exact ⟨hs, q, congrArg Subtype.val he.symm⟩
  intro q hq
  have hq' : (q.1, b q) ∈ queries a := ⟨hq.1, (hb q hq).2⟩
  obtain ⟨he, hs⟩ := h.2 _ hq'.1 hq'.2
  refine ⟨b q, (hb q hq).2, (hb q hq).1, ⟨_, hq', congrArg Subtype.val he.symm⟩, ?_⟩
  rintro p ⟨hp, hn⟩
  refine mem_iUnion₂.mpr ⟨q, hq, ⟨?_, hs hp⟩, hn⟩
  rw [← he]
  exact hp

theorem guides (h : DiamondOn (Set.univ : Set Stage)) :
    ∃ U : ∀ a, Guide a, ∀ F, ∃ a, Represents (U a) F := by
  obtain ⟨G, hg⟩ := guess h
  choose U hu using fun a ↦ make_guide a (G a)
  refine ⟨U, fun F ↦ ?_⟩
  obtain ⟨a, ha⟩ := hg F
  exact ⟨a, hu a F ha⟩

end TopologyByExample.WeaklyUniformL
