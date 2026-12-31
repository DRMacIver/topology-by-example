/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Numbering
public import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Guessed functions for numbered conditions

Suppose that a table decides values in finite sets. For each condition of a sequence of numbered
conditions there is a function such that for each `m` the steps to conditions which decide the
values below `m` according to this function form a member of the family. This is an argument with a
finitely branching tree. The initial segments of the function are represented by conditions of the
sequence which decide them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H X E x y : ZFSet.{u}} {p : Set (Finset ℕ)}
  {o : Finset ℕ} {e : ℕ → Set (Finset ℕ)} {τ : ℕ → Finset ℕ} {k₀ m n i j k l : ℕ}

/-- If finitely many sets cover a member of the family, then one of them belongs to it. -/
theorem Merging.exists_of_finite (hH : Merging V H) {ι : Type*} {K : Set ι} (hK : K.Finite)
    {S : ι → Set (Finset ℕ)} (hS : ∀ i ∈ K, Real V (S i)) :
    ∀ B, Real V B → st B ∈ H → (∀ u ∈ B, ∃ i ∈ K, u ∈ S i) → ∃ i ∈ K, st (S i) ∈ H := by
  induction K, hK using Set.Finite.induction_on with
  | empty =>
    intro B _ hB h
    obtain rfl : B = ∅ := Set.eq_empty_of_forall_notMem fun u hu ↦ by simpa using h u hu
    exact (hH.proper hB).elim
  | @insert a K _ _ ih =>
    intro B hBr hB h
    have ha := hS a (Set.mem_insert _ _)
    have h1 : Real V (B ∩ S a) := STerm.real (T := B ∩ S a) (.inter (.const hBr) (.const ha))
    have h2 : Real V (B ∩ (S a)ᶜ) :=
      STerm.real (T := B ∩ (S a)ᶜ) (.inter (.const hBr) (.compl (.const ha)))
    rcases hH.split h1 h2 (by rwa [Set.inter_union_compl]) with h3 | h3
    · exact ⟨a, Set.mem_insert _ _, hH.up h3 ha Set.inter_subset_right⟩
    · obtain ⟨i, hi, h4⟩ := ih (fun i hi ↦ hS i (Set.mem_insert_of_mem _ hi)) _ h2 h3
        fun u hu ↦ by
          obtain ⟨i, hi, hui⟩ := h u hu.1
          rcases hi with rfl | hi
          exacts [(hu.2 hui).elim, ⟨i, hi, hui⟩]
      exact ⟨i, Set.mem_insert_of_mem _ hi, h4⟩

/-- The conditions `a` and `b` decide the same values below `m`. -/
def Agree (X E : ZFSet.{u}) (e : ℕ → Set (Finset ℕ)) (m a b : ℕ) : Prop :=
  ∀ i, i < m → ∃ x ∈ X, Val E i x (e a) ∧ Val E i x (e b)

