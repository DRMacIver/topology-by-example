/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Projection

/-!
# Matching an augmented condition at the first cut

The pattern is obtained by adjoining the tail pattern to the guide
of the iteration condition. Any stronger pattern also suffices. If
two conditions match a single pattern, their guides agree on the
common support, as do their tail patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X j b w x y z v m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}}
  {D : ZFSet.{u} → ZFSet.{u} → Prop}

variable {C : Plan V} (I₀ : C.Iter f ∅) (J : C.Iter f j)

/-- A matching pair of augmented conditions, with the empty cut on the right. -/
def Matches (I₀ : C.Iter f ∅) (J : C.Iter f j) (p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ J.poset.P, ∃ b ∈ (C.sys.tail J.mem).P, p = ZFSet.pair a b ∧
    ∃ u ∈ I₀.poset.P, ∃ w ∈ (C.sys.tail I₀.mem).P, q = ZFSet.pair u w ∧
      I₀.poset.Le u (restrict a ∅) ∧ b ⊆ w ∧ restrict (guide a) (j \ ∅) ⊆ w

/-- Matching depends first-order on the two conditions. -/
theorem def_matches : Definable2 V (Matches I₀ J) := by
  have h₁ := J.poset.P_mem
  have h₂ := (C.sys.tail J.mem).P_mem
  have h₃ := I₀.poset.P_mem
  have h₄ := (C.sys.tail I₀.mem).P_mem
  have h₅ := sdiff_mem J.mem (empty_mem V)
  unfold Matches
  zfdef [definable_le I₀.poset, guide_def (V := V), guide_internal (V := V)]

/-- Read a match on ordered pairs. -/
theorem matches_pair (hh : Matches I₀ J (ZFSet.pair a b) (ZFSet.pair u w)) :
    I₀.poset.Le u (restrict a ∅) ∧ b ⊆ w ∧ restrict (guide a) (j \ ∅) ⊆ w := by
  obtain ⟨a', -, b', -, he, u', -, w', -, he', hh⟩ := hh
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact hh

/-- Join a guide and a disjoint tail to obtain a match. -/
theorem match_exists (p) (hp : p ∈ J.augmented.P) :
    ∃ q ∈ I₀.augmented.P, Matches I₀ J p q := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
  have hv := J.mem_iff.mp ha
  have hu := I₀.mem_iff.mpr (hv.cut I₀.mem)
  have eq : C.κ \ ∅ = j ∪ (C.κ \ j) := by
    rw [← split_eq J.sub]
    exact ZFSet.ext fun _ ↦ ZFSet.mem_sdiff.trans (and_iff_left (ZFSet.notMem_empty _))
  have hw := System.join (sdiff_mem C.sys.coords I₀.mem) eq
    (fun _ hi hh ↦ (ZFSet.mem_sdiff.mp hh).2 hi) (hv.guide_mem J.mem) hb
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hu, hw⟩, _, ha, _, hb, rfl, _, hu, _, hw, rfl, .refl hu,
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
    fun _ h ↦ ZFSet.mem_union.mpr (.inl (mem_restrict.mp h).1)⟩

/-- Stronger patterns still match. -/
theorem matches_down (hle : I₀.augmented.Le r q) (hh : Matches I₀ J p q) :
    Matches I₀ J p r := by
  obtain ⟨a, ha, b, hb, rfl, u, -, w, -, rfl, hl, hs, hg⟩ := hh
  obtain ⟨u', hu, w', hw, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
  obtain ⟨hu', hw'⟩ := prodPoset_le_iff.mp hle
  have h := (System.le_iff.mp hw').2.2
  exact ⟨_, ha, _, hb, rfl, _, hu, _, hw, rfl, hu'.trans hl,
    fun _ he ↦ h (hs he), fun _ he ↦ h (hg he)⟩

/-- On the interval from zero to the current cut the entire guide is used. -/
theorem full_guide (ha : C.Valid j a) : restrict (guide a) (j \ ∅) = guide a := by
  ext y
  refine ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ ?_⟩
  obtain ⟨k, e, rfl⟩ := (C.sys.function ha.pattern).1 _ h
  have hk : k ∈ dom (guide a) := mem_dom.mpr ⟨_, h⟩
  rw [ha.dom_eq] at hk
  exact pair_mem_restrict.mpr ⟨h, ZFSet.mem_sdiff.mpr ⟨ha.bound hk, ZFSet.notMem_empty _⟩⟩

end TopologyByExample.Forcing.CaptureTransport
