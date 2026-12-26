/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Remembering the heights of earlier sequences

At the first uncountable cardinal, every label has only countably many
predecessors. A point of the nth compact column can store the heights
of the first n entries of an enumeration of those labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Filter Topology TopologicalSpace Cardinal CardinalCharacteristics

/-- The first uncountable ordinal used as a set of labels. -/
theorem mk_index : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Enumerate each closed initial segment with repetitions allowed. -/
def listBefore (i : OmegaOne) : ℕ → Iic i := by
  have := (OmegaOne.countable_Iic i).to_subtype
  have : Nonempty (Iic i) := ⟨⟨i, mem_Iic.mpr le_rfl⟩⟩
  exact (exists_surjective_nat (Iic i)).choose

theorem listBefore_surjective (i : OmegaOne) : Function.Surjective (listBefore i) := by
  have := (OmegaOne.countable_Iic i).to_subtype
  have : Nonempty (Iic i) := ⟨⟨i, mem_Iic.mpr le_rfl⟩⟩
  exact (exists_surjective_nat (Iic i)).choose_spec

/-- Position the terms by listing heights from successively longer prefixes. -/
def initialSegments (f : OmegaOne → ℕ → ℕ) : Data OmegaOne where
  pos i n t := f (listBefore i t.val).val n
  height := f

/-- For a fixed earlier index, every sufficiently long list contains its height. -/
theorem eventually_listed (f : OmegaOne → ℕ → ℕ) {j i : OmegaOne} (h : j ≤ i) :
    ∀ᶠ n in atTop, ∃ t, (initialSegments f).pos i n t = f j n := by
  obtain ⟨k, hk⟩ := listBefore_surjective i ⟨j, h⟩
  filter_upwards [eventually_gt_atTop k] with n hn
  exact ⟨⟨k, hn⟩, by simp only [initialSegments, hk]⟩

/-- Forbid a particular finite value in all coordinates of the column. -/
def omitting (n m : ℕ) : Set (Cube n) := ⋂ k, {x | x k ≠ (m : ℕ∞)}

theorem isClopen_omitting (n m : ℕ) : IsClopen (omitting n m) := by
  have h : IsClopen ({(m : ℕ∞)} : Set ℕ∞) :=
    ⟨isClosed_singleton, ENat.isOpen_singleton (ENat.natCast_ne_top m)⟩
  exact isClopen_iInter_of_finite fun k ↦ (h.preimage (continuous_apply k)).compl

/-- All sufficiently large finite values are absent from a given finite set. -/
theorem finite_omitting {n : ℕ} {D : Set (Cube n)} (hd : D.Finite) :
    ∃ b : ℕ, ∀ m ≥ b, D ⊆ omitting n m := by
  have := hd.to_subtype
  let f (p : D × Fin n) := (p.1.val p.2).toNat
  obtain ⟨b, hb⟩ := (finite_range f).bddAbove
  refine ⟨b + 1, fun m hm x hx ↦ mem_iInter.mpr fun k he ↦ ?_⟩
  have hl : (x k).toNat ≤ b := hb (show (x k).toNat ∈ range f from ⟨(⟨x, hx⟩, k), rfl⟩)
  change x k = (m : ℕ∞) at he
  rw [he, ENat.toNat_natCast] at hl
  exact (Nat.not_le_of_gt hm) hl

/-- A dominating family gives unbounded heights while passing all finite tests. -/
theorem initialSegments_profile {f : OmegaOne → ℕ → ℕ} (h : IsDominating (range f)) :
    (initialSegments f).FiniteTest ∧ ¬(initialSegments f).Bounded := by
  constructor
  · intro D hd
    choose b hb using fun n ↦ finite_omitting (hd n)
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := h b
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable ((OmegaOne.countable_Iio j).image f)
    let U (n : ℕ) := if b n ≤ f j n then omitting n (f j n) else univ
    refine ⟨U, g, fun n ↦ ?_, fun i ↦ ?_⟩
    · dsimp only [U]
      split_ifs with hn
      · exact ⟨isClopen_omitting _ _, hb n _ hn⟩
      exact ⟨isClopen_univ, subset_univ _⟩
    rcases lt_or_ge i j with hi | hi
    · exact (hg _ (mem_image_of_mem f (show i ∈ Iio j from hi))).mono fun _ hl _ ↦ hl
    filter_upwards [hj, eventually_listed f hi] with n hn he hu
    obtain ⟨k, hk⟩ := he
    rw [show U n = omitting n (f j n) from ite_eq_left hn] at hu
    exact (mem_iInter.mp hu k hk).elim
  rintro ⟨g, hg⟩
  apply h.isUnbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact hg i

/-- When the dominating number is ℵ₁, one can index a dominating family
by the first uncountable ordinal. -/
theorem exists_dominating (h : dominatingNumber = ℵ₁) :
    ∃ f : OmegaOne → ℕ → ℕ, IsDominating (range f) := by
  obtain ⟨F, hf, he⟩ := exists_dominating_cardinal_eq
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ F) := Cardinal.eq.mp (mk_index.trans (he.trans h).symm)
  refine ⟨fun i ↦ (e i).val, ?_⟩
  intro g
  obtain ⟨u, hu, hg⟩ := hf g
  obtain ⟨i, hi⟩ := e.surjective ⟨u, hu⟩
  exact ⟨u, ⟨i, congrArg Subtype.val hi⟩, hg⟩

/-- Existence of a matrix with opposite outcomes for compact and finite tests. -/
theorem exists_matrix (h : dominatingNumber = ℵ₁) :
    ∃ A : Data OmegaOne, A.FiniteTest ∧ ¬A.Bounded := by
  obtain ⟨f, hf⟩ := exists_dominating h
  exact ⟨initialSegments f, initialSegments_profile hf⟩

end TopologyByExample.ColumnSequences
