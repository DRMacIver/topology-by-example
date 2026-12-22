/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Cardinal bounds on sums, products and one-point compactifications

Smallness below every measurable cardinal, strict bounds by `2 ^ 𝔠` and cardinality `ℵ₁` pass
through the finite constructions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v}

namespace BelowMeasurable

/-- Adjoining a point preserves smallness. -/
theorem onePoint (h : BelowMeasurable X) : BelowMeasurable (OnePoint X) := by
  classical
  constructor
  intro w hw
  by_contra! hn
  have hc : ({OnePoint.infty}ᶜ : Set (OnePoint X)) ∈ w :=
    Ultrafilter.compl_mem_iff_notMem.mpr (hn _)
  by_cases hX : Nonempty X
  · obtain ⟨x₀⟩ := hX
    obtain ⟨x, hx⟩ := fiber w hw h (fun z : OnePoint X ↦ z.elim x₀ id)
    refine hn x (mem_of_superset (inter_mem hx hc) ?_)
    rintro z ⟨hz, hz'⟩
    induction z using OnePoint.rec with
    | infty => exact absurd rfl hz'
    | coe z => exact congrArg _ hz
  · refine hn .infty (mem_of_superset univ_mem fun z _ ↦ ?_)
    induction z using OnePoint.rec with
    | infty => rfl
    | coe z => exact absurd ⟨z⟩ hX

/-- A product of two small sets is small. -/
theorem prod (h : BelowMeasurable X) (k : BelowMeasurable Y) : BelowMeasurable (X × Y) := by
  constructor
  intro w hw
  obtain ⟨x, hx⟩ := fiber w hw h Prod.fst
  obtain ⟨y, hy⟩ := fiber w hw k Prod.snd
  exact ⟨(x, y), mem_of_superset (inter_mem hx hy) fun z hz ↦ Prod.ext hz.1 hz.2⟩

/-- A sum of two small sets is small. -/
theorem sum (h : BelowMeasurable X) (k : BelowMeasurable Y) : BelowMeasurable (X ⊕ Y) := by
  refine of_injective (Y := OnePoint X × OnePoint Y)
    (f := Sum.elim (fun x ↦ (x, .infty)) fun y ↦ (.infty, y)) ?_ ?_
  · rintro (x | x) (y | y) h
    · exact congrArg _ (OnePoint.coe_injective (congrArg Prod.fst h))
    · exact absurd (congrArg Prod.fst h) (OnePoint.coe_ne_infty x)
    · exact absurd (congrArg Prod.fst h).symm (OnePoint.coe_ne_infty y)
    · exact congrArg _ (OnePoint.coe_injective (congrArg Prod.snd h))
  · exact prod (onePoint h) (onePoint k)

end BelowMeasurable

namespace CardinalBounds

/-- Adjoining a point does not affect a strict bound by `2 ^ 𝔠`. -/
theorem lt_powerContinuum_onePoint : #(OnePoint X) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  change #(Option X) < _ ↔ _
  rw [mk_option]
  have hi : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 := aleph0_le_continuum.trans (Cardinal.cantor _).le
  exact ⟨fun h ↦ (self_le_add_right _ _).trans_lt h, 
    fun h ↦ add_lt_of_lt hi h (one_lt_aleph0.trans_le hi)⟩

/-- A nonempty product lies below `2 ^ 𝔠` exactly when both factors do. -/
theorem lt_powerContinuum_prod [Nonempty X] [Nonempty Y] :
    #(X × Y) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 ∧ #Y < 2 ^ 𝔠 := by
  have hl (Z : Type u) : #Z < 2 ^ 𝔠 ↔ lift.{v} #Z < 2 ^ 𝔠 := by
    rw [← lift_lt.{u, v}]; simp
  have hr (Z : Type v) : #Z < 2 ^ 𝔠 ↔ lift.{u} #Z < 2 ^ 𝔠 := by
    rw [← lift_lt.{v, u}]; simp
  rw [hl X, hr Y, mk_prod]
  have hi : ℵ₀ ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := aleph0_le_continuum.trans (Cardinal.cantor _).le
  refine ⟨fun h ↦ ⟨?_, ?_⟩, fun h ↦ mul_lt_of_lt hi h.1 h.2⟩
  · exact (le_mul_right (by simp)).trans_lt h
  · exact (le_mul_left (by simp)).trans_lt h

