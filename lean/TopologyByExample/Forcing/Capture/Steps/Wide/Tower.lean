/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed

/-!
# Finite power sets over a fixed transitive base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {K x y z f A B C : ZFSet.{u}}

variable {W : Set ZFSet.{u}} [TransitiveModel W] {m n : ℕ}

/-- Finite levels of the hierarchy over a parameter set. -/
def tower (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => K
  | n + 1 => powersetIn V (tower V K n)

namespace tower

/-- Each level is internal. -/
theorem mem (hk : K ∈ V) (n : ℕ) : tower V K n ∈ V := by
  induction n with
  | zero => exact hk
  | succ n ih => exact powersetIn_mem ih

/-- One power-set step. -/
theorem power (hk : K ∈ V) (hx : x ∈ V) (hs : x ⊆ tower V K n) :
    x ∈ tower V K (n + 1) :=
  (mem_powersetIn (mem hk n)).mpr ⟨hx, hs⟩

/-- Membership in a successor level. -/
theorem step (hk : K ∈ V) : x ∈ tower V K (n + 1) ↔ x ∈ V ∧ x ⊆ tower V K n :=
  mem_powersetIn (mem hk n)

/-- Transitivity is preserved at each stage. -/
theorem trans (hk : K ∈ V) (ht : K.IsTransitive) (n : ℕ) : (tower V K n).IsTransitive := by
  induction n with
  | zero => exact ht
  | succ n ih =>
    intro x hx y hy
    have h := (step hk).mp hx
    exact power hk (TransitiveModel.trans h.1 hy) (ih _ (h.2 hy))

/-- Higher levels include lower ones. -/
theorem mono (hk : K ∈ V) (ht : K.IsTransitive) (hm : m ≤ n) :
    tower V K m ⊆ tower V K n := by
  induction hm with
  | refl => exact fun _ h ↦ h
  | @step n _ ih =>
    exact fun _ hx ↦ power hk (TransitiveModel.trans (mem hk n) (ih hx))
      (trans hk ht n _ (ih hx))

/-- The original parameters belong to every level. -/
theorem base (hk : K ∈ V) (ht : K.IsTransitive) (hx : x ∈ K) (n : ℕ) :
    x ∈ tower V K n := mono hk ht (Nat.zero_le n) hx

/-- Pairing as an unordered set costs one level. -/
theorem upair (hk : K ∈ V) (hx : x ∈ tower V K n) (hy : y ∈ tower V K n) :
    ({x, y} : ZFSet.{u}) ∈ tower V K (n + 1) := by
  have h := mem hk n
  refine power hk (upair_mem (TransitiveModel.trans h hx) (TransitiveModel.trans h hy)) ?_
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption

/-- A singleton costs one level. -/
theorem single (hk : K ∈ V) (hx : x ∈ tower V K n) :
    ({x} : ZFSet.{u}) ∈ tower V K (n + 1) :=
  power hk (singleton_mem (TransitiveModel.trans (mem hk n) hx))
    fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx

/-- Ordered pairing costs two levels. -/
theorem pair (hk : K ∈ V) (hx : x ∈ tower V K n) (hy : y ∈ tower V K n) :
    ZFSet.pair x y ∈ tower V K (n + 2) :=
  upair hk (single hk hx) (upair hk hx hy)

/-- A graph on two given collections costs at most three levels. -/
theorem graph (hk : K ∈ V) (hf : f ∈ V) (hs : f ⊆ ZFSet.prod A B)
    (ha : A ⊆ tower V K n) (hb : B ⊆ tower V K n) :
    f ∈ tower V K (n + 3) := by
  refine power hk hf ?_
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact pair hk (ha hx) (hb hy)

/-- Membership of an old object is absolute between transitive models. -/
theorem absolute (hk : K ∈ V) (hv : V ⊆ W) (hx : x ∈ V) (n : ℕ) :
    x ∈ tower W K n ↔ x ∈ tower V K n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [step (hv hk), step hk, and_iff_right (hv hx), and_iff_right hx]
    exact ⟨fun hs _ h ↦ (ih (TransitiveModel.trans hx h)).mp (hs h),
      fun hs _ h ↦ (ih (TransitiveModel.trans hx h)).mpr (hs h)⟩

end tower


end TopologyByExample.Forcing.CaptureWide
