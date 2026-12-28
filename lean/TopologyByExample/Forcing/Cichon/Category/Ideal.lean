/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Reduction

/-!
# The ideal laws for meagre codes

At stage n intersect the first n + 1 requested dense open sets for that
stage. Every section is contained in the resulting meagre set. The agreement
construction gives a name outside each section, and a shifted name witnesses
meagreness of each singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Preparation Point Filter

namespace Code

/-- Refine the stage-n families of all codes with index at most n. -/
def combine (c : ℕ → Code) : Code :=
  fun n s => ∀ i ≤ n, ∃ t, t <+: s ∧ c i n t

theorem dense_combine {c : ℕ → Code} (hc : ∀ i, (c i).Dense) : (combine c).Dense := by
  intro n s
  suffices ∀ m : ℕ, ∃ u, s <+: u ∧ ∀ i ≤ m, ∃ t, t <+: u ∧ c i n t from this n
  intro m
  induction m with
  | zero =>
    obtain ⟨t, ht, h⟩ := hc 0 n s
    refine ⟨t, ht, fun i hi => ?_⟩
    rw [Nat.eq_zero_of_le_zero hi]
    exact ⟨t, List.prefix_refl _, h⟩
  | succ m ih =>
    obtain ⟨u, hu, h⟩ := ih
    obtain ⟨v, hv, hv'⟩ := hc (m + 1) n u
    refine ⟨v, hu.trans hv, fun i hi => ?_⟩
    rcases eq_or_lt_of_le hi with rfl | hi'
    · exact ⟨_, List.prefix_refl _, hv'⟩
    · obtain ⟨t, ht, ht'⟩ := h i (Nat.le_of_lt_succ hi')
      exact ⟨t, ht.trans hv, ht'⟩

theorem misses_combine (c : ℕ → Code) (i : ℕ) {x : ℕ → ℕ} (h : (c i).Misses x) :
    (combine c).Misses x := by
  obtain ⟨N, hN⟩ := h
  refine ⟨max N i, ?_⟩
  rintro n hn ⟨s, hs, hx⟩
  obtain ⟨t, ht, ht'⟩ := hs i (max_le_iff.mp hn).2
  exact hN n (max_le_iff.mp hn).1 ⟨t, ht', hx.of_prefix ht⟩

theorem named_combine {B : Type u} [CompleteBooleanAlgebra B]
    {c : Point B → ℕ → Code} (h : ∀ i, Named fun w => c w i) :
    Named fun w => combine (c w) :=
  fun n s => Represented.all fun i => (Represented.const (i ≤ n)).imp
    (Represented.some fun t => (Represented.const (t <+: s)).conj (h i n t))

end Code

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem section_countable (c : ℕ → MeagreCode B) :
    ∃ d : MeagreCode B, ∀ i x, sectionValue x (c i) ≤ sectionValue x d := by
  let f (w : Point B) (i : ℕ) := (c i).atPoint w
  have hn := Code.named_combine (c := f) fun i => (c i).represented
  have h : ∀ᶠ w in evaluations B, ∀ i, (f w i).Dense :=
    eventually_countable_forall.mpr fun i => (c i).eventually_dense
  have hd := h.mono fun _ hw => Code.dense_combine hw
  refine ⟨Code.toBoolean hn hd, fun i x => ?_⟩
  refine ((c i).section_rep x).le (MeagreCode.section_rep x _) ?_
  filter_upwards [Code.atPoint_toBoolean hn hd] with w hw
  rw [hw]
  exact Code.misses_combine (f w) i

theorem section_proper (c : MeagreCode B) : (⨅ x, sectionValue x c) = ⊥ := by
  have h (x : RealName B) : rel 3 x x = ⊥ :=
    (rel_three_rep x x).eq (Rep.bot.iff fun _ => iff_of_false id fun hn =>
      hn fun N => ⟨N, le_rfl, rfl⟩)
  refine bot_unique (iInf_le_of_le (outputName (budgetName c) (tableName c (budgetName c))) ?_)
  exact (section_le c _ _).trans (sup_le (h _).le (h _).le)

theorem section_singleton (x : RealName B) :
    ∃ c : MeagreCode B, ∀ y, realEq x y ≤ sectionValue y c := by
  obtain ⟨z, hz⟩ := real_name (f := fun w n => real w x n + 1)
    fun n => (readable_read (x n)).map Nat.succ
  refine ⟨disagreement z, fun y => ?_⟩
  rw [section_disagreement]
  refine (realEq_rep x y).le (rel_three_rep y z) ?_
  filter_upwards [hz] with w hw
  intro he ha
  obtain ⟨n, _, hn⟩ := ha 0
  rw [hw, ← he] at hn
  exact (Nat.lt_succ_self _).ne hn

end TopologyByExample.Forcing.BooleanCategory
