/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapWordJoin
import Mathlib.Tactic

/-!
# Solving the binary tests on the reduced word space

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- A threshold with a buffer on either side. -/
def threshold (f : C(Z, ℝ)) : Labels Bit where
  sets i := if i = 0 then {z | f z ≤ 2 / 3} else {z | 1 / 3 ≤ f z}
  closed i := by
    split
    · exact isClosed_le f.continuous continuous_const
    · exact isClosed_le continuous_const f.continuous
  pick z := if f z ≤ 1 / 2 then 0 else 1
  robust z := by
    have h₀ (h : f z < 2 / 3) : z ∈ interior {w | f w ≤ 2 / 3} :=
      mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
        ((isOpen_lt f.continuous continuous_const).mem_nhds h) fun _ hw ↦ le_of_lt hw)
    have h₁ (h : 1 / 3 < f z) : z ∈ interior {w | 1 / 3 ≤ f w} :=
      mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
        ((isOpen_lt continuous_const f.continuous).mem_nhds h) fun _ hw ↦ le_of_lt hw)
    rcases lt_trichotomy (f z) (1 / 2) with h|h|h
    · filter_upwards [(isOpen_lt f.continuous continuous_const).mem_nhds h] with w hw
      simp only [ite_eq_left (le_of_lt hw), ite_true]
      exact h₀ (by linarith)
    · filter_upwards with w
      split_ifs <;> first | exact h₀ (by linarith) | exact h₁ (by linarith)
    · filter_upwards [(isOpen_lt continuous_const f.continuous).mem_nhds h] with w hw
      simp only [ite_eq_right (not_le.mpr hw), ite_eq_right one_ne_zero]
      exact h₁ (by linarith)

/-- The sequence of binary tests. -/
def tests (n : ℕ) := threshold (denseSeq C(Z, ℝ) n)

/-- Some binary test separates any given pair of disjoint closed sets. -/
theorem tests_complete {A B : Set Z} (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ i, Disjoint ((tests i).sets 0) B ∧ Disjoint ((tests i).sets 1) A := by
  obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  obtain ⟨i, hi⟩ := (denseRange_denseSeq C(Z, ℝ)).exists_dist_lt f
    (show (0 : ℝ) < 1 / 4 by norm_num)
  have hw (z) : |f z - denseSeq C(Z, ℝ) i z| < 1 / 4 := by
    rw [← Real.dist_eq]
    exact (ContinuousMap.dist_apply_le_dist z).trans_lt hi
  refine ⟨i, disjoint_left.mpr fun z hz hb ↦ ?_, disjoint_left.mpr fun z hz ha ↦ ?_⟩
  · change denseSeq C(Z, ℝ) i z ≤ 2 / 3 at hz
    have : f z = 1 := h₁ hb
    linarith [(abs_lt.mp (hw z)).2]
  · simp only [tests, threshold, ite_eq_right one_ne_zero, mem_ofPred_eq] at hz
    have : f z = 0 := h₀ ha
    linarith [(abs_lt.mp (hw z)).1]

/-- A joint label for the first n requirements. -/
def batch (n : ℕ) : Labels (Fin n → Bit) where
  sets k := ⋂ i, (tests i.val).sets (k i)
  closed k := isClosed_iInter fun i ↦ (tests i.val).closed _
  pick z i := (tests i.val).pick z
  robust z := by
    filter_upwards [eventually_all.mpr fun i : Fin n ↦ (tests i.val).robust z] with w hw
    exact mem_interior_iff_mem_nhds.mpr (Filter.iInter_mem.mpr fun i ↦
      mem_interior_iff_mem_nhds.mp (hw i))

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- One closed binary cover whose overlap can be separated without further
overlap in each of the first n tests. -/
def Split (f : X → Z) (n i : ℕ) : Prop :=
  ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ univ ⊆ P ∪ Q ∧
    P ⊆ f ⁻¹' (tests i).sets 0 ∧ Q ⊆ f ⁻¹' (tests i).sets 1 ∧
    ∀ j < n, ∃ U V : Set X, IsClosed U ∧ IsClosed V ∧ P ∩ Q ⊆ U ∪ V ∧
      U ⊆ f ⁻¹' (tests j).sets 0 ∧ V ⊆ f ⁻¹' (tests j).sets 1 ∧ Disjoint U V

/-- All earlier tests are preserved under further pullback. -/
theorem Split.comp {f : X → Z} {n i : ℕ} (hs : Split f n i) {g : Y → X}
    (hg : Continuous g) : Split (f ∘ g) n i := by
  obtain ⟨P, Q, hP, hQ, h, hp, hq, hh⟩ := hs
  refine ⟨_, _, hP.preimage hg, hQ.preimage hg, fun y _ ↦ h (mem_univ (g y)),
    preimage_mono hp, preimage_mono hq, fun j hj ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hc, ha, hb, hd⟩ := hh j hj
  exact ⟨_, _, hu.preimage hg, hv.preimage hg, preimage_mono hc, preimage_mono ha,
    preimage_mono hb, hd.preimage g⟩

namespace Join

private theorem bits : ∀ b : Bit, b = 0 ∨ b = 1 := by decide

private theorem high_inj {J : Type} : Function.Injective (high (J := J)) := by
  intro i j e
  by_contra h
  have := congrFun (congrArg Prod.snd e) i
  simp [high, h] at this

/-- The fine vertices are the only points on the equator. -/
theorem equator {J : Type} {S : Labels Bit} {T : Labels J} {z : Z} {v : Room J}
    (hv : v ∈ graph S T z) (he : v.1 = 0) : ∃ k, z ∈ T.sets k ∧ high k = v := by
  obtain ⟨i, k, -, hk, t, rfl⟩ := hv
  have : t = 1 := by
    apply Subtype.ext
    change (t : ℝ) = 1
    rcases bits i with rfl|rfl <;> simp [segment, low, high] at he <;> linarith
  exact ⟨k, hk, by rw [this, finish]⟩

/-- The signs give the first cut and the fine vertices solve the remaining tests. -/
theorem split {f : X → Z} (hf : Continuous f) (n i : ℕ) :
    Split (f ∘ project f (tests i) (batch n)) n i := by
  let Y := total f (tests i) (batch n)
  let g := f ∘ project f (tests i) (batch n)
  let v : Y → Room (Fin n → Bit) := fun p ↦ p.val.2
  have hg : Continuous g := hf.comp (continuous_project _ _ _)
  have hv : Continuous v := continuous_subtypeVal.snd
  refine ⟨g ⁻¹' (tests i).sets 0 ∩ {p | (v p).1 ≤ 0},
    g ⁻¹' (tests i).sets 1 ∩ {p | 0 ≤ (v p).1},
    (((tests i).closed _).preimage hg).inter (isClosed_le hv.fst continuous_const),
    (((tests i).closed _).preimage hg).inter (isClosed_le continuous_const hv.fst),
    ?_, inter_subset_left, inter_subset_left, fun j hj ↦ ?_⟩
  · intro p _
    obtain ⟨b, k, hb, -, t, ht⟩ := p.property
    change segment b k t = v p at ht
    rcases bits b with rfl|rfl
    · refine .inl ⟨hb, ?_⟩
      change (v p).1 ≤ 0
      rw [← ht]
      simp [segment, high, low]
      linarith [t.property.2]
    · refine .inr ⟨hb, ?_⟩
      change 0 ≤ (v p).1
      rw [← ht]
      simp [segment, high, low]
      linarith [t.property.2]
  · let D (b : Bit) : Set (Fin n → Bit) := {k | k ⟨j, hj⟩ = b}
    let E (b : Bit) := g ⁻¹' (tests j).sets b ∩ v ⁻¹' (high '' D b)
    have hc (b) : IsClosed (E b) := (((tests j).closed b).preimage hg).inter
      ((Set.toFinite (high '' D b)).isClosed.preimage hv)
    refine ⟨_, _, hc 0, hc 1, ?_, inter_subset_left, inter_subset_left, ?_⟩
    · rintro p ⟨⟨-, h₀⟩, -, h₁⟩
      obtain ⟨k, hk, he⟩ := equator p.property (le_antisymm h₀ h₁)
      have h : p ∈ E (k ⟨j, hj⟩) := ⟨mem_iInter.mp hk ⟨j, hj⟩, k, rfl, he⟩
      rcases bits (k ⟨j, hj⟩) with e|e
      · exact .inl (e ▸ h)
      · exact .inr (e ▸ h)
    · apply disjoint_left.mpr
      rintro p ⟨-, k, hk, ek⟩ ⟨-, l, hl, el⟩
      have := high_inj (ek.trans el.symm)
      subst l
      exact zero_ne_one ((show k ⟨j, hj⟩ = 0 from hk).symm.trans hl)

end Join

open Gap (Eucl Step Limit)

/-- Successively install the first k graph factors with n fine tests each. -/
theorem install (n k : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Z),
      CompactSpace X ∧ Eucl X ∧ Stage f ∧ Keeps f ∧ ∀ i < k, Split f n i := by
  induction k with
  | zero =>
    refine ⟨Z, inferInstance, id, inferInstance, euclZ,
      ⟨continuous_id, Function.surjective_id, fun z ↦ ?_⟩, keeps_id, by simp⟩
    exact isPreconnected_singleton
  | succ k ih =>
    obtain ⟨X, t, f, hc, he, hf, hk, hs⟩ := ih
    let S := tests k
    let T := batch n
    refine ⟨Join.total f S T, inferInstance, f ∘ Join.project f S T,
      isCompact_iff_compactSpace.mp (Join.compact_total f S T hf.cont),
      (he.prod (Eucl.real.prod Eucl.real.power)).sub _, Join.stage f S T hf,
      Join.keeps hf hk S T, fun i hi ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h|rfl
    · exact (hs i h).comp (Join.continuous_project _ _ _)
    · exact Join.split hf.cont n i


end TopologyByExample.OpenProblems.Resolved.GapProduct
