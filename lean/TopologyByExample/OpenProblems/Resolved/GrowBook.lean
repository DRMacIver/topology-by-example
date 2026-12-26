/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowState
import Mathlib.Tactic
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.SetTheory.Cardinal.CountableCover
import TopologyByExample.Spaces.RudinPart03

/-!
# The book-keeping of the construction

From a diamond sequence we obtain guesses for sets of finite conditions, an enumeration of the codes
of closed sets, and lists of the requests and of the open sets which have to be visited. We also
collect facts on closed unbounded sets of countable ordinals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

open Cardinal

theorem mk_S : #S = ℵ₁ := by simp

instance : Infinite S := infinite_iff.2 (mk_S ▸ aleph0_le_aleph 1)

/-- A map onto a set of size at most the first uncountable cardinal, which takes every value
cofinally often. -/
theorem exists_enum {Y : Type} [Nonempty Y] (hY : #Y ≤ ℵ₁) :
    ∃ f : S → Y, ∀ y b, ∃ b', b < b' ∧ f b' = y := by
  have h1 : #(S × S) = #S := by rw [mk_prod, Cardinal.lift_id, mul_eq_self (aleph0_le_mk S)]
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  obtain ⟨g⟩ : Nonempty (Y ↪ S) := Cardinal.le_def _ _ |>.1 (hY.trans mk_S.ge)
  let r : S → Y := invFun g
  refine ⟨fun b ↦ r (e.symm b).1, fun y b ↦ ?_⟩
  have h2 : ¬ (range fun c : S ↦ e (g y, c)) ⊆ Iic b := by
    intro h
    have h3 : (range fun c : S ↦ e (g y, c)).Countable :=
      ((to_countable (Iio (succ b))).mono fun x hx ↦
        mem_Iio.2 (lt_succ_of_le (mem_Iic.1 hx))).mono h
    have h4 : Injective fun c : S ↦ e (g y, c) := fun c c' h ↦ by simpa using h
    have h5 : Countable S := by
      have := h3.to_subtype
      exact (rangeFactorization_injective.2 h4).countable
    exact absurd (mk_le_aleph0_iff.2 h5) (by rw [mk_S]; exact aleph0_lt_aleph_one.not_ge)
  obtain ⟨_, ⟨c, rfl⟩, hc⟩ := not_subset.1 h2
  exact ⟨_, lt_of_not_ge hc, by simp [r, leftInverse_invFun g.injective y]⟩

/-- The properties of the book-keeping. -/
structure Book.Good (B : Book) : Prop where
  /-- Every set of conditions is guessed at stationarily many stages. -/
  guess : ∀ P : Set Cond, IsStationary {δ | B.P δ = {c | c ∈ P ∧ ∀ e ∈ c, e.1 < δ}}
  /-- Every request is made arbitrarily late. -/
  request : ∀ δ, ∀ R : Rqst, (∀ e ∈ R.c, e.1 < δ) → (∀ j, ∃ m, (R.I j).1 ≤ succ^[m] δ) →
    ∀ N, ∃ n ≥ N, B.ρ δ n = R
  /-- Every code of a closed set is listed. -/
  code : ∀ E, ∃ α, B.en α = E
  /-- Every open set is visited cofinally often. -/
  visit : ∀ x b, ∃ b', b < b' ∧ B.q b' = x

theorem cof_S : cof S ≠ ℵ₀ := by
  rw [RudinDowker.cof_index 0]
  simp

theorem exists_bound {ι : Type*} [Countable ι] (f : ι → S) : ∃ b, ∀ i, f i < b := by
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range f)
  exact ⟨b, fun i ↦ hb (mem_range_self i)⟩

