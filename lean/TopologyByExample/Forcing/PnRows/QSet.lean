/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.PnRows.Kinds
import TopologyByExample.Forcing.PnRows.RowSouslin

/-!
# A `Q`-set from an iteration with four kinds of iterands

* `IsKindBook`: the iterands of an iteration are of the kinds described by `IsKind`.
* `IsKindBook.existsQSetIn`: the coded reals of the ground model form a `Q`-set in the last model.
* `IsKindBook.not_existsBinarySouslinTreeIn`: the last model has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs Avoid

variable {M : CTM.{u}}

/-- All iterands are of the kinds described by `IsKind`, and each name for a relation is listed at
arbitrarily late stages. -/
structure IsKindBook (B : Book M) (A B₀ m : ZFSet.{u}) : Prop where
  /-- The stages use their names. -/
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  /-- At each stage some name is listed. -/
  stage : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
        (B.listed (B.index_lt hα) F K)
  /-- Each name is listed at arbitrarily late stages. -/
  late : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
        (B.listed (B.index_lt hα) F K)

/-- A relation without successors of `1` is not a Souslin order. -/
theorem not_isSouslinOrder_of_one {T : Set ZFSet.{u}} {S : ZFSet.{u}}
    (h : ∀ y, ZFSet.pair (zfNat 1) y ∉ S) : ¬ IsSouslinOrder T (aleph1In M.carrier) S := fun hS ↦ by
  have h1 : zfNat.{u} 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  obtain ⟨y, -, -, hy⟩ := hS.above _ h1 _ h1
  exact h y hy

namespace IsKindBook

variable {B : Book M} {A B₀ m : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The last model has no Souslin trees. -/
theorem not_existsBinarySouslinTreeIn (h : IsKindBook B A B₀ m)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_destroys B h.good (fun F hF γ hγ ↦ by
    obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).souslin⟩) hG

/-- **The `Q`-set.** The coded reals form an uncountable `Q`-set in the last model. -/
theorem existsQSetIn (h : IsKindBook B A B₀ m) {x i : ZFSet.{u}} (hB : Codes M.carrier x i B₀)
    (hm : ∀ ξ, ZFSet.pair ∅ ξ ∉ m) (hG : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  refine Avoid.existsQSetIn_of_late M B.mem B.func hB hG fun S hS0 hS F₀ hF₀ α₀ hα₀ hF₀α ↦ ?_
  obtain ⟨α, hα, hα₀α, hkind⟩ := h.late F₀ hF₀ α₀ hα₀
  have hk := hkind _ (FilteredBook.isGeneric_stage M B.mem B.func hα hG)
  rw [show B.listed (B.index_lt hα) F₀ _ = S from hF₀α α hα hα₀α] at hk
  refine ⟨α, hα, hα₀α, h.good α hα, hk.avoid (not_isSouslinOrder_of_one fun y hy ↦
    empty_ne_zfNat_one (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (hS hy)).1).symm)
      (fun he ↦ hS0 ((ZFSet.eq_empty _).mpr fun z hz ↦ ?_)) hS0⟩
  obtain ⟨a, ha, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (hS hz)
  obtain rfl := ZFSet.mem_singleton.mp ha
  exact hm ξ (he ▸ hz)

end IsKindBook

assert_standard_axioms IsKindBook.existsQSetIn

end TopologyByExample.Forcing.PnRows
