/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDuality
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import TopologyByExample.Spaces.SparseTwin014
public import Mathlib.GroupTheory.Finiteness

/-!
# Finite generation of the dual from a finite separating family

A character outside the span gives a nontrivial abstract character on the
quotient. Evaluation duality realizes it at a point annihilated by the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

/-- An abstract abelian group has enough characters into the circle. -/
theorem circle_separates {B : Type} [CommGroup B] {b : B} (hb : b ≠ 1) :
    ∃ p : B →* Circle, p b ≠ 1 := by
  obtain ⟨c, hc⟩ := Wallace.exists_unit_character_apply_ne_zero
    (show Additive.ofMul b ≠ 0 from hb)
  let p : B →* Circle :=
    { toFun := fun x ↦ AddCircle.toCircle (c (Additive.ofMul x))
      map_one' := by simp
      map_mul' := fun x y ↦ by simp [AddCircle.toCircle_add] }
  refine ⟨p, fun h ↦ hc (AddCircle.injective_toCircle one_ne_zero ?_)⟩
  rw [AddCircle.toCircle_zero]
  exact h

omit [IsTopologicalGroup A] [T2Space A] in
/-- A point-separating family generates the whole dual. -/
theorem generates_dual (S : Set Char)
    (h : ∀ a : A, (∀ χ ∈ S, χ a = 1) → a = 1) : Subgroup.closure S = ⊤ := by
  let N := Subgroup.closure S
  let q := QuotientGroup.mk' N
  by_contra he
  obtain ⟨χ, hχ⟩ := exists_mem_notMem_of_lt (lt_top_iff_ne_top.mpr he)
  obtain ⟨p, hp⟩ := circle_separates
    (show q χ ≠ 1 from fun e ↦ hχ.2 (QuotientGroup.eq_one_iff _ |>.mp e))
  obtain ⟨a, ha⟩ := CompactAbelian.exists_evaluation (p.comp q)
  have h₁ : a = 1 := by
    apply h
    intro ψ hψ
    rw [← ha, MonoidHom.comp_apply,
      show q ψ = 1 from (QuotientGroup.eq_one_iff _).mpr (Subgroup.subset_closure hψ), map_one]
  apply hp
  change (p.comp q) χ = 1
  rw [ha, h₁, map_one]

omit [T2Space A] in
/-- Quotient characters distinguish a point outside a closed subgroup. -/
theorem separates_closed (N : Subgroup A) (hn : IsClosed (N : Set A)) {x : A} (hx : x ∉ N) :
    ∃ χ : Char, χ x ≠ 1 ∧ ∀ y ∈ N, χ y = 1 := by
  let q := QuotientGroup.mk' N
  obtain ⟨ψ, hp⟩ := charsSeparate_of_compact (A ⧸ N) (q x)
    (fun h ↦ hx ((QuotientGroup.eq_one_iff _).mp h))
  let χ : Char := ⟨ψ.toMonoidHom.comp q, ψ.continuous.comp continuous_quotient_mk'⟩
  refine ⟨χ, hp, fun y hy ↦ ?_⟩
  change ψ (q y) = 1
  rw [show q y = 1 from (QuotientGroup.eq_one_iff _).mpr hy, map_one]

end TopologyByExample.HereditaryNss
