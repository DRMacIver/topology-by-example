/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.PrefixRead

/-!
# Finite initial segments of ordinal enumerations

Record the first terms of each enumeration together with the corresponding
finite table of the given relation. There are only countably many words
whose ordinals lie below any fixed bound. Thus on a stationary set one
cannot choose a different word from each enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Prefix

open Set Filter Cardinal CardinalCharacteristics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open OrdinalCombinatorics (exists_bound_of_countable)

/-- A word of length `n` gives `n` values and an `n × n × n` table of truth values. -/
abbrev Word (α : Type) := Σ n : ℕ, (Fin n → α) × (Fin n → Fin n → Fin n → Bool)

/-- The entries of `t e` enumerate the predecessors of `e`. -/
def Enumerates (t : Ω → ℕ → Ω) (E : Set Ω) : Prop := ∀ e ∈ E, Iio e = range (t e)

theorem exists_enumeration (E : Set Ω) (he : ∀ e ∈ E, ∃ b, b < e) :
    ∃ t, Enumerates t E := by
  have h (e : Ω) : ∃ s : ℕ → Ω, e ∈ E → Iio e = range s := by
    by_cases he' : e ∈ E
    · obtain ⟨s, hs⟩ := (countable_coe_iff.mp (inferInstance : Countable (Iio e))).exists_eq_range
        (he e he')
      exact ⟨s, fun _ ↦ hs⟩
    exact ⟨fun _ ↦ e, fun he ↦ (he' he).elim⟩
  choose t ht using h
  exact ⟨t, ht⟩

theorem countable_Iic (b : Ω) : (Iic b).Countable := by
  obtain ⟨c, hc⟩ := exists_gt b
  exact (countable_coe_iff.mp (inferInstance : Countable (Iio c))).mono
    fun _ h ↦ lt_of_le_of_lt h hc

variable {E : Set Ω} {t : Ω → ℕ → Ω} (Q : Ω → ℕ → Ω → Ω → Prop)

open Classical in
/-- The length-`n` word at height `e`. -/
def word (t : Ω → ℕ → Ω) (e : Ω) (n : ℕ) : Word Ω :=
  ⟨n, fun i ↦ t e i, fun m i j ↦ decide (Q e m (t e i) (t e j))⟩

theorem word_injective (e : Ω) : Function.Injective (word Q t e) :=
  fun _ _ h ↦ congrArg Sigma.fst h

theorem reads_entry (i : ℕ) : Reads (word Q t) E fun e ↦ t e i := by
  refine ⟨fun x ↦ if h : i < x.1 then x.2.1 ⟨i, h⟩ else Classical.arbitrary Ω, fun e _ ↦ ?_⟩
  filter_upwards [eventually_gt_atTop i] with n hn
  simp only [word, hn, ↓reduceDIte]

theorem reads_test (m i j : ℕ) :
    Reads (word Q t) E fun e ↦ Q e m (t e i) (t e j) := by
  refine ⟨fun x ↦ ∃ (hm : m < x.1) (hi : i < x.1) (hj : j < x.1),
    x.2.2 ⟨m, hm⟩ ⟨i, hi⟩ ⟨j, hj⟩ = true, fun e _ ↦ ?_⟩
  filter_upwards [eventually_gt_atTop m, eventually_gt_atTop i,
    eventually_gt_atTop j] with n hm hi hj
  simp [word, hm, hi, hj]

private theorem few (b : Ω) : {x : Word Ω | ∀ i, x.2.1 i ≤ b}.Countable := by
  have := (countable_Iic b).to_subtype
  let f (x : Word (Iic b)) : Word Ω := ⟨x.1, fun i ↦ (x.2.1 i).val, x.2.2⟩
  refine (countable_range f).mono fun x hx ↦ ?_
  exact ⟨⟨x.1, fun i ↦ ⟨x.2.1 i, hx i⟩, x.2.2⟩, rfl⟩

/-- No injective selection of one word per ordinal on a stationary set. -/
theorem no_choice (ht : Enumerates t E)
    (hE : ∀ h : Ω → Ω, ∃ e ∈ E, ∀ b < e, h b < e) :
    ¬ ∃ n : Ω → ℕ, InjOn (fun e ↦ word Q t e (n e)) E := by
  rintro ⟨n, hn⟩
  have h (b : Ω) : ∃ c, ∀ e ∈ E, (∀ i < n e, t e i ≤ b) → e < c := by
    have hm : MapsTo (fun e ↦ word Q t e (n e))
        {e ∈ E | ∀ i < n e, t e i ≤ b} {x : Word Ω | ∀ i, x.2.1 i ≤ b} :=
      fun _ he i ↦ he.2 i i.isLt
    obtain ⟨c, hc⟩ := exists_bound_of_countable (hm.countable_of_injOn
      (hn.mono fun _ he ↦ he.1) (few b))
    exact ⟨c, fun _ he h ↦ hc ⟨he, h⟩⟩
  choose g hg using h
  obtain ⟨e, he, hcl⟩ := hE g
  obtain ⟨j, _, hj⟩ := (Finset.range (n e + 1)).exists_max_image (t e)
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
  have hj' : t e j ∈ Iio e := by rw [ht e he]; exact mem_range_self j
  exact (hcl _ hj').asymm (hg _ _ he fun i hi ↦ hj _ (Finset.mem_range.mpr (by omega)))

end TopologyByExample.CoherentNormality.Prefix
