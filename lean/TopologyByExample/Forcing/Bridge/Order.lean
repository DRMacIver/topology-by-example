/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Universe
public import Mathlib.Order.DirSupClosed
public import Mathlib.Order.Interval.Set.InitialSeg
public import Mathlib.Order.SuccPred.InitialSeg

/-!
# Order-theoretic transfer between ordinal types and von Neumann ordinals

Further pieces of the transfer kit of `TopologyByExample.Forcing.Bridge.Universe`, for comparing
the forcing library's combinatorial notions on a von Neumann ordinal `o.toZFSet` with Lean-level
notions on `o.ToType`.

## Main results

* `mem_toZFSetOrderIso_iff`: the elements of the von Neumann ordinal of `a` are those of the
  earlier elements.
* `isLimitOrdinal_toZFSetOrderIso_iff`: the library's limit ordinals correspond to successor
  limits of `o.ToType`.
* `sep_toZFSet_eq_setEquivSubset`: a separation subset of `o.toZFSet` is the image of a `Set`.
* `card_setEquivSubset_le_aleph0_iff`: the corresponding `ZFSet` is countable iff the set is.
* `dirSupClosed_iff_forall_isCofinal_Iio`: in a linear order, closure under directed suprema is
  closure under limits of cofinal subsets of initial segments.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### Closure under directed suprema in a linear order -/

/-- In a linear order, a set is closed under suprema of nonempty directed subsets iff it contains
every `a` that has something below it and below which the set is cofinal. -/
theorem dirSupClosed_iff_forall_isCofinal_Iio {α : Type*} [LinearOrder α] {s : Set α} :
    DirSupClosed s ↔ ∀ a, (∃ b, b < a) → (∀ b < a, ∃ c ∈ s, b < c ∧ c < a) → a ∈ s := by
  constructor
  · intro hs a ⟨b₀, hb₀⟩ hcof
    obtain ⟨c₀, hc₀, -, hc₀a⟩ := hcof b₀ hb₀
    refine hs (d := s ∩ Set.Iio a) Set.inter_subset_left ⟨c₀, hc₀, hc₀a⟩
      (.of_linearOrder _) ⟨fun c hc => hc.2.le, fun u hu => ?_⟩
    by_contra! hua
    obtain ⟨c, hc, huc, hca⟩ := hcof u hua
    exact (hu ⟨hc, hca⟩).not_gt huc
  · intro hs d hds ⟨c₀, hc₀⟩ _ a ha
    by_cases had : a ∈ d
    · exact hds had
    · have hlt : ∀ c ∈ d, c < a := fun c hc =>
        (ha.1 hc).lt_of_ne fun h => had (h ▸ hc)
      refine hs a ⟨c₀, hlt c₀ hc₀⟩ fun b hb => ?_
      by_contra! hno
      exact hb.not_ge (ha.2 fun c hc => not_lt.mp fun hbc => (hno c (hds hc) hbc).not_gt
        (hlt c hc))

/-! ### Elements of von Neumann ordinals -/

variable {o : Ordinal.{u}}

/-- The von Neumann ordinal corresponding to an element of `o.ToType` is a subset of
`o.toZFSet`. -/
theorem toZFSetOrderIso_subset (a : o.ToType) :
    (toZFSetOrderIso o a : ZFSet.{u}) ⊆ o.toZFSet :=
  (ZFSet.isOrdinal_toZFSet o).isTransitive.subset_of_mem (toZFSetOrderIso o a).property

/-- The elements of the von Neumann ordinal corresponding to `a` are those corresponding to the
elements below `a`. -/
theorem mem_toZFSetOrderIso_iff {a : o.ToType} {x : ZFSet.{u}} :
    x ∈ (toZFSetOrderIso o a : ZFSet.{u}) ↔ ∃ b < a, (toZFSetOrderIso o b : ZFSet.{u}) = x := by
  constructor
  · intro hx
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq (toZFSetOrderIso_subset a hx)
    exact ⟨b, toZFSetOrderIso_mem_iff.1 hx, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    exact toZFSetOrderIso_mem_iff.2 hb

/-- The von Neumann ordinal corresponding to `a` is empty iff `a` is minimal. -/
theorem toZFSetOrderIso_eq_empty_iff {a : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) = ∅ ↔ IsMin a := by
  rw [ZFSet.eq_empty, isMin_iff_forall_not_lt]
  simp only [mem_toZFSetOrderIso_iff, not_exists, not_and]
  exact ⟨fun h b hb => h _ b hb rfl, fun h _ b hb _ => h b hb⟩

/-- Going to `o.ToType` and back gives the original von Neumann ordinal. -/
theorem coe_toZFSetOrderIso_symm (x : {x : ZFSet.{u} // x ∈ o.toZFSet}) :
    (toZFSetOrderIso o ((toZFSetOrderIso o).symm x) : ZFSet.{u}) = x.val := by
  rw [OrderIso.apply_symm_apply]

/-- The library's limit ordinals among the elements of `o.toZFSet` correspond to the successor
limits of `o.ToType`. -/
theorem isLimitOrdinal_toZFSetOrderIso_iff {a : o.ToType} :
    IsLimitOrdinal (toZFSetOrderIso o a : ZFSet.{u}) ↔ Order.IsSuccLimit a := by
  rw [coe_toZFSetOrderIso, isLimitOrdinal_toZFSet_iff,
    ← Set.principalSegIio_apply (j := o) (Ordinal.ToType.mk.symm a),
    PrincipalSeg.isSuccLimit_apply_iff]
  exact Ordinal.ToType.mk.symm.toInitialSeg.isSuccLimit_apply_iff

/-! ### Subsets -/

/-- Going from a `ZFSet` subset of `o.toZFSet` to a `Set` and back gives the original subset. -/
theorem coe_setEquivSubset_symm (B : {A : ZFSet.{u} // A ⊆ o.toZFSet}) :
    (setEquivSubset o ((setEquivSubset o).symm B) : ZFSet.{u}) = B.val := by
  rw [Equiv.apply_symm_apply]

/-- Distinct sets correspond to distinct `ZFSet`s. -/
theorem coe_setEquivSubset_inj {A B : Set o.ToType} :
    (setEquivSubset o A : ZFSet.{u}) = setEquivSubset o B ↔ A = B :=
  ⟨fun h => (setEquivSubset o).injective (Subtype.ext h), fun h => h ▸ rfl⟩

/-- A separation subset of `o.toZFSet` corresponds to the set of elements of `o.ToType` whose
von Neumann ordinals satisfy the predicate. -/
theorem sep_toZFSet_eq_setEquivSubset (P : ZFSet.{u} → Prop) :
    ZFSet.sep P o.toZFSet = setEquivSubset o {a | P (toZFSetOrderIso o a)} := by
  ext x
  rw [ZFSet.mem_sep, mem_setEquivSubset]
  constructor
  · rintro ⟨hx, hP⟩
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hx
    exact ⟨a, hP, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨(toZFSetOrderIso o a).property, ha⟩

/-- The `ZFSet` corresponding to `A` is countable iff `A` is. -/
theorem card_setEquivSubset_le_aleph0_iff {A : Set o.ToType} :
    ZFSet.card (setEquivSubset o A : ZFSet.{u}) ≤ ℵ₀ ↔ A.Countable := by
  rw [card_setEquivSubset, Cardinal.le_aleph0_iff_set_countable]

end TopologyByExample.Forcing
