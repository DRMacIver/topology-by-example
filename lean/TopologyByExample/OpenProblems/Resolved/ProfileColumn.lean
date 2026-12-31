/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileFunctional
import all TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Tactic

/-!
# Assigning a column by recursion on countable ordinals

Meet ℵ₁ many requirements, each involving an additive bit functional
flexible off the countably many rows already assigned. Freeze all rows
in its support once this requirement is met.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

local notation "Ω" => OmegaOne
local notation "Γ" => OmegaTwo

/-- Above the diagonal the pair is nonzero. -/
def Legal (b : Γ) (v : Col) : Prop := ∀ i, v i = 0 ↔ b ≤ i

/-- A variation on the support, away from the already prescribed rows. -/
def Flexible (t : Test) (C : Set Γ) : Prop :=
  ∃ z : Col, (∀ i, z i ≠ 0 → i ∈ t.S ∧ i ∉ C) ∧ t.f z ≠ 0

theorem shift (b : Γ) (t : Test) (h : t.S ⊆ Iio b) (C : Set Γ)
    (hf : Flexible t C) (v : Col) (hv : Legal b v) (e : ZMod 2) :
    ∃ u : Col, Legal b u ∧ EqOn u v C ∧ t.f u = e := by
  classical
  obtain ⟨z, hz, hn⟩ := hf
  have pick (i : Γ) : ∃ w : Bits, (w = 0 ↔ b ≤ i) ∧ (w + z i = 0 ↔ b ≤ i) ∧
      (i ∈ C → w = v i ∧ w + z i = v i) := by
    by_cases hi : z i = 0
    · exact ⟨v i, hv i, by simpa [hi] using hv i, fun _ ↦ by simp [hi]⟩
    obtain ⟨hs, hc⟩ := hz i hi
    have hp : ∀ d : Bits, ∃ u : Bits, u ≠ 0 ∧ u + d ≠ 0 := by decide
    obtain ⟨w, hw, hw'⟩ := hp (z i)
    have hl : ¬ b ≤ i := (show i < b from h hs).not_ge
    exact ⟨w, iff_of_false hw hl, iff_of_false hw' hl, fun he ↦ (hc he).elim⟩
  choose u hu hu' he using pick
  by_cases h : t.f u = e
  · exact ⟨u, hu, fun _ h ↦ (he _ h).1, h⟩
  refine ⟨u + z, hu', fun _ h ↦ (he _ h).2, ?_⟩
  have hs : ∀ a d c : ZMod 2, a ≠ c → d ≠ 0 → a + d = c := by decide
  rw [map_add]
  exact hs _ _ _ h hn

/-- A requirement we can secure by freezing countably many more rows. -/
def DenseTask (b : Γ) (R : Col → Prop) : Prop :=
  ∀ (C : Set Γ), C.Countable → ∀ v, Legal b v → ∃ u, Legal b u ∧ EqOn u v C ∧
    ∃ S : Set Γ, S.Countable ∧ ∀ w, EqOn w u S → R w

private structure Choice (b : Γ) where
  S : Set Γ
  u : Col
  small : S.Countable
  legal : Legal b u

private noncomputable def emptyChoice (b : Γ) : Choice b where
  S := ∅
  u i := if b ≤ i then 0 else 1
  small := countable_empty
  legal i := by simp

/-- At each row use the first choice that froze it. -/
private theorem assemble (b : Γ) (f : Ω → Choice b) :
    ∃ v, Legal b v ∧ ∀ j x, x ∈ (f j).S → (∀ k < j, x ∉ (f k).S) → v x = (f j).u x := by
  classical
  have pick (x : Γ) : ∃ v : Bits, (v = 0 ↔ b ≤ x) ∧
      ∀ j, x ∈ (f j).S → (∀ k < j, x ∉ (f k).S) → v = (f j).u x := by
    by_cases hx : ∃ j, x ∈ (f j).S ∧ ∀ k < j, x ∉ (f k).S
    · obtain ⟨j, hj, h⟩ := hx
      refine ⟨(f j).u x, (f j).legal x, fun k hk he ↦ ?_⟩
      have : j = k := le_antisymm (le_of_not_gt fun h' ↦ h k h' hk)
        (le_of_not_gt fun h' ↦ he j h' hj)
      rw [this]
    exact ⟨(emptyChoice b).u x, (emptyChoice b).legal x,
      fun j h he ↦ (hx ⟨j, h, he⟩).elim⟩
  choose v hv he using pick
  exact ⟨v, hv, fun j x ↦ he x j⟩

