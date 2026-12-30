/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerBasic
import TopologyByExample.Spaces.AlphaRothbergerThin
import all TopologyByExample.Spaces.TraceFanReservoir
import all TopologyByExample.Spaces.LeafBundle013

/-!
# One stage of the matrix construction

An input outside the earlier ideal receives an infinite orthogonal test.
Otherwise an eligible family gives a new generator. The preservation
conditions involve only countably many earlier finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

variable {a : I} {A : I → Set Y} {B C D : Set Y}

private theorem Earlier.union (hb : Earlier A a B) (hc : Earlier A a C) :
    Earlier A a (B ∪ C) := by
  classical
  obtain ⟨s, hs, hb⟩ := hb
  obtain ⟨t, ht, hc⟩ := hc
  refine ⟨s ∪ t, fun i hi ↦ (Finset.mem_union.mp hi).elim (hs i) (ht i), (hb.union hc).subset ?_⟩
  rintro y ⟨hy, hn⟩
  rcases hy with hy | hy
  · refine Or.inl ⟨hy, fun h ↦ hn ?_⟩
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (Or.inl hi), hi'⟩
  refine Or.inr ⟨hy, fun h ↦ hn ?_⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (Or.inr hi), hi'⟩

private theorem earlier_prefix {s : Family} (hs : ∀ i, Earlier A a (s i))
    {t : Set ℕ} (ht : t.Finite) : Earlier A a (⋃ i ∈ t, s i) := by
  induction t, ht using Set.Finite.induction_on with
  | empty =>
    rw [biUnion_empty]
    exact ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim, finite_empty.sdiff⟩
  | insert _ _ ih =>
    rw [biUnion_insert]
    exact (hs _).union ih

private theorem Earlier.avoids (hb : Earlier A a B) {E : Family} (he : Ready A a E) :
    Avoids E B := by
  classical
  obtain ⟨s, hs, hb⟩ := hb
  intro F
  obtain ⟨j, hj⟩ := he s hs (F ∪ hb.toFinset)
  refine ⟨j, hj.mono_right fun y hy ↦ ?_⟩
  rcases hy with hy | hy
  · by_cases h : y ∈ pieces A s
    · exact Or.inl h
    exact Or.inr (Finset.mem_union.mpr (Or.inr (hb.mem_toFinset.mpr ⟨hy, h⟩)))
  exact Or.inr (Finset.mem_union.mpr (Or.inl hy))

/-- Each omitted set meeting earlier generators finitely meets every earlier small set finitely. -/
theorem Earlier.finite_inter (hb : Earlier A a B) (hd : ∀ i < a, (D ∩ A i).Finite) :
    (B ∩ D).Finite := by
  obtain ⟨s, hs, hb⟩ := hb
  have hf : (D ∩ pieces A s).Finite := by
    rw [pieces, inter_iUnion₂]
    exact s.finite_toSet.biUnion fun i hi ↦ hd i (hs i hi)
  exact (hf.union hb).subset fun y hy ↦ by
    by_cases h : y ∈ pieces A s
    · exact Or.inl ⟨hy.2, h⟩
    exact Or.inr ⟨hy.1, h⟩

/-- Add an amalgamation while preserving the currently applicable choices. -/
private theorem add_generator (p : Matrix.Plan) (G : I → Family) (s : Family)
    (hs : Matrix.Eligible p.yes s) (ht : ∀ i, Earlier A a (s i))
    (B : I → Set Y) (ho : ∀ n, ∀ i < a, (s n ∩ B i).Finite) :
    ∃ H ⊆ ⋃ i, s i, H.Infinite ∧ p.small H ∧ Captures s H p.yes ∧
      (∀ i < a, (H ∩ B i).Finite) ∧
      ∀ j ≤ a, (∀ n, ∀ i < a, (G j n ∩ A i).Finite) → (Whole p.yes → Ready A a (G j)) →
        ∀ u ∈ past a, Avoids (G j) (pieces A u) → Avoids (G j) (pieces A u ∪ H) := by
  let U := G '' insert a (Iio a)
  let V := pieces A '' past a
  let R := {r ∈ U ×ˢ V | (∀ n, ∀ i < a, (r.1 n ∩ A i).Finite) ∧
    (Whole p.yes → Ready A a r.1) ∧ Avoids r.1 r.2}
  have hc : (Iio a).Countable := to_countable _
  have hu : U.Countable := (hc.insert a).image _
  have hv : V.Countable := (countable_past a).image _
  have hr : R.Countable := (hu.prod hv).mono fun _ h ↦ h.1
  have he (r) (h : r ∈ R) : Avoids r.1 r.2 ∧ (∀ n i, (s i ∩ r.1 n).Finite) ∧
      (Whole p.yes → ∀ m : ℕ, Avoids r.1 (r.2 ∪ ⋃ i ∈ Iic m, s i)) := by
    refine ⟨h.2.2.2, fun n i ↦ (ht i).finite_inter (h.2.1 n), fun hw m ↦ ?_⟩
    have hb : Earlier A a r.2 := by
      obtain ⟨u, hu, he⟩ := h.1.2
      exact ⟨u, hu, by rw [he, sdiff_self]; exact finite_empty⟩
    exact (hb.union (earlier_prefix ht (finite_Iic m))).avoids (h.2.2.1 hw)
  have hf : ∀ i, ∀ D ∈ B '' Iio a, (s i ∩ D).Finite := by
    rintro n _ ⟨i, hi, rfl⟩
    exact ho n i hi
  obtain ⟨H, hH, hI, hS, hC, hB, hR⟩ :=
    protected_amalgamation p s hs _ (hc.image B) hf R hr he
  refine ⟨H, hH, hI, hS, hC, fun i hi ↦ hB _ (mem_image_of_mem _ hi),
    fun j hj hG hw u hu ha ↦ hR (G j, pieces A u) ?_⟩
  exact ⟨⟨⟨j, hj.eq_or_lt, rfl⟩, u, hu, rfl⟩, hG, hw, ha⟩

