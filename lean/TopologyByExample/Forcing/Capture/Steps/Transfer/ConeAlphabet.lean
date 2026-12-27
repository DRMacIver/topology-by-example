/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Bounds
public import TopologyByExample.Forcing.Capture.Steps.Cone.Lists

/-!
# Changing the alphabet of a cone discrepancy estimate

A bounded alphabet from the larger ground has a numerical bound in
the smaller one. Number the possible letters within the prescribed
bounds. Each numbered entry is empty or comes from a unique letter,
so joint measurability is preserved. Pulling the discrepancy list
back along the numbering preserves its width.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureStart CaptureFrame CaptureTraces
open Capture.Trace (Large row)

variable {M N W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel W]
  {X U n : ZFSet.{u}} {C : PositiveCone W X n}

/-- A change of ground adding no countable data preserves the discrepancy
estimate for every newly available bounded alphabet. -/
theorem Captures.promote (l : C.Captures M U) (h : FixedCounts M N) (e : N ⊆ W) :
    C.Captures N U := by
  intro m hm c hc Y H ha T ht hr hu
  obtain ⟨b, ⟨⟨_, hb⟩, hsmall⟩, hsize⟩ := ha.bound
  have hy := e ha.values
  have hh := e ha.mem
  have hbound : CreatureQSet.Bound M b := ⟨⟨_, h.width hb⟩, hsmall⟩
  obtain ⟨D, hd, hd'⟩ := Capture.Trace.box hbound
  obtain ⟨R, hr'⟩ := Capture.Trace.numbering hy hh ha.sub (hb.mono e) hsize
  let T' (z a x : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, a = ZFSet.pair j k ∧
    ∃ y ∈ Y, row H j y ∧ R j y k ∧ T z (ZFSet.pair j y) x
  have ht' : Definable3 W T' := by unfold T' row; zfdef [hr'.defn, ht]
  have he {j k z x} : T' z (ZFSet.pair j k) x ↔ j ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      ∃ y ∈ Y, row H j y ∧ R j y k ∧ T z (ZFSet.pair j y) x := by
    refine ⟨?_, fun ⟨hj, hk, hv⟩ ↦ ⟨_, hj, _, hk, rfl, hv⟩⟩
    rintro ⟨_, hj, _, hk, eq, hv⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨hj, hk, hv⟩
  have hf {j k y} (hj : j ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hy : y ∈ Y)
      (ha : row H j y) (hr : R j y k) (z x) :
      T' z (ZFSet.pair j k) x ↔ T z (ZFSet.pair j y) x := by
    refine he.trans ⟨?_, fun h ↦ ⟨hj, hk, y, hy, ha, hr, h⟩⟩
    rintro ⟨-, -, y', -, -, hr₁, hv⟩
    rwa [hr'.inj _ hj _ _ _ hr hr₁]
  have hpair (a) (ha : a ∈ D) : BorelPair W X m n fun x z ↦ T' z a x := by
    obtain ⟨j, hj, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hd.sub ha)
    by_cases h : ∃ y ∈ Y, row H j y ∧ R j y k
    · obtain ⟨y, hy, ha, hr₁⟩ := h
      exact (hr _ ha).of_iff fun _ _ _ _ ↦ (hf hj hk hy ha hr₁ _ _).symm
    intro p hp f g _ _
    refine (Test.const C.ground (trans omega_mem hp) False).of_iff fun _ _ ↦ ?_
    exact iff_of_false id fun ht ↦ by
      obtain ⟨-, -, y, hy, ha, hr₁, -⟩ := he.mp ht
      exact h ⟨_, hy, ha, hr₁⟩
  obtain ⟨L, hl, hl'⟩ := l m hm _ (h.budget hc) _ _ hd T' ht' hpair (by
    intro z hz x hx j hj k k' _ _ hv hv'
    obtain ⟨-, -, y, -, ha, hr₁, hv⟩ := he.mp hv
    obtain ⟨-, -, y', -, ha', hr₂, hv'⟩ := he.mp hv'
    obtain rfl := hu z hz x hx j hj y y' ha ha' hv hv'
    exact hr'.unique _ hj _ _ _ hr₁ hr₂)
  obtain ⟨B, hB, hB'⟩ := hr'.pull hy hl
  refine ⟨_, hB, fun x hx ↦ ?_⟩
  obtain ⟨A, hA, hs⟩ := hl' _ hx
  refine ⟨_, hA, fun z hz a ha' ht ↦ ?_⟩
  obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ha.sub ha')
  obtain ⟨k, hk, hr₁⟩ := hr'.total _ hj _ hy ha'
  have hD : row D j k := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hj
    exact (hd' i k).mpr (hr'.bound _ _ _ hr₁)
  have he' := hf hj hk hy ha' hr₁
  rcases hs _ hz _ hD ((he' _ _).mpr ht) with hL | ⟨F, hF, hF'⟩
  · exact .inl (hB' _ hj _ hy _ hk hr₁ hL)
  exact .inr ⟨_, hF, fun w hw ↦ (he' w x).mp (hF' _ hw)⟩

end TopologyByExample.Forcing.PositiveCone
