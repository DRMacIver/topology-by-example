/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Kernel
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable good sets of attempts

Every good set of attempts contains a countable good set through any given attempt. The countable
set belongs to the same model. Together with the kernel this turns a run outside the model into a
countable set of attempts inside it, in which every requirement can be met and every fresh entry
can be split below every attempt.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder

open Forcing Forcing.TransitiveModel

namespace Attempts

variable {V : Set ZFSet.{u}} [TransitiveModel V] (A : Attempts V)
  {K C S g W a b j σ : ZFSet.{u}}

/-- The second set contains an attempt meeting the given requirement below the given attempt. -/
def Meets (K i D : ZFSet.{u}) : Prop :=
  ∀ a ∈ K, ∀ n ∈ ZFSet.omega, i = ZFSet.pair a n → ∃ b ∈ D, A.Le b a ∧ A.Req n b

/-- The second set contains a splitting of the given entry below the given attempt. -/
def Splits (K i D : ZFSet.{u}) : Prop :=
  ∀ a ∈ K, ∀ j ∈ ZFSet.omega, i = ZFSet.pair a j → A.Fresh a j →
    ∃ b ∈ D, ∃ c ∈ D, A.Le b a ∧ A.Le c a ∧ A.Clash j b c

theorem def_meets (hK : K ∈ V) : Definable2 V (A.Meets K) := by
  have h := omega_mem (M := V)
  unfold Meets
  zfdef [A.def_le, A.def_req]

theorem def_splits (hK : K ∈ V) : Definable2 V (A.Splits K) := by
  have h := omega_mem (M := V)
  unfold Splits
  zfdef [A.def_le, A.def_fresh, A.def_clash]

/-- One countable set contains witnesses for all attempts in another one. -/
def Next (K C D : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.prod C ZFSet.omega, A.Meets K i D ∧ A.Splits K i D

theorem def_next (hK : K ∈ V) : Definable2 V (A.Next K) := by
  have h := omega_mem (M := V)
  unfold Next
  zfdef [A.def_meets hK, A.def_splits hK]

variable {A}

theorem Good.next (hK : K ∈ V) (hg : A.Good K) (hC : C ∈ V) (hs : C ⊆ K)
    (hc : IsCountableIn V C) :
    ∃ D ∈ V, D ⊆ K ∧ IsCountableIn V D ∧ A.Next K C D := by
  have hi := prod_mem hC (omega_mem (M := V))
  have hic := isCountableIn_prod hC omega_mem hc isCountableIn_omega
  obtain ⟨D, hD, hDK, hDc, h⟩ := CaptureTraces.witness_union hi hic hK (A.def_meets hK)
    fun i hi ↦ by
    obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.1 hi
    obtain ⟨b, hb, h, h'⟩ := (hg a (hs ha)).1 n hn
    have hbV := TransitiveModel.trans hK hb
    refine ⟨{b}, singleton_mem hbV, fun x hx ↦ ZFSet.mem_singleton.1 hx ▸ hb,
      isCountableIn_singleton hbV, fun a' _ n' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective he
    exact ⟨b, ZFSet.mem_singleton.2 rfl, h, h'⟩
  obtain ⟨E, hE, hEK, hEc, h'⟩ := CaptureTraces.witness_union hi hic hK (A.def_splits hK)
    fun i hi ↦ by
    obtain ⟨a, ha, j, hj, rfl⟩ := ZFSet.mem_prod.1 hi
    by_cases hf : A.Fresh a j
    · obtain ⟨b, hb, c, hc, h⟩ := (hg a (hs ha)).2 j hj hf
      have hbV := TransitiveModel.trans hK hb
      have hcV := TransitiveModel.trans hK hc
      refine ⟨insert b {c}, insert_mem hbV (singleton_mem hcV), fun x hx ↦ ?_,
        isCountableIn_insert hbV (singleton_mem hcV) (isCountableIn_singleton hcV),
        fun a' _ j' _ he _ ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
        exacts [hb, ZFSet.mem_singleton.1 hx ▸ hc]
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective he
      exact ⟨b, ZFSet.mem_insert_iff.2 (Or.inl rfl), c,
        ZFSet.mem_insert_iff.2 (Or.inr (ZFSet.mem_singleton.2 rfl)), h⟩
    refine ⟨∅, empty_mem V, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, isCountableIn_empty,
      fun a' _ j' _ he h ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective he
    exact (hf h).elim
  refine ⟨D ∪ E, union_mem hD hE, fun x hx ↦ (ZFSet.mem_union.1 hx).elim (@hDK x) (@hEK x),
    isCountableIn_union hD hE hDc hEc, fun i hi ↦
      ⟨fun a ha n hn he ↦ ?_, fun a ha j hj he hf ↦ ?_⟩⟩
  · obtain ⟨D', _, hD', h⟩ := h i hi
    obtain ⟨b, hb, h⟩ := h a ha n hn he
    exact ⟨b, ZFSet.mem_union.2 (Or.inl (hD' hb)), h⟩
  obtain ⟨E', _, hE', h⟩ := h' i hi
  obtain ⟨b, hb, c, hc, h⟩ := h a ha j hj he hf
  exact ⟨b, ZFSet.mem_union.2 (Or.inr (hE' hb)), c, ZFSet.mem_union.2 (Or.inr (hE' hc)), h⟩

/-- A good set of attempts contains a countable good set through any of its members. -/
theorem Good.thin (hK : K ∈ V) (hg : A.Good K) (hσ : σ ∈ K) :
    ∃ S ∈ V, S ⊆ K ∧ IsCountableIn V S ∧ σ ∈ S ∧ A.Good S := by
  have hσV := TransitiveModel.trans hK hσ
  have hY := cntSubsetsIn_mem (M := V) hK
  obtain ⟨f, hf, hff, h0, h⟩ := exists_sequence_of_definable hY
    ((mem_cntSubsetsIn hK).2 ⟨singleton_mem hσV, fun x hx ↦ ZFSet.mem_singleton.1 hx ▸ hσ,
      isCountableIn_singleton hσV⟩) (R := fun _ C D ↦ A.Next K C D) (by zfdef [A.def_next hK])
    fun _ _ C hC ↦ by
      obtain ⟨hC, hs, hc⟩ := (mem_cntSubsetsIn hK).1 hC
      obtain ⟨D, hD, hs, hc, h⟩ := hg.next hK hC hs hc
      exact ⟨D, (mem_cntSubsetsIn hK).2 ⟨hD, hs, hc⟩, h⟩
  have hv {D} (hd : D ∈ ran f) : D ∈ V ∧ D ⊆ K ∧ IsCountableIn V D := by
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hff).1 hd
    exact (mem_cntSubsetsIn hK).1 (apply_mem_codomain hff hi)
  have hS {x} : x ∈ ZFSet.sUnion (ran f) ↔ ∃ n ∈ ZFSet.omega, x ∈ apply f n := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨D, hD, hx⟩
      obtain ⟨n, hn, rfl⟩ := (CohenSymmetry.range_iff hff).1 hD
      exact ⟨n, hn, hx⟩
    rintro ⟨n, hn, hx⟩
    exact ⟨_, (CohenSymmetry.range_iff hff).2 ⟨n, hn, rfl⟩, hx⟩
  refine ⟨_, sUnion_mem (ran_mem hf), fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (isCountableIn_ran omega_mem isCountableIn_omega hf hff) fun D hD ↦ (hv hD).2.2,
    hS.2 ⟨∅, ZFSet.omega_zero, h0 ▸ ZFSet.mem_singleton.2 rfl⟩, fun a ha ↦ ?_⟩
  · obtain ⟨D, hD, hx⟩ := ZFSet.mem_sUnion.1 hx
    exact (hv hD).2.1 hx
  obtain ⟨n, hn, ha⟩ := hS.1 ha
  have hn' := ZFSet.omega_succ hn
  have haK := (hv ((CohenSymmetry.range_iff hff).2 ⟨n, hn, rfl⟩)).2.1 ha
  constructor
  · intro m hm
    obtain ⟨b, hb, h⟩ := (h n hn _ (ZFSet.pair_mem_prod.2 ⟨ha, hm⟩)).1 a haK m hm rfl
    exact ⟨b, hS.2 ⟨_, hn', hb⟩, h⟩
  intro j hj hfr
  obtain ⟨b, hb, c, hc, h⟩ := (h n hn _ (ZFSet.pair_mem_prod.2 ⟨ha, hj⟩)).2 a haK j hj rfl hfr
  exact ⟨b, hS.2 ⟨_, hn', hb⟩, c, hS.2 ⟨_, hn', hc⟩, h⟩

/-- **Reflection of runs.** Below every member of a run outside the model there is a countable
good set of attempts in the model. -/
theorem Run.countable {g : Set ZFSet.{u}} (hg : A.Run g) (hσ : σ ∈ g) :
    ∃ S ∈ V, S ⊆ A.T ∧ IsCountableIn V S ∧ σ ∈ S ∧ A.Good S := by
  obtain ⟨K, hK, hKT, hgK, h⟩ := hg.kernel
  obtain ⟨S, hS, hSK, hc, hσS, h⟩ := h.thin hK (hgK σ hσ)
  exact ⟨S, hS, fun _ hx ↦ hKT (hSK hx), hc, hσS, h⟩

end Attempts

assert_standard_axioms Attempts.Run.countable

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder
