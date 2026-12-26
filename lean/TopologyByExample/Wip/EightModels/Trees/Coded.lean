/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Systems
public import TopologyByExample.Wip.EightModels.Ground.Tests
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Systems of requests in a transitive model

Let `U` be a set of reals in a transitive model `N`. A system of requests with parameters from `U`
is coded by a Borel set of codes of tuples, so it is a set of the model. The relations between
systems which are used in the construction of an ultrafilter (one system extends another one, a
system decides a family, a system contains a list for an array) are definable over the model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels PartitionTight RandomGuess Encodable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U B A S : ZFSet.{u}}

/-- The family of subsets of `ω` which is coded by a set of codes of tuples. -/
@[expose] def rel (U B : ZFSet.{u}) (l : List (Pt U)) (p : ℕ × ℕ) : Prop :=
  natSet (code l (Nat.pair p.1 p.2)) ∈ B

theorem bor_rel (hB : B ∈ borelIn N (tspace U)) : Bor (Tests N U) (rel U B) :=
  ⟨B, hB, fun l n ↦ by simp [rel]⟩

theorem exists_rel {R : List (Pt U) → ℕ × ℕ → Prop} (hR : Bor (Tests N U) R) :
    ∃ B ∈ borelIn N (tspace U), rel U B = R := by
  obtain ⟨B, hB, h⟩ := hR
  refine ⟨B, hB, funext fun l ↦ funext fun p ↦ propext ((h _ _).trans ?_)⟩
  simp

theorem forall_tspace {P : ZFSet.{u} → Prop} :
    (∀ z ∈ tspace U, P z) ↔ ∀ (l : List (Pt U)) (n : ℕ), P (natSet (code l n)) := by
  refine ⟨fun h l n ↦ h _ (code_mem_tspace l n), fun h z hz ↦ ?_⟩
  obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hz
  exact h l n

theorem exists_tspace {P : ZFSet.{u} → Prop} :
    (∃ z ∈ tspace U, P z) ↔ ∃ (l : List (Pt U)) (n : ℕ), P (natSet (code l n)) := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨l, n, h⟩
  · exact fun ⟨l, n, h⟩ ↦ ⟨_, code_mem_tspace l n, h⟩

theorem forall_omega {P : ZFSet.{u} → Prop} :
    (∀ z ∈ ZFSet.omega.{u}, P z) ↔ ∀ n : ℕ, P (zfNat n) := by
  refine ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h z hz ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
  exact h n

theorem exists_omega {P : ZFSet.{u} → Prop} :
    (∃ z ∈ ZFSet.omega.{u}, P z) ↔ ∃ n : ℕ, P (zfNat n) := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨n, h⟩
  · exact fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩

