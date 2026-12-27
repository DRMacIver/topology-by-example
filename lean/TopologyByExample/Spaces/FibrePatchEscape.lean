/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCarrier
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Nonempty decreasing clopens in each carrier

Clopen cylinders shrink to a fibre. Successively delete one open
sheet at each point above the central code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Filter PiNat
open TwinPatches (cyl_clopen)

/-- The first omitted level gives a continuous unbounded real function. -/
theorem not_pseudocompact_of_missing {X : Type*} [TopologicalSpace X] {V : ℕ → Set X}
    (hv : ∀ n, IsClopen (V n)) (ha : Antitone V)
    (hn : ∀ n, (V n).Nonempty) (he : ∀ x, ∃ n, x ∉ V n) : ¬PseudocompactSpace X := by
  classical
  let k := fun x ↦ Nat.find (he x)
  let f := fun x ↦ (k x : ℝ)
  have hf : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro x
    have hm : x ∈ (V (k x))ᶜ ∩ ⋂ n ∈ Iio (k x), V n :=
      ⟨Nat.find_spec (he x), mem_iInter₂.mpr fun n h ↦ not_not.mp (Nat.find_min (he x) h)⟩
    have ho : IsOpen ((V (k x))ᶜ ∩ ⋂ n ∈ Iio (k x), V n) :=
      (hv _).1.isOpen_compl.inter ((finite_Iio _).isOpen_biInter fun i _ ↦ (hv i).2)
    refine (continuousAt_const (y := f x)).congr_of_eventuallyEq ?_
    filter_upwards [ho.mem_nhds hm] with y hy
    have h : k y = k x := le_antisymm (Nat.find_min' (he y) hy.1)
      (le_of_not_gt fun h ↦ Nat.find_spec (he y) (mem_iInter₂.mp hy.2 _ h))
    simp only [f, h]
  intro hp
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range (X := X) ⟨f, hf⟩
  obtain ⟨n, hn'⟩ := exists_nat_gt b
  obtain ⟨x, hx⟩ := hn n
  have hh : f x ≤ b := hb (mem_range_self x)
  exact Nat.find_spec (he x) (ha (Nat.cast_le.mp (hh.trans hn'.le)) hx)

theorem Carrier.not_pseudocompact {Y : Type} [TopologicalSpace Y] [Countable Y]
    [Nonempty Y] [T2Space Y] (D : Carrier Y) : ¬PseudocompactSpace D.Space := by
  let M := D.system
  obtain ⟨v, hv⟩ := exists_surjective_nat Y
  obtain ⟨E, he, hh⟩ := condensation_set (M.fullCodes D.region)
  obtain ⟨a, ha, han⟩ := outside D.many he
  let K n := ⋃ i ∈ Iic n, M.sheet (a, v i)
  let U n := (M.code ⁻¹' cylinder a n) \ K n
  let V n := (Subtype.val : D.Space → M.Space) ⁻¹' U n
  apply not_pseudocompact_of_missing (V := V)
  · intro n
    have hk : IsClopen (K n) :=
      (finite_Iic n).isClopen_biUnion fun i _ ↦ M.sheet_clopen _
    exact (((cyl_clopen a n).preimage M.continuous_code).diff hk).preimage continuous_subtypeVal
  · intro n m h x hx
    refine ⟨cylinder_anti _ h hx.1, fun he' ↦ ?_⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp he'
    exact hx.2 (mem_iUnion₂.mpr ⟨i, le_trans hi h, hm⟩)
  · intro n
    have hc : (K n).Countable :=
      (finite_Iic _).countable.biUnion fun i _ ↦ M.sheet_countable _
    have hu := hh _ ha han _ ((cyl_clopen a n).2.mem_nhds (self_mem_cylinder _ _))
    obtain ⟨b, ⟨hb, hb'⟩, hn⟩ := outside hu (hc.image M.code)
    exact ⟨⟨M.point (b, v 0), hb _⟩, hb', fun e ↦ hn (mem_image_of_mem M.code e)⟩
  intro x
  obtain ⟨⟨b, y⟩, hxy⟩ := M.point.surjective x.val
  by_cases h : b = a
  · subst b
    obtain ⟨n, rfl⟩ := hv y
    refine ⟨n, fun hx ↦ hx.2 (mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, ?_⟩)⟩
    exact hxy ▸ M.sheet_mem _
  refine ⟨firstDiff b a + 1, fun hx ↦ ?_⟩
  have hm : M.code x.val ∈ cylinder a (firstDiff b a + 1) := hx.1
  rw [← hxy] at hm
  exact apply_firstDiff_ne h (hm _ (Nat.lt_succ_self _))

end TopologyByExample.FibrePatches