theorem isClub_closed (φ : S → S) : IsClub {δ : S | IsLim δ ∧ ∀ t < δ, φ t < δ} := by
  obtain ⟨b₀⟩ : Nonempty S := inferInstance
  have h1 : IsClub {δ : S | ∀ t < δ, δ ∈ Ioi (max (φ t) (succ t))} :=
    IsClub.diag cof_S fun t ↦ isClub_Ioi _
  obtain ⟨m, -, hm⟩ := wellFounded_lt.has_min (univ : Set S) ⟨b₀, mem_univ _⟩
  have h2 := h1.inter cof_S (isClub_Ioi m)
  refine (congrArg IsClub ?_).mp h2
  ext δ
  constructor
  · rintro ⟨h3, h4⟩
    exact ⟨⟨⟨m, h4⟩, fun t ht ↦ ⟨succ t, (le_max_right _ _).trans_lt (h3 t ht), lt_succ t⟩⟩,
      fun t ht ↦ (le_max_left _ _).trans_lt (h3 t ht)⟩
  · rintro ⟨⟨⟨t, ht⟩, h3⟩, h4⟩
    refine ⟨fun t ht ↦ max_lt (h4 t ht) ?_, (le_of_not_gt fun h ↦ hm t (mem_univ _) h).trans_lt ht⟩
    obtain ⟨t', h5, h6⟩ := h3 t ht
    exact (succ_le_of_lt h6).trans_lt h5

theorem countable_condLt (δ : S) : {c : Cond | ∀ e ∈ c, e.1 < δ}.Countable := by
  classical
  refine (countable_range fun f : Finset (Iio δ × ℚ × ℚ) ↦
    f.image fun e ↦ ((e.1 : S), e.2)).mono fun c hc ↦ ?_
  refine ⟨c.attach.image fun e ↦ (⟨e.val.1, hc _ e.property⟩, e.val.2), ?_⟩
  ext e
  simp only [Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
  exact ⟨by rintro ⟨_, ⟨e', he', rfl⟩, rfl⟩; exact he', fun he ↦ ⟨_, ⟨e, he, rfl⟩, rfl⟩⟩

theorem exists_lt_of_cond {δ : S} (hδ : IsLim δ) {c : Cond} (hc : ∀ e ∈ c, e.1 < δ) :
    ∃ t < δ, ∀ e ∈ c, e.1 < t := by
  classical
  induction c using Finset.induction_on with
  | empty => exact hδ.1.imp fun t ht ↦ ⟨ht, by simp⟩
  | insert e c _ ih =>
    obtain ⟨t, h1, h2⟩ := ih fun e he ↦ hc e (Finset.mem_insert_of_mem he)
    obtain ⟨t', h3, h4⟩ := hδ.2 _ (max_lt h1 (hc e (Finset.mem_insert_self _ _)))
    refine ⟨t', h3, fun e' he' ↦ ?_⟩
    rcases Finset.mem_insert.1 he' with rfl | he'
    · exact (le_max_right _ _).trans_lt h4
    · exact ((h2 e' he').trans_le (le_max_left _ _)).trans h4

/-- The countable set of the codes of requests at stage `δ`. -/
theorem countable_rqst (δ : S) : {R : Rqst | (∀ e ∈ R.c, e.1 < δ) ∧
    ∀ j, ∃ m, (R.I j).1 ≤ succ^[m] δ}.Countable := by
  let C : Set S := ⋃ m : ℕ, Iio (succ (succ^[m] δ))
  have hC : C.Countable := countable_iUnion fun m ↦ to_countable _
  have := hC.to_subtype
  have := (countable_condLt δ).to_subtype
  refine (countable_range fun x : {c : Cond | ∀ e ∈ c, e.1 < δ} ×
    (Σ k : ℕ, (Fin k → C × ℕ) × (Fin k → ℚ × ℚ)) ↦
    (⟨x.1, x.2.1, fun j ↦ ((x.2.2.1 j).1, (x.2.2.1 j).2), x.2.2.2⟩ : Rqst)).mono ?_
  rintro ⟨c, k, I, J⟩ ⟨h1, h2⟩
  refine ⟨⟨⟨c, h1⟩, k, fun j ↦ (⟨(I j).1, ?_⟩, (I j).2), J⟩, rfl⟩
  obtain ⟨m, hm⟩ := h2 j
  exact mem_iUnion.2 ⟨m, mem_Iio.2 (lt_succ_of_le hm)⟩

theorem mk_cond : #Cond = ℵ₁ := by
  have h : #(S × ℚ × ℚ) = ℵ₁ := by
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_S]
    exact mul_eq_left (aleph0_le_aleph 1) ((mk_le_aleph0).trans (aleph0_le_aleph 1))
      (mk_ne_zero _)
  rw [mk_finset_of_infinite, h]

