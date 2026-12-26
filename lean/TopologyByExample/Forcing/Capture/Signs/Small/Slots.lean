/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Arithmetic
public import Mathlib.Data.Nat.Nth

/-!
# Numbering a sublist

A measurable enumeration of configurations may contain repetitions.
We renumber any infinite measurable selection of positions by counting
the retained entries strictly before each position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop} {t : ZFSet.{u}}

/-- An earlier retained part of the list has a given length. -/
def Count (m : Language.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (t i n : ZFSet.{u}) : Prop :=
  ∃ u ∈ m.objects, (∀ j ∈ m.space, j ∈ u ↔ j ∈ i ∧ P t j) ∧
    (u ∈ m.objects ∧ n ∈ m.objects ∧ size u = size n)

theorem count_test [Numerical m] (hp : Binary m.space m.tests P) :
    Ternary m.space m.tests (m.Count P) := by
  have h := m.alg
  have h' := m.known
  have hn := Numerical.size (m := m)
  unfold Count
  trace_def h [hp, hn]

/-- The positions retained by a test. -/
def selected (P : ZFSet.{u} → ZFSet.{u} → Prop) (t : ZFSet.{u}) (n : ℕ) :=
  P t (zfNat n)

theorem count_iff (m : Language.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (t : ZFSet.{u}) (i n : ℕ) [DecidablePred (selected P t)] :
    m.Count P t (zfNat i) (zfNat n) ↔ Nat.count (selected P t) i = n := by
  let s := (Finset.range i).filter (selected P t)
  let v := pack zfNat.{u} s
  have hv : v ∈ m.objects := pack_mem m.domain fun _ _ ↦ m.domain.nat (zfNat_mem_omega _)
  have h (j : ZFSet.{u}) : j ∈ v ↔ j ∈ zfNat i ∧ P t j := by
    unfold v s
    rw [mem_pack]
    constructor
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨h₁, h₂⟩ := Finset.mem_filter.mp ha
      exact ⟨zfNat_mem_iff.mpr (Finset.mem_range.mp h₁), h₂⟩
    rintro ⟨hj, hp⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
    exact ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (zfNat_mem_iff.mp hj), hp⟩, rfl⟩
  have hc : (size v = size (zfNat n)) ↔ Nat.count (selected P t) i = n := by
    rw [show size v = s.card from pack_size zfNat_injective s, size_zfNat, Nat.cast_inj,
      Nat.count_eq_card_filter_range]
  refine ⟨?_, fun he ↦ ⟨_, hv, fun j _ ↦ h j, hv, m.written n, hc.mpr he⟩⟩
  rintro ⟨u, hu, hh, -, -, he⟩
  have heq : u = v := ZFSet.ext fun j ↦ ⟨fun hj ↦ (h j).mpr
    ((hh j (m.sub (m.domain.trans hu hj))).mp hj), fun hj ↦
      (hh j (m.sub (m.domain.trans hv hj))).mpr ((h j).mp hj)⟩
  exact hc.mp (heq ▸ he)

theorem nth_iff (m : Language.{u}) (hp : (Set.ofPred (selected P t)).Infinite) (i n : ℕ) :
    P t (zfNat i) ∧ m.Count P t (zfNat i) (zfNat n) ↔ Nat.nth (selected P t) n = i := by
  classical
  rw [count_iff]
  constructor
  · rintro ⟨h, rfl⟩
    exact Nat.nth_count (p := selected P t) h
  rintro rfl
  exact ⟨Nat.nth_mem_of_infinite hp _, Nat.count_nth_of_infinite hp _⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
