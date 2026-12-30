/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerBasic
import TopologyByExample.Theorems.DiamondArrays
import Mathlib.Logic.Equiv.List

/-!
# Guessing choices that handle all earlier finite unions

A table records an omitted set from cover number $n$ for each finite
set of generators and finite set of points. At a correct limit stage
the initial square determines the entries for all such earlier requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

/-- An entry records the points omitted by one choice from the indicated cover. -/
abbrev Table := ℕ → Finset I → Finset Y → Set Y

/-- At stage $a$ the list chooses one request for each cover and handles
all requests involving indices below $a$. -/
def Handles (E : Family) (T : Table) (a : I) : Prop :=
  (∀ n, ∃ u F, E n = T n u F) ∧ ∀ u ∈ past a, ∀ F, ∃ n, E n = T n u F

/-- The list of guesses handles every table at arbitrarily late stages. -/
def Predicts (G : I → Family) : Prop :=
  ∀ T : Table, ∀ b : I, ∃ a > b, Handles (G a) T a

private theorem enum_exists (a : I) :
    ∃ e : ℕ → past a × Finset Y, Function.Surjective e := by
  let := (countable_past a).to_subtype
  have : Nonempty (past a) := ⟨⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩
  exact exists_surjective_nat _

/-- An ordinary enumeration suffices when the stage may be fixed in advance. -/
theorem exists_handles (T : Table) (a : I) : ∃ E, Handles E T a := by
  obtain ⟨e, he⟩ := enum_exists a
  refine ⟨fun n ↦ T n (e n).1.val (e n).2, fun _ ↦ ⟨_, _, rfl⟩, fun u hu F ↦ ?_⟩
  obtain ⟨n, hn⟩ := he (⟨u, hu⟩, F)
  exact ⟨n, congrArg (fun p ↦ T n p.1.val p.2) hn⟩

open Cardinal in
private theorem exists_code (h : continuum.{0} = aleph 1) :
    Nonempty ((ℕ × ℕ) × I × I × Set Y ↪ I) := by
  change #((ℕ × ℕ) × I × I × Set Y) ≤ #I
  have hi : #I = 𝔠 := by
    rw [h]
    exact (RudinDowker.cardinal_index 0).trans (by rw [Nat.cast_zero, zero_add])
  have hy : #(Set Y) = 𝔠 := by rw [mk_set, mk_eq_aleph0 Y, two_power_aleph0]
  simp only [mk_prod, lift_id, mk_nat, hi, hy, continuum_mul_self, aleph0_mul_aleph0,
    aleph0_mul_eq aleph0_lt_continuum.le, le_refl]

/-- Under diamond these enumerations can be anticipated simultaneously
for every table of choices from compact covers. -/
theorem exists_predictor (h : OrdinalCombinatorics.Diamond) : ∃ G, Predicts G := by
  classical
  obtain ⟨code⟩ := exists_code h.continuum_hypothesis
  obtain ⟨d⟩ := h
  choose e he using enum_exists
  let u (a : I) (n : ℕ) := (e a n).1.val
  let F (a : I) (n : ℕ) := (e a n).2
  let matchAt (a : I) (n : ℕ) (v : Set Y) := ∃ i < a, ∃ m,
    u i m = u a n ∧ F i m = F a n ∧ code ((n, m), i, i, v) ∈ d.guess a
  let G (a : I) (n : ℕ) := if hm : ∃ v, matchAt a n v then hm.choose else ∅
  refine ⟨G, fun T b ↦ ?_⟩
  let x (p : ℕ × ℕ) (i _ : I) := T p.1 (u i p.2) (F i p.2)
  obtain ⟨a, ha, hl, hx⟩ := d.guess_arrays code x (isClub_Ioi b)
  change b < a at ha
  have hg (n : ℕ) : G a n = T n (u a n) (F a n) := by
    have hbound : ∃ i < a, u a n ∈ past i := by
      let := SuccOrder.ofLinearWellFoundedLT I
      let S := insert b (u a n)
      have hne : S.Nonempty := Finset.insert_nonempty _ _
      have hmax : S.max' hne < a := by
        rcases Finset.mem_insert.mp (S.max'_mem hne) with heq | hmem
        · exact heq.trans_lt ha
        exact (e a n).1.property _ hmem
      exact ⟨Order.succ (S.max' hne), hl.succ_lt hmax,
        fun i hi ↦ Order.lt_succ_of_le (S.le_max' i (Finset.mem_insert_of_mem hi))⟩
    have hm : ∃ v, matchAt a n v := by
      obtain ⟨i, hi, hu⟩ := hbound
      obtain ⟨m, hm⟩ := he i (⟨u a n, hu⟩, F a n)
      exact ⟨x (n, m) i i, i, hi, m, congrArg (fun z ↦ z.1.val) hm,
        congrArg Prod.snd hm, (hx (n, m) i hi i hi _).mpr rfl⟩
    unfold G
    rw [dite_eq_left hm]
    obtain ⟨i, hi, m, hu, hf, hcode⟩ := hm.choose_spec
    exact ((hx (n, m) i hi i hi _).mp hcode).trans (by dsimp only [x]; rw [hu, hf])
  refine ⟨a, ha, fun n ↦ ⟨_, _, hg n⟩, fun s hs B ↦ ?_⟩
  obtain ⟨n, hn⟩ := he a (⟨s, hs⟩, B)
  exact ⟨n, (hg n).trans (by dsimp only [u, F]; rw [hn])⟩

end TopologyByExample.Alpha.Rothberger
