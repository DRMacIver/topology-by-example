/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Sequences
public import TopologyByExample.Forcing.Internal.Cube.Diagonal
public import TopologyByExample.Forcing.Internal.Cube.Splitting
public import TopologyByExample.Forcing.Internal.Cube.Topology
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Two transposes of an internal incidence matrix

Read a family of subsets of the integers as a sequence of points of a cube. Conversely
read any sequence in that cube as an indexed family of subsets of the integers.
The latter splits precisely when the sequence has no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A x e : ZFSet.{u}}

/-- Read the elements of `A` as the columns of a sequence indexed by the integers. -/
theorem exists_incidence (hA : A ∈ M) :
    ∃ d : (cube hA).Sequence, ∀ a ∈ A, Column d.graph a a := by
  let P (n y : ZFSet.{u}) := ∀ a ∈ A, a ∈ y ↔ n ∈ a
  have hp : ∀ n ∈ ZFSet.omega, ∃ y ∈ powersetIn M A, P n y := by
    intro n hn
    refine ⟨ZFSet.sep (fun a ↦ n ∈ a) A, (mem_powersetIn hA).mpr
      ⟨by in_model, ZFSet.sep_subset⟩, fun a ha ↦ ?_⟩
    exact ZFSet.mem_sep.trans (and_iff_right ha)
  obtain ⟨d, hd, hdf, hc⟩ := exists_selector_of_definable (P := P) omega_mem
    (powersetIn_mem hA) (by zfdef) hp
  exact ⟨⟨d, hd, hdf⟩, fun a ha n hn ↦ (hc n hn a ha).symm⟩

/-- `e` lists exactly the coordinate traces of `x`, including finite traces. -/
structure ColumnMap (A x e : ZFSet.{u}) : Prop where
  subset : ∀ a ∈ A, apply e a ⊆ ZFSet.omega
  column : ∀ a ∈ A, Column x (apply e a) a

/-- Build the indexed family by a single internal selection. -/
theorem exists_columnMap (hA : A ∈ M) (hx : x ∈ M) :
    ∃ e ∈ M, ColumnMap A x e := by
  have hp : ∀ a ∈ A, ∃ s ∈ powersetIn M ZFSet.omega, Column x s a := by
    intro a ha
    refine ⟨ZFSet.sep (fun n ↦ a ∈ apply x n) ZFSet.omega, (mem_powersetIn omega_mem).mpr
      ⟨by in_model, ZFSet.sep_subset⟩, fun n hn ↦ ?_⟩
    exact ZFSet.mem_sep.trans (and_iff_right hn)
  obtain ⟨e, he, hef, hc⟩ := exists_selector_of_definable (P := fun a s ↦ Column x s a)
    hA (powersetIn_mem omega_mem) (by unfold Column; zfdef) hp
  exact ⟨e, he, fun _ ha ↦ ((mem_powersetIn omega_mem).mp (apply_mem_codomain hef ha)).2, hc⟩

/-- The obstruction to a convergent subsequence, retaining the chosen indexing. -/
theorem ColumnMap.splittingMap_iff {hA : A ∈ M} {d : (cube hA).Sequence}
    (hc : ColumnMap A d.graph e) :
    SplittingMap M A e ↔ ¬ d.HasConvergentSubsequence := by
  constructor
  · rintro hs ⟨D, hD, hi, y, hy, h⟩
    obtain ⟨a, ha, h₁, h₂⟩ := hs D hD hi
    exact ((convergesAlong_iff hA d.mem_funs hi.1 hy).mp h).no_split ha (hc.column a ha) h₁ h₂
  · intro hn D hD hi
    by_contra h
    have hy := limit_mem hA d.mem ((mem_powersetIn omega_mem).mp hD).1
    refine hn ⟨D, hD, hi, _, hy, (convergesAlong_iff hA d.mem_funs hi.1 hy).mpr ?_⟩
    intro a ha
    by_contra hno
    obtain ⟨s, hs, hi'⟩ := split_of_unstable d.mem ha hA hi.1 hno
    obtain ⟨-, hsi, b, hb, hc'⟩ := ZFSet.mem_sep.mp hs
    have heq : s = apply e b := ZFSet.ext fun n ↦
      ⟨fun h ↦ (hc.column b hb n (hsi.1 h)).mpr ((hc' n (hsi.1 h)).mp h),
       fun h ↦ (hc' n (hc.subset b hb h)).mpr ((hc.column b hb n (hc.subset b hb h)).mp h)⟩
    exact h ⟨b, hb, heq ▸ hi'⟩

end TopologyByExample.Forcing.InternalCube
