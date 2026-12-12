/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Stages
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Pressing down the projections

The proof of stationarity generalizes the argument for ω₁ below ω₂ in
`TopologyByExample.Theorems.DowkerAlephTwo.Ordinals.isStationary_E`.
It uses Mathlib's club enumeration and pressing-down theorem.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.Solutions.ScottBool

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

open Ordinal in
/-- Below a regular μ, points of any prescribed infinite regular cofinality κ < μ
form a stationary set. -/
theorem stationary_cof (μ κ : Cardinal.{0}) (hμ : μ.IsRegular) (hκ : κ.IsRegular) (hlt : κ < μ) :
    IsStationary {i : μ.ord.ToType | Order.cof (Iio i) = κ} := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  intro C hC
  let x : I := Ordinal.enum (α := I) (· < ·) ⟨κ.ord, by simpa [I] using ord_strictMono hlt⟩
  have hx : Order.cof (Iio x) = κ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, hκ.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := Order.cof_ne_zero_iff.mp (hx ▸ hκ.ne_zero)
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have ht : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc := Order.cof_eq_one_iff.mpr ⟨_, ht⟩
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' (hx.symm.trans hc)
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcf : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcf).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- A value appearing strictly earlier in a chain whose stages are all small
is constant on a stationary subset of its stationary domain. -/
theorem stationary_constant_of_earlier {I B : Type} [LinearOrder I] [WellFoundedLT I]
    [IsRegularCardinalOrder I] {S : Set I} (hs : IsStationary S) (hco : Order.cof I ≠ ℵ₀)
    (C : I → Set B) (hc : ∀ i, #(C i) < Order.cof I) (f : I → B)
    (he : ∀ i ∈ S, ∃ j < i, f i ∈ C j) :
    ∃ b : B, IsStationary (S ∩ f ⁻¹' {b}) := by
  classical
  let r i := if hi : i ∈ S then (he i hi).choose else i
  have hr : ∀ i ∈ S, r i < i := fun i hi ↦ by
    simpa [r, hi] using (he i hi).choose_spec.1
  obtain ⟨j, hj⟩ := exists_isStationary_preimage_singleton hco hs hr
  let F (b : C j) := S ∩ f ⁻¹' {b.val}
  have hU : IsStationary (⋃ b, F b) := hj.mono (by
    rintro i ⟨hi, hij⟩
    have hij' : r i = j := hij
    have hm : f i ∈ C j := by simpa [← hij', r, hi] using (he i hi).choose_spec.2
    exact mem_iUnion.mpr ⟨⟨f i, hm⟩, hi, rfl⟩)
  obtain ⟨b, hb⟩ := (isStationary_iUnion_iff hco (by simpa using hc j)).mp hU
  exact ⟨b.val, hb⟩

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
