/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.CpExtraDensity

/-!
# Coordinate tests for radiality and cellularity

A power on uncountably many coordinates contains the first
uncountable Cantor cube. On the other hand the countable chain
condition persists for arbitrary powers of separable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SplitPower OpenProblems.Solutions.TbeOp0149
open scoped Ordinal

variable {X I : Type} [TopologicalSpace X]

theorem power_no_radial [Uncountable I] [Nontrivial X] [T2Space X] :
    ¬RadialSpace (I → X) := by
  classical
  have hw : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp
    (show #OmegaOne ≤ #I from hw.trans_le (aleph_one_le_iff.mpr aleph0_lt_mk))
  let r := invFun e
  have hr : ∀ i, r (e i) = i := leftInverse_invFun e.injective
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let g (t : Bool) := if t then a else b
  have hg : Injective g := by
    rintro (_ | _) (_ | _) <;> simp [g, hab, hab.symm]
  let f (x : CantorCubeOmegaOne.Space) (i : I) := g (x (r i))
  have hc : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := g)).comp (continuous_apply _)
  have hi : Injective f := by
    intro x y h
    funext i
    exact hg (by simpa only [f, hr] using congrFun h (e i))
  intro _
  exact CantorCubeOmegaOne.not_radialSpace
    (PointExtension.radial (hc.isClosedEmbedding hi).isEmbedding)

theorem split_no_radial (A : SplitSet) (I : Type) [Uncountable I] :
    ¬RadialSpace (I → A.Point) := by
  have := A.nontrivial
  exact power_no_radial

theorem split_ccc (A : SplitSet) (I : Type) :
    ∀ S : Set (Set (I → A.Point)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have := separableSpace A.oscillates
  exact ccc_pi_of_separable (Y := fun _ : I ↦ A.Point)

end TopologyByExample.MartinPower
