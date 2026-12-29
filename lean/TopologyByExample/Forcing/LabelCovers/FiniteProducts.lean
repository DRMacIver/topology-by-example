/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Rows
import TopologyByExample.Forcing.Model.Elements

/-!
# Collecting a finite family of terms into one tuple

For each finite length, fix a bijection between array coordinates and a natural number. Any
selection of that many terms then has a common code, with a row in a given set if and only if
the selection contains a member of that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B n m l e F f : ZFSet.{u}}

/-- A bijection from the positions in a finite array to a single finite ordinal. -/
theorem array_order (V : Set ZFSet.{u}) [TransitiveModel V]
    (hl : l ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, HasBijectionIn V (ZFSet.prod l n) m := by
  have hp := prod_mem (trans (omega_mem (M := V)) hl) (trans omega_mem hn)
  have hfin : {z | z ∈ ZFSet.prod l n}.Finite := by
    refine ((finite_of_mem_omega hl).image2 ZFSet.pair (finite_of_mem_omega hn)).subset
      fun z hz ↦ ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨a, ha, b, hb, rfl⟩
  obtain ⟨k, hk⟩ := isFiniteIn_of_finite hp hfin
  exact ⟨_, zfNat_mem_omega k, hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega k)) hp hk⟩

/-- Code a finite family, with the exact condition for a row to satisfy a given predicate. -/
theorem exists_array (hB : B ∈ V) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hl : l ∈ ZFSet.omega) (he : e ∈ V) (hef : IsBijection (ZFSet.prod l n) m e)
    (hf : f ∈ V) (hff : ∀ j ∈ F, apply f j ∈ funsIn V n B) (hF : HasBijectionIn V l F) :
    ∃ b ∈ funsIn V m B, ∀ K : ZFSet.{u} → Prop,
      SomeRow V B n l e K b ↔ ∃ j ∈ F, K (apply f j) := by
  obtain ⟨σ, hσ, hσf, hσs⟩ := hF
  have hlV := trans (omega_mem (M := V)) hl
  have hnV := trans (omega_mem (M := V)) hn
  have hmV := trans (omega_mem (M := V)) hm
  let T (z x : ZFSet.{u}) := ∃ d ∈ l, ∃ j ∈ n, apply e (ZFSet.pair d j) = z ∧
    apply (apply f (apply σ d)) j = x
  have ht : Definable2 V T := by zfdef
  obtain ⟨b, hb, hbf, hw⟩ := exists_selector_of_definable hmV hB ht fun z hz ↦ by
    obtain ⟨a, ha, hez⟩ := hef.2.2 z hz
    obtain ⟨d, hd, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
    have hx := (mem_tuples hB hn).mp (hff _ (apply_mem_codomain hσf.1 hd))
    exact ⟨_, apply_mem_codomain hx hj, d, hd, j, hj,
      apply_eq_of_mem (isFunction_of_isFunc hef.1.1) hez, rfl⟩
  have hrow (d) (hd : d ∈ l) : Row n e d b (apply f (apply σ d)) := by
    intro j hj
    have hpos := ZFSet.pair_mem_prod.mpr ⟨hd, hj⟩
    obtain ⟨d', hd', j', hj', heq, hx⟩ := hw _ (apply_mem_codomain hef.1.1 hpos)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      (hef.1.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hd', hj'⟩) hpos heq)
    exact hx
  refine ⟨b, (mem_funsIn hmV hB).mpr ⟨hb, hbf⟩, fun K ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨d, hd, x, hx, hr, hk⟩
    have hj := apply_mem_codomain hσf.1 hd
    exact ⟨_, hj, hr.unique (hrow d hd) hB hn hx (hff _ hj) ▸ hk⟩
  · rintro ⟨j, hj, hk⟩
    obtain ⟨d, hd, hdj⟩ := hσs.2 j hj
    have heq := apply_eq_of_mem (isFunction_of_isFunc hσf.1) hdj
    exact ⟨d, hd, _, hff j hj, heq ▸ hrow d hd, hk⟩

end TopologyByExample.Forcing.LabelCovers
