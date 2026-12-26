/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Flow.Levels

/-!
# The coherent thread of choices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFlow

open TransitiveModel CaptureMixed

open CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C D F H I K L S T X Y Z a b c d e f i j k l p q r s t u v w x y z α β γ δ κ : ZFSet.{u}}
  {U : ℕ → ForcingPoset V} {B : ℕ → ZFSet.{u} → ZFSet.{u}}
  {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} {m n : ℕ}


namespace Path

variable (h : Path P D X U B E a b f S)
include h

/-- The level values have an internal union. All order tests may be
performed using the one order of the direct union. -/
theorem internal : ∃ A ∈ V, ∀ p, p ∈ A ↔ ∃ n, p ∈ level P X S U n := by
  obtain ⟨F, hf, hn, hd, hv⟩ := h.orders.graph
  let Good (p : ZFSet.{u}) :=
    ∃ i ∈ ZFSet.omega, ∃ A ∈ ran F, ZFSet.pair i A ∈ F ∧ p ∈ A ∧
      ∀ q ∈ A, P.Le q p → ∃ r ∈ P.P, (∃ x ∈ X, triple i x r ∈ S) ∧ P.Compat q r
  have hg : Definable1 V Good := by
    have hr := ran_mem hf
    have hs := h.mem
    have hx := h.labels
    have hp := P.P_mem
    unfold Good triple
    zfdef [definable_le P, def_compat P]
  refine ⟨_, sep_mem_of_definable hg P.P_mem, fun p ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i, hi, A, -, he, hp, hh⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    rw [← apply_eq_of_mem hn he, hv] at hp hh
    refine ⟨n, mem_cover.mpr ⟨hp, fun q hq hl ↦ ?_⟩⟩
    obtain ⟨_, hr, hs, hc⟩ := hh q hq ((h.early _).mono hl)
    exact ⟨_, mem_row.mpr ⟨hr, hs⟩, hc⟩
  rintro ⟨n, hp⟩
  obtain ⟨hp', hu⟩ := mem_cover.mp hp
  have he : ZFSet.pair (zfNat n) (U n).P ∈ F := by
    rw [← hv n]
    exact pair_apply_mem hn (by rw [hd]; exact zfNat_mem_omega n)
  refine ⟨(h.early n).sub hp', _, zfNat_mem_omega n, _, mem_ran.mpr ⟨_, he⟩, he, hp', ?_⟩
  intro q hq hl
  obtain ⟨_, hr, hc⟩ := hu _ hq (((h.early n).le hq hp').mp hl)
  exact ⟨_, (mem_row.mp hr).1, (mem_row.mp hr).2, hc⟩

/-- The initial choice occurs. -/
theorem initial : At S 0 a b := (h.zero _ _).mpr ⟨rfl, rfl⟩

/-- All choices together constitute a coherent schedule. -/
theorem schedule : Schedule P D U (level P X S U) where
  atCut := h.early
  step := h.step
  cofinal := h.cofinal
  value := fun n ↦ (h.early n).value _
  positive := by rw [h.level_eq]; exact ⟨_, into_cover (h.sub 0) (h.at_row h.initial)⟩
  next := h.project
  internal := h.internal

/-- The initial value is principal. -/
theorem first : level P X S U 0 = shadow (U 0) (U 0) b := by
  rw [h.level_eq]
  have he : row P X S 0 = {b} := by
    ext p
    rw [ZFSet.mem_singleton]
    constructor
    · intro hp
      obtain ⟨-, _, -, hs⟩ := mem_row.mp hp
      exact ((h.zero _ _).mp hs).2
    rintro rfl
    exact h.at_row h.initial
  rw [he]
  rfl

/-- Every refinement of a representative of the thread is compatible
with some reached condition at every level. -/
theorem meets (g : Inverse P Q D) (hd : ∀ n, shadow (U n) Q d = level P X S U n)
    (hr : Q.Le r d) (n : ℕ) : ∃ x p, At S n x p ∧ Q.Compat r p := by
  have c := g.cut (h.early n)
  obtain ⟨p, hp, hv⟩ := c.reduce _ hr.mem_left
  have he : p ∈ level P X S U n := (hd n) ▸ mem_shadow.mpr ⟨hp, hv.weaken hr⟩
  rw [h.level_eq] at he
  obtain ⟨q, hq, w, hw, hwp, hwq⟩ := refine_cover he
  obtain ⟨-, x, -, ht⟩ := mem_row.mp hq
  obtain ⟨z, hz, hzw, hzr⟩ := hv _ hw hwp
  exact ⟨x, q, ht, _, hz, hzr, hzw.trans (c.mono hwq)⟩

/-- The representative strengthens the initial condition. -/
theorem below (g : Inverse P Q D) (hd : ∀ n, shadow (U n) Q d = level P X S U n)
    (hv : d ∈ Q.P) : Q.Le d b := by
  have c := g.cut (h.early 0)
  refine g.toDetected.normal ⟨hv, c.sub (h.at_cut h.initial), fun r _ hr ↦ ?_⟩
  obtain ⟨x, p, he, hc⟩ := h.meets g hd hr 0
  rwa [← ((h.zero _ _).mp he).2]

end Path

end TopologyByExample.Forcing.CaptureFlow
