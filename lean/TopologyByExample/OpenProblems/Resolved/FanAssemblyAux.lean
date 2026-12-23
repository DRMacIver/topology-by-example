/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanContract
import Mathlib.Basic.Denumerable
import Mathlib.Order.Filter.Cofinite
import Mathlib.Data.Set.Finite.Lattice

/-!
# Reindexing a triangular array of null sequences

Reading all entries of a countable family of sequences in a single list gives a null
sequence exactly when each sequence is null and every sufficiently late finite row
is uniformly small. Reindexing in both directions is continuous for pointwise convergence.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanAssembly

open Carry

private theorem finite_levels {ι : Type} (a : ι → ℝ) :
    Tendsto a cofinite (𝓝 0) ↔ ∀ ε : ℝ, 0 < ε → {i | ε ≤ |a i|}.Finite := by
  simp only [Metric.tendsto_nhds, eventually_cofinite, Real.dist_eq, sub_zero, not_lt]

private def flat (x : Aux) (p : Cell × ℕ) : ℝ := (x.val p.1).val p.2

private theorem flat_lim (x : Aux) : Tendsto (flat x) cofinite (𝓝 0) := by
  apply (finite_levels _).mpr
  intro ε hε
  obtain ⟨N, hN⟩ := eventually_atTop.mp (x.prop ε hε)
  let L (j : Cell) := {i | ε ≤ |(x.val j).val i|}
  have hL (j : Cell) : (L j).Finite := by
    refine (finite_levels (x.val j).val).mp ?_ ε hε
    rw [Nat.cofinite_eq_atTop]
    exact (x.val j).prop
  let B (n : ℕ) := ⋃ m : Fin (n + 1), Prod.mk (⟨n, m⟩ : Cell) '' L ⟨n, m⟩
  have hB (n : ℕ) : (B n).Finite :=
    finite_iUnion fun m ↦ (hL ⟨n, m⟩).image _
  refine ((finite_Iio N).biUnion (t := B) fun n _ ↦ hB n).subset ?_
  rintro ⟨⟨n, m⟩, i⟩ h
  have hn : n < N := lt_of_not_ge fun hn ↦ (hN n hn m i).not_ge h
  exact mem_iUnion₂.mpr ⟨n, hn, mem_iUnion.mpr ⟨m, ⟨i, h, rfl⟩⟩⟩

private def bundle (a : Cell × ℕ → ℝ) (ha : Tendsto a cofinite (𝓝 0)) : Aux := by
  have hl (j : Cell) : Tendsto (fun i ↦ a (j, i)) atTop (𝓝 0) := by
    have hi : Function.Injective (Prod.mk j : ℕ → Cell × ℕ) := by
      intro i k h
      exact congrArg Prod.snd h
    rw [← Nat.cofinite_eq_atTop]
    exact ha.comp hi.tendsto_cofinite
  refine ⟨fun j ↦ ⟨fun i ↦ a (j, i), hl j⟩, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := (((finite_levels a).mp ha ε hε).image fun p ↦ p.1.1).bddAbove
  filter_upwards [eventually_gt_atTop N] with n hn
  intro m i
  exact lt_of_not_ge fun h ↦ hn.not_ge (hN ⟨(⟨n, m⟩, i), h, rfl⟩)

private def enumeration : Cell × ℕ ≃ ℕ := by
  have : Nonempty Cell := ⟨⟨0, 0⟩⟩
  exact Classical.choice nonempty_equiv_of_countable

/-- Regroup all the auxiliary coordinates of a single null sequence into finite rows
of null sequences, or flatten the rows into a single list. -/
def auxHomeo : Aux ≃ₜ Null where
  toFun x := ⟨flat x ∘ enumeration.symm, by
    rw [← Nat.cofinite_eq_atTop]
    exact (flat_lim x).comp enumeration.symm.injective.tendsto_cofinite⟩
  invFun y := bundle (y.val ∘ enumeration) (by
    have he : Tendsto enumeration cofinite atTop := by
      rw [← Nat.cofinite_eq_atTop]
      exact enumeration.injective.tendsto_cofinite
    exact y.prop.comp he)
  left_inv x := by
    refine Subtype.ext (funext fun j ↦ Subtype.ext (funext fun i ↦ ?_))
    change flat x (enumeration.symm (enumeration (j, i))) = _
    rw [Equiv.symm_apply_apply]
    rfl
  right_inv y := by
    refine Subtype.ext (funext fun i ↦ ?_)
    change y.val (enumeration (enumeration.symm i)) = _
    rw [Equiv.apply_symm_apply]
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    have he : Continuous (fun x : Aux ↦ x.val (enumeration.symm i).1) :=
      (continuous_apply _).comp continuous_subtypeVal
    exact (continuous_apply (enumeration.symm i).2).comp (continuous_subtypeVal.comp he)
  continuous_invFun := by
    apply Continuous.subtype_mk
    refine continuous_pi fun j ↦ Continuous.subtype_mk ?_ _
    exact continuous_pi fun i ↦ (continuous_apply (enumeration (j, i))).comp continuous_subtypeVal

end TopologyByExample.OpenProblems.Solutions.FanAssembly
