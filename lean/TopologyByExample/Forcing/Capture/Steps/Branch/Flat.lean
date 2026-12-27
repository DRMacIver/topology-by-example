/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Requested
public import TopologyByExample.Forcing.Capture.Steps.Branch.High

/-!
# A default system for unused tree stages

The default system has one constant vertical line for each number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

/-- The system in which every projection is the identity. -/
def flat (Ω : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod Ω Ω) {idFunc ZFSet.omega}

/-- The default system belongs to the model. -/
theorem flat_mem (h : Ω ∈ V) : flat Ω ∈ V :=
  prod_mem (prod_mem h h) (singleton_mem (idFunc_mem omega_mem))

/-- Every projection of the default system is the identity. -/
theorem flat_map (hb : β ∈ Ω) (ha : α ∈ Ω) :
    apply (flat Ω) (ZFSet.pair β α) = idFunc ZFSet.omega := by
  have h : IsFunction (flat Ω) := by
    constructor
    · intro z hz
      obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨_, _, rfl⟩
    intro _ _ _ h h'
    exact (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2).trans
      (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').2).symm
  exact apply_eq_of_mem h (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩, ZFSet.mem_singleton.mpr rfl⟩)

/-- The number on each line is constant. -/
theorem down_flat (hb : β ∈ Ω) (ha : α ∈ Ω) (hk : k ∈ ZFSet.omega) :
    down (flat Ω) β α k = k := by
  rw [down, flat_map hb ha]
  exact apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc _).1.1)
    (pair_mem_idFunc.mpr ⟨hk, rfl⟩)

/-- The identity system satisfies all projection laws. -/
theorem flat_levels (ho : Ω = aleph1In V) : Levels V Ω (flat Ω) where
  height := .inl ho
  mem := flat_mem (ho.symm ▸ aleph1In_mem)
  func _ hb _ ha _ := by rw [flat_map hb ha]; exact (isBijection_idFunc _).1.1
  onto _ hb _ ha _ _ hk := ⟨_, hk, down_flat hb ha hk⟩
  refl _ hb _ hk := down_flat hb hb hk
  comp _ hg _ hb _ ha _ _ _ hl := by
    rw [down_flat hg hb hl, down_flat hb ha hl, down_flat hg ha hl]

/-- Distinct elements of an antichain cannot meet the same line. -/
theorem flat_tall (ho : Ω = aleph1In V) : Tall V Ω (flat Ω) := by
  let L := flat_levels ho
  refine ⟨L, ho, ?_⟩
  intro A ha hA
  have hm := L.indices
  have hd : Definable2 V fun p k ↦ ∃ α ∈ Ω, ZFSet.pair α k ∈ p := by zfdef
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable ha omega_mem hd (by
    intro p hp
    obtain ⟨-, -, α, ha, ⟨k, hk, h⟩, -⟩ := (mem_order L).mp (hA.1 hp)
    exact ⟨_, hk, _, ha, h⟩)
  refine ⟨_, hf, hff, ?_⟩
  intro p hp q hq k hk h₁ h₂
  have hx := isFunction_of_isFunc hff
  obtain ⟨α, ha, h⟩ := hh p hp
  obtain ⟨β, hb, h'⟩ := hh q hq
  rw [apply_eq_of_mem hx h₁] at h
  rw [apply_eq_of_mem hx h₂] at h'
  obtain ⟨γ, hg, hag, hbg⟩ := L.two ha hb
  by_contra hn
  exact hA.2 p hp q hq hn ((compatible L (hA.1 hp) (hA.1 hq)).mpr
    ⟨_, hg, _, hk, cone_sub L (hA.1 hp) h (mem_cone.mpr ⟨hg, hk, hag, down_flat hg ha hk⟩),
      cone_sub L (hA.1 hq) h' (mem_cone.mpr ⟨hg, hk, hbg, down_flat hg hb hk⟩)⟩)


end TopologyByExample.Forcing.CaptureBranch
