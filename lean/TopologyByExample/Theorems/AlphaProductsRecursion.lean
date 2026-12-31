/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsApproach
public import TopologyByExample.Axioms.PseudoIntersectionTower
import all TopologyByExample.Theorems.AlphaProductsApproach
import all TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Theorems.AlphaProperties

/-!
# One recursion for the α-gaps and Fréchet–Urysohn powers

When 𝔭 = 𝔠 we can process all arrays in the matrix and all requests for
convergence in its countable power. At each stage either keep countably
many positive sets or add one new test. Positive sets must meet every
test in a finite set, including tests added later.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.PowerMatrices

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable (p : Plan)

private structure Choice where
  keep : ℕ → Set D
  test : Set D
  small : ∀ i, p.small (keep i)
  rows : ∀ n, (row n ∩ test).Finite
  orth : ∀ i, (keep i ∩ test).Finite

private abbrev Task := (ℕ → Set D) ⊕ (Seq × (ℕ → Seq))

private def Works {I : Type} (old : I → Choice p) (t : Choice p) (d : Task) : Prop :=
  (∀ i j, ((old j).keep i ∩ t.test).Finite ∧ (t.keep i ∩ (old j).test).Finite) ∧
  match d with
  | .inl s =>
    (¬p.small (s 0) → (s 0 ∩ t.test).Infinite) ∧
    (p.small (s 0) → Eligible p.yes s →
      (∀ n j, (s n ∩ (old j).test).Finite) →
      t.keep 0 ⊆ ⋃ n, s n ∧ (t.keep 0).Infinite ∧ Captures s (t.keep 0) p.yes)
  | .inr (x, s) => Possible (fun j ↦ (old j).test) x s →
    ∃ φ : ℕ → ℕ, Stable x (s ∘ φ) ∧ ∀ i, t.keep i = range fun n ↦ s (φ n) i

