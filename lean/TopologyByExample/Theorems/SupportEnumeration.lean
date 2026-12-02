/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleCodes
public import Mathlib.Data.Nat.Nth
public import Mathlib.Topology.Instances.Nat

/-!
# Continuous increasing enumeration of infinite supports

An infinite binary support has a unique increasing enumeration. Each value
of this enumeration is determined by a finite binary prefix, so enumeration
is continuous into Baire space. Range coding and enumeration are inverse on
strictly increasing functions. These interfaces are used for the Menger
example whose complement enumerations remain unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The binary sequences with infinite support. -/
def infiniteSupport : Set (ℕ → Bool) := finiteSupportᶜ

/-- Increasing enumeration of the true coordinates of an infinite-support sequence. -/
def supportEnum (x : infiniteSupport) : ℕ → ℕ := Nat.nth (fun k ↦ x.val k = true)

/-- The enumeration is strictly increasing. -/
theorem strictMono_supportEnum (x : infiniteSupport) : StrictMono (supportEnum x) :=
  Nat.nth_strictMono x.property

/-- Its range is the original support. -/
theorem range_supportEnum (x : infiniteSupport) : range (supportEnum x) = support x.val :=
  Nat.range_nth_of_infinite x.property

/-- Each enumerated coordinate belongs to the support. -/
theorem supportEnum_mem (x : infiniteSupport) (n : ℕ) : x.val (supportEnum x n) = true :=
  Nat.nth_mem_of_infinite x.property n

/-- The initial count before the n-th enumerated coordinate is exactly n. -/
theorem count_supportEnum (x : infiniteSupport) (n : ℕ) :
    Nat.count (fun k ↦ x.val k = true) (supportEnum x n) = n :=
  Nat.count_nth_of_infinite x.property n

/-- Coding an enumeration recovers its binary sequence. -/
theorem rangeCode_supportEnum (x : infiniteSupport) : rangeCode (supportEnum x) = x.val := by
  funext n
  have he : (rangeCode (supportEnum x) n = true) ↔ (x.val n = true) := by
    change n ∈ support (rangeCode (supportEnum x)) ↔ n ∈ support x.val
    rw [support_rangeCode, range_supportEnum]
  cases h₁ : rangeCode (supportEnum x) n <;> cases h₂ : x.val n <;> simp_all

/-- Enumerating the range code of an increasing function recovers the function. -/
theorem supportEnum_rangeCode {f : ℕ → ℕ} (hf : StrictMono f) :
    supportEnum ⟨rangeCode f, rangeCode_notMem_finiteSupport hf⟩ = f := by
  apply eq_of_strictMono_of_range_eq (strictMono_supportEnum _) hf
  rw [range_supportEnum, support_rangeCode]

/-- A prefix through the n-th true coordinate determines that enumeration value. -/
theorem supportEnum_eq_of_prefix {x y : infiniteSupport} (n : ℕ)
    (h : y.val ∈ PiNat.cylinder x.val (supportEnum x n + 1)) :
    supportEnum y n = supportEnum x n := by
  classical
  have htrue : y.val (supportEnum x n) = true :=
    (h _ (Nat.lt_succ_self _)).trans (supportEnum_mem x n)
  have he : (Finset.range (supportEnum x n)).filter (fun k ↦ y.val k = true) =
      (Finset.range (supportEnum x n)).filter (fun k ↦ x.val k = true) := by
    apply Finset.filter_congr
    intro k hk
    rw [h k ((Finset.mem_range.mp hk).trans (Nat.lt_succ_self _))]
  have hcount : Nat.count (fun k ↦ y.val k = true) (supportEnum x n) = n := by
    rw [Nat.count_eq_card_filter_range, he, ← Nat.count_eq_card_filter_range]
    exact count_supportEnum x n
  have hn := Nat.nth_count (p := fun k ↦ y.val k = true) htrue
  rw [hcount] at hn
  exact hn

/-- Increasing support enumeration is continuous into Baire space. -/
theorem continuous_supportEnum : Continuous supportEnum := by
  apply continuous_pi
  intro n
  apply continuous_discrete_rng.mpr
  intro k
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hV : Subtype.val ⁻¹' PiNat.cylinder x.val (supportEnum x n + 1) ∈ 𝓝 x :=
    IsOpen.mem_nhds
      ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x.val _).preimage continuous_subtypeVal)
      (fun _ _ ↦ rfl)
  filter_upwards [hV] with y hy
  exact (supportEnum_eq_of_prefix n hy).trans hx

end TopologyByExample.ScaleSets
