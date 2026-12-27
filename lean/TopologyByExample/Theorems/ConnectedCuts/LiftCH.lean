/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftRecursion
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A Boolean lift under the continuum hypothesis

There are at most continuum many requirements. Under the continuum
hypothesis the well order of all countable ordinals therefore gives
a schedule with countable initial segments. No extra assumption enters
the individual extension steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

open Cardinal
open scoped Ordinal

/-- A requirement can be encoded by a subset of a countable set. -/
theorem requirement_cardinal : #Requirement ≤ 𝔠 := by
  let T := (Coordinate × Scalar) ⊕ (Point × Point)
  let code : Requirement → Set T := fun d ↦ {p | Sum.elim
    (fun i : Coordinate × Scalar ↦ d.1.val i.1 = i.2) (fun x ↦ d.2 = x) p}
  have hi : Injective code := by
    intro d e he
    apply Prod.ext
    · apply Subtype.ext
      funext i
      exact (show d.1.val i = e.1.val i ↔ e.1.val i = e.1.val i from
        Set.ext_iff.mp he (.inl (i, e.1.val i))).mpr rfl
    exact (show d.2 = e.2 ↔ e.2 = e.2 from Set.ext_iff.mp he (.inr e.2)).mpr rfl
  calc
    #Requirement ≤ #(Set T) := mk_le_of_injective hi
    _ = 2 ^ #T := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

theorem schedule (h : continuum.{0} = aleph 1) :
    ∃ d : (ω₁ : Ordinal.{0}).ToType → Requirement, Surjective d := by
  let x : Point := (basisPoint 0, false)
  have : Nonempty Requirement := ⟨⟨1, one_mem_subgroup⟩, x, x⟩
  have hc : #Requirement ≤ #((ω₁ : Ordinal.{0}).ToType) := by
    rw [mk_toType, Ordinal.card_omega, ← h]
    exact requirement_cardinal
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- Under CH there is a point-separating lift with both cut invariants. -/
theorem exists_solution (h : continuum.{0} = aleph 1) : ∃ B, Solution B := by
  obtain ⟨d, hd⟩ := schedule h
  have hc (a : (ω₁ : Ordinal.{0}).ToType) : (Iio a).Countable := by
    let e := (Ordinal.ToType.mk (o := (ω₁ : Ordinal.{0}))).symm
    have hi : Injective (fun b ↦ (e b).val) := Subtype.val_injective.comp e.injective
    exact ((countable_Iio_of_lt_omega_one (e a).property).preimage hi).mono
      fun _ hb ↦ e.strictMono hb
  obtain ⟨B, hB, hp⟩ := collect_meets hc d hd
  exact ⟨B, solution_of_meets hB hp⟩

theorem Solution.unsplittable {B : Set Potential} (h : Solution B) (χ : Coordinate → Bool) :
    ∃ f ∈ cut '' B, f ≠ 0 ∧ ∃ b : Bool, ∀ i, f i ≠ 0 → χ i = b := by
  obtain ⟨f, hf, hn, b, hb⟩ := exists_nonzero_monochromatic_support χ
  exact ⟨f, h.covers hf, hn, b, hb⟩

theorem Solution.no_finite_cut {B : Set Potential} (h : Solution B) {f : Bits}
    (hf : f ∈ cut '' B) (hs : (support f).Finite) : f = 0 := by
  obtain ⟨a, ha, rfl⟩ := hf
  exact Classical.byContradiction fun hn ↦ h.infinite_support ha hn hs

end Lift

end TopologyByExample.ConnectedCuts.Boolean
