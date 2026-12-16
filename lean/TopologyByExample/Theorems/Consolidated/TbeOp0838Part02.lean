/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.Consolidated.TbeOp0838

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0838Part02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0838/Rows.lean
section _Consolidated_001

/-!
# A matrix whose rows project onto all countable subproducts

Above the diagonal the matrix has the prescribed strong coloring. Entries below
the diagonal realize each countable prescription arbitrarily far out. Rows with
zero entries below the diagonal provide pairs agreeing on any chosen initial
segment, while their diagonal entries distinguish them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

open Cardinal Order

/-- An ambient cube for the row set. -/
abbrev Cube := Index → I

/-- Every countable choice of coordinates is realized by a row. -/
def FullRows (x : Index → Cube) : Prop :=
  ∀ S : Set Index, S.Countable → ∀ z : Cube, ∃ r, EqOn (x r) z S

/-- The three matrix features used by the obstruction argument. -/
structure RowData (x : Index → Cube) : Prop where
  /-- Arbitrary cross patterns. -/
  patterns : Patterns x
  /-- All countable projections are full. -/
  full : FullRows x
  /-- Two distinct rows with the same entries below the prescribed bound. -/
  pairs : ∀ i, ∃ a b, i ≤ a ∧ x a ≠ x b ∧ EqOn (x a) (x b) (Iio i)

theorem continuum_lt_L : 𝔠 < L :=
  (lt_succ 𝔠).trans ((lt_succ K).trans (lt_succ M))

private theorem codes : ∃ u : Index → ℕ → Index × I,
    ∀ f i, ∃ a, i < a ∧ u a = f := by
  classical
  have h : #(ℕ → Index × I) ≤ L := by
    rw [mk_arrow, mk_nat, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_unitInterval, mk_ix]
    exact (power_le_power_right
      (mul_le_of_le large_L.le le_rfl continuum_lt_L.le)).trans countable_power_L.le
  obtain ⟨e⟩ : Nonempty (((ℕ → Index × I) × Index) ↪ Index) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_prod, lift_id, lift_id, mk_ix]
    exact mul_le_of_le large_L.le h le_rfl
  refine ⟨Function.extend e Prod.fst (fun _ _ ↦ (Classical.arbitrary Index, 0)), ?_⟩
  intro f i
  obtain ⟨b, hb⟩ := exists_gt i
  have ex : ∃ j, i < e (f, j) := by
    by_contra! hn
    let g := fun j ↦ (⟨e (f, j), (hn j).trans_lt hb⟩ : Iio b)
    have hg : Injective g :=
      fun _ _ he ↦ congrArg Prod.snd (e.injective (congrArg Subtype.val he))
    exact (mk_Iio_ix_lt b).not_ge ((mk_ix L).symm.le.trans (mk_le_of_injective hg))
  obtain ⟨j, hj⟩ := ex
  exact ⟨_, hj, e.injective.extend_apply _ _ (f, j)⟩

/-- Assign one listed value at each specified coordinate and zero elsewhere. -/
private noncomputable def decode (f : ℕ → Index × I) (k : Index) : I := by
  classical
  exact if h : ∃ n, (f n).1 = k then (f h.choose).2 else 0

private theorem decode_image (S : Set Index) (hs : S.Countable) (z : Cube) :
    ∃ f, EqOn (decode f) z S := by
  rcases S.eq_empty_or_nonempty with rfl | h
  · exact ⟨fun _ ↦ (Classical.arbitrary Index, 0), fun _ hi ↦ hi.elim⟩
  obtain ⟨g, rfl⟩ := hs.exists_eq_range h
  let f := fun n ↦ (g n, z (g n))
  refine ⟨f, ?_⟩
  intro k hk
  have he : ∃ n, (f n).1 = k := hk
  rw [decode, dite_eq_left he]
  exact congrArg z he.choose_spec

private theorem patterns_congr {c x : Index → Cube} (hc : Patterns c)
    (he : ∀ i j, i < j → x i j = c i j) : Patterns x := by
  intro U hu hi
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, h⟩ := hc U hu hi
  refine ⟨T, R, P, hp, a, ht, hr, hR, ha, fun S hs hS m ↦ ?_⟩
  obtain ⟨i, hi, j, hj, hij, hm⟩ := h S hs hS m
  exact ⟨i, hi, j, hj, hij, fun s t ↦
    ⟨(hm s t).1, (he _ _ (hm s t).1).trans (hm s t).2⟩⟩

theorem exists_rows : ∃ x, RowData x := by
  classical
  obtain ⟨c, hc⟩ := exists_patterns
  obtain ⟨u, hu⟩ := codes
  let x := fun (r k : Index) ↦ if r < k then c r k else
    if k < r then decode (u r) k else 1
  refine ⟨x, patterns_congr hc (fun _ _ h ↦ ite_eq_left h), ?_, ?_⟩
  · intro S hs z
    obtain ⟨f, hf⟩ := decode_image S hs z
    obtain ⟨i, hi⟩ := gt_countable hs
    obtain ⟨a, ha, hea⟩ := hu f i
    refine ⟨a, fun k hk ↦ ?_⟩
    have h := (hi k hk).trans ha
    simp only [x, ite_eq_right h.not_gt, ite_eq_left h, hea]
    exact hf hk
  · intro i
    let f := fun _ : ℕ ↦ (i, (0 : I))
    obtain ⟨a, ha, ea⟩ := hu f i
    obtain ⟨b, hb, eb⟩ := hu f a
    have hz (k : Index) : decode f k = 0 := by
      unfold decode
      split <;> rfl
    refine ⟨a, b, ha.le, fun h ↦ ?_, fun k hk ↦ ?_⟩
    · have he := congrFun h a
      simp [x, hb, hb.not_gt, eb, hz] at he
    · have hka : k < a := lt_trans hk ha
      have hkb := hka.trans hb
      simp only [x, ite_eq_right hka.not_gt, ite_eq_right hkb.not_gt, ite_eq_left hka,
        ite_eq_left hkb, ea, eb]

/-- Finite-coordinate projections alone already suffice for density. -/
theorem denseRange_of_finite {J A E : Type} [TopologicalSpace A] (ρ : E → J → A)
    (h : ∀ F : Finset J, ∀ z : J → A, ∃ r, EqOn (ρ r) z F) :
    DenseRange ρ := by
  intro z
  rw [mem_closure_iff]
  intro W hw hz
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.mp hw z hz
  obtain ⟨r, hr⟩ := h F z
  refine ⟨ρ r, hF ?_, mem_range_self r⟩
  intro j hj
  rw [hr hj]
  exact (hu j hj).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_001
