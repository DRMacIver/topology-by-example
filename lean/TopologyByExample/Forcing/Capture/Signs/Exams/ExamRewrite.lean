/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Exams.BasisRewrite

/-!
# Substitution of positions in an exam

Use precisely the arguments encoding a row, a column, a monomial
and a fraction. This gives a Borel table independently of what the
arithmetic formula does on malformed inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh Germ TreePoset CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {m : Language.{u}} [Numerical m] {a : Selection.{u}} {w : Reindex.{u}}
  {k v v' e e' S B : ZFSet.{u}} {r : ℕ}

/-- One output table reads all the coefficient comparisons. -/
theorem Selection.Computes.coefficients (h : a.Computes k w) (hw : Known w)
    (hv : Germ.Array m.space m.tests v) (he : e ∈ m.tests)
    (h' : ∀ u, u ∈ e' ↔ u ∈ m.space ∧
      a.coefficients.test V v e (changeToken k m.space r) u) :
    e' ∈ m.tests ∧ ∀ t ∈ m.space, ∀ i n s q, row e' t (entry (i, n, s) q) ↔
      fraction q < matrix (exam e t) i n (s.image (w v e t i)) := by
  have hsub := (read_exam he).reindex (w := fun t _ ↦ w v e t) (hw m _ _ hv he)
  obtain ⟨P, hp, hh⟩ := Arith.eval hsub m.visible_zero
  have hb (t) (ht : t ∈ m.space) p (hx : p ∈ entries m.space) :
      a.cut (unpack k).2 (input e t v t ∅) p ↔ P t p := by
    obtain ⟨⟨⟨i, n, s⟩, q⟩, rfl⟩ := (ZFSet.mem_sep.mp hx).2
    exact (h.compare ..).trans (hh t ht ((i, n, s), q)).symm
  constructor
  · let R u := ∃ t ∈ m.space, ∃ p ∈ entries m.space, u = ZFSet.pair t p ∧ P t p
    have hr : Unary m.space m.tests R := by
      have a := m.alg
      have hc := entries_test m
      unfold R
      trace_def a [hp]
    suffices e' = ZFSet.sep R m.space by rw [this]; exact hr.test
    refine ZFSet.ext fun u ↦ ?_
    rw [h', Selection.coefficients_iff, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      exists_congr fun p ↦ and_congr_right fun hx ↦ and_congr Iff.rfl (hb t ht p hx)
  intro t ht i n s q
  have hx : entry (i, n, s) q ∈ m.space := m.arg ((i, n, s), q)
  unfold row
  rw [h', Selection.coefficients_iff, ← h.compare]
  constructor
  · rintro ⟨-, t', -, p, -, he, hq⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hq
  exact fun hq ↦ ⟨m.alg.pair ht hx, _, ht, _, ZFSet.mem_sep.mpr
    ⟨hx, ((i, n, s), q), rfl⟩, rfl, hq⟩

/-- Joint correctness of a change of basis, for all parameters. -/
structure Rewritten (S B : ZFSet.{u}) (w : Reindex.{u}) (r : ℕ)
    (v e v' e' : ZFSet.{u}) : Prop where
  /-- Output variables are a Borel array. -/
  basis : Germ.Array S B v'
  /-- One Borel test for all coefficients. -/
  table : e' ∈ B
  /-- Positions on the output list. -/
  index : ∀ t ∈ S, ∀ n, seq v' t n = seq v t (w v e t r n)
  /-- The coefficients on finite sets of new positions. -/
  compare : ∀ t ∈ S, ∀ i n s q, row e' t (entry (i, n, s) q) ↔
    fraction q < matrix (exam e t) i n (s.image (w v e t i))

/-- The two uniform tests act simultaneously on the two input codes. -/
theorem Selection.Computes.rewritten (h : a.Computes k w) (hw : Known w)
    (hv : Germ.Array m.space m.tests v) (he : e ∈ m.tests)
    (h₁ : ∀ u, u ∈ v' ↔ u ∈ m.space ∧ a.labels.test V v e (changeToken k m.space r) u)
    (h₂ : ∀ u, u ∈ e' ↔ u ∈ m.space ∧ a.coefficients.test V v e (changeToken k m.space r) u) :
    Rewritten m.space m.tests w r v e v' e' := by
  obtain ⟨hv', hi⟩ := h.labels hw hv he h₁
  obtain ⟨he', hc⟩ := h.coefficients hw hv he h₂
  exact ⟨hv', he', hi, hc⟩

/-- Decoding the comparisons recovers the exact real coefficient. -/
theorem Rewritten.coeff (h : Rewritten S B w r v e v' e') {t} (ht : t ∈ S)
    (i n : ℕ) (s : Finset ℕ) :
    matrix (exam e' t) i n s = matrix (exam e t) i n (s.image (w v e t i)) :=
  (congrArg amount (funext fun q ↦ propext (h.compare t ht i n s q))).trans (amount_lower _)

end TopologyByExample.Forcing.CaptureSmall.Program
