/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.CohenReal
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.Precaliber.Complex

/-!
# Finite modifications of a Cohen real along coherent injections

Let `e α : α → ω`, for `α < ω₁`, be coherent injections and let `C ⊆ ω`. A pair `(α, σ)` of a
countable ordinal and a finite set `σ` describes two functions from `α` to `2`, numbered by
`i < 2`: the value at `β` is given by `σ` if `σ` decides it, and otherwise by the membership of
`2 e(α, β) + i` in `C` (`Val`). Any function which differs from a function `β ↦ C(2 e(α, β) + i)` at
finitely many places has this form.

* `exists_solution`: finitely many equations between places of a real have a solution which extends
  a given finite sequence if their left-hand sides are different places after it.
* `exists_same_of_parts`: a condition can be extended so that it forces the functions for one pair
  to extend those for another one, if the finite parts which it decides already fit together.

This is the main step of the well-known construction of a Souslin tree from a Cohen real.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CohenTree

open TransitiveModel FilterMiller CccPrecaliber CohenReal

/-! ### Finitely many equations -/

/-- Finitely many equations `v (b j) = v (a j)` or `v (b j) = u j`, whose left-hand sides are
different places from `n` on, have a solution with given values below `n`. -/
theorem exists_solution {ι : Type*} [DecidableEq ι] {b : ι → ℕ} {n : ℕ} (w : ℕ → Prop)
    (u : ι → Prop) (T : Finset ι) (S : Finset ι) (a : ι → ℕ) (hd : Disjoint S T)
    (hb : Set.InjOn b ↑(S ∪ T)) (hn : ∀ j ∈ S ∪ T, n ≤ b j) :
    ∃ v : ℕ → Prop, (∀ k < n, v k ↔ w k) ∧ (∀ j ∈ T, v (b j) ↔ u j) ∧
      ∀ j ∈ S, v (b j) ↔ v (a j) := by
  classical
  induction S using Finset.induction_on generalizing a with
  | empty =>
    refine ⟨fun k ↦ if k < n then w k else ∃ j ∈ T, b j = k ∧ u j, fun k hk ↦ by simp [hk],
      fun j hj ↦ ?_, by simp⟩
    dsimp only
    rw [ite_eq_right (hn j (by simp [hj])).not_gt]
    refine ⟨fun ⟨j', hj', he, h⟩ ↦ ?_, fun h ↦ ⟨j, hj, rfl, h⟩⟩
    rwa [← hb (by simp [hj']) (by simp [hj]) he]
  | @insert i S hi ih =>
    have hs : S ∪ T ⊆ insert i S ∪ T :=
      Finset.union_subset_union (Finset.subset_insert _ _) subset_rfl
    have hii : i ∈ insert i S ∪ T := by simp
    have hiT : i ∉ T := Finset.disjoint_left.mp hd (Finset.mem_insert_self _ _)
    have hne {j : ι} (hj : j ∈ S ∪ T) : b j ≠ b i := fun he ↦ by
      obtain rfl := hb (hs hj) hii he
      rcases Finset.mem_union.mp hj with h | h
      exacts [hi h, hiT h]
    obtain ⟨v, h1, h2, h3⟩ := ih (fun j ↦ if a j = b i then a i else a j)
      (hd.mono_left (Finset.subset_insert _ _)) (hb.mono (Finset.coe_subset.mpr hs))
      fun j hj ↦ hn j (hs hj)
    refine ⟨fun k ↦ if k = b i then v (a i) else v k,
      fun k hk ↦ ?_, fun j hj ↦ ?_, fun j hj ↦ ?_⟩ <;>
      dsimp only
    · rw [ite_eq_right (hk.trans_le (hn i hii)).ne]
      exact h1 k hk
    · rw [ite_eq_right (hne (by simp [hj]))]
      exact h2 j hj
    · rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [ite_eq_left rfl]
        split_ifs <;> rfl
      · rw [ite_eq_right (hne (by simp [hj])), h3 j hj]
        split_ifs <;> rfl

/-! ### The functions given by a real -/

/-- The finite set `σ` decides that the value of the function with number `i` at `β` is `v`. -/
def Dec (σ β : ZFSet.{u}) (i v : ℕ) : Prop := ZFSet.pair β (en (Nat.pair i v)) ∈ σ

/-- The value at `β` of the function with number `i` given by `σ` and the real `C` along `e α`. -/
def Val (C : Set ℕ) (e : ZFSet.{u} → ZFSet.{u} → ℕ) (α σ β : ZFSet.{u}) (i : ℕ) : Prop :=
  Dec σ β i 1 ∨ (¬ Dec σ β i 0 ∧ 2 * e α β + i ∈ C)

/-- The value at `β` depends only on the first `m` places of the real. -/
def Known (m : ℕ) (e : ZFSet.{u} → ZFSet.{u} → ℕ) (α σ β : ZFSet.{u}) (i : ℕ) : Prop :=
  Dec σ β i 1 ∨ Dec σ β i 0 ∨ 2 * e α β + i < m

/-- The condition `q` forces the functions for `(α, σ)` and `(η, τ)` to agree at `β`. -/
def Same (q : ℕ) (e : ZFSet.{u} → ZFSet.{u} → ℕ) (α σ η τ β : ZFSet.{u}) (i : ℕ) : Prop :=
  (Known (len q) e α σ β i ∧ Known (len q) e η τ β i ∧
    (Val (bits q) e α σ β i ↔ Val (bits q) e η τ β i)) ∨
  (¬ (Dec σ β i 1 ∨ Dec σ β i 0) ∧ ¬ (Dec τ β i 1 ∨ Dec τ β i 0) ∧ e α β = e η β)

variable {e : ZFSet.{u} → ZFSet.{u} → ℕ} {α σ η τ β : ZFSet.{u}} {i q : ℕ} {C : Set ℕ}

theorem val_congr (h : ∀ k < len q, k ∈ bits q ↔ k ∈ C) (hk : Known (len q) e α σ β i) :
    Val (bits q) e α σ β i ↔ Val C e α σ β i := by
  unfold Val
  rcases hk with hk | hk | hk
  · simp [hk]
  · simp [hk]
  · rw [Finset.mem_coe, h _ hk]

theorem Same.val_iff (hs : Same q e α σ η τ β i) (h : ∀ k < len q, k ∈ bits q ↔ k ∈ C) :
    Val C e α σ β i ↔ Val C e η τ β i := by
  rcases hs with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · rw [← val_congr h h1, h3, val_congr h h2]
  · rw [not_or] at h1 h2
    simp [Val, h1, h2, h3]

/-- If the finite parts of two pairs which are fixed by the condition `p` agree, except where the
second pair has none, then some stronger condition forces the functions to agree on `α`. -/
theorem exists_same_of_parts (p : ℕ) (hinj : ∀ β ∈ α, ∀ γ ∈ α, e η β = e η γ → β = γ)
    (hfin : {β | β ∈ α ∧ e α β ≠ e η β}.Finite) (hσ : {x | x ∈ σ}.Finite)
    (h : ∀ β ∈ α, ((∀ i < 2, ∀ v < 2, Dec σ β i v ↔ Dec τ β i v) ∧
        (e α β < len p ∨ e η β < len p → e α β = e η β)) ∨
      ((∀ i < 2, ∀ v < 2, ¬ Dec τ β i v) ∧ len p ≤ e η β)) :
    ∃ q, Ext q p ∧ ∀ β ∈ α, ∀ i < 2, Same q e α σ η τ β i := by
  classical
  -- the finitely many places with an equation
  let J : Set (ZFSet.{u} × ℕ) := {x | x.1 ∈ α ∧ x.2 < 2 ∧ len p ≤ e η x.1 ∧
    ¬ (Dec τ x.1 x.2 1 ∨ Dec τ x.1 x.2 0) ∧
    (e α x.1 ≠ e η x.1 ∨ Dec σ x.1 x.2 1 ∨ Dec σ x.1 x.2 0)}
  have hdf (v : ℕ) : {x : ZFSet.{u} × ℕ | Dec σ x.1 x.2 v}.Finite :=
    Set.Finite.of_injOn (f := fun x ↦ ZFSet.pair x.1 (en (Nat.pair x.2 v))) (fun _ h ↦ h)
      (fun x _ y _ h ↦ by
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
        exact Prod.ext h1 (Nat.pair_eq_pair.mp (en_injective h2)).1) hσ
  have hJ : J.Finite := ((hfin.prod (Set.finite_lt_nat 2)).union ((hdf 1).union (hdf 0))).subset
    fun x ⟨h1, h2, _, _, h3⟩ ↦ h3.elim (fun h ↦ .inl ⟨⟨h1, h⟩, h2⟩) fun h ↦ .inr h
  let a (x : ZFSet.{u} × ℕ) : ℕ := 2 * e α x.1 + x.2
  let b (x : ZFSet.{u} × ℕ) : ℕ := 2 * e η x.1 + x.2
  let D (x : ZFSet.{u} × ℕ) : Prop := Dec σ x.1 x.2 1 ∨ Dec σ x.1 x.2 0
  obtain ⟨v, hv1, hv2, hv3⟩ := exists_solution (b := b) (n := len p) (fun k ↦ k ∈ bits p)
    (fun x ↦ Dec σ x.1 x.2 1) (hJ.toFinset.filter D) (hJ.toFinset.filter fun x ↦ ¬ D x) a
    (Finset.disjoint_filter_filter_not _ _ _).symm (fun x hx y hy h ↦ by
      have hx : x ∈ J := by
        simp only [Finset.coe_union, Set.mem_union, Finset.mem_coe, Finset.mem_filter,
          hJ.mem_toFinset] at hx
        exact hx.elim (·.1) (·.1)
      have hy : y ∈ J := by
        simp only [Finset.coe_union, Set.mem_union, Finset.mem_coe, Finset.mem_filter,
          hJ.mem_toFinset] at hy
        exact hy.elim (·.1) (·.1)
      have h : 2 * e η x.1 + x.2 = 2 * e η y.1 + y.2 := h
      have h1 := hx.2.1
      have h2 := hy.2.1
      exact Prod.ext (hinj _ hx.1 _ hy.1 (by omega)) (by omega)) fun x hx ↦ by
        have hx : x ∈ J := by
          simp only [Finset.mem_union, Finset.mem_filter, hJ.mem_toFinset] at hx
          exact hx.elim (·.1) (·.1)
        have h1 := hx.2.2.1
        change len p ≤ 2 * e η x.1 + x.2
        omega
  obtain ⟨m, hm⟩ : ∃ m, len p ≤ m ∧ ∀ x ∈ J, a x < m ∧ b x < m := by
    refine ⟨max (len p) (hJ.toFinset.sup (fun x ↦ max (a x) (b x)) + 1), le_max_left _ _,
      fun x hx ↦ ?_⟩
    have h1 := max_le_iff.mp (Finset.le_sup (f := fun x ↦ max (a x) (b x))
      (hJ.mem_toFinset.mpr hx))
    have h2 := le_max_right (len p) (hJ.toFinset.sup (fun x ↦ max (a x) (b x)) + 1)
    omega
  obtain ⟨q, hq, hql, hqv⟩ := exists_ext p hm.1 v
  have hqv (k : ℕ) (hk : k < m) : k ∈ bits q ↔ v k := by
    by_cases h : k < len p
    · exact (hq.2 k h).trans (hv1 k h).symm
    · exact hqv k (not_lt.mp h) hk
  refine ⟨q, hq, fun β hβ i hi ↦ ?_⟩
  have h2i {P : ℕ → Prop} (h : ∀ v < 2, P v) : P 1 ∧ P 0 := ⟨h 1 (by omega), h 0 (by omega)⟩
  by_cases hτ : Dec τ β i 1 ∨ Dec τ β i 0
  · -- both are decided in the same way
    rcases h β hβ with ⟨h1, -⟩ | ⟨h1, -⟩
    · obtain ⟨h1, h0⟩ := h2i (h1 i hi)
      refine .inl ⟨?_, ?_, ?_⟩
      · rw [← h1, ← h0] at hτ
        exact hτ.imp id .inl
      · exact hτ.imp id .inl
      · unfold Val
        rw [h1, h0]
        rcases hτ with hτ | hτ <;> simp [hτ]
    · obtain ⟨h1, h0⟩ := h2i (h1 i hi)
      exact (hτ.elim h1 h0).elim
  by_cases hs : e α β = e η β ∧ ¬ (Dec σ β i 1 ∨ Dec σ β i 0)
  · exact .inr ⟨hs.2, hτ, hs.1⟩
  have hJβ : (β, i) ∈ J := by
    have hor : e α β ≠ e η β ∨ Dec σ β i 1 ∨ Dec σ β i 0 := by tauto
    refine ⟨hβ, hi, ?_, hτ, hor⟩
    rcases h β hβ with ⟨h1, h2⟩ | ⟨-, h2⟩
    · obtain ⟨h1, h0⟩ := h2i (h1 i hi)
      rw [h1, h0] at hor
      by_contra! hlt
      exact hor.elim (fun h ↦ h (h2 (.inr hlt))) hτ
    · exact h2
  obtain ⟨ha, hb⟩ := hm.2 _ hJβ
  have ha' : 2 * e α β + i < m := ha
  have hb' : 2 * e η β + i < m := hb
  refine .inl ⟨.inr (.inr (hql ▸ ha')), .inr (.inr (hql ▸ hb')), ?_⟩
  rw [not_or] at hτ
  have hy : Val (bits q) e η τ β i ↔ v (2 * e η β + i) := by
    unfold Val
    simp only [hτ.1, hτ.2, false_or, not_false_eq_true, true_and]
    exact hqv _ hb'
  rw [hy]
  by_cases hD : Dec σ β i 1 ∨ Dec σ β i 0
  · refine Iff.trans ?_ (hv2 (β, i) (Finset.mem_filter.mpr ⟨hJ.mem_toFinset.mpr hJβ, hD⟩)).symm
    unfold Val
    refine ⟨fun h ↦ h.elim id fun h ↦ (hD.resolve_right h.1), .inl⟩
  · refine Iff.trans ?_ (hv3 (β, i) (Finset.mem_filter.mpr ⟨hJ.mem_toFinset.mpr hJβ, hD⟩)).symm
    rw [not_or] at hD
    unfold Val
    simp only [hD.1, hD.2, false_or, not_false_eq_true, true_and]
    exact hqv _ ha'

end TopologyByExample.Forcing.CohenTree
