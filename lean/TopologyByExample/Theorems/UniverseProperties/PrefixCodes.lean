/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.PrefixWords

/-!
# From prediction on a club to prediction at every height

A finite table suffices to decide each test in the limit whenever
the height is closed under the two given functions. At an exceptional
height an image of one entry bounds the height. This leaves countably
many candidates, with equality decided by comparing the enumerations.
The closure of the readable predicates under countable operations
allows both tests to be made by a single reader.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Prefix

open Set Filter Cardinal CardinalCharacteristics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {E : Set Ω} {t : Ω → ℕ → Ω} {Q : Ω → ℕ → Ω → Ω → Prop}
  (hb : ℵ₁ < boundingNumber)

include hb

private theorem reads_all {P : Ω → ℕ → Prop}
    (h : ∀ i, Reads (word Q t) E fun e ↦ P e i) :
    Reads (word Q t) E fun e ↦ ∀ i, P e i :=
  Reads.all h hb Sigma.fst fun _ _ ↦ rfl

private theorem reads_ex {P : Ω → ℕ → Prop}
    (h : ∀ i, Reads (word Q t) E fun e ↦ P e i) :
    Reads (word Q t) E fun e ↦ ∃ i, P e i :=
  Reads.ex h hb Sigma.fst fun _ _ ↦ rfl

private theorem reads_closed (ht : Enumerates t E) (f : Ω → Ω) :
    Reads (word Q t) E fun e ↦ ∀ b < e, f b < e := by
  have h : Reads (word Q t) E fun e ↦ ∀ i, ∃ j, t e j = f (t e i) := by
    refine reads_all hb fun i ↦ reads_ex hb fun j ↦ ?_
    exact (reads_entry Q j).comp₂ (reads_entry Q i) fun x y ↦ x = f y
  refine h.congr fun e he ↦ ⟨fun h a ha ↦ ?_, fun h i ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := (ht e he ▸ (show a ∈ Iio e from ha) : a ∈ range (t e))
    exact show f (t e i) ∈ Iio e from (ht e he).symm ▸ h i
  · have hi : t e i ∈ Iio e := (ht e he).symm ▸ mem_range_self i
    exact show f (t e i) ∈ range (t e) from ht e he ▸ (show f (t e i) ∈ Iio e from h _ hi)

private theorem reads_hit (ht : Enumerates t E) (r : Ω → Ω) (m : ℕ) :
    Reads (word Q t) E fun e ↦ ∃ a < e, r a < e ∧ Q e m a (r a) := by
  have h : Reads (word Q t) E fun e ↦ ∃ i j, t e j = r (t e i) ∧ Q e m (t e i) (t e j) := by
    refine reads_ex hb fun i ↦ reads_ex hb fun j ↦ ?_
    exact ((reads_entry Q j).comp₂ (reads_entry Q i) fun x y ↦ x = r y).comp₂
      (reads_test Q m i j) And
  refine h.congr fun e he ↦ ?_
  simp only [← mem_Iio, ht e he, mem_range]
  constructor
  · rintro ⟨i, j, h, hq⟩
    exact ⟨_, ⟨i, rfl⟩, ⟨j, h⟩, h ▸ hq⟩
  · rintro ⟨_, ⟨i, rfl⟩, ⟨j, h⟩, hq⟩
    exact ⟨i, j, h, h.symm ▸ hq⟩

