/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Kernel

/-!
# Measurable transversals for configurations

On the common least support of a class, enumerate all admissible presentations
and choose the first one belonging to the class and using that support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Partition

variable {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Select exactly one representative in each equivalence class. -/
structure Transversal (S B : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop)
    (C : ZFSet.{u}) : Prop where
  /-- The selected points form one test. -/
  mem : C ∈ B
  /-- Every class is represented. -/
  hits : ∀ x ∈ S, ∃ y ∈ C, E x y
  /-- A class is represented only once. -/
  unique : ∀ ⦃x y⦄, x ∈ C → y ∈ C → E x y → x = y

/-- There is a measurable transversal for every measurable equivalence relation. -/
theorem transversal (F : Frame V S X B) (hr : Related S E) (he : Binary S B E) :
    ∃ C, Transversal S B E C := by
  classical
  obtain ⟨D, hd, hk⟩ := kernel F hr he
  obtain ⟨L, hl, hs⟩ := F.list D hd
  have h := F.alg
  have hω := F.naturals
  let A := anchor F D
  let H := Least F D E
  have ha : Binary S B fun x u ↦ u = A x := anchor_graph F hd
  have hh : Unary S B H := least_test F hd he
  let P (x : ZFSet.{u}) := H x ∧ ∃ u ∈ S, u = A x ∧
    ∃ i ∈ ZFSet.omega, L u i x ∧ ∀ k ∈ i, ∀ y ∈ S, L u k y → H y → ¬ E x y
  have hp : Unary S B P := by
    unfold P
    trace_def h [ha, hh, he, hl.test]
  have ea {x y} (hx : x ∈ S) (hy : y ∈ S) (ha : H x) (hb : H y) (he : E x y) :
      A x = A y := ZFSet.ext fun _ ↦
      ⟨fun hz ↦ ha _ hy he hz, fun hz ↦ hb _ hx (hr.symm hx hy he) hz⟩
  refine ⟨_, hp.test, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, hy, he, hmy⟩ := hk _ hx
    obtain ⟨i, hi, hi'⟩ := hs _ (anchor_mem F hy) _ hy (fun _ ↦ in_anchor F hy)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have hex : ∃ n, ∃ z ∈ S, E x z ∧ H z ∧ L (A y) (zfNat n) z :=
      ⟨n, y, hy, he, hmy, hi'⟩
    obtain ⟨z, hz, hz', hmz, hlz⟩ := Nat.find_spec hex
    have heq := ea hy hz hmy hmz (hr.trans hy hx hz (hr.symm hx hy he) hz')
    refine ⟨z, ZFSet.mem_sep.mpr ⟨hz, hmz, A y, anchor_mem F hy, heq, _,
      zfNat_mem_omega _, hlz, fun k hk u hu hu' hm hzu ↦ ?_⟩, hz'⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hk)
    exact Nat.find_min hex (zfNat_mem_iff.mp hk)
      ⟨u, hu, hr.trans hx hz hu hz' hzu, hm, hu'⟩
  · intro x y hx hy hxy
    obtain ⟨hx, hmx, u, hu, rfl, i, hi, hlx, h₁⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hy, hmy, v, hv, rfl, j, hj, hly, h₂⟩ := ZFSet.mem_sep.mp hy
    have hxy' := ea hx hy hmx hmy hxy
    rw [← hxy'] at hly h₂
    rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj)
      with h' | rfl | h'
    · exact (h₂ i h' x hx hlx hmx (hr.symm hx hy hxy)).elim
    · exact (hl.unique _ hu _ hi).unique ⟨hx, hlx⟩ ⟨hy, hly⟩
    exact (h₁ j h' y hy hly hmy hxy).elim

end Partition

end TopologyByExample.Forcing.CaptureSmall