private theorem choose_next {I : Type} (hi : #I < pseudoIntersectionNumber) (old : I → Choice p)
    (d : Task) : ∃ t, Works p old t d := by
  have he : p.small ∅ := small_finite p finite_empty
  rcases d with s | ⟨x, s⟩
  · by_cases h : p.small (s 0)
    · by_cases hm : Eligible p.yes s ∧ ∀ n j, (s n ∩ (old j).test).Finite
      · obtain ⟨A, ha, hinf, hs, hc, ho⟩ :=
          permit p hi (fun j ↦ (old j).test) hm.1 hm.2
        exact ⟨⟨fun _ ↦ A, ∅, fun _ ↦ hs, by simp, by simp⟩,
          fun _ j ↦ ⟨by simp, ho j⟩, fun hn ↦ (hn h).elim, fun _ _ _ ↦ ⟨ha, hinf, hc⟩⟩
      exact ⟨⟨fun _ ↦ ∅, ∅, fun _ ↦ he, by simp, by simp⟩, by simp,
        fun hn ↦ (hn h).elim, fun _ h₁ h₂ ↦ (hm ⟨h₁, h₂⟩).elim⟩
    obtain ⟨B, hb, hr, ho⟩ := forbid p (countable_union hi)
      (fun a ↦ (old a.2).keep a.1) (fun a ↦ (old a.2).small a.1) h
    exact ⟨⟨fun _ ↦ ∅, B, fun _ ↦ he, hr, by simp⟩,
      fun i j ↦ ⟨ho (i, j), by simp⟩, fun _ ↦ hb, fun hs ↦ (h hs).elim⟩
  by_cases h : Possible (fun j ↦ (old j).test) x s
  · obtain ⟨φ, hφ, hf⟩ := approach p hi _ h
    exact ⟨⟨fun i ↦ range fun n ↦ s (φ n) i, ∅, fun i ↦ (hf i).1, by simp, by simp⟩,
      fun i j ↦ ⟨by simp, (hf i).2 j⟩, fun _ ↦ ⟨φ, hφ, fun _ ↦ rfl⟩⟩
  exact ⟨⟨fun _ ↦ ∅, ∅, fun _ ↦ he, by simp, by simp⟩, by simp, fun hm ↦ (h hm).elim⟩

private abbrev Stage := continuum.{0}.ord.ToType

private theorem size : #Stage = 𝔠 := by simp [Stage]

private theorem enumeration : ∃ e : Stage → Task, Surjective e := by
  have hq : #Seq = 𝔠 := by
    simp only [Seq, mk_arrow, lift_id, mk_eq_aleph0 D, mk_nat, aleph0_power_aleph0]
  have he : #Task = #Stage := by
    simp only [Task, size, mk_sum, mk_prod, mk_arrow, mk_nat, lift_id, mk_set, mk_eq_aleph0 D,
      two_power_aleph0, hq, continuum_power_aleph0, mul_eq_self aleph0_le_continuum,
      add_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

private theorem small (h : pseudoIntersectionNumber = 𝔠) (a : Stage) :
    #(Iio a) < pseudoIntersectionNumber :=
  (mk_Iio_lt a (by rw [size, Ordinal.type_toType])).trans_eq (size.trans h.symm)

private def stage (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) : Stage → Choice p :=
  wellFounded_lt.fix fun a old ↦
    (choose_next p (small h a) (fun b ↦ old b.val b.property) (e a)).choose

private theorem spec (h : pseudoIntersectionNumber = 𝔠) (e : Stage → Task) (a : Stage) :
    Works p (fun b : Iio a ↦ stage p h e b.val) (stage p h e a) (e a) := by
  conv => arg 3; rw [stage, WellFounded.fix_eq]
  exact (choose_next p (small h a) (fun b ↦ stage p h e b.val) (e a)).choose_spec

/-- A matrix plan can be realized together with simultaneous approximation
for the countable power when the pseudointersection number is maximal. -/
theorem exists_data (h : pseudoIntersectionNumber = 𝔠) : ∃ m : Data, m.plan = p := by
  obtain ⟨e, he⟩ := enumeration
  let J := range fun a ↦ (stage p h e a).test
  have hb (A) (ha : Avoids J A) : p.small A := by
    obtain ⟨a, heq⟩ := he (.inl fun _ ↦ A)
    have hw := (spec p h e a).2
    rw [heq] at hw
    by_contra hn
    exact hw.1 hn (ha _ (mem_range_self a))
  have ht (a : Stage) (i : ℕ) : Avoids J ((stage p h e a).keep i) := by
    rintro _ ⟨b, rfl⟩
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact ((spec p h e b).1 i ⟨a, hab⟩).1
    · exact (stage p h e a).orth i
    exact ((spec p h e a).1 i ⟨b, hba⟩).2
  refine ⟨⟨p, J, ?_, hb, ?_, ?_⟩, rfl⟩
  · rintro n _ ⟨a, rfl⟩
    exact (stage p h e a).rows n
  · intro s hs hu
    obtain ⟨a, heq⟩ := he (.inl s)
    have hw := (spec p h e a).2
    rw [heq] at hw
    obtain ⟨ha, hi, hc⟩ := hw.2 (hb _ (hu 0)) hs fun n j ↦ hu n _ (mem_range_self j.val)
    exact ⟨_, ha, hi, ht a 0, hc⟩
  intro x s hs
  obtain ⟨a, heq⟩ := he (.inr (x, s))
  have hw := (spec p h e a).2
  rw [heq] at hw
  obtain ⟨φ, hφ, hf⟩ := hw (hs (fun j : Iio a ↦ (stage p h e j.val).test)
    fun j ↦ mem_range_self j.val)
  exact ⟨φ, hφ, fun i ↦ hf i ▸ ht a i⟩

/-- A matrix realizing the plan under the tower-number hypothesis. -/
def model (h : towerNumber = 𝔠) : Data :=
  (exists_data p (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose

/-- The chosen matrix uses the prescribed ideal and α-properties. -/
theorem model_plan (h : towerNumber = 𝔠) : (model p h).plan = p :=
  (exists_data p (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose_spec

end TopologyByExample.Alpha.PowerMatrices
