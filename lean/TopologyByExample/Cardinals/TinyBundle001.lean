/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Basic
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.VaughanSpace
import Mathlib.SetTheory.Cardinal.Pigeonhole
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle001`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardTreeModels
section _Consolidated_001

/-!
# Varying the ultrafilters in a countable tree layer

Quantify over witnesses to the same existence theorem used to build the
space. The induced topology of the original layer satisfies this description.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter

namespace TopologyByExample.Cardinals.Standard

open Kannan

/-- The π-weight of layer zero can be κ for some choice of incomparable
ultrafilters refining the specified row filter. -/
def AdmitsTreePiWeight (κ : Cardinal.{0}) : Prop :=
  ∃ v : ℕ → Ultrafilter D, (∀ n, (v n : Filter D) ≤ rows) ∧
    (∀ i j, i ≠ j → ∀ g : D → D, (v i).map g ≠ v j) ∧
    ∃ t : TopologicalSpace Node, (∀ A, @IsOpen Node t A ↔
      ∀ x ∈ A, ∀ᶠ d in (v (label (0, x)) : Filter D), d :: x ∈ A) ∧
      @piWeight Node t = κ

/-- The original layer supplies an instance of the parameterised problem. -/
theorem admits_treePiWeight : AdmitsTreePiWeight (piWeight RigidTreeLayer.X) := by
  refine ⟨exists_incomparable.choose, exists_incomparable.choose_spec.1,
    exists_incomparable.choose_spec.2, inferInstanceAs (TopologicalSpace RigidTreeLayer.X),
    fun _ ↦ RigidTreeLayer.isOpen_iff_treeOpen, rfl⟩

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardFanOrder
section _Consolidated_002

/-!
# An order of functions associated to the ordinal fan

On non-limit columns of colour false use thresholds locally bounded,
up to finitely many exceptions, by the fixed coherent family. The order
on the thresholds themselves is pointwise. Given countably many thresholds,
find one initial segment in which each repeats a value infinitely often.
The corresponding member of the coherent family escapes all of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open OmegaOne VaughanSpace

/-- Ordinary columns with a tip of colour false. -/
abbrev Column := {a : OmegaOne // ¬ IsSuccLimit a ∧ tipColour a = false}

/-- Exceptions to domination by the coherent function on the given initial segment. -/
def exceptions (g : Column → ℕ) (μ : OmegaOne) : Set Column :=
  {j | j.val < μ ∧ coherentSeq μ j.val < g j}

/-- Pointwise order on the thresholds dominated modulo finite exceptions on each segment. -/
abbrev Poset := {g : Column → ℕ // ∀ μ, (exceptions g μ).Finite}

theorem smallChanges {a b : OmegaOne} (h : b < a) :
    {j : Column | j.val < b ∧ coherentSeq a j.val ≠ coherentSeq b j.val}.Finite :=
  (finite_coherentSeq_ne h).preimage Subtype.val_injective.injOn

/-- The coherent function on one initial segment, extended by zero. -/
def segment (μ : OmegaOne) : Poset := by
  refine ⟨fun j ↦ if j.val < μ then coherentSeq μ j.val else 0, fun b ↦ ?_⟩
  rcases lt_trichotomy μ b with h | rfl | h
  · refine (smallChanges h).subset fun j hj ↦ ?_
    simp only [exceptions, mem_ofPred_eq] at hj
    split at hj
    · exact ⟨by assumption, hj.2.ne⟩
    omega
  · refine (finite_empty).subset fun j hj ↦ ?_
    have h := hj.2
    simp [hj.1] at h
  · refine (smallChanges h).subset fun j hj ↦ ?_
    have he := hj.2
    simp only [hj.1.trans h] at he
    exact ⟨hj.1, he.ne'⟩

private theorem large_column : #ℕ < #Column := by
  rw [mk_nat]
  by_contra! h
  have : Countable Column := mk_le_aleph0_iff.mp h
  obtain ⟨a, ha⟩ := bddAbove_of_countable (countable_range (Subtype.val : Column → OmegaOne))
  obtain ⟨b, hab, hb, hc⟩ := exists_gt_tipColour a false
  exact hab.not_ge (ha (mem_range_self (⟨b, hb, hc⟩ : Column)))

/-- No countable family of thresholds is cofinal. -/
theorem uncountable_cof : ℵ₁ ≤ Order.cof Poset := by
  rw [Order.le_cof_iff]
  intro S hs
  rw [aleph_one_le_iff]
  by_contra! hc
  have : Countable S := mk_le_aleph0_iff.mp hc
  have hex (g : S) : ∃ n : ℕ, ∃ D : Set Column, D.Countable ∧ D.Infinite ∧
      ∀ j ∈ D, g.val.val j = n := by
    obtain ⟨n, hn⟩ := exists_infinite_fiber' g.val.val large_column
    obtain ⟨D, hD, hd, hi⟩ := Set.Infinite.exists_subset_countable_infinite
      (show (g.val.val ⁻¹' {n}).Infinite from fun h ↦ @not_finite _ hn h.to_subtype)
    exact ⟨n, D, hd, hi, fun _ h ↦ hD h⟩
  choose n D hd hi he using hex
  obtain ⟨a, ha⟩ := bddAbove_of_countable ((countable_iUnion hd).image Subtype.val)
  obtain ⟨g, hg, hle⟩ := hs (segment (succ a))
  let f : S := ⟨g, hg⟩
  refine hi f (((finite_coherentSeq_le (succ a) (n f)).preimage
    (Subtype.val_injective (p := fun a ↦ ¬ IsSuccLimit a ∧ tipColour a = false)).injOn).subset ?_)
  intro j hj
  have hj' : j.val < succ a := (ha (mem_image_of_mem _
    (mem_iUnion.mpr ⟨f, hj⟩))).trans_lt (lt_succ a)
  refine ⟨hj', ?_⟩
  have h := hle j
  rw [← he f j hj]
  simpa only [segment, hj', ite_true] using h

theorem cof_bound : Order.cof Poset ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  refine (Order.cof_le_cardinalMk _).trans ((mk_set_le
    {g : Column → ℕ | ∀ μ, (exceptions g μ).Finite}).trans ?_)
  rw [← power_def, mk_nat]
  calc
    (ℵ₀ : Cardinal.{0}) ^ #Column ≤ (2 ^ ℵ₁) ^ #Column :=
      power_le_power_right (aleph0_lt_aleph_one.le.trans (cantor _).le)
    _ ≤ (2 ^ ℵ₁) ^ (ℵ₁ : Cardinal.{0}) :=
      power_le_power_left (power_ne_zero _ two_ne_zero)
        ((mk_le_of_injective (Subtype.val_injective (p := fun a ↦
          ¬ IsSuccLimit a ∧ tipColour a = false))).trans_eq mk_omegaOne)
    _ = 2 ^ (ℵ₁ : Cardinal.{0}) := by rw [← power_mul, mul_eq_self aleph0_lt_aleph_one.le]

end OrdinalFanOrder

/-- The ordinal fan's threshold cofinality, including the bound from the original space. -/
def ordinalFanCof : Cardinal.{0} := max ℵ₁ (Order.cof OrdinalFanOrder.Poset)

theorem ordinalFanCof_eq : ordinalFanCof = Order.cof OrdinalFanOrder.Poset :=
  max_eq_right OrdinalFanOrder.uncountable_cof

theorem aleph_one_le_ordinalFanCof : ℵ₁ ≤ ordinalFanCof := le_max_left _ _

theorem ordinalFanCof_le_power_one : ordinalFanCof ≤ 2 ^ (ℵ₁ : Cardinal.{0}) :=
  ordinalFanCof_eq.trans_le OrdinalFanOrder.cof_bound

assert_standard_axioms ordinalFanCof_eq
assert_standard_axioms ordinalFanCof_le_power_one

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_002
