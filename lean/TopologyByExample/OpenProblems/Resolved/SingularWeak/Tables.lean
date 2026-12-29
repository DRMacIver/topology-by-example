/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Colors
import Mathlib.Tactic

/-!
# Sizes of levels of the prefix tables

At every level the table assigns to each row prefix a finite tag and
a set of label prefixes. At a singular cardinal under GCH, even the
union of the tables through any fixed level has size below the cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}}

/-- The data at a particular length. -/
abbrev Table (γ : Index κ) :=
  Set (Iio γ) → Finset (Iio γ) × Set (Set (Iio γ))

/-- The ground on which the matrix is defined. -/
abbrev Ground (κ : Cardinal.{0}) := Σ γ : Index κ, Table γ

theorem size_table {θ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    {γ : Index κ} (hγ : #(Iio γ) ≤ θ) : #(Table γ) ≤ 2 ^ ((2 : Cardinal.{0}) ^ θ) := by
  have hu : #(Set (Iio γ)) ≤ 2 ^ θ := by
    rw [mk_set]
    exact power_le_power_left two_ne_zero hγ
  have hv : #(Set (Set (Iio γ))) ≤ 2 ^ ((2 : Cardinal.{0}) ^ θ) := by
    rw [mk_set]
    exact power_le_power_left two_ne_zero hu
  have hl : θ ≤ 2 ^ ((2 : Cardinal.{0}) ^ θ) := (cantor θ).le.trans (cantor _).le
  have hp := mk_pairs_le (hθ.trans hl) ((mk_finsets_le hθ hγ).trans hl) hv
  unfold Table
  rw [mk_arrow, lift_id, lift_id]
  refine (power_le_power_right hp).trans
    ((power_le_power_left (power_ne_zero _ two_ne_zero) hu).trans ?_)
  rw [← power_mul, mul_eq_self (hθ.trans (cantor _).le)]

theorem total_size {J : Type} (f : J → Index κ)
    {θ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hj : #J ≤ θ) (hf : ∀ j, #(Iio (f j)) ≤ θ) :
    #(Σ j, Table (f j)) ≤ 2 ^ ((2 : Cardinal.{0}) ^ θ) := by
  have hl : θ ≤ 2 ^ ((2 : Cardinal.{0}) ^ θ) := (cantor θ).le.trans (cantor _).le
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans (mul_le_of_le (hθ.trans hl) (hj.trans hl)
    (ciSup_le' fun j ↦ size_table hθ (hf j)))

theorem double_bound (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) (θ : Cardinal.{0})
    (hθ : ℵ₀ ≤ θ) (ht : θ < κ) : 2 ^ ((2 : Cardinal.{0}) ^ θ) < κ := by
  rw [hG θ hθ, hG _ (hθ.trans (Order.le_succ _))]
  exact hs.isSuccLimit.succ_lt (hs.isSuccLimit.succ_lt ht)

theorem level_bound (hs : κ.IsSingular) (γ : Index κ) : max ℵ₀ #(Iic γ) < κ := by
  have h : ℵ₀ < κ := lt_of_le_of_ne hs.aleph0_le fun he ↦
    hs.not_isRegular (he ▸ isRegular_aleph0)
  exact max_lt h (mk_closed_initial hs.aleph0_le γ)

theorem ground_size (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) : #(Ground κ) = κ := by
  apply le_antisymm
  · unfold Ground
    rw [mk_sigma]
    refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le hs.aleph0_le (mk_index κ).le
      (ciSup_le' fun i ↦ ?_))
    exact (size_table (le_max_left ℵ₀ #(Iic i))
      ((mk_le_mk_of_subset Iio_subset_Iic_self).trans (le_max_right _ _))).trans
      (double_bound hG hs _ (le_max_left _ _) (level_bound hs i)).le
  exact (mk_index κ).symm.trans_le (mk_le_of_injective
    (f := fun i ↦ (⟨i, default⟩ : Ground κ)) fun _ _ h ↦ congrArg Sigma.fst h)

theorem bounded (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) (γ : Index κ) :
    Below κ {x : Ground κ | x.fst ≤ γ} := by
  let f (x : {x : Ground κ | x.fst ≤ γ}) : Σ i : Iic γ, Table i.val :=
    ⟨⟨x.val.fst, x.property⟩, x.val.snd⟩
  have hf : Function.Injective f := by
    let g (x : Σ i : Iic γ, Table i.val) : Ground κ := ⟨x.fst.val, x.snd⟩
    exact fun _ _ he ↦ Subtype.ext (congrArg g he)
  refine (mk_le_of_injective hf).trans_lt ((total_size Subtype.val
    (le_max_left ℵ₀ #(Iic γ)) (le_max_right _ _) ?_).trans_lt
    (double_bound hG hs _ (le_max_left _ _) (level_bound hs γ)))
  exact fun i ↦ (mk_le_mk_of_subset (show Iio i.val ⊆ Iic γ from
    fun _ h ↦
      mem_Iic.mpr ((mem_Iio.mp h).le.trans (mem_Iic.mp i.property)))).trans (le_max_right _ _)

end TopologyByExample.WeakPPoints.Singular