/-- Among the exceptional ordinals every set can be read.
The bound obtained by applying `f` to an entry near the start of the
word supplies a countable list containing the desired ordinal. -/
theorem reads_exception (ht : Enumerates t E) (f : Ω → Ω) (A : Set Ω) :
    Reads (word Q t) E fun e ↦ (∃ a < e, e ≤ f a) ∧ e ∈ A := by
  choose s hs using fun b ↦ (countable_Iic b).exists_eq_range nonempty_Iic
  let d (i j : ℕ) (e : Ω) := s (f (t e i)) j
  have hd (i j : ℕ) : Reads (word Q t) E (d i j) :=
    (reads_entry Q i).comp fun x ↦ s (f x) j
  have h : Reads (word Q t) E fun e ↦ ∃ i j,
      d i j e ∈ E ∩ A ∧ ∀ k, t (d i j e) k = t e k := by
    refine reads_ex hb fun i ↦ reads_ex hb fun j ↦
      ((hd i j).comp (· ∈ E ∩ A)).comp₂ ?_ And
    exact reads_all hb fun k ↦ (hd i j).comp₂ (reads_entry Q k) fun x y ↦ t x k = y
  refine h.congr fun e he ↦ ⟨?_, ?_⟩
  · rintro ⟨i, j, ⟨hE, hA⟩, heq⟩
    have he' : d i j e = e := by
      apply Iio_injective
      rw [ht _ hE, ht _ he, funext heq]
    have hi : t e i ∈ Iio e := (ht e he).symm ▸ mem_range_self i
    have hle : d i j e ∈ Iic (f (t e i)) := (hs _).symm ▸ mem_range_self j
    rw [he'] at hle hA
    exact ⟨⟨_, hi, hle⟩, hA⟩
  · rintro ⟨⟨a, ha, ha'⟩, hA⟩
    obtain ⟨i, rfl⟩ := (ht e he ▸ (show a ∈ Iio e from ha) : a ∈ range (t e))
    obtain ⟨j, hj⟩ := (hs _ ▸ (show e ∈ Iic (f (t e i)) from ha') : e ∈ range (s (f (t e i))))
    have he' : d i j e = e := hj
    exact ⟨i, j, by rw [he']; exact ⟨he, hA⟩, fun _ ↦ by rw [he']⟩

/-- Predicting a colour on a club suffices to read it everywhere on `E`. -/
theorem reads_colour (ht : Enumerates t E) (r h : Ω → Ω) (A : Set Ω)
    (hA : ∀ e ∈ E, (∀ b < e, h b < e) →
      ((∃ n, ∀ m > n, ∃ a < e, Q e m a (r a)) ↔ e ∈ A)) :
    Reads (word Q t) E fun e ↦ e ∈ A := by
  let f (b : Ω) := max (r b) (h b)
  have hp : Reads (word Q t) E fun e ↦ ∃ n, ∀ m > n,
      ∃ a < e, r a < e ∧ Q e m a (r a) := by
    refine reads_ex hb fun n ↦ reads_all hb fun m ↦ ?_
    exact (reads_hit hb ht r m).comp fun B ↦ m > n → B
  refine (((reads_closed hb ht f).comp₂ hp And).comp₂
    (reads_exception hb ht f A) Or).congr fun e he ↦ ?_
  by_cases hc : ∀ b < e, f b < e
  · have h1 (b) (h : b < e) := max_lt_iff.mp (hc b h)
    have hn : ¬∃ b < e, e ≤ f b := fun ⟨b, hb, hbe⟩ ↦ (hc b hb).not_ge hbe
    rw [← hA e he (fun b hb ↦ (h1 b hb).2)]
    rw [or_iff_left (fun p ↦ hn p.1), and_iff_right hc]
    exact exists_congr fun n ↦ forall_congr' fun m ↦ forall_congr' fun _ ↦
      exists_congr fun a ↦ and_congr_right fun ha ↦ and_iff_right (h1 a ha).1
  · have ht' := hc
    push Not at ht'
    simp [hc, ht']

/-- Failure of unpredictability yields a family of sequences of words.
Every binary partition of the family can be read along the sequences,
but no selection of one term from each sequence is one-to-one. -/
theorem exists_system (hu : ¬UnpredictabilityPrinciple) :
    ∃ E : Set Ω, ∃ w : Ω → ℕ → Word Ω,
      (∀ e ∈ E, Function.Injective (w e)) ∧
      (∀ A : Set Ω, ∃ u : Word Ω → Prop, ∀ e ∈ E, ∀ᶠ n in atTop, u (w e n) ↔ e ∈ A) ∧
      ¬ ∃ n : Ω → ℕ, InjOn (fun e ↦ w e (n e)) E := by
  unfold UnpredictabilityPrinciple at hu
  obtain ⟨D, hu⟩ := not_forall.mp hu
  obtain ⟨Q, hu⟩ := not_forall.mp hu
  obtain ⟨hs, hu⟩ := not_imp.mp hu
  let E := {e ∈ D | ∃ b, b < e}
  obtain ⟨t, ht⟩ := exists_enumeration E fun _ he ↦ he.2
  refine ⟨E, word Q t, fun e _ ↦ word_injective Q e, fun A ↦ ?_, no_choice Q ht ?_⟩
  · obtain ⟨r, hr⟩ := not_forall.mp fun h ↦ hu ⟨A, h⟩
    obtain ⟨h, hh⟩ := not_forall.mp hr
    have hc : Reads (word Q t) E fun e ↦ e ∈ A := by
      refine reads_colour hb ht r h A fun e he hcl ↦ ⟨?_, ?_⟩
      · rintro ⟨n, h⟩
        by_contra heA
        exact hh ⟨e, he.1, he.2, hcl, .inr ⟨heA, fun k ↦
          ⟨max n k + 1, by omega, h _ (by omega)⟩⟩⟩
      · intro heA
        by_contra h
        exact hh ⟨e, he.1, he.2, hcl, .inl ⟨heA, fun n ↦
          not_forall.mp (fun h' ↦ h ⟨n, h'⟩) |>.imp fun _ h' ↦ not_imp.mp h'⟩⟩
    obtain ⟨u, hu⟩ := hc
    exact ⟨u, fun e he ↦ (hu e he).mono fun _ h ↦ iff_of_eq h⟩
  · intro g
    obtain ⟨e, he, he', h⟩ := hs g
    exact ⟨e, ⟨he, he'⟩, h⟩

end TopologyByExample.CoherentNormality.Prefix
