/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakMeagre
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A long increasing family on the first singular cardinal

At coordinate n use an alphabet of size ℵ_(n+1). A family of at most
ℵ_ω earlier words is exhausted by increasing pieces of sizes at most ℵ_n.
By regularity one can strictly dominate the nth piece at coordinate n.
Recursion gives a strictly increasing family of length the successor of
ℵ_ω under eventual domination. Cofinality in the product is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function
open scoped Ordinal

namespace TopologyByExample.Cardinals.ScaleCone

/-- Alphabet of cardinality ℵ_ω. -/
abbrev Alphabet := (aleph.{0} ω).ord.ToType

/-- Stages of the recursion. -/
abbrev Stage := (Order.succ (aleph.{0} ω)).ord.ToType

private abbrev Digit (n : ℕ) := (aleph.{0} ((n : Ordinal) + 1)).ord.ToType

private def pos {a : Ordinal.{0}} (x : a.ToType) := (Ordinal.ToType.mk.symm x).val

private theorem eventually_lt (i : Alphabet) :
    ∃ n : ℕ, ∀ k ≥ n, pos i < (aleph (k : Ordinal)).ord := by
  have h : pos i < (aleph ω).ord := (Ordinal.ToType.mk.symm i).property
  conv at h =>
    rhs
    rw [ord_aleph, ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp h
  refine ⟨n, fun k hk ↦ ?_⟩
  rw [ord_aleph (k : Ordinal)]
  exact hn.trans_le (Ordinal.omega.monotone (Nat.cast_le.mpr hk))

private theorem pieces {X : Type} (hx : #X ≤ aleph ω) :
    ∃ F : ℕ → Set X, (∀ n, #(F n) ≤ aleph (n : Ordinal)) ∧
      ∀ x, ∃ n : ℕ, ∀ k ≥ n, x ∈ F k := by
  obtain ⟨e⟩ : Nonempty (X ↪ Alphabet) := hx.trans_eq (mk_ord_toType _).symm
  let F (n : ℕ) := {x : X | pos (e x) < (aleph (n : Ordinal)).ord}
  refine ⟨F, fun n ↦ ?_, fun x ↦ eventually_lt (e x)⟩
  let g (x : F n) : (aleph (n : Ordinal.{0})).ord.ToType :=
    Ordinal.ToType.mk ⟨pos (e x.val), x.property⟩
  have hi : Injective g := by
    intro x y he
    apply Subtype.ext
    apply e.injective
    apply Ordinal.ToType.mk.symm.injective
    have he' := congrArg pos he
    simp only [g, pos, OrderIso.symm_apply_apply] at he'
    exact Subtype.ext he'
  exact (mk_le_of_injective hi).trans_eq (mk_ord_toType _)

private theorem dominate {X : Type} (hx : #X ≤ aleph ω) (w : X → ∀ n, Digit n) :
    ∃ b : ∀ n, Digit n, ∀ x, ∃ n : ℕ, ∀ k ≥ n, w x k < b k := by
  obtain ⟨F, hF, he⟩ := pieces hx
  have h (n : ℕ) : ∃ d : Digit n, ∀ x ∈ F n, w x n < d := by
    let g (x : F n) := w x.val n
    have hc : Order.cof (Digit n) = aleph ((n : Ordinal) + 1) := by
      rw [Ordinal.cof_toType, (isRegular_aleph_add_one _).cof_ord]
    have hn : ¬ IsCofinal (range g) := by
      intro hh
      have hlt : aleph (n : Ordinal.{0}) < aleph ((n : Ordinal) + 1) :=
        aleph.strictMono (lt_add_one _)
      exact hlt.not_ge (hc.ge.trans ((Order.cof_le hh).trans (mk_range_le.trans (hF n))))
    obtain ⟨d, hd⟩ := not_isCofinal_iff.mp hn
    exact ⟨d, fun x hx ↦ hd _ (mem_range_self (⟨x, hx⟩ : F n))⟩
  choose b hb using h
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := he x
  exact ⟨n, fun k hk ↦ hb k x (hn k hk)⟩

private def letter (n : ℕ) (x : Digit n) : Alphabet :=
  Ordinal.ToType.mk ⟨pos x, lt_of_lt_of_le (Ordinal.ToType.mk.symm x).property
    (ord_le_ord.mpr (aleph.monotone (by simp)))⟩

private theorem letter_lt (n : ℕ) {x y : Digit n} (h : x < y) : letter n x < letter n y :=
  Ordinal.ToType.mk.strictMono (show pos x < pos y from Ordinal.ToType.mk.symm.strictMono h)

/-- A strictly increasing family for eventual domination of length (ℵ_ω)⁺. -/
theorem exists_scale : ∃ (I L : Type) (_ : LinearOrder I) (_ : LinearOrder L)
    (_ : WellFoundedLT L) (b : L → ℕ → I), #I = aleph ω ∧ #L = Order.succ (aleph ω) ∧
      Increasing b := by
  have hs (j : Stage) : #(Iio j) ≤ aleph ω := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    rw [mk_ord_toType] at h
    exact Order.lt_succ_iff.mp h
  let F (j : Stage) (p : ∀ i, i < j → ∀ n, Digit n) :=
    (dominate (hs j) (fun i ↦ p i.val i.property)).choose
  let w := wellFounded_lt.fix F
  have hw (j : Stage) : w j = F j (fun i _ ↦ w i) := WellFounded.fix_eq _ _ _
  refine ⟨Alphabet, Stage, inferInstance, inferInstance, inferInstance,
    fun j n ↦ letter n (w j n), mk_ord_toType _, mk_ord_toType _, fun i j hij ↦ ?_⟩
  obtain ⟨n, hn⟩ := (dominate (hs j) (fun t ↦ w t.val)).choose_spec ⟨i, hij⟩
  refine ⟨n, fun k hk ↦ letter_lt k ?_⟩
  rw [hw j]
  exact hn k hk

assert_standard_axioms exists_scale

end TopologyByExample.Cardinals.ScaleCone
