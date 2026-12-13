/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Successors of uncountable regular cardinals

We use three successive cardinals above the continuum. This file adapts the
ordinal and cofinality arguments of `Theorems.DowkerAlephTwo.Ordinals`
to the two upper levels of this construction.

The source was written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was adapted by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- The initial ordinal of a cardinal as a well-ordered type. -/
abbrev Ix (κ : Cardinal.{0}) := κ.ord.ToType

/-- The first cardinal above the continuum. -/
abbrev K : Cardinal.{0} := succ 𝔠

/-- The second cardinal above the continuum. -/
abbrev M : Cardinal.{0} := succ K

/-- The third cardinal above the continuum. -/
abbrev L : Cardinal.{0} := succ M

/-- The indices for the rows and columns of the cube. -/
abbrev Index := Ix L

variable {κ : Cardinal.{0}}

theorem mk_ix (κ : Cardinal.{0}) : #(Ix κ) = κ := by simp [Ix]

theorem cof_ix (h : κ.IsRegular) : cof (Ix κ) = κ :=
  (Ordinal.cof_toType _).trans h.cof_ord

theorem large_K : ℵ₀ < K := aleph0_lt_continuum.trans (lt_succ _)
theorem large_M : ℵ₀ < M := large_K.trans (lt_succ _)
theorem large_L : ℵ₀ < L := large_M.trans (lt_succ _)

theorem regular_K : K.IsRegular := isRegular_succ aleph0_lt_continuum.le
theorem regular_M : M.IsRegular := isRegular_succ large_K.le
theorem regular_L : L.IsRegular := isRegular_succ large_M.le

/-- An uncountable regular cardinal. -/
class Large (κ : Cardinal.{0}) : Prop where
  regular : κ.IsRegular
  uncountable : ℵ₀ < κ

instance : Large K := ⟨regular_K, large_K⟩
instance (κ : Cardinal.{0}) [Large κ] : Large (succ κ) :=
  ⟨isRegular_succ (Large.uncountable (κ := κ)).le, (Large.uncountable (κ := κ)).trans (lt_succ _)⟩

variable [Large κ]

/-- The ordinal of a large cardinal is nonempty. -/
instance nonemptyIx : Nonempty (Ix κ) :=
  Cardinal.nonempty_ord_toType (Large.regular (κ := κ)).ne_zero

/-- Regularity of the index order follows from regularity of its cardinal. -/
instance regularIx : IsRegularCardinalOrder (Ix κ) where
  type_lt_le_ord_cof := by rw [cof_ix Large.regular, Ordinal.type_toType]

theorem high_cof : ℵ₀ < cof (Ix κ) := by
  rw [cof_ix Large.regular]
  exact Large.uncountable

/-- The index order of a large cardinal has no last element. -/
instance noMaxIx : NoMaxOrder (Ix κ) where
  exists_gt x := by
    by_contra! h
    have he : cof (Ix κ) = 1 := cof_eq_one_iff.mpr ⟨x, h⟩
    exact (high_cof (κ := κ)).not_ge (he.trans_le one_le_aleph0)

omit [Large κ] in
theorem mk_Iio_ix_lt (x : Ix κ) : #(Iio x) < κ := by
  exact (Cardinal.mk_Iio_lt x (by rw [mk_ix, Ordinal.type_toType])).trans_eq (mk_ix κ)

omit [Large κ] in
theorem mk_Iio_succ_le (x : Ix (succ κ)) : #(Iio x) ≤ κ :=
  lt_succ_iff.mp (mk_Iio_ix_lt x)

/-- Small sets have a strict upper bound. -/
theorem gt_small {S : Set (Ix κ)} (hc : #S < κ) : ∃ b, ∀ x ∈ S, x < b := by
  by_contra! h
  have he : IsCofinal S := h
  exact hc.not_ge ((cof_ix (κ := κ) Large.regular).symm.trans_le (cof_le he))

theorem gt_countable {S : Set (Ix κ)} (hc : S.Countable) : ∃ b, ∀ x ∈ S, x < b :=
  gt_small ((le_aleph0_iff_set_countable.mpr hc).trans_lt Large.uncountable)

/-- Points of maximum possible cofinality below a successor cardinal. -/
def E (κ : Cardinal.{0}) : Set (Ix (succ κ)) := {x | cof (Iio x) = κ}

omit [Large κ] in
/-- A strict bound in an initial segment of prescribed cofinality. -/
theorem bound_E {δ : Ix (succ κ)} (hd : δ ∈ E κ) {S : Set (Ix (succ κ))}
    (hc : #S < κ) (hle : ∀ x ∈ S, x < δ) :
    ∃ b < δ, ∀ x ∈ S, x < b := by
  by_contra! h
  let T : Set (Iio δ) := Subtype.val ⁻¹' S
  have ht : IsCofinal T := by
    intro x
    obtain ⟨y, hy, hxy⟩ := h x.val x.property
    exact ⟨⟨y, hle _ hy⟩, hy, hxy⟩
  have hl : #T ≤ #S := mk_preimage_of_injective _ _ Subtype.val_injective
  exact hc.not_ge ((show cof (Iio δ) = κ from hd).symm.trans_le ((cof_le ht).trans hl))

theorem countable_bound_E {δ : Ix (succ κ)} (hd : δ ∈ E κ) {S : Set (Ix (succ κ))}
    (hc : S.Countable) (hle : ∀ x ∈ S, x < δ) : ∃ b < δ, ∀ x ∈ S, x < b :=
  bound_E hd ((le_aleph0_iff_set_countable.mpr hc).trans_lt Large.uncountable) hle

open Ordinal in
/-- Points of cofinality κ meet every club below κ⁺. -/
theorem stationary_E : IsStationary (E κ) := by
  classical
  intro C hC
  have ht : κ.ord < typeLT (Ix (succ κ)) := by
    rw [Ordinal.type_toType]
    exact ord_strictMono (lt_succ _)
  let x : Ix (succ κ) := Ordinal.enum (α := Ix (succ κ)) (· < ·) ⟨κ.ord, ht⟩
  have hx : Order.cof (Iio x) = κ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, (Large.regular (κ := κ)).cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := by
    by_contra! he
    have : IsEmpty (Iio x) := he
    have hzero : Order.cof (Iio x) = 0 := by simp
    exact (Large.regular (κ := κ)).ne_zero (by rw [← hx, hzero])
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have top : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc : Order.cof (Iio x) = 1 := Order.cof_eq_one_iff.mpr ⟨_, top⟩
    exact (one_lt_aleph0.trans (Large.uncountable (κ := κ))).ne' (by rw [← hx, hc])
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcof : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcof).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- The closure points of a function form a club. -/
theorem closed_under (f : Ix κ → Ix κ) :
    IsClub {δ | ∀ ξ < δ, f ξ < δ} :=
  IsClub.diag (f := fun ξ ↦ Ioi (f ξ)) high_cof.ne' (fun _ ↦ isClub_Ioi _)

theorem restrict_club {S C : Set (Ix κ)} (hs : IsStationary S) (hc : IsClub C) :
    IsStationary (S ∩ C) := by
  intro U hu
  obtain ⟨x, hx, hxc, hxu⟩ := hs (IsClub.inter high_cof.ne' hc hu)
  exact ⟨x, ⟨hx, hxc⟩, hxu⟩

theorem stationary_fiber {S : Set (Ix κ)} (hs : IsStationary S)
    {D : Type} (hD : #D < κ) (f : Ix κ → D) :
    ∃ i, IsStationary (S ∩ f ⁻¹' {i}) := by
  apply (isStationary_iUnion_iff high_cof.ne' (ι := D)
    (by rw [lift_id, lift_id, cof_ix Large.regular]; exact hD)).mp
  exact hs.mono fun x hx ↦ mem_iUnion.mpr ⟨f x, hx, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
