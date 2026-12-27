/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection

/-!
# Comparing segments after a prefix has been strengthened

In a mixed condition, entries on a segment satisfy given tests under
a shorter condition. The whole segment comparison follows under that
condition and the restriction of the segment witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f p q u w : ZFSet.{u}}

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Combining comparisons on a prefix and on the remaining coordinates. -/
theorem le_by_tail (hp : C.Valid i p) (hq : C.Valid i q)
    (hl : J.poset.Le (restrict p j) (restrict q j))
    (ht : ∀ k ∈ dom q, k ∉ j → k ∈ dom p ∧
      Test f k (restrict p k) (apply p k) (apply q k)) : I.poset.Le p q := by
  have h' := (J.le_iff.mp hl).2.2
  have hdom : dom q ⊆ dom p := by
    intro k hk
    by_cases hj : k ∈ j
    · have hkj := h'.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩ : k ∈
          dom (restrict q j))
      rw [dom_restrict] at hkj
      exact (ZFSet.mem_inter.mp hkj).1
    exact (ht k hk hj).1
  refine I.le_iff.mpr ⟨hp, hq, hdom, ?_⟩
  intro k hk
  by_cases hj : k ∈ j
  · have hc := h'.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
    rw [apply_restrict hp.fn (hdom hk) hj, apply_restrict hq.fn hk hj,
      restrict_restrict_of_subset (J.ord.isTransitive k hj)] at hc
    exact hc
  exact (ht k hk hj).2

/-- Tests under a condition on the prefix suffice to put the segment
in the filter once both prefix requirements have been met. -/
theorem dominates_segment (hq : C.Valid i q)
    (hm : ∀ k ∈ dom q, k ∉ j → k ∈ dom p ∧ Test f k u (apply p k) (apply q k))
    (hw : I.poset.Le w p) (h₀ : J.poset.Le (restrict w j) u)
    (h₁ : J.poset.Le (restrict w j) (restrict q j)) : I.poset.Le w q := by
  obtain ⟨hw', hp, hwp⟩ := I.le_iff.mp hw
  refine I.le_by_tail J hw' hq h₁ ?_
  intro k hk hkj
  obtain ⟨hkp, he⟩ := hm k hk hkj
  have hkw := hwp.1 hkp
  have K := I.stage k (hq.bound hk)
  have h : j ⊆ k := (K.ord.mem_or_subset J.ord).resolve_left hkj
  have hlu := K.le_cut J h (hw'.cut K.mem)
  rw [restrict_restrict_of_subset h] at hlu
  obtain ⟨hwk, hu, hwu⟩ := K.le_iff.mp (K.poset.le_trans hlu (K.lift_le J h h₀))
  have L := I.laws k (hq.bound hk)
  exact ⟨hkw, L.trans hwk (hw'.entry hkw) (hp.entry hkp) (hq.entry hk) (hwp.2 k hkp)
    (L.mono hwk hu hwu (hp.entry hkp) (hq.entry hk) he)⟩

/-- A mixed witness fires as soon as its prefix occurs. -/
theorem mem_by_segment {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    (hq : C.Valid i q) (hm : ∀ k ∈ dom q, k ∉ j →
      k ∈ dom p ∧ Test f k u (apply p k) (apply q k))
    (hp : p ∈ G) (hu : u ∈ C.project j G) (h₁ : restrict q j ∈ G) : q ∈ G := by
  obtain ⟨v, hv, hvu, hvq⟩ := hG.directed hu.2 h₁
  obtain ⟨w, hw, hwp, hwv⟩ := hG.directed hp hv
  have hwu := I.cut_le J (I.poset.le_trans hwv hvu)
  have hwq := I.cut_le J (I.poset.le_trans hwv hvq)
  rw [(mem_pool.mp hu.1).cut_eq (fun _ h ↦ h)] at hwu
  rw [restrict_restrict_of_subset (fun _ h ↦ h : j ⊆ j)] at hwq
  exact hG.upward hw (I.mem_iff.mpr hq) (I.dominates_segment J hq hm hwp hwu hwq)

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
