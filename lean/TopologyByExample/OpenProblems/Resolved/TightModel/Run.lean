/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Fusion
public import TopologyByExample.OpenProblems.Resolved.TightModel.Stages

/-!
# Meeting requirements infinitely often

The internal run uses the dependent choice construction from TreePoset.
The membership formula for its limiting union follows CccIncidence.Run.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
  {W : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- An internal countable list of requirements. -/
structure Tasks (S : System V) (K h U W : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The index set is internal. -/
  mem : W ∈ V
  /-- Countably many tasks suffice. -/
  count : IsCountableIn V W
  /-- A starting index. -/
  start : ∃ i, i ∈ W
  /-- R i p a says that state (p,a) solves task i. -/
  formula : Definable3 V R
  /-- Each task is attainable from every state. -/
  advance : ∀ i ∈ W, ∀ p ∈ side S K, ∀ a ∈ U, both h p ⊆ a →
    ∃ q ∈ side S K, ∃ b ∈ U, both h q ⊆ b ∧ p ⊆ q ∧ b ⊆ a ∧ R i q b

namespace Frame

variable (B : Frame S θ K L h U)

/-- A state transition which solves the current task. -/
def nextState (S : System V) (K U : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (w s t : ZFSet.{u}) : Prop :=
  ∃ p ∈ side S K, ∃ a ∈ U, ∃ q ∈ side S K, ∃ b ∈ U,
    s = ZFSet.pair p a ∧ t = ZFSet.pair q b ∧ p ⊆ q ∧ b ⊆ a ∧ R w q b

include B

/-- Recover the union of both runs inside the ground model. -/
theorem entries {f : ZFSet.{u}} (hf : f ∈ V) (P A : ℕ → ZFSet.{u})
    (hp : ∀ n, P n ∈ side S K) (ha : ∀ n, A n ∈ U)
    (hr : ∀ x, x ∈ ran f ↔ ∃ n, x = ZFSet.pair (P n) (A n)) :
    ∃ z ∈ V, z ⊆ K ∪ L ∧ ∀ t, t ∈ z ↔ ∃ n, t ∈ both h (P n) := by
  have hs := B.side_mem
  have hu := B.mem
  have hl := B.iso.right.1
  have hh := B.iso.map_mem
  have hfr := ran_mem hf
  let D (t : ZFSet.{u}) := ∃ p ∈ side S K, ∃ a ∈ U,
    ZFSet.pair p a ∈ ran f ∧ (t ∈ p ∨ ∃ y ∈ L, ZFSet.pair p y ∈ h ∧ t ∈ y)
  have hd : Definable1 V D := by unfold D; zfdef
  refine ⟨_, sep_mem_of_definable hd (union_mem B.iso.left.1 hl), ZFSet.sep_subset, fun x ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p, -, a, -, he, hx⟩
    obtain ⟨n, hn⟩ := (hr _).mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hn
    refine ⟨n, ZFSet.mem_union.mpr (hx.imp_right ?_)⟩
    rintro ⟨y, -, hy, hxy⟩
    rwa [(B.iso.pair_mem_iff.mp hy).2]
  · rintro ⟨n, hn⟩
    have hk := (ZFSet.mem_inter.mp (hp n)).1
    refine ⟨B.within (hp n) hn, _, hp n, _, ha n, (hr _).mpr ⟨n, rfl⟩, ?_⟩
    exact (ZFSet.mem_union.mp hn).imp_right fun hx ↦
      ⟨_, B.iso.image hk, B.iso.pair_mem hk, hx⟩

/-- Run all tasks internally and recover the sequence of states externally. -/
theorem run (T : Tasks S K h U W R) (hp : p ∈ side S K) :
    ∃ (P A I : ℕ → ZFSet.{u}) (z : ZFSet.{u}), z ∈ V ∧ z ⊆ K ∪ L ∧
      (∀ x, x ∈ z ↔ ∃ n, x ∈ both h (P n)) ∧ P 0 = p ∧
      (∀ n, P n ∈ side S K) ∧ (∀ n, A n ∈ U) ∧ (∀ n, both h (P n) ⊆ A n) ∧
      (∀ n, P n ⊆ P (n + 1) ∧ A (n + 1) ⊆ A n ∧ R (I n) (P (n + 1)) (A (n + 1))) ∧
      ∀ i ∈ W, ∀ m, ∃ n > m, I n = i := by
  have hs := B.side_mem
  have hu := B.mem
  have hd : Definable3 V (nextState S K U R) := by
    unfold nextState
    zfdef [T.formula]
  have ht (i) (hi : i ∈ W) (s) (hs : s ∈ states S K L h U) :
      ∃ t ∈ states S K L h U, nextState S K U R i s t := by
    obtain ⟨p, hp, a, ha, rfl, hpa⟩ := B.unpack hs
    obtain ⟨q, hq, b, hb, hqb, h₁, h₂, hr⟩ := T.advance i hi p hp a ha hpa
    exact ⟨_, B.pack hq hb hqb, _, hp, _, ha, _, hq, _, hb, rfl, rfl, h₁, h₂, hr⟩
  obtain ⟨i, hi⟩ := T.start
  obtain ⟨f, hf, -, r, I, hr, hx, hz, hstep, hfreq⟩ := TreePoset.exists_run B.states_mem
    (B.pack hp B.top (B.within hp)) T.mem T.count hi hd ht
  choose P hp' A ha he hs' using fun n ↦ B.unpack (hx n)
  obtain ⟨z, hv, hk, hm⟩ := B.entries hf P A hp' ha fun x ↦ by simp only [hr, he]
  refine ⟨P, A, I, z, hv, hk, hm, (ZFSet.pair_inj.mp ((he 0).symm.trans hz)).1,
    hp', ha, hs', fun n ↦ ?_, hfreq⟩
  obtain ⟨p, -, a, -, q, -, b, -, h₀, h₁, h₂⟩ := hstep n
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₀.symm.trans (he n))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₁.symm.trans (he (n + 1)))
  exact h₂

end Frame

end TopologyByExample.Forcing.TreePromises