/-- The steps from the condition `k` to conditions which decide the values below `M`, and agree with
the condition `j` below `m`. -/
def Agreeing (X E : ZFSet.{u}) (e : ℕ → Set (Finset ℕ)) (τ : ℕ → Finset ℕ) (M m k j : ℕ) :
    Set (Finset ℕ) :=
  {u | u ∈ Steps (e k) (τ k) ∧ ∃ k', e k' ⊆ e k ∧ τ k' = τ k ∪ u ∧ Agree X E e M k' k' ∧
    Agree X E e m j k'}

theorem Agree.mono (h : Agree X E e m i j) (hn : n ≤ m) : Agree X E e n i j :=
  fun a ha ↦ h a (ha.trans_le hn)

section

variable {hH : Merging V H} (hE : Table (poset hH) (st p) X E)
include hE

theorem Agree.trans (h : Agree X E e m i j) (h' : Agree X E e m j k) : Agree X E e m i k := by
  intro a ha
  obtain ⟨x, hx, h1, h2⟩ := h a ha
  obtain ⟨y, -, h3, h4⟩ := h' a ha
  obtain rfl := hE.uniq _ _ _ _ h2 h3
  exact ⟨x, hx, h1, h4⟩

theorem Agree.value (h : Agree X E e m i j) (hn : n < m) (hx : Val E n x (e i)) :
    Val E n x (e j) := by
  obtain ⟨y, -, h1, h2⟩ := h n hn
  obtain rfl := hE.uniq _ _ _ _ hx h1
  exact h2

variable (h : IsNumbering V H p e τ k₀)
include h

/-- Agreement of numbered conditions is definable. -/
theorem definable_agree {m a b : (ℕ → ZFSet.{u}) → ℕ} (hm : Term V m) (ha : Term V a)
    (hb : Term V b) : DefinablePred V (fun ρ ↦ Agree X E e (m ρ) (a ρ) (b ρ)) :=
  all_coded (.imp (Term.lt (.ofDef (.var 0)) hm.shift) (.bex' (.const hE.set) (.and
    (definable_val hE.mem (.ofDef (.var 1)) (.var 0) (h.app ha.shift.shift))
    (definable_val hE.mem (.ofDef (.var 1)) (.var 0) (h.app hb.shift.shift)))))

/-- The set of the steps to agreeing conditions is definable. -/
theorem sterm_agreeing {M m k j : (ℕ → ZFSet.{u}) → ℕ} (hM : Term V M) (hm : Term V m)
    (hk : Term V k) (hj : Term V j) :
    STerm V (fun ρ ↦ Agreeing X E e τ (M ρ) (m ρ) (k ρ) (j ρ)) := by
  have h0 : Term V (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  exact .and (Term.mem (.ofDef (.var 0)) (.steps (h.app hk.shift) (h.def_τ.app hk.shift)))
    (ex_coded (.and ((h.app h0).subset (h.app hk.shift.shift)) (.and
      ((h.def_τ.app h0).eq (.union (h.def_τ.app hk.shift.shift) (.ofDef (.var 1)))) (.and
        (definable_agree hE h hM.shift.shift h0 h0)
        (definable_agree hE h hm.shift.shift hj.shift.shift h0)))))

/-- **Guessed functions.** There is a function `J` of the model such that, for each `k`, the
conditions `J (k, m)` decide the initial segments of one function, and for each `m` the steps from
the condition `k` to conditions which decide this initial segment form a member of the family. -/
theorem exists_branch {F : ZFSet.{u}} (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hF : ∀ n, (slice F n).Finite)
    (hC : ∀ M k, st {u ∈ Steps (e k) (τ k) | ∃ k', e k' ⊆ e k ∧ τ k' = τ k ∪ u ∧
      ∀ i, i < M → ∃ x ∈ X, Val E i x (e k')} ∈ H) :
    ∃ J : ℕ × ℕ → ℕ, Fn V J ∧ (∀ k m, st (Agreeing X E e τ m m k (J (k, m))) ∈ H) ∧
      ∀ k m n, m ≤ n → Agree X E e m (J (k, m)) (J (k, n)) := by
  classical
  let Good (k m j : ℕ) : Prop := ∀ M, st (Agreeing X E e τ M m k j) ∈ H
  have hreal (M m k j : ℕ) : Real V (Agreeing X E e τ M m k j) :=
    STerm.real (T := Agreeing X E e τ M m k j)
      (sterm_agreeing hE h (.const M) (.const m) (.const k) (.const j))
  have hstart (k : ℕ) : Good k 0 0 := fun M ↦ by
    refine hH.up (hC M k) (hreal _ _ _ _) ?_
    rintro u ⟨hu, k', h1, h2, h3⟩
    exact ⟨hu, k', h1, h2, fun i hi ↦ (h3 i hi).imp fun x hx ↦ ⟨hx.1, hx.2, hx.2⟩,
      fun i hi ↦ absurd hi (Nat.not_lt_zero i)⟩
  have hstep (k m j : ℕ) (hg : Good k m j) : ∃ j', Agree X E e m j j' ∧ Good k (m + 1) j' := by
    -- the steps deciding the next value as `x`
    let S (M : ℕ) (x : ZFSet.{u}) : Set (Finset ℕ) := {u | u ∈ Steps (e k) (τ k) ∧ ∃ k',
      e k' ⊆ e k ∧ τ k' = τ k ∪ u ∧ Agree X E e M k' k' ∧ Agree X E e m j k' ∧ Val E m x (e k')}
    have hS (M : ℕ) {x : ZFSet.{u}} (hx : x ∈ X) : Real V (S M x) := by
      refine STerm.real (T := S M x) ?_
      have h0 : Term V (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
      exact .and (Term.mem (.ofDef (.var 0)) (.steps (.const (h.real k)) (.const (τ k))))
        (ex_coded (.and ((h.app h0).subset (.const (h.real k))) (.and
          ((h.def_τ.app h0).eq (.union (.const (τ k)) (.ofDef (.var 1)))) (.and
            (definable_agree hE h (.const M) h0 h0) (.and
              (definable_agree hE h (.const m) (.const j) h0)
              (definable_val hE.mem (.const m) (.const (trans hE.set hx)) (h.app h0)))))))
    let K : Set ZFSet.{u} := {x | x ∈ slice F m ∧ x ∈ X}
    have hK : K.Finite := (hF m).subset fun _ h ↦ h.1
    have hex (M : ℕ) (hM : m < M) : ∃ x ∈ K, st (S M x) ∈ H := by
      refine hH.exists_of_finite hK (fun x hx ↦ hS M hx.2) _ (hreal M m k j) (hg M) ?_
      rintro u ⟨hu, k', h1, h2, h3, h4⟩
      obtain ⟨x, hx, hv, -⟩ := h3 m hM
      exact ⟨x, ⟨hEF _ _ hv, hx⟩, hu, k', h1, h2, h3, h4, hv⟩
    have hanti {M M' : ℕ} (hM : M ≤ M') {x : ZFSet.{u}} (hx : x ∈ X) (h' : st (S M' x) ∈ H) :
        st (S M x) ∈ H := hH.up h' (hS M hx) fun u ⟨hu, k', h1, h2, h3, h4⟩ ↦
      ⟨hu, k', h1, h2, h3.mono hM, h4⟩
    obtain ⟨x, hxK, hx⟩ : ∃ x ∈ K, ∀ M, st (S M x) ∈ H := by
      by_contra hcon
      push Not at hcon
      choose! M hM using hcon
      obtain ⟨x, hx, h'⟩ := hex (m + 1 + hK.toFinset.sup M) (by omega)
      exact hM x hx (hanti ((Finset.le_sup (f := M) (hK.mem_toFinset.mpr hx)).trans
        (Nat.le_add_left _ _)) hx.2 h')
    obtain ⟨u, -, j', -, -, -, h4, h5⟩ := hH.exists_mem (hx 0)
    refine ⟨j', h4, fun M ↦ hH.up (hx M) (hreal _ _ _ _) ?_⟩
    rintro u ⟨hu, k', h1, h2, h3, h6, h7⟩
    refine ⟨hu, k', h1, h2, h3, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨y, hy, h8, h9⟩ := h6 i hi
      exact ⟨y, hy, h4.value hE hi h8, h9⟩
    · exact ⟨x, hxK.2, h5, h7⟩
  -- the recursion
  have hun {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ (t ρ).unpair) := ht.unpair
  have hGood {k m j : (ℕ → ZFSet.{u}) → ℕ} (hk : Term V k) (hm : Term V m) (hj : Term V j) :
      DefinablePred V (fun ρ ↦ Good (k ρ) (m ρ) (j ρ)) :=
    all_coded (STerm.memFam (sterm_agreeing hE h (.ofDef (.var 0)) hm.shift hk.shift hj.shift)
      hH.mem)
  obtain ⟨g, hg, hgs⟩ := exists_fn (N := V) (Q := fun n j' ↦
      Good n.unpair.1.unpair.1 n.unpair.1.unpair.2 n.unpair.2 →
        Agree X E e n.unpair.1.unpair.2 n.unpair.2 j' ∧
          Good n.unpair.1.unpair.1 (n.unpair.1.unpair.2 + 1) j') (by
    have h1 : Term V (fun ρ ↦ (de ℕ (ρ 0)).unpair) := hun (.ofDef (.var 0))
    have h2 := hun h1.fst
    exact .imp (hGood h2.fst h2.snd h1.snd) (.and
      (definable_agree hE h h2.snd h1.snd (.ofDef (.var 1)))
      (hGood h2.fst h2.snd.succ (.ofDef (.var 1))))) fun n ↦ by
    by_cases hc : Good n.unpair.1.unpair.1 n.unpair.1.unpair.2 n.unpair.2
    · obtain ⟨j', hj⟩ := hstep _ _ _ hc
      exact ⟨j', fun _ ↦ hj⟩
    · exact ⟨0, fun h ↦ (hc h).elim⟩
  let J (z : ℕ × ℕ) : ℕ := Nat.rec 0 (fun m j ↦ g (Nat.pair (Nat.pair z.1 m) j)) z.2
  have hJ : Fn V J := by
    have h1 : Term V (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact Term.natRec (s := fun m j ρ ↦ g (Nat.pair (Nat.pair (de (ℕ × ℕ) (ρ 0)).1 m) j))
      (.const 0) (hg.app (.natPair (.natPair h1.fst.shift.shift (.ofDef (.var 0)))
        (.ofDef (.var 1)))) h1.snd
  have hJg (k m : ℕ) : Good k m (J (k, m)) := by
    induction m with
    | zero => exact hstart k
    | succ m ih =>
      have := hgs (Nat.pair (Nat.pair k m) (J (k, m)))
      simp only [Nat.unpair_pair] at this
      exact (this ih).2
  have hJs (k m : ℕ) : Agree X E e m (J (k, m)) (J (k, m + 1)) := by
    have := hgs (Nat.pair (Nat.pair k m) (J (k, m)))
    simp only [Nat.unpair_pair] at this
    exact (this (hJg k m)).1
  refine ⟨J, hJ, fun k m ↦ hJg k m m, fun k m n hmn ↦ ?_⟩
  induction n, hmn using Nat.le_induction with
  | base =>
    obtain ⟨u, -, k', -, -, h3, h4⟩ := hH.exists_mem (hJg k m m)
    exact fun i hi ↦ (h4 i hi).imp fun x hx ↦ ⟨hx.1, hx.2.1, hx.2.1⟩
  | succ n hmn ih => exact ih.trans hE ((hJs k n).mono hmn)

end

end TopologyByExample.Forcing.MergeTree
