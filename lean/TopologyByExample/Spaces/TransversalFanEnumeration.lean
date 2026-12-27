/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanBasic
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Counting transversals under Martin's axiom

A partial transversal is coded by a set of triples indicating
the value of each coordinate in its unique branch through a given
successor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory

/-- The standard well order of length ω₂. -/
abbrev Second := (aleph 2 : Cardinal.{0}).ord.ToType

theorem second_size : #Second = aleph 2 := mk_ord_toType _

theorem second_succ : (aleph 2 : Cardinal.{0}) = Order.succ (ℵ₁ : Cardinal) := by
  rw [succ_aleph, one_add_one_eq_two]

theorem initial_size (a : Second) : #(Iio a) ≤ ℵ₁ := by
  have h : #(Iio a) < aleph 2 := (mk_Iio_lt a (by simp [Second])).trans_eq second_size
  exact Order.lt_succ_iff.mp (h.trans_eq second_succ)

theorem powerset_one (hma : MartinsAxiomKappa ℵ₁) (hc : continuum.{0} = aleph 2) :
    (2 : Cardinal.{0}) ^ ℵ₁ = aleph 2 := by
  have h : MartinsAxiom := fun _ hk ↦ martinsAxiomKappa_of_le hma
    (Order.lt_succ_iff.mp (hk.trans_eq (hc.trans second_succ)))
  exact (two_pow_aleph_one_eq_continuum_of_maSigmaCentred_not_ch
    (martinsAxiomSigmaCentred_of_martinsAxiom h)
    (hc.trans_ne (aleph_lt_aleph.mpr one_lt_two).ne')).trans hc

variable {K : Type} {n : ℕ}

/-- A rank and a partial transversal determine its code in the smaller alphabet. -/
def code (n : ℕ) (B : Set (ℕ → K)) : Set (K × ℕ × K) :=
  {p | ∃ x ∈ B, x n = p.1 ∧ x p.2.1 = p.2.2}

theorem subset_of_code {A B : Set (ℕ → K)} (hb : Transversal n B)
    (he : code n A ⊆ code n B) : A ⊆ B := by
  intro x hx
  have hc (i : ℕ) := he (show (x n, i, x i) ∈ code n A from ⟨x, hx, rfl, rfl⟩)
  obtain ⟨y, hy, hyn, -⟩ := hc 0
  have he' : y = x := by
    funext i
    obtain ⟨z, hz, hzn, hzi⟩ := hc i
    have h : y = z := Classical.byContradiction fun hne ↦
      (hb hy hz hne).2 (hyn.trans hzn.symm)
    exact (congrFun h _).trans hzi
  exact he' ▸ hy

theorem transversals_le (hk : #K = ℵ₁) (n : ℕ) :
    #{B : Set (ℕ → K) | Transversal n B} ≤ (2 : Cardinal.{0}) ^ ℵ₁ := by
  let c (B : {B : Set (ℕ → K) | Transversal n B}) := code n B.val
  have hi : Function.Injective c := by
    intro A B h
    exact Subtype.ext (Subset.antisymm (subset_of_code B.property h.le)
      (subset_of_code A.property h.ge))
  refine (mk_le_of_injective hi).trans_eq ?_
  simp [mk_set, mk_prod, hk, aleph0_mul_eq aleph0_lt_aleph_one.le,
    mul_eq_self aleph0_lt_aleph_one.le]

theorem enumerate (hk : #K = ℵ₁) (hma : MartinsAxiomKappa ℵ₁)
    (hc : continuum.{0} = aleph 2) (n : ℕ) :
    ∃ B : Second → Set (ℕ → K), (∀ i, Transversal n (B i)) ∧
      ∀ A, Transversal n A → ∃ i, B i = A := by
  let T := {B : Set (ℕ → K) | Transversal n B}
  have : Nonempty T := ⟨⟨∅, fun _ h ↦ False.elim h⟩⟩
  have hle : #T ≤ #Second :=
    (transversals_le hk n).trans_eq ((powerset_one hma hc).trans second_size.symm)
  obtain ⟨e⟩ := hle
  let f := Function.invFun e
  refine ⟨fun i ↦ (f i).val, fun i ↦ (f i).property, fun A hA ↦ ⟨e ⟨A, hA⟩, ?_⟩⟩
  exact congrArg Subtype.val (Function.leftInverse_invFun e.injective ⟨A, hA⟩)

end TopologyByExample.TransversalFans.Thinning