/-- A summand of size `ℵ₁` dominates a summand of size at most `ℵ₁` to its right. -/
theorem alephOne_sum_left (h : #X = ℵ₁) (k : #Y ≤ ℵ₁) : #(X ⊕ Y) = ℵ₁ := by
  have h' : lift.{v} #X = ℵ₁ := by rw [h]; simp
  have k' : lift.{u} #Y ≤ ℵ₁ := by simpa using lift_le.{u}.mpr k
  rw [mk_sum, h']
  exact add_eq_left (aleph0_le_aleph 1) k'
/-- A summand of size `ℵ₁` dominates a summand of size at most `ℵ₁` to its left. -/
theorem alephOne_sum_right (h : #X ≤ ℵ₁) (k : #Y = ℵ₁) : #(X ⊕ Y) = ℵ₁ := by
  have h' : lift.{u} #Y = ℵ₁ := by rw [k]; simp
  have k' : lift.{v} #X ≤ ℵ₁ := by simpa using lift_le.{v}.mpr h
  rw [mk_sum, h']
  exact add_eq_right (aleph0_le_aleph 1) k'

/-- A space that injects into a set of size `ℵ₁` is countable or has size `ℵ₁`. -/
private theorem countable_or_alephOne (h : lift.{v} #X ≤ ℵ₁) : Countable X ∨ #X = ℵ₁ := by
  have h' : #X ≤ ℵ₁ := by
    rw [← Cardinal.lift_le.{v}]
    simpa using h
  rcases h'.lt_or_eq with hlt | heq
  · refine Or.inl (mk_le_aleph0_iff.mp ?_)
    rwa [← succ_aleph0, Order.lt_succ_iff] at hlt
  · exact Or.inr heq

/-- If a sum has size `ℵ₁`, then each summand is countable or has size `ℵ₁`. -/
theorem alephOne_of_sum (h : #(X ⊕ Y) = ℵ₁) :
    (Countable X ∨ #X = ℵ₁) ∧ (Countable Y ∨ #Y = ℵ₁) := by
  rw [mk_sum] at h
  exact ⟨countable_or_alephOne.{u, v} (h ▸ self_le_add_right _ _),
    countable_or_alephOne.{v, u} (h ▸ self_le_add_left _ _)⟩

/-- If a product of nonempty spaces has size `ℵ₁`, then each factor is countable or has
size `ℵ₁`. -/
theorem alephOne_of_prod [Nonempty X] [Nonempty Y] (h : #(X × Y) = ℵ₁) :
    (Countable X ∨ #X = ℵ₁) ∧ (Countable Y ∨ #Y = ℵ₁) := by
  rw [mk_prod] at h
  have hX : lift.{v} #X ≠ 0 := by simp
  have hY : lift.{u} #Y ≠ 0 := by simp
  exact ⟨countable_or_alephOne.{u, v} (h ▸ le_mul_right hY),
    countable_or_alephOne.{v, u} (h ▸ le_mul_left hX)⟩

/-- If the one-point compactification has size `ℵ₁`, then so has the space. -/
theorem alephOne_of_onePoint (h : #(OnePoint X) = ℵ₁) : #X = ℵ₁ := by
  have h' : #X + 1 = ℵ₁ := (mk_option (α := X)).symm.trans h
  have hX : ℵ₀ ≤ #X := by
    by_contra hlt
    exact ((aleph0_le_aleph 1).trans_eq h'.symm).not_gt
      (add_lt_aleph0 (not_le.mp hlt) one_lt_aleph0)
  rwa [add_one_eq hX] at h'

end CardinalBounds

end TopologyByExample
