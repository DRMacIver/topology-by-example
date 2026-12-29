/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Search.Coding
import TopologyByExample.Forcing.Model.Run
import TopologyByExample.Forcing.Model.Elements

/-!
# Scheduling additional tasks during a search

Given countably many requirements on output tables, suppose each requirement can be
secured at any step by a suitable choice of successor state. There is a run securing
them all. The construction takes place inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B a b v w : ZFSet.{u}}

/-- A schedule visiting every task arbitrarily late. -/
structure Schedule (V : Set ZFSet.{u}) [TransitiveModel V] (A v : ZFSet.{u}) : Prop where
  mem : v ∈ V
  func : ZFSet.IsFunc ZFSet.omega A v
  late : ∀ w ∈ A, ∀ N : ℕ, ∃ n > N, apply v (zfNat n) = w

theorem exists_schedule (ha : A ∈ V) (hc : IsCountableIn V A) (hx : a ∈ A) :
    ∃ v, Schedule V A v := by
  have hd : Definable3 V fun w _ y ↦ w = y := by zfdef
  obtain ⟨v, hv, hf, r, w, he, _, _, hs, ht⟩ :=
    exists_run_with_graph ha hx ha hc hx hd (fun x h _ _ ↦ ⟨x, h, rfl⟩)
  refine ⟨v, hv, hf, fun x h N ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := ht x h N
  refine ⟨n + 1, Nat.lt_succ_of_lt hn, ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) ((he _).mpr ⟨n + 1, rfl⟩),
    ← hs n, hn']

namespace Search

variable (D : Search V) {Q R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Any legal run visiting a prescribed state has a given output property. -/
def Secures (a x : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∀ f, D.Run f → ∀ n ∈ ZFSet.omega, apply f n = x → P (D.table a f)

/-- The transition is always possible. -/
def Total : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ x ∈ D.states, ∃ y ∈ D.states, D.next n x y

/-- Any task can be secured at any step. -/
def CanMeet (a A : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ q ∈ A, ∀ n ∈ ZFSet.omega, ∀ x ∈ D.states,
    ∃ y ∈ D.states, D.next n x y ∧ D.Secures a y (Q q)

private theorem def_secures (ha : a ∈ V) (hq : Definable2 V Q) :
    Definable2 V fun q x ↦ D.Secures a x (Q q) := by
  have hv := D.mem
  have hs := trans hv D.first
  have ht := triples_mem ha
  have hd : Definable2 V fun q x ↦ ∀ f ∈ funsIn V ZFSet.omega D.states,
      apply f ∅ = D.start → (∀ n ∈ ZFSet.omega, D.next n (apply f n) (apply f (insert n n))) →
      ∀ n ∈ ZFSet.omega, apply f n = x → Q q (D.table a f) := by
    unfold table
    zfdef [D.step, D.bits, hq]
  refine hd.of_iff fun ρ _ ↦ ⟨fun h f hf ↦ ?_, fun h f hf hs' hn ↦ ?_⟩
  · exact h f ((mem_funsIn omega_mem hv).mpr ⟨hf.mem, hf.func⟩) hf.first hf.step
  · obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem hv).mp hf
    exact h f ⟨hf, hff, hs', hn⟩

variable {D}

theorem CanMeet.run (h : D.CanMeet a A Q) (ht : D.Total) (ha : a ∈ V) (hA : A ∈ V)
    (hc : IsCountableIn V A) (hq : Definable2 V Q) :
    ∃ f, D.Run f ∧ ∀ q ∈ A, Q q (D.table a f) := by
  have h0 := empty_mem V
  obtain ⟨v, hv⟩ := exists_schedule (insert_mem h0 hA) (isCountableIn_insert h0 hA hc)
    (ZFSet.mem_insert _ _)
  let P n x y := D.next n x y ∧ (apply v n ∈ A → D.Secures a y (Q (apply v n)))
  have hm := hv.mem
  have hd : Definable3 V P := by
    unfold P
    zfdef [D.step, D.def_secures ha hq]
  obtain ⟨f, hf, hff, hfirst, hh⟩ := exists_sequence_of_definable D.mem D.first hd
    fun n hn x hx ↦ by
      by_cases hq' : apply v n ∈ A
      · obtain ⟨y, hy, hy', he⟩ := h _ hq' n hn x hx
        exact ⟨y, hy, hy', fun _ ↦ he⟩
      obtain ⟨y, hy, hy'⟩ := ht n hn x hx
      exact ⟨y, hy, hy', fun h ↦ (hq' h).elim⟩
  have hrun : D.Run f := ⟨hf, hff, hfirst, fun n hn ↦ (hh n hn).1⟩
  refine ⟨f, hrun, fun q hq ↦ ?_⟩
  obtain ⟨n, -, rfl⟩ := hv.late q (ZFSet.mem_insert_of_mem _ hq) 0
  exact (hh _ (zfNat_mem_omega n)).2 hq f hrun _ (ZFSet.omega_succ (zfNat_mem_omega n)) rfl

/-- Two lists of tasks, with different tests, can be met in the same run. -/
theorem CanMeet.both (h : D.CanMeet a A Q) (h' : D.CanMeet a B R) (ht : D.Total)
    (ha : a ∈ V) (hA : A ∈ V) (hc : IsCountableIn V A) (hB : B ∈ V)
    (hc' : IsCountableIn V B) (hq : Definable2 V Q) (hr : Definable2 V R) :
    ∃ f, D.Run f ∧ (∀ q ∈ A, Q q (D.table a f)) ∧ ∀ r ∈ B, R r (D.table a f) := by
  let U := ZFSet.prod {∅} A ∪ ZFSet.prod {zfNat 1} B
  let P q t := (fst q = ∅ → Q (snd q) t) ∧ (fst q ≠ ∅ → R (snd q) t)
  have h0 := empty_mem V
  have h1 := zfNat_mem (M := V) 1
  have hm := prod_mem (singleton_mem h0) hA
  have hn := prod_mem (singleton_mem h1) hB
  have hu : D.CanMeet a U P := by
    intro q hq n hn x hx
    rcases ZFSet.mem_union.mp hq with hq | hq
    · obtain ⟨z, hz, q, hqq, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain rfl := ZFSet.mem_singleton.mp hz
      obtain ⟨y, hy, hy', he⟩ := h q hqq n hn x hx
      exact ⟨y, hy, hy', by simpa [Secures, P] using he⟩
    · obtain ⟨z, hz, q, hqq, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain rfl := ZFSet.mem_singleton.mp hz
      obtain ⟨y, hy, hy', he⟩ := h' q hqq n hn x hx
      exact ⟨y, hy, hy', by simpa [Secures, P, zfNat_one_ne_empty] using he⟩
  have hd : Definable2 V P := by unfold P; zfdef [hq, hr]
  obtain ⟨f, hf, he⟩ := hu.run ht ha (union_mem hm hn)
    (isCountableIn_union hm hn
      (isCountableIn_prod (singleton_mem h0) hA (isCountableIn_singleton h0) hc)
      (isCountableIn_prod (singleton_mem h1) hB (isCountableIn_singleton h1) hc')) hd
  refine ⟨f, hf, fun q hq ↦ ?_, fun q hq ↦ ?_⟩
  · simpa [P] using he _ (ZFSet.mem_union.mpr
      (.inl (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hq⟩)))
  · simpa [P, zfNat_one_ne_empty] using he _ (ZFSet.mem_union.mpr
      (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hq⟩)))

end Search
end TopologyByExample.Forcing.SplittingLimit
