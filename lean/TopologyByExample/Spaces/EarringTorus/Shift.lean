/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Lift

/-!
# Sliding through the pinched earring

A full turn of the mapping torus sends every point to the rim. Extend this
motion across the collar, slowing to a stop at the bottom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} {a : Path x x}

private theorem continuous_on_sum {Y Z W : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    [TopologicalSpace W] (f : I × (Y ⊕ Z) → W)
    (hu : Continuous (fun p : I × Y ↦ f (p.1, .inl p.2)))
    (hv : Continuous (fun p : I × Z ↦ f (p.1, .inr p.2))) : Continuous f := by
  let e := Homeomorph.prodSumDistrib (X := I) (Y := Y) (Z := Z)
  refine e.symm.isQuotientMap.continuous_iff.mpr ?_
  exact continuous_sum_dom.mpr ⟨hu, hv⟩

theorem Data.family [CompactSpace K] [T2Space K] (f : I → Data a (Space a))
    (hb : Continuous fun p : I × K ↦ (f p.1).onBase p.2)
    (hc : Continuous fun p : I × I × I ↦ (f p.1).onCollar p.2.1 p.2.2)
    (hs : Continuous fun p : I × I × HawaiianEarring ↦ (f p.1).onSheet p.2.1 p.2.2) :
    Continuous fun p : I × Space a ↦ (f p.1).lift p.2 := by
  have cc := continuous_id.prodMap (continuous_glue a) (X := I)
  have hq := cc.isClosedMap.isQuotientMap cc (Surjective.prodMap surjective_id (glue_surjective a))
  apply hq.continuous_iff.mpr
  change Continuous (fun p : I × Source K ↦ (f p.1).lift (glue a p.2))
  simp_rw [Data.lift_glue]
  exact continuous_on_sum _ hb (continuous_on_sum _ hc hs)

variable (a)

/-- Addition of angles, with the value at the cut represented by one. -/
def turn (s t : I) : I :=
  if t.val + s.val ≤ 1 then projIcc 0 1 zero_le_one (t.val + s.val)
  else projIcc 0 1 zero_le_one (t.val + s.val - 1)

@[simp]
theorem turn_start (t : I) : turn 0 t = t := by
  simp [turn, t.property.2]

@[simp]
theorem turn_base (s : I) : turn s 0 = s := by
  simp [turn, s.property.2]

theorem turn_end (r s : I) : collar a r (turn s 1) = collar a r s := by
  by_cases h : s = 0
  · rw [h, turn_start, collar_ends]
  have hs : 0 < s.val := s.property.1.lt_of_ne (fun e ↦ h (Subtype.ext e.symm))
  simp [turn, not_le.mpr (show 1 < 1 + s.val by linarith)]

theorem turn_once (r t : I) : collar a r (turn 1 t) = collar a r t := by
  unfold turn
  rw [add_comm t.val]
  exact turn_end a _ _

/-- Translate around the mapping torus and fall onto the seam after crossing the cut. -/
def move (s t : I) (z : HawaiianEarring) : Space a :=
  if t.val + s.val ≤ 1 then sheet a (projIcc 0 1 zero_le_one (t.val + s.val)) z
  else rim a (projIcc 0 1 zero_le_one (t.val + s.val - 1))

@[simp]
theorem move_start (t : I) (z : HawaiianEarring) : move a 0 t z = sheet a t z := by
  simp [move, t.property.2]

theorem move_end (s : I) (z : HawaiianEarring) : move a s 1 z = rim a s := by
  by_cases h : s = 0
  · simp [h]
  have hs : 0 < s.val := s.property.1.lt_of_ne (fun e ↦ h (Subtype.ext e.symm))
  simp [move, not_le.mpr (show 1 < 1 + s.val by linarith)]

theorem move_once (t : I) (z : HawaiianEarring) : move a 1 t z = rim a t := by
  unfold move
  rw [add_comm t.val]
  exact move_end a _ _

private theorem continuous_turn {Y : Type} [TopologicalSpace Y] {r s t : Y → I}
    (hr : Continuous r) (hs : Continuous s) (ht : Continuous t) :
    Continuous (fun p ↦ collar a (r p) (turn (s p) (t p))) := by
  unfold turn
  simp_rw [apply_ite (collar a _)]
  refine Continuous.if_le ((continuous_collar a).comp (hr.prodMk (by fun_prop)))
    ((continuous_collar a).comp (hr.prodMk (by fun_prop))) (by fun_prop) continuous_const ?_
  intro p h
  simp [h, collar_ends]

private theorem continuous_move :
    Continuous (fun p : I × I × HawaiianEarring ↦ move a p.1 p.2.1 p.2.2) := by
  unfold move
  refine Continuous.if_le ((continuous_sheet a).comp (Continuous.prodMk (by fun_prop)
    continuous_snd.snd)) ((continuous_rim a).comp (by fun_prop)) (by fun_prop) continuous_const ?_
  intro p h
  simp [h]

/-- Time translation with the velocity scaled by height on the collar. -/
def slide (s : I) : Data a (Space a) where
  onBase := base a
  onCollar r t := collar a r (turn (s * r) t)
  onSheet t z := move a s t z
  bottom t := by simp
  periodic r := by rw [turn_end, turn_base]
  along t := by
    rw [mul_one]
    unfold turn move
    split <;> simp [rim]
  last z := by rw [move_end, mul_one, turn_base]; rfl

/-- Shrink the collar and undo the twist left by a full rotation. -/
def shrink (s : I) : Data a (Space a) where
  onBase := base a
  onCollar r t := collar a (s * r) (turn (s * r) t)
  onSheet t _ := collar a s (turn s t)
  bottom t := by simp
  periodic r := by rw [turn_end, turn_base]
  along t := by rw [mul_one]
  last z := by rw [turn_end, mul_one, turn_base]

variable [CompactSpace K] [T2Space K]

theorem continuous_slide : Continuous (fun p : I × Space a ↦ (slide a p.1).lift p.2) :=
  Data.family _ ((continuous_base a).comp continuous_snd)
    (continuous_turn a continuous_snd.fst (continuous_fst.mul continuous_snd.fst)
      continuous_snd.snd)
    (continuous_move a)

theorem continuous_shrink : Continuous (fun p : I × Space a ↦ (shrink a p.1).lift p.2) :=
  Data.family _ ((continuous_base a).comp continuous_snd)
    (continuous_turn a (continuous_fst.mul continuous_snd.fst)
      (continuous_fst.mul continuous_snd.fst) continuous_snd.snd)
    (continuous_turn a continuous_fst continuous_fst continuous_snd.fst)

end TopologyByExample.EarringTorus