/-- The codes of the same tuple with another number. -/
theorem exists_change (hU : IsSpace N U) {f : ℕ × ℕ → ℕ} (hf : Primrec f) :
    ∃ J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 N J ∧
      ∀ (l l' : List (Pt U)) (n n' k : ℕ), J (natSet (code l n)) (natSet (code l' n')) (zfNat k) ↔
        l' = l ∧ n' = f (n, k) := by
  obtain ⟨J, hJ, hJ'⟩ := exists_definable3 (N := N) (R := fun z w m ↦ (∀ k, 1 ≤ k.unpair.1 →
    (k ∈ w ↔ k ∈ z)) ∧ ∀ q : ℕ × ℕ, Nat.pair 0 (Nat.pair q.1 q.2) ∈ z →
      ∀ a, Nat.pair 0 a ∈ w ↔ a = Nat.pair q.1 (f (q.2, m))) (by
    uarith [Primrec₂.natPair, Primrec.unpair, hf])
  refine ⟨J, hJ, fun l l' n n' k ↦ (hJ' _ (hU.code_real l n) _ (hU.code_real l' n') k).trans ?_⟩
  constructor
  · rintro ⟨h₁, h₂⟩
    exact code_injective (eq_code (h₂ (l.length, n) (by simp))
      fun i a ↦ (h₁ _ (by simp)).trans (by simp))
  · rintro ⟨rfl, rfl⟩
    refine ⟨fun a ha ↦ ?_, fun q hq a ↦ ?_⟩
    · rw [← Nat.pair_unpair a]
      obtain ⟨i, hi⟩ : ∃ i, a.unpair.1 = i + 1 := ⟨a.unpair.1 - 1, by omega⟩
      rw [hi]
      simp
    · simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
      simp [hq.1, hq.2]

/-- The length of the tuple is at most a given number. -/
theorem exists_length (hU : IsSpace N U) : ∃ L : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N L ∧
    ∀ (l : List (Pt U)) (n k : ℕ), L (natSet (code l n)) (zfNat k) ↔ l.length ≤ k := by
  obtain ⟨L, hL, hL'⟩ := exists_definable3 (N := N) (R := fun z _ k ↦ ∃ q : ℕ × ℕ,
    Nat.pair 0 (Nat.pair q.1 q.2) ∈ z ∧ q.1 ≤ k) (by uarith [Primrec₂.natPair])
  refine ⟨fun z k ↦ L z z k, by zfdef [hL], fun l n k ↦
    (hL' _ (hU.code_real l n) _ (hU.code_real l n) k).trans
      ⟨?_, fun h ↦ ⟨(l.length, n), by simp, h⟩⟩⟩
  rintro ⟨q, h, h'⟩
  simp only [pair_zero_mem_code, Nat.pair_eq_pair] at h
  exact h.1 ▸ h'

/-- The members of the sets of a coded system. -/
theorem exists_in (hU : IsSpace N U) : ∃ I : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    Definable3 N I ∧ ∀ B ⊆ tspace U, ∀ (l : List (Pt U)) (n k : ℕ),
      I B (natSet (code l n)) (zfNat k) ↔ rel U B l (n, k) := by
  obtain ⟨J, hJ, hJ'⟩ := exists_change hU (f := fun p ↦ Nat.pair p.1 p.2)
    (Primrec₂.natPair.comp .fst .snd)
  refine ⟨fun B z k ↦ ∃ w ∈ B, J z w k, by zfdef [hJ], fun B hB l n k ↦ ⟨?_, fun h ↦
    ⟨_, h, (hJ' _ _ _ _ _).mpr ⟨rfl, rfl⟩⟩⟩⟩
  rintro ⟨w, hw, h⟩
  obtain ⟨-, l', n', rfl⟩ := ZFSet.mem_sep.mp (hB hw)
  obtain ⟨rfl, rfl⟩ := (hJ' _ _ _ _ _).mp h
  exact hw

/-- Being directed is definable. -/
theorem exists_coded_dir (hU : IsSpace N U) : ∃ P : ZFSet.{u} → Prop, Definable1 N P ∧
    ∀ B ⊆ tspace U, P B ↔ Dir (rel U B) := by
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  have hY := hU.tspace.mem
  have hω := omega_mem (M := N)
  refine ⟨fun B ↦ (∀ z ∈ tspace U, ∃ k ∈ ZFSet.omega.{u}, I B z k) ∧ ∀ z ∈ tspace U,
    ∀ z' ∈ tspace U, ∃ w ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B w k → I B z k ∧ I B z' k,
    by zfdef [hI], fun B hB ↦ ?_⟩
  simp only [forall_tspace, exists_tspace, forall_omega, exists_omega, hI' B hB, Dir]

/-- Extension is definable. -/
theorem exists_coded_ext (hU : IsSpace N U) : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N P ∧
    ∀ B ⊆ tspace U, ∀ A ⊆ tspace U, P B A ↔ Ext (rel U B) (rel U A) := by
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  have hY := hU.tspace.mem
  have hω := omega_mem (M := N)
  refine ⟨fun B A ↦ ∀ z ∈ tspace U, ∃ w ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B w k → I A z k,
    by zfdef [hI], fun B hB A hA ↦ ?_⟩
  simp only [forall_tspace, exists_tspace, forall_omega, hI' B hB, hI' A hA, Ext]

/-- The decision of the sets with parameters of bounded length is definable. -/
theorem exists_coded_dec (hU : IsSpace N U) : ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    Definable3 N P ∧ ∀ B ⊆ tspace U, ∀ A ⊆ tspace U, ∀ m : ℕ, P B A (zfNat m) ↔
      ∀ l : List (Pt U), l.length ≤ m → ∀ n, Frc (rel U B) (rel U A) l n ∨
        Frc (rel U B) (fun l p ↦ ¬ rel U A l p) l n := by
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  obtain ⟨L, hL, hL'⟩ := exists_length hU
  have hY := hU.tspace.mem
  have hω := omega_mem (M := N)
  refine ⟨fun B A m ↦ ∀ z ∈ tspace U, L z m →
    (∃ w ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B w k → I A z k) ∨
      ∃ w ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B w k → ¬ I A z k, by zfdef [hI, hL],
    fun B hB A hA m ↦ ?_⟩
  simp only [forall_tspace, exists_tspace, forall_omega, hI' B hB, hI' A hA, hL', Frc]
  exact forall_congr' fun _ ↦ forall_comm

/-- The array with the graph `A` is bounded by `b`. -/
@[expose] def Arr {X : Type*} (A : List X → ℕ × ℕ → Prop) (b : ℕ → ℕ) : Prop :=
  (∀ l j k, ∃! e, A l (Nat.pair j e, k)) ∧ ∀ l j e k, A l (Nat.pair j e, k) → e < b j

/-- The system contains, for all parameters, the set on which every value of the array with the
graph `A` is forced or belongs to the list `S`. -/
@[expose] def Lst {X : Type*} (R A : List X → ℕ × ℕ → Prop) (S : ℕ → ℕ → Prop) : Prop :=
  ∀ l, ∃ l' n', ∀ k, R l' (n', k) → ∀ j e, A l (Nat.pair j e, k) →
    Frc R A l (Nat.pair j e) ∨ S j e

/-- Being a bounded array is definable. -/
theorem exists_coded_arr (hU : IsSpace N U) {b : ℕ → ℕ → ℕ} (hb : Primrec₂ b) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N P ∧
      ∀ A ⊆ tspace U, ∀ i : ℕ, P A (zfNat i) ↔ Arr (rel U A) (b i) := by
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  obtain ⟨J, hJ, hJ'⟩ := exists_change hU (f := fun p ↦ Nat.pair p.1 p.2)
    (Primrec₂.natPair.comp .fst .snd)
  obtain ⟨K, hK, hK'⟩ := exists_change hU (f := fun p ↦ p.2) .snd
  obtain ⟨φ, hφ, hφ'⟩ := CreatureQSet.exists_graph_of_primrec (V := N) hb
  have hY := hU.tspace.mem
  have hω := omega_mem (M := N)
  let E (A z k e : ZFSet.{u}) : Prop := ∃ w ∈ tspace U, J z w e ∧ I A w k
  have hE (A) (hA : A ⊆ tspace U) (l : List (Pt U)) (j k e : ℕ) :
      E A (natSet (code l j)) (zfNat k) (zfNat e) ↔ rel U A l (Nat.pair j e, k) := by
    simp only [E, exists_tspace, hJ', hI' A hA]
    exact ⟨fun ⟨_, _, ⟨h, h'⟩, h''⟩ ↦ h ▸ h' ▸ h'', fun h ↦ ⟨_, _, ⟨rfl, rfl⟩, h⟩⟩
  refine ⟨fun A i ↦ (∀ z ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u}, E A z k e ∧
    ∀ e' ∈ ZFSet.omega.{u}, E A z k e' → e' = e) ∧ ∀ z ∈ tspace U, ∀ j ∈ ZFSet.omega.{u},
      ∀ e ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, K z z j → E A z k e →
        ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i j) c ∈ φ ∧ e ∈ c,
    by unfold E; zfdef [hI, hJ, hK], fun A hA i ↦ ?_⟩
  simp only [forall_tspace, forall_omega, exists_omega, hE A hA, hK', hφ', Arr, ExistsUnique,
    true_and, exists_eq_left, zfNat_mem_iff, zfNat_injective.eq_iff]
  exact and_congr_right fun _ ↦ ⟨fun h l j e k h' ↦ h l j j e k rfl h',
    fun h l n j e k hn h' ↦ hn ▸ h l n e k h'⟩

/-- The existence of a list is definable. -/
theorem exists_coded_lst (hU : IsSpace N U) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 N P ∧
      ∀ B ⊆ tspace U, ∀ A ⊆ tspace U, ∀ S, P B A S ↔
        Lst (rel U B) (rel U A) fun j e ↦ ZFSet.pair (zfNat j) (zfNat e) ∈ S := by
  obtain ⟨I, hI, hI'⟩ := exists_in hU
  obtain ⟨J, hJ, hJ'⟩ := exists_change hU (f := fun p ↦ Nat.pair p.1 p.2)
    (Primrec₂.natPair.comp .fst .snd)
  obtain ⟨K, hK, hK'⟩ := exists_change hU (f := fun p ↦ p.2) .snd
  have hY := hU.tspace.mem
  have hω := omega_mem (M := N)
  let F (B A w : ZFSet.{u}) : Prop := ∃ v ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B v k → I A w k
  have hF : Definable3 N F := by unfold F; zfdef [hI]
  have hF' (B) (hB : B ⊆ tspace U) (A) (hA : A ⊆ tspace U) (l : List (Pt U)) (n : ℕ) :
      F B A (natSet (code l n)) ↔ Frc (rel U B) (rel U A) l n := by
    simp only [F, exists_tspace, forall_omega, hI' B hB, hI' A hA, Frc]
  refine ⟨fun B A S ↦ ∀ z ∈ tspace U, ∃ v ∈ tspace U, ∀ k ∈ ZFSet.omega.{u}, I B v k →
    ∀ j ∈ ZFSet.omega.{u}, ∀ e ∈ ZFSet.omega.{u}, ∀ y ∈ tspace U, ∀ w ∈ tspace U,
      K z y j → J y w e → I A w k → F B A w ∨ ZFSet.pair j e ∈ S,
    by zfdef [hI, hJ, hK, hF], fun B hB A hA S ↦ ?_⟩
  simp only [forall_tspace, exists_tspace, forall_omega, hI' B hB, hI' A hA, hF' B hB A hA, hK',
    hJ', Lst]
  constructor
  · intro h l
    obtain ⟨l', n', h⟩ := h l 0
    exact ⟨l', n', fun k hk j e ↦ h k hk j e l j l _ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩⟩
  · intro h l _
    obtain ⟨l', n', h⟩ := h l
    refine ⟨l', n', fun k hk j e l₁ n₁ l₂ n₂ h₁ h₂ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := h₁
    obtain ⟨rfl, rfl⟩ := h₂
    exact h k hk _ e

end TopologyByExample.EightModels.Trees
