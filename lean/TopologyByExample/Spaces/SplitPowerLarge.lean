/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerCuts
public import TopologyByExample.Theorems.ContinuumPowerCDH
import TopologyByExample.Theorems.SparseTwin007

/-!
# Separation and matching in larger powers

A countable dense set distinguishes all factors by a single cut.
Conversely the binary prefix interpolation construction supplies
dense sets at every index size up to the continuum. At equality
reindex the obstruction for powers over the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal OpenProblems.Solutions.TbeOp0149

theorem power_separable {X I : Type} [TopologicalSpace X] [SeparableSpace X] [Nonempty X]
    (h : #I ≤ 𝔠) : SeparableSpace (I → X) := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (h.trans_eq cantor_card.symm)
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

theorem continuum_not_cdh {X I : Type} [TopologicalSpace X] [SeparableSpace X]
    [Nontrivial X] [T1Space X] (h : #I = 𝔠) : ¬CountableDenseHomogeneousSpace (I → X) := by
  obtain ⟨e⟩ := Cardinal.eq.mp (h.trans mk_unitInterval.symm)
  let f : (I → X) ≃ₜ (unitInterval → X) := Homeomorph.piCongrLeft (Y := fun _ ↦ X) e
  exact fun hc ↦ ContinuumPower.not_cdh
    ((Homeomorph.countableDenseHomogeneousSpace_iff f).mp hc)

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem nontrivial : Nontrivial A.Point := by
  obtain ⟨y, hy⟩ := A.nonempty
  let v : A.Y := ⟨y, hy⟩
  refine ⟨twin v false, twin v true, fun h ↦ Bool.false_ne_true ?_⟩
  exact (twin_self v false).symm.trans
    ((congrArg (fun z ↦ coord z v) h).trans (twin_self v true))

theorem small_separable (h : #I ≤ 𝔠) : SeparableSpace (I → A.Point) := by
  have := A.nontrivial
  have := separableSpace A.oscillates
  exact power_separable h

theorem separable_iff : SeparableSpace (I → A.Point) ↔ #I ≤ 𝔠 := by
  classical
  refine ⟨fun h ↦ ?_, A.small_separable I⟩
  obtain ⟨y, hy⟩ := A.nonempty
  let v : A.Y := ⟨y, hy⟩
  have := A.nontrivial
  obtain ⟨d, hd⟩ := exists_dense_seq (I → A.Point)
  let f (i : I) : Cantor := fun n ↦ coord (d n i) v
  refine (mk_le_of_injective (f := f) ?_).trans_eq cantor_card
  intro i j he
  by_contra hij
  have hn : (testCut i v false ∩ testCut j v true).Nonempty := by
    refine ⟨fun l ↦ twin v (decide (l = j)), ?_, ?_⟩ <;> simp [testCut, twin_self, hij]
  obtain ⟨n, hl, hr⟩ := hd.exists_mem_open ((open_cut i v false).inter (open_cut j v true)) hn
  exact Bool.false_ne_true ((show f i n = false from hl).symm.trans
    ((congrFun he n).trans hr))

theorem no_cdh (h : #I = 𝔠) : ¬CountableDenseHomogeneousSpace (I → A.Point) := by
  have := A.nontrivial
  have := separableSpace A.oscillates
  exact continuum_not_cdh h

theorem large_card (h : ℵ₀ ≤ #I) : #(I → A.Point) = 2 ^ #I := by
  rw [mk_arrow, lift_id, lift_id, A.factor_card, ← two_power_aleph0, ← power_mul, aleph0_mul_eq h]

theorem continuum_card (h : #I = 𝔠) : #(I → A.Point) = 2 ^ 𝔠 :=
  (A.large_card I (aleph0_le_continuum.trans_eq h.symm)).trans (congrArg (2 ^ ·) h)

end SplitSet

end TopologyByExample.SplitPower
