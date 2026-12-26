/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Services
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Meeting every prescribed family at once

After the reductions to countably many dense sets, one internal
chain of approximations suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

open CaptureTraces

variable {C : ZFSet.{u}}

/-- A chain of approximations. -/
def Comparable (P D : ZFSet.{u}) := D ⊆ P ∧ ∀ p ∈ D, ∀ q ∈ D, p ⊆ q ∨ q ⊆ p

/-- A chain meeting every requirement of a parameterized test. -/
def Fulfils (S P A D : ZFSet.{u}) := ∀ t ∈ S, ∃ q ∈ D, Hit P A t q

theorem meet (hp : P ∈ V) (h0 : p ∈ P) (hC : C ∈ V)
    (hsub : C ⊆ powersetIn V P) (hc : IsCountableIn V C) :
    ∃ D ∈ V, Comparable P D ∧ ∀ Y ∈ C, Rich P Y → ∃ q ∈ D, q ∈ Y := by
  have he := insert_mem hp hC
  obtain ⟨e, hev, hes⟩ := hasSurjectionIn_of_hasInjectionIn he omega_mem
    (ZFSet.mem_insert _ _) (isCountableIn_insert hp hC hc)
  let R i x y := x ⊆ y ∧ (Rich P (apply e i) → y ∈ apply e i)
  have hr : Definable3 V R := by unfold R Rich; zfdef [def_app, app_mem]
  obtain ⟨f, hf, -, hh⟩ := exists_omega_chain_of_step hp h0 hr fun i hi x hx ↦ by
    by_cases h : Rich P (apply e i)
    · obtain ⟨y, hy, hxy⟩ := h _ hx
      have hs : apply e i ⊆ P := by
        rcases ZFSet.mem_insert_iff.mp (apply_mem_codomain hes.1 hi) with h | h
        · rw [h]
        exact ((mem_powersetIn hp).mp (hsub h)).2
      exact ⟨_, hs hy, hxy, fun _ ↦ hy⟩
    exact ⟨_, hx, fun _ he ↦ he, fun he ↦ (h he).elim⟩
  obtain ⟨hfv, hf⟩ := (mem_funsIn omega_mem hp).mp hf
  have mono {m n : ℕ} (h : m ≤ n) :
      apply f (zfNat m) ⊆ apply f (zfNat n) := by
    induction n, h using Nat.le_induction with
    | base => exact fun _ he ↦ he
    | succ n _ ih => exact fun _ he ↦ (hh n).1 (ih he)
  refine ⟨_, ran_mem hfv, ⟨?_, ?_⟩, ?_⟩
  · intro y hy
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hf).mp hy
    exact apply_mem_codomain hf hi
  · intro y hy z hz
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hf).mp hy
    obtain ⟨j, hj, rfl⟩ := (CohenSymmetry.range_iff hf).mp hz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (le_total m n).imp mono mono
  intro Y hy h
  obtain ⟨i, hi, he⟩ := hes.2 _ (ZFSet.mem_insert_of_mem _ hy)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  rw [← apply_eq_of_mem (isFunction_of_isFunc hes.1) he] at h ⊢
  exact ⟨_, mem_ran.mpr ⟨_, graph hf (zfNat_mem_omega (n + 1))⟩, (hh n).2 h⟩

theorem meet_services (b : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hs : Stored V S (tests V c.X S)) (hp : P ∈ tests V c.X S)
    (hc : IsCountableIn V P) (h0 : p ∈ P)
    (hC : C ∈ V) (hcnt : IsCountableIn V C)
    (ht : ∀ A ∈ C, A ∈ tests V c.X S ∧ Dense S P A) :
    ∃ D ∈ tests V c.X S, Comparable P D ∧ ∀ A ∈ C, Fulfils S P A D := by
  have hP := trans hs.tests hp
  have hS := hs.domain
  have hd : Definable2 V (Services S P) := by
    unfold Services Serves Rich Hit row
    zfdef
  obtain ⟨K, hk, hsub, hkc, hh⟩ := witness_union hC hcnt (powersetIn_mem hP) hd
    fun A ha ↦ services (c := c) b f hs hp hc h0 (ht _ ha).1 (ht _ ha).2
  obtain ⟨D, hD, hcomp, hm⟩ := meet hP h0 hk hsub hkc
  have hD' := hs.countable f.alg hD (isCountableIn_of_subset hD hP hcomp.1 hc)
    (fun _ hx ↦ f.alg.sub hp (hcomp.1 hx))
  refine ⟨_, hD', hcomp, fun A ha t ht ↦ ?_⟩
  obtain ⟨E, -, he, h⟩ := hh A ha
  obtain ⟨Y, hy, hY⟩ := h t ht
  obtain ⟨q, hq, hqy⟩ := hm _ (he hy) hY.1
  exact ⟨_, hq, hY.2 q hqy⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
