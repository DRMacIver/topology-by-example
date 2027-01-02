/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Model.Elements

/-!
# Tails of internal subsequences

A subsequence is indexed by an infinite subset of the natural numbers. Tail conditions
can be pulled back along almost inclusion and combined over a finite list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {a b : ZFSet.{u}} {P Q : ZFSet.{u} → Prop}

/-- A property holds at every selected index beyond some natural number. -/
def OnTail (a : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ a, k ∈ n → P n

/-- A finite number of tail conditions hold together on a common tail. -/
theorem onTail_finite {P : ZFSet.{u} → ZFSet.{u} → Prop} (ha : a ⊆ ZFSet.omega)
    {S : Set ZFSet.{u}} (hS : S.Finite) (hp : ∀ i ∈ S, OnTail a (P i)) :
    OnTail a (fun n ↦ ∀ i ∈ S, P i n) := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert i S _ _ ih =>
    obtain ⟨k, hk, hki⟩ := hp i (Set.mem_insert _ _)
    obtain ⟨l, hl, hls⟩ := ih fun j hj ↦ hp j (Set.mem_insert_of_mem _ hj)
    obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
    refine ⟨m, hm, fun n hn hmn j hj ↦ ?_⟩
    obtain ⟨hkn, hln⟩ := hmkl n (ha hn) hmn
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · exact hki n hn hkn
    · exact hls n hn hln j hj

/-- A tail condition persists on an almost subset. -/
theorem OnTail.of_almostSubset (h : OnTail a P) (hs : AlmostSubset b a)
    (hb : b ⊆ ZFSet.omega) : OnTail b P := by
  obtain ⟨k, hk, he⟩ := h
  obtain ⟨l, hl, hs⟩ := hs
  obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  obtain ⟨hkn, hln⟩ := hmkl n (hb hn) hmn
  exact he n (hs n hn hln) hkn

/-- Two tail conditions hold on a common tail. -/
theorem OnTail.and (h : OnTail a P) (h' : OnTail a Q) (ha : a ⊆ ZFSet.omega) :
    OnTail a (fun n ↦ P n ∧ Q n) := by
  obtain ⟨k, hk, he⟩ := h
  obtain ⟨l, hl, he'⟩ := h'
  obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  obtain ⟨hkn, hln⟩ := hmkl n (ha hn) hmn
  exact ⟨he n hn hkn, he' n hn hln⟩

/-- On an infinite set there is an index satisfying any given tail condition. -/
theorem OnTail.exists (h : OnTail a P) (ha : IsInfiniteSubOmega a) : ∃ n ∈ a, P n := by
  obtain ⟨k, hk, he⟩ := h
  obtain ⟨n, hn, hkn⟩ := ha.2 k hk
  exact ⟨n, hn, he n hn hkn⟩

/-- Weaken a tail condition pointwise. -/
theorem OnTail.mono (h : OnTail a P) (hp : ∀ n ∈ a, P n → Q n) : OnTail a Q := by
  obtain ⟨k, hk, he⟩ := h
  exact ⟨k, hk, fun n hn hkn ↦ hp n hn (he n hn hkn)⟩

/-- Escape the image of any finite initial segment of indices. -/
theorem onTail_avoid {f g : ZFSet.{u} → ZFSet.{u}} (ha : a ⊆ ZFSet.omega)
    (hf : ∀ i ∈ ZFSet.omega, OnTail a (fun n ↦ g n ≠ f i))
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    OnTail a (fun n ↦ ∀ i ∈ ZFSet.omega, g n = f i → k ∈ i) := by
  have hs := ZFSet.omega_succ hk
  have hav := onTail_finite (P := fun i n ↦ g n ≠ f i) ha (finite_of_mem_omega hs)
    fun i hi ↦ hf i (isOrdinal_omega.isTransitive _ hs hi)
  refine hav.mono fun n _ h i hi e ↦ ?_
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hi) with
    hki | he | hik
  · exact hki
  · exact (h i (ZFSet.mem_insert_iff.mpr (.inl he.symm)) e).elim
  · exact (h i (ZFSet.mem_insert_of_mem _ hik) e).elim

/-- Transport a tail condition to the image under any function on the naturals. -/
theorem OnTail.image {e : ZFSet.{u} → ZFSet.{u}} (he : ∀ n ∈ ZFSet.omega, e n ∈ ZFSet.omega)
    (ha : a ⊆ ZFSet.omega) (hb : ∀ m ∈ b, ∃ n ∈ a, e n = m)
    (h : OnTail a (fun n ↦ P (e n))) : OnTail b P := by
  have hs : b ⊆ ZFSet.omega := by
    intro m hm
    obtain ⟨n, hn, rfl⟩ := hb m hm
    exact he n (ha hn)
  have hav : ∀ i ∈ ZFSet.omega, OnTail b (fun n ↦ n ≠ e i) :=
    fun i hi ↦ ⟨_, he i hi, fun n _ h e ↦ ZFSet.mem_irrefl n (e ▸ h)⟩
  obtain ⟨k, hk, he'⟩ := h
  refine (onTail_avoid (g := id) (f := e) hs hav hk).mono fun m hm hm' ↦ ?_
  obtain ⟨n, hn, rfl⟩ := hb m hm
  exact he' n hn (hm' n (ha hn) rfl)

end TopologyByExample.Forcing.Internal