/-- The diamond principle provides the book-keeping. -/
theorem exists_book (hd : OrdinalCombinatorics.Diamond) : ∃ B : Book, B.Good := by
  classical
  have hCH := hd.continuum_hypothesis
  obtain ⟨d⟩ := hd
  obtain ⟨e⟩ : Nonempty (Cond ≃ S) := Cardinal.eq.1 (mk_cond.trans mk_S.symm)
  have hcode : #(Σ k : ℕ, Set (Fin k → ℕ)) ≤ ℵ₁ := by
    rw [mk_sigma, ← hCH]
    refine (sum_le_mk_mul_iSup _).trans ?_
    refine (mul_le_mul' mk_le_aleph0 (ciSup_le' fun k ↦ ?_)).trans aleph0_mul_continuum.le
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have hvis : #(S × ℕ) ≤ ℵ₁ := by
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_S, mk_nat]
    exact (mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero).le
  obtain ⟨en, hen⟩ := exists_enum hcode
  obtain ⟨q, hq⟩ := exists_enum hvis
  have hρ (δ : S) : ∃ ρ : ℕ → Rqst, ∀ R : Rqst, (∀ e ∈ R.c, e.1 < δ) →
      (∀ j, ∃ m, (R.I j).1 ≤ succ^[m] δ) → ∀ N, ∃ n ≥ N, ρ n = R := by
    obtain ⟨f, hf⟩ := (countable_rqst δ).exists_eq_range
      ⟨⟨∅, 0, Fin.elim0, Fin.elim0⟩, by simp, fun j ↦ j.elim0⟩
    refine ⟨fun n ↦ f n.unpair.1, fun R h1 h2 N ↦ ?_⟩
    obtain ⟨m, hm⟩ : R ∈ range f := hf ▸ ⟨h1, h2⟩
    exact ⟨Nat.pair m N, Nat.right_le_pair m N, by simpa using hm⟩
  choose ρ hρ using hρ
  refine ⟨⟨fun δ ↦ {c | e c ∈ d.guess δ ∧ ∀ x ∈ c, x.1 < δ}, ρ, en, q⟩, fun P C hC ↦ ?_, hρ,
    fun E ↦ ?_, hq⟩
  · have h1 (t : S) : ∃ b, ∀ c : {c : Cond | ∀ x ∈ c, x.1 < t}, e c < b := by
      have := (countable_condLt t).to_subtype
      exact exists_bound fun c : {c : Cond | ∀ x ∈ c, x.1 < t} ↦ e c
    choose φ hφ using h1
    obtain ⟨δ, hδ, hδC, hδφ⟩ := d.stationary (e '' P) (hC.inter cof_S (isClub_closed φ))
    refine ⟨δ, ?_, hδC⟩
    ext c
    refine and_congr_left fun hc ↦ ?_
    rw [show d.guess δ = e '' P ∩ Iio δ from hδ]
    have h2 : e c < δ := by
      obtain ⟨t, ht, hct⟩ := exists_lt_of_cond hδφ.1 hc
      exact (hφ t ⟨c, hct⟩).trans (hδφ.2 t ht)
    exact ⟨fun h ↦ (e.injective.mem_set_image).1 h.1, fun h ↦ ⟨mem_image_of_mem _ h, h2⟩⟩
  · obtain ⟨b⟩ : Nonempty S := inferInstance
    obtain ⟨α, -, h⟩ := hen E b
    exact ⟨α, h⟩

end TopologyByExample.OpenProblems.Resolved.CpGrow
