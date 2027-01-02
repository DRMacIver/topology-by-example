/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Families
public import Mathlib.Order.CountableDenseLinearOrder

/-!
# From failure of countable covering to countable supports

Enumerate each countable initial segment of ω₁. In each column allow
only finitely many members of one of the closed families to cover the
entries of all ranks present. A cofinal row would now give a countable
cover of ω₁. This step does not assume any bound on the size of the
original members of the closed families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.ScottGame.CoverFamilies

open SequentialScott.Tokens He

/-- Choose two rational levels for each rational height. -/
def pair : (ℚ ×ₗ Bool) ↪o ℚ := by
  have : Countable (ℚ ×ₗ Bool) :=
    Function.Injective.countable (f := ofLex) ofLex.injective
  exact Classical.choice (Order.embedding_from_countable_to_dense _ _)

/-- Level used for wide rows. -/
def low (s : ℚ) : ℚ := pair (toLex (s, false))

/-- Level used for narrow rows. -/
def high (s : ℚ) : ℚ := pair (toLex (s, true))

theorem lt_high (s : ℚ) : low s < high s :=
  pair.strictMono (Prod.Lex.right _ (by decide))

theorem lt_low {s t : ℚ} (h : s < t) : high s < low t :=
  pair.strictMono (Prod.Lex.left _ _ h)

/-- The word at rank a lists the entire initial segment through a. -/
def letter (a : OmegaOne) : ℕ → OmegaOne :=
  ((OmegaOne.countable_Iic a).exists_eq_range nonempty_Iic).choose

theorem occurs {a b : OmegaOne} (h : b ≤ a) : ∃ j, letter a j = b := by
  have hb : b ∈ Iic a := h
  rw [((OmegaOne.countable_Iic a).exists_eq_range nonempty_Iic).choose_spec] at hb
  exact hb

/-- The weights have finite sublevel sets, also when the cell varies. -/
def loc (c : Cell) (j : ℕ) : Coord := (c.1, c.2, j)

/-- Number of sets permitted in the given column. -/
def quota (r : ℝ) (c : Cell) (j : ℕ) := width r (weight (loc c j))

variable (H : CoverFamilies)

/-- In each column the letters at all ranks present are covered by
finitely many members of a single level of the family. -/
def fits (t : ℚ) (r : ℝ) (c : Cell) (D : Set OmegaOne) : Prop :=
  ∀ j, ∃ g : ℕ → Set OmegaOne, (∀ k, H.allow t (g k)) ∧
    ∀ a ∈ D, ∃ k < quota r c j, letter a j ∈ g k

variable {H} {s t : ℚ} {r v : ℝ} {c : Cell} {D E : Set OmegaOne}

theorem fits.weaken (h : H.fits t r c D) (hs : s ≤ t) (hv : r ≤ v) (he : E ⊆ D) :
    H.fits s v c E := by
  intro j
  obtain ⟨g, hg, hx⟩ := h j
  refine ⟨g, fun k ↦ H.restrict hs Subset.rfl (hg k), fun a ha ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := hx a (he ha)
  exact ⟨k, hk.trans_le (width_mono hv _), he⟩

theorem singleton (H : CoverFamilies) (t r c a) : H.fits t r c {a} := by
  intro j
  refine ⟨fun _ ↦ {letter a j}, fun _ ↦ H.one t _, fun b hb ↦
    ⟨0, Nat.one_le_two_pow, ?_⟩⟩
  rw [mem_singleton_iff.mp hb]
  exact mem_singleton _

theorem empty (H : CoverFamilies) (t r c) : H.fits t r c ∅ :=
  (H.singleton t r c ⊥).weaken le_rfl le_rfl (empty_subset _)

theorem fits.small (h : H.fits t r c D) : D.Countable := by
  choose g hg hx using h
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ)
  obtain ⟨b, hb⟩ := H.misses t (fun n ↦ g (e n).1 (e n).2) fun n ↦ hg _ _
  refine (OmegaOne.countable_Iio b).mono fun a ha ↦ (show a < b from lt_of_not_ge fun hba ↦ ?_)
  obtain ⟨j, rfl⟩ := occurs hba
  obtain ⟨k, _, hk⟩ := hx j a ha
  obtain ⟨i, hi⟩ := he (j, k)
  have h' := hb i
  rw [hi] at h'
  exact h' hk

theorem few (H : CoverFamilies) :
    #{D | ∃ s c, H.fits (low s) (u s) c D} ≤ 𝔠 := by
  have h : #OmegaOne ≤ 𝔠 := by
    simpa [OmegaOne] using aleph_one_le_iff.mpr aleph0_lt_continuum
  have hc : #(Option OmegaOne) ≤ 𝔠 := by
    rw [mk_option]
    exact (add_le_add_left h _).trans_eq (add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum))
  let d (f : ℕ → Option OmegaOne) := some ⁻¹' range f
  apply le_trans _ (mk_range_le (f := d) |>.trans (seq_small hc))
  apply mk_le_mk_of_subset
  rintro D ⟨s, c, hD⟩
  obtain ⟨f, hf⟩ := (((hD.small.image some).insert none).exists_eq_range (insert_nonempty _ _))
  exact ⟨f, by ext a; simp [d, ← hf]⟩

theorem limit_fits {ι : Type} (f : Ultrafilter ι) (E : ι → Set OmegaOne)
    (h : ∀ i, H.fits t r c (E i)) : H.fits t r c (limSet f E) := by
  intro j
  choose g hg he using fun i ↦ h i j
  refine ⟨fun k ↦ limSet f (fun i ↦ g i k), fun k ↦ H.limit f _ fun i ↦ hg i k,
    fun a ha ↦ ?_⟩
  have he' : ∀ᶠ i in (f : Filter ι), ∃ k ∈ Iio (quota r c j), letter a j ∈ g i k :=
    (show ∀ᶠ i in (f : Filter ι), a ∈ E i from ha).mono fun i hi ↦ he i a hi
  exact (Ultrafilter.eventually_exists_mem_iff (finite_Iio _)).mp he'

theorem small_board {A : Board OmegaOne} (h : ∀ c, H.fits t r c (row A c)) :
    A.Countable := by
  have hc := countable_iUnion fun c ↦ ((h c).small.image (Prod.mk c))
  apply hc.mono
  rintro ⟨c, a⟩ ha
  exact mem_iUnion.mpr ⟨c, show (c, a) ∈ (Prod.mk c) '' row A c from ⟨a, ha, rfl⟩⟩

end TopologyByExample.ScottGame.CoverFamilies
