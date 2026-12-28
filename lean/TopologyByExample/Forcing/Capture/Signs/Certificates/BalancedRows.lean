/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Trigonometric
public import Mathlib.Data.EReal.Inv
public import Mathlib.Geometry.Convex.ConvexSpace.Defs
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Code
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Independent
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Masks
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Restrict
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Sampling
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Ticket
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Balanced words as certificate rows

Encode the negative entries of a character by a set of columns.
Away from the exceptional columns, the bias estimate guarantees
the required fraction of each finite prescription.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Table

variable {G ι α : Type*} [AddCommGroup G] [Fintype ι] [Fintype G] [Fintype α]
  (T : Table G) (x : ι → G) (g : α → G)

open Classical in
/-- The columns on which a given word answers negatively. -/
def negatives (a : G) := Finset.univ.filter fun i ↦ T.val (x i) a = -1

omit [Fintype G] in
theorem negative {a : G} {i : ι} : i ∈ T.negatives x a ↔ T.val (x i) a = -1 := by
  simp [negatives]

variable [DecidableEq ι]

/-- Sample the character table at the given rows. -/
def sampleCode : Code α ι where
  book := Finset.univ.image (T.negatives x)
  row i := T.negatives x (g i)
  live := Finset.univ

theorem sampleCode_add (A) (ha : A ∈ (T.sampleCode x g).book)
    (B) (hb : B ∈ (T.sampleCode x g).book) :
    ∃ C ∈ (T.sampleCode x g).book, ∀ i, i ∈ C ↔ ¬ (i ∈ A ↔ i ∈ B) := by
  obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hb
  refine ⟨_, Finset.mem_image.mpr ⟨a + b, Finset.mem_univ _, rfl⟩, fun i ↦ ?_⟩
  rw [negative, negative, negative, T.val_add]
  rcases T.sign (x i) a with h | h <;> rcases T.sign (x i) b with h' | h' <;>
    norm_num [h, h']

open Classical in
theorem regular_at {q K : ℕ} {C : Finset α} (hc : C.Nonempty)
    (hk : 2 ^ (q + 1) ≤ K) (E : Finset G) (he : T.Quiet (Mass.onSet hc) g E (1 / (K : ℝ) ^ 2))
    {D : Finset ι} (hd : ∀ A : Finset ι, A.card ≤ q → A.Nonempty → Disjoint A D →
      (∑ i ∈ A, x i) ∉ E) : (T.sampleCode x g).Regular q C D := by
  intro S hs hh A _
  let e (i : ι) : ℝ := if i ∈ A then -1 else 1
  have he' (i) (_ : i ∈ S) : e i = 1 ∨ e i = -1 := by unfold e; split <;> simp
  have hm := T.avg_meets (Mass.onSet hc) g x e he' (by positivity) he
    (fun s hsub hn ↦ hd s ((Finset.card_le_card hsub).trans hs) hn (hh.mono_left hsub))
  let p := fun i ↦ T.Meets x e S (g i)
  have hbound : 1 / (2 : ℝ) ^ (q + 1) ≤ (C.filter p).card / (C.card : ℝ) := by
    rw [Mass.onSet_filter] at hm
    have h₁ : 1 / (K : ℝ) ^ 2 ≤ 1 / (2 : ℝ) ^ (q + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      exact_mod_cast hk.trans (Nat.le_self_pow (by decide : 2 ≠ 0) K)
    have h₂ := one_div_le_one_div_of_le (by positivity : 0 < (2 : ℝ) ^ S.card)
      (pow_le_pow_right₀ (by norm_num : 1 ≤ (2 : ℝ)) hs)
    have h₃ : 1 / (2 : ℝ) ^ q = 2 * (1 / (2 : ℝ) ^ (q + 1)) := by
      rw [pow_succ]
      field_simp
    unfold p
    linarith [(abs_le.mp hm).1]
  refine ⟨C.filter p, Finset.filter_subset _ _, ?_, ?_⟩
  · have hpos := Finset.card_pos.mpr hc
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul] at hbound
    exact_mod_cast hbound
  intro i hi a ha
  have hh := (Finset.mem_filter.mp hi).2 a ha
  change a ∈ T.negatives x (g i) ↔ a ∈ A
  rw [negative, hh]
  by_cases h : a ∈ A <;> norm_num [e, h]

end Table

end TopologyByExample.Forcing.CaptureSmall
