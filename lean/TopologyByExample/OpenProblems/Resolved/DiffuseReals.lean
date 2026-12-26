/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin023
public import Mathlib.Topology.Instances.Irrational
import TopologyByExample.Theorems.Consolidated.Dimension
import Mathlib.Analysis.Real.Cardinality

/-!
# A set of irrational numbers with few partial homeomorphisms

There is a set `C` of irrational numbers which has `𝔠` points in every interval, such that for each
closed subset `K` of the plane fewer than `𝔠` points of `C` are moved to another point of `C` by
the one-to-one part of the relation `K`. The set is constructed by a recursion of length `𝔠` in the
manner of Bernstein sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiffuseReals

/-- The one-to-one part of a relation on the line. -/
def Unique (K : Set (ℝ × ℝ)) (a b : ℝ) : Prop :=
  (a, b) ∈ K ∧ (∀ b', (a, b') ∈ K → b' = b) ∧ ∀ a', (a', b) ∈ K → a' = a

/-- The stages of the recursion. -/
private abbrev Stage : Type := NovakRecursion.Index 𝔠

private theorem mk_stage : #Stage = 𝔠 := mk_ord_toType 𝔠

/-- The points excluded at a stage. -/
private def excluded (k : Stage → Set (ℝ × ℝ)) (a : Stage) (old : ∀ b, b < a → ℝ) : Set ℝ :=
  range ((↑) : ℚ → ℝ) ∪ ⋃ p : Iio a × Iio a, {old p.2 p.2.property} ∪
    ({x | Unique (k p.1) (old p.2 p.2.property) x} ∪
      {x | Unique (k p.1) x (old p.2 p.2.property)})

private theorem mk_excluded_lt (k : Stage → Set (ℝ × ℝ)) (a : Stage) (old : ∀ b, b < a → ℝ) :
    #(excluded k a old) < 𝔠 := by
  refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)
  · exact (le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt aleph0_lt_continuum
  · refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum ?_ ?_)
    · simp only [mk_prod, lift_id]
      exact mul_lt_of_lt aleph0_le_continuum (NovakRecursion.cardinal_initial 𝔠 a)
        (NovakRecursion.cardinal_initial 𝔠 a)
    · refine (ciSup_le' fun p ↦ ?_).trans_lt aleph0_lt_continuum
      refine le_aleph0_iff_set_countable.mpr ?_
      refine (countable_singleton _).union (Countable.union ?_ ?_)
      · exact Subsingleton.countable fun x hx y hy ↦ hy.2.1 x hx.1
      · exact Subsingleton.countable fun x hx y hy ↦ hy.2.2 x hx.1

/-- A set of irrational numbers with `𝔠` points in every interval on which each closed relation
moves few points one-to-one. -/
theorem exists_diffuse : ∃ C : Set ℝ, (∀ x ∈ C, Irrational x) ∧
    (∀ p q, p < q → 𝔠 ≤ #(C ∩ Ioo p q : Set ℝ)) ∧
    ∀ K : Set (ℝ × ℝ), IsClosed K → #{a | a ∈ C ∧ ∃ b ∈ C, b ≠ a ∧ Unique K a b} < 𝔠 := by
  classical
  obtain ⟨k, hk⟩ : ∃ k : Stage → {F : Set (ℝ × ℝ) // IsClosed F}, Function.Surjective k := by
    have h : #{F : Set (ℝ × ℝ) // IsClosed F} ≤ #Stage :=
      Dimension.Wage.mk_isClosed_le.trans_eq mk_stage.symm
    obtain ⟨φ⟩ := (Cardinal.le_def _ _).mp h
    have : Nonempty {F : Set (ℝ × ℝ) // IsClosed F} := ⟨⟨∅, isClosed_empty⟩⟩
    exact ⟨Function.invFun φ, Function.invFun_surjective φ.injective⟩
  obtain ⟨i⟩ : Nonempty (Stage ≃ (ℝ × ℝ) × ℝ) := by
    refine Cardinal.eq.mp ?_
    simp only [mk_stage, mk_prod, mk_real, lift_id, continuum_mul_self]
  let T (a : Stage) : Set ℝ :=
    if (i a).1.1 < (i a).1.2 then Ioo (i a).1.1 (i a).1.2 else univ
  have hT (a : Stage) : 𝔠 ≤ #(T a) := by
    by_cases h : (i a).1.1 < (i a).1.2
    · simp only [T, ite_eq_left h]
      exact (mk_Ioo_real h).ge
    · simp only [T, ite_eq_right h]
      exact (mk_univ_real).ge
  have hex (a : Stage) (old : ∀ b, b < a → ℝ) :
      ∃ x ∈ T a, x ∉ excluded (fun b ↦ (k b).val) a old :=
    not_subset.mp fun h ↦ (mk_excluded_lt _ a old).not_ge ((hT a).trans (mk_le_mk_of_subset h))
  let c : Stage → ℝ := wellFounded_lt.fix fun a old ↦ (hex a old).choose
  have hc (a : Stage) : c a ∈ T a ∧ c a ∉ excluded (fun b ↦ (k b).val) a fun b _ ↦ c b := by
    have h : c a = (hex a fun b _ ↦ c b).choose := wellFounded_lt.fix_eq _ a
    rw [h]
    exact (hex a fun b _ ↦ c b).choose_spec
  have hne {a b : Stage} (h : b < a) : c a ≠ c b := fun h' ↦
    (hc a).2 (Or.inr (mem_iUnion.mpr ⟨(⟨b, h⟩, ⟨b, h⟩), Or.inl h'⟩))
  have hinj : Function.Injective c := fun a b h ↦ by
    by_contra hab
    rcases lt_or_gt_of_ne hab with h' | h'
    · exact hne h' h.symm
    · exact hne h' h
  refine ⟨range c, ?_, fun p q hpq ↦ ?_, fun K hK ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩ h
    exact (hc a).2 (Or.inl h)
  · have h (r : ℝ) : c (i.symm ((p, q), r)) ∈ range c ∩ Ioo p q := by
      refine ⟨mem_range_self _, ?_⟩
      have h1 := (hc (i.symm ((p, q), r))).1
      simp only [T, Equiv.apply_symm_apply, ite_eq_left hpq] at h1
      exact h1
    rw [← mk_real]
    refine mk_le_of_injective (f := fun r ↦ (⟨_, h r⟩ : ↥(range c ∩ Ioo p q))) fun r s hrs ↦ ?_
    have h' : c (i.symm ((p, q), r)) = c (i.symm ((p, q), s)) := congrArg Subtype.val hrs
    exact congrArg Prod.snd (i.symm.injective (hinj h'))
  · obtain ⟨z, hz⟩ := hk ⟨K, hK⟩
    have hzK : (k z).val = K := congrArg Subtype.val hz
    have hsub : {a | a ∈ range c ∧ ∃ b ∈ range c, b ≠ a ∧ Unique K a b} ⊆ c '' Iic z := by
      rintro _ ⟨⟨a, rfl⟩, _, ⟨b, rfl⟩, hba, hu⟩
      refine ⟨a, ?_, rfl⟩
      by_contra ha
      have ha : z < a := not_le.mp ha
      rw [← hzK] at hu
      rcases lt_trichotomy a b with h | rfl | h
      · exact (hc b).2 (Or.inr (mem_iUnion.mpr ⟨(⟨z, ha.trans h⟩, ⟨a, h⟩), Or.inr (Or.inl hu)⟩))
      · exact hba rfl
      · exact (hc a).2 (Or.inr (mem_iUnion.mpr ⟨(⟨z, ha⟩, ⟨b, h⟩), Or.inr (Or.inr hu)⟩))
    refine ((mk_le_mk_of_subset hsub).trans mk_image_le).trans_lt ?_
    rw [← Iio_union_right]
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      (NovakRecursion.cardinal_initial 𝔠 z) ?_)
    rw [mk_singleton]
    exact one_lt_aleph0.trans aleph0_lt_continuum

end TopologyByExample.OpenProblems.Resolved.DiffuseReals