private theorem solve_omega (b : Γ) (R : Ω → Col → Prop) (h : ∀ i, DenseTask b (R i)) :
    ∃ v, Legal b v ∧ ∀ i, R i v := by
  let P (i : Ω) (f : Ω → Choice b) (y : Choice b) :=
    (∀ w, EqOn w y.u y.S → R i w) ∧
    ∀ j < i, ∀ x ∈ (f j).S, (∀ k < j, x ∉ (f k).S) → y.u x = (f j).u x
  have : Nonempty (Choice b) := ⟨emptyChoice b⟩
  have step (i : Ω) (f : Ω → Choice b) : ∃ y, P i f y := by
    obtain ⟨v, hv, he⟩ := assemble b f
    obtain ⟨u, hu, heq, S, hs, hr⟩ := h i _ ((OmegaOne.countable_Iio i).biUnion
      (t := fun j _ ↦ (f j).S) fun j _ ↦ (f j).small) v hv
    exact ⟨⟨S, u, hs, hu⟩, hr, fun j hj x hx h' ↦
      (heq (mem_iUnion₂.mpr ⟨j, hj, hx⟩)).trans (he j x hx h')⟩
  have congr (i : Ω) (f g : Ω → Choice b) (y : Choice b) (he : ∀ j < i, f j = g j)
      (h : P i f y) : P i g y := by
    refine ⟨h.1, fun j hj x hx he' ↦ ?_⟩
    rw [← he j hj] at hx ⊢
    exact h.2 j hj x hx fun k hk ↦ by rw [he _ (hk.trans hj)]; exact he' k hk
  obtain ⟨f, hf⟩ := GenericCube.exists_rec P congr step
  obtain ⟨v, hv, he⟩ := assemble b f
  refine ⟨v, hv, fun i ↦ (hf i).1 _ ?_⟩
  intro x hx
  let T := {j | x ∈ (f j).S}
  have hi : i ∈ T := hx
  have hj : sInf T ∈ T := csInf_mem ⟨_, hi⟩
  have h' : ∀ k < sInf T, x ∉ (f k).S := fun k hk h ↦ hk.not_ge (csInf_le' (s := T) h)
  rw [he _ _ hj h']
  rcases (csInf_le' hi).eq_or_lt with h | h
  · rw [h]
  · exact ((hf i).2 _ h _ hj h').symm

theorem solve {ι : Type} (hi : #ι ≤ ℵ₁) (b : Γ) (R : ι → Col → Prop)
    (h : ∀ i, DenseTask b (R i)) : ∃ v, Legal b v ∧ ∀ i, R i v := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hi.trans_eq mk_omega.symm)
  let Q (a : Ω) (v : Col) := ∀ i, e i = a → R i v
  have hq : ∀ a, DenseTask b (Q a) := by
    intro a C hc v hv
    by_cases ha : a ∈ range e
    · obtain ⟨i, rfl⟩ := ha
      obtain ⟨u, hu, he, S, hs, hr⟩ := h i C hc v hv
      exact ⟨u, hu, he, S, hs, fun w hw j hj ↦ e.injective hj ▸ hr w hw⟩
    exact ⟨v, hv, fun _ _ ↦ rfl, ∅, countable_empty, fun _ _ i hi ↦ (ha ⟨i, hi⟩).elim⟩
  obtain ⟨v, hv, he⟩ := solve_omega b Q hq
  exact ⟨v, hv, fun i ↦ he (e i) i rfl⟩

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional
