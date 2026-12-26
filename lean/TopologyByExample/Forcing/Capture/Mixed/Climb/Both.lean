/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Steps

/-!
# A cofinal sequence of model cuts with internal graph

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}

/-- Choose cuts tending to the bound while the sequence of models
strictly increases and passes every member. -/
theorem climb_both (ht : IsChain V θ T) (hi : i ∈ V) (ho : i.IsOrdinal) (hl : Limit i)
    (hne : ∃ K, K ∈ T) (hn : ∀ K ∈ T, ∃ N ∈ T, K ∈ N)
    (ha : ∀ K ∈ T, a ∈ K) (hai : a ∈ i) :
    ∃ s : Climb V θ T i a, ∀ K ∈ T, ∃ n, K ∈ s.ν (n + 1) := by
  let I := ZFSet.sUnion T ∩ i
  have hu := sUnion_mem ht.mem
  have hu' := isCountableIn_sUnion_of_isCountableIn ht.mem ht.countable
    fun K hk ↦ (ht.model K hk).elem.2.1
  have hm : I ∈ V := inter_mem hu hi
  have hc := isCountableIn_of_subset hm hu (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hu'
  obtain ⟨K, hk, hmin⟩ := ht.exists_least hne
  have ha' : a ∈ I := ZFSet.mem_inter.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hk, ha K hk⟩, hai⟩
  let R (w x y : ZFSet.{u}) :=
    ∃ j ∈ I, ∃ k ∈ I, ∃ l ∈ I, ∃ A ∈ T, ∃ B ∈ T, ∃ C ∈ T,
      w = ZFSet.pair j A ∧ x = ZFSet.pair k B ∧ y = ZFSet.pair l C ∧
      j ∈ l ∧ k ∈ l ∧ A ∈ C ∧ B ∈ C ∧ l ∈ C
  have hd : Definable3 V R := by
    have := ht.mem
    unfold R
    zfdef
  have hp := prod_mem hm ht.mem
  have hx := ZFSet.pair_mem_prod.mpr ⟨ha', hk⟩
  obtain ⟨F, hf, r, v, he, hv, h0, hs, hh⟩ := NoNewReals.exists_graph_run hp hx hp
    (isCountableIn_prod hm ht.mem hc ht.countable) hx hd fun w hw x hx ↦ by
      obtain ⟨j, hj, A, hA, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨k, hk, B, hB, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨l, hl', C, hC, hu⟩ := pass_both ht ho hl hn hj hk hA hB
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl', hC⟩, _, hj, _, hk, _, hl', _, hA, _,
        hB, _, hC, rfl, rfl, rfl, hu⟩
  have hpair (n) : ∃ j N, j ∈ I ∧ N ∈ T ∧ r n = ZFSet.pair j N := by
    obtain ⟨j, hj, N, hN, hr⟩ := ZFSet.mem_prod.mp (hv n)
    exact ⟨_, _, hj, hN, hr⟩
  choose η ν hη hν hr using hpair
  have hrun : Series V fun n ↦ ZFSet.pair (η n) (ν n) := by
    rw [← funext hr]
    exact ⟨_, hf, he⟩
  obtain ⟨hsη, hsν⟩ := hrun.split hm ht.mem hη hν
  obtain ⟨heη, heν⟩ := ZFSet.pair_inj.mp ((hr 0).symm.trans h0)
  have hstep (n) : η n ∈ η (n+1) ∧ ν n ∈ ν (n+1) ∧ η (n+1) ∈ ν (n+1) := by
    obtain ⟨_, -, _, -, _, -, _, -, _, -, _, -, -, hx, hy, -, h₁, -, h₂, h₃⟩ := hs n
    rw [hr] at hx hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    exact ⟨h₁, h₂, h₃⟩
  have hco (j) (hj : j ∈ I) (N) (hN : N ∈ T) :
      ∃ n, j ∈ η (n+1) ∧ N ∈ ν (n+1) := by
    obtain ⟨n, -, hn⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨hj, hN⟩) 0
    obtain ⟨_, -, _, -, _, -, _, -, _, -, _, -, hw, -, hy, h₁, -, h₂, -⟩ := hs n
    rw [hn] at hw
    rw [hr] at hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    exact ⟨_, h₁, h₂⟩
  have hη' : Ladder V (ceiling T i) η := by
    refine ⟨hsη, fun n ↦ ZFSet.mem_sUnion.mpr ⟨_, hη (n+1), (hstep n).1⟩,
      fun n ↦ (hstep n).1, fun j hj ↦ ?_⟩
    obtain ⟨k, hk', hjk⟩ := ZFSet.mem_sUnion.mp hj
    obtain ⟨n, hkn, -⟩ := hco _ hk' _ hk
    exact ⟨n+1, (ho.mem (ZFSet.mem_inter.mp (hη _)).2).mem_trans hjk hkn⟩
  refine ⟨⟨ht, ho, hl, η, ν, hη', hsν, heη, heν.symm ▸ hmin, hν,
    fun n ↦ Or.inr (hstep n).2.1, ?_⟩, fun N hN ↦ ?_⟩
  · rintro (_ | n)
    · rw [heη]; exact ha _ (hν _)
    exact (hstep n).2.2
  obtain ⟨n, -, hn⟩ := hco _ ha' _ hN
  exact ⟨n, hn⟩

end TopologyByExample.Forcing.CaptureMixed
