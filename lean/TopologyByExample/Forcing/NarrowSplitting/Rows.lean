/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Codes
public import TopologyByExample.Forcing.Tall.Narrow
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous splitting of the rows of a code

The choice of a splitter for at most ℵ₁ reals can be expressed by a
definable relation on subsets of ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

variable {W : Set ZFSet.{u}} [TransitiveModel W] {j x : ZFSet.{u}}

/-- The real X splits every infinite row coded by x. -/
@[expose] def SplitsRows (κ F j x X : ZFSet.{u}) : Prop :=
  X ∈ F ∧ ∀ E ∈ F, (∃ α ∈ κ, Row j x α E) → IsInfiniteSubOmega E →
    IsInfiniteSubOmega (E ∩ X) ∧ IsInfiniteSubOmega (E \ X)

theorem definable_splitsRows (hj : j ∈ W) :
    Definable2 W (SplitsRows (aleph1In W) (powersetIn W ZFSet.omega) j) := by
  have h1 := aleph1In_mem (M := W)
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hF := powersetIn_mem hw
  have split (E X : ZFSet.{u}) :
      (IsInfiniteSubOmega E → IsInfiniteSubOmega (E ∩ X) ∧ IsInfiniteSubOmega (E \ X)) ↔
      (IsInfiniteSubOmega E → (∀ m ∈ ZFSet.omega, ∃ n ∈ E, n ∈ X ∧ m ∈ n) ∧
        (∀ m ∈ ZFSet.omega, ∃ n ∈ E, n ∉ X ∧ m ∈ n)) := by
    refine forall_congr' fun he ↦ and_congr ?_ ?_
    · simp only [IsInfiniteSubOmega, and_iff_right (show E ∩ X ⊆ ZFSet.omega from
        fun _ hn ↦ he.1 (ZFSet.mem_inter.mp hn).1), ZFSet.mem_inter, and_assoc]
    · simp only [IsInfiniteSubOmega, and_iff_right (show E \ X ⊆ ZFSet.omega from
        fun _ hn ↦ he.1 (ZFSet.mem_sdiff.mp hn).1), ZFSet.mem_sdiff, and_assoc]
  unfold SplitsRows
  simp only [split]
  unfold Row IsInfiniteSubOmega
  zfdef

/-- Choose a splitter for the set of rows of a code. -/
theorem exists_splitsRows (hs : Tall.SplitsSmall W) (hj : j ∈ W) (hx : x ∈ W) :
    ∃ X, SplitsRows (aleph1In W) (powersetIn W ZFSet.omega) j x X := by
  have h1 := aleph1In_mem (M := W)
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hF := powersetIn_mem hw
  let D := ZFSet.sep (fun E ↦ ∃ α ∈ aleph1In W, Row j x α E) (powersetIn W ZFSet.omega)
  have hD : D ∈ W := sep_mem_of_definable (by unfold Row; zfdef) hF
  have sub : ∀ E ∈ D, E ⊆ ZFSet.omega := fun _ he ↦
    ((mem_powersetIn hw).mp (ZFSet.mem_sep.mp he).1).2
  have hc : HasInjectionIn W D (aleph1In W) := by
    refine hasInjectionIn_of_uniqueCode hD h1 (R := fun E α ↦ Row j x α E)
      (by unfold Row; zfdef) (fun E hE ↦ (ZFSet.mem_sep.mp hE).2) ?_
    intro E hE E' hE' α _ h h'
    ext n
    exact ⟨fun hn ↦ (h' n (sub E hE hn)).mpr ((h n (sub E hE hn)).mp hn), fun hn ↦
      (h n (sub E' hE' hn)).mpr ((h' n (sub E' hE' hn)).mp hn)⟩
  obtain ⟨X, hX, h⟩ := hs D hD (hasInjectionIn_trans hD h1 aleph2In_mem hc
    (hasInjectionIn_of_subset h1 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) sub
  exact ⟨X, hX, fun E hE hr ↦ h E (ZFSet.mem_sep.mpr ⟨hE, hr⟩)⟩

end TopologyByExample.Forcing.SplittingColumns