/-- The generator and the orthogonal test installed at a single stage. -/
structure Stage where
  /-- A promised convergent set. -/
  pos : Set Y
  /-- A test that excludes an input outside the earlier ideal. -/
  neg : Set Y

/-- Conditions on an ordinary stage after the rows have been installed. -/
structure Works (p : Matrix.Plan) (G : I → Family) (s : Family) (a : I)
    (A B : I → Set Y) (t : Stage) : Prop where
  /-- Respect the ambient bound. -/
  small : p.small t.pos
  /-- The two entries respect one another. -/
  orth : (t.neg ∩ t.pos).Finite
  /-- The new test respects the old generators, and conversely. -/
  cross : ∀ i < a, (t.neg ∩ A i).Finite ∧ (t.pos ∩ B i).Finite
  /-- Exclude at least one offending input. -/
  reject : (¬∀ n, Earlier A a (s n)) → ∃ n, t.neg ⊆ s n ∧ t.neg.Infinite
  /-- Amalgamate the valid inputs. -/
  accept : (∀ n, Earlier A a (s n)) → Matrix.Eligible p.yes s →
    (∀ n, ∀ i < a, (s n ∩ B i).Finite) →
      t.pos ⊆ ⋃ n, s n ∧ t.pos.Infinite ∧ Captures s t.pos p.yes
  /-- Preserve avoidance whenever applicable. -/
  preserve : ∀ j ≤ a, (∀ n, ∀ i < a, (G j n ∩ A i).Finite) →
    (Whole p.yes → Ready A a (G j)) → ∀ u ∈ past a, Avoids (G j) (pieces A u) →
      Avoids (G j) (pieces A u ∪ t.pos)

/-- At any countable stage, a suitable generator and test exist. -/
theorem choose_stage (p : Matrix.Plan) (G : I → Family) (s : Family) (a : I)
    (A B : I → Set Y) : ∃ t, Works p G s a A B t := by
  classical
  have hempty : ∀ (E : Family) U, Avoids E U → Avoids E (U ∪ ∅) :=
    fun _ U h ↦ by rwa [union_empty]
  by_cases ht : ∀ n, Earlier A a (s n)
  · by_cases he : Matrix.Eligible p.yes s ∧ ∀ n, ∀ i < a, (s n ∩ B i).Finite
    · obtain ⟨H, hH, hI, hS, hC, hB, hR⟩ := add_generator p G s he.1 ht B he.2
      exact ⟨⟨H, ∅⟩, hS, finite_empty.inter_of_left _,
        fun i hi ↦ ⟨finite_empty.inter_of_left _, hB i hi⟩, fun hn ↦ (hn ht).elim,
        fun _ _ _ ↦ ⟨hH, hI, hC⟩, hR⟩
    exact ⟨⟨∅, ∅⟩, Matrix.empty p, finite_empty.inter_of_left _,
      fun _ _ ↦ ⟨finite_empty.inter_of_left _, finite_empty.inter_of_left _⟩,
      fun hn ↦ (hn ht).elim, fun _ hel ho ↦ (he ⟨hel, ho⟩).elim,
      fun _ _ _ _ _ _ ↦ hempty _ _⟩
  obtain ⟨n, hn⟩ := not_forall.mp ht
  obtain ⟨D, hD, hi, ho⟩ := TraceFan.diagonal a A (s n) fun u hu h ↦ hn ⟨u, hu, h⟩
  exact ⟨⟨∅, D⟩, Matrix.empty p, finite_empty.inter_of_right _,
    fun i h ↦ ⟨ho i h, finite_empty.inter_of_left _⟩, fun _ ↦ ⟨n, hD, hi⟩,
    fun h ↦ (ht h).elim, fun _ _ _ _ _ _ ↦ hempty _ _⟩

end TopologyByExample.Alpha.Rothberger
