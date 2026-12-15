/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.TbeOp1917
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.NiemytzkiOver

/-!
# The Niemytzki plane over a `Q`-set of size `ℵ₁`

Under `MA(σ-centred) + ¬CH` every set of reals of size `ℵ₁` is a `Q`-set (Silver), so the
Niemytzki plane over such a set is a perfectly normal (hence normal and countably paracompact),
separable, first-countable Hausdorff space whose `x`-axis is a closed discrete set of size `ℵ₁`.
By separability no uncountable family of disjoint open sets exists, so the axis cannot be
separated, and the extent `ℵ₁` exceeds the cellularity `ℵ₀`.

This refutes, in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` (certified by
`TopologyByExample.Forcing.model7aConsistentWithZFC`), the statements of TBE-OP-1257, 1700,
3688, 3689 and 4256, so their negations are consistent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet

open TopologyByExample.SetTheory TopologyByExample.SuslinLine
open EncyclopediaAndHandbook
  (JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete)

/-- Under `MA(σ-centred) + ¬CH` there is a `Q`-set of reals of size `ℵ₁`. -/
theorem exists_isRealQSet_mk_eq_aleph_one (hMA : MartinsAxiomSigmaCentredFull)
    (hCH : ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 := by
  obtain ⟨A, hA⟩ := Cardinal.le_mk_iff_exists_set.1
    (Cardinal.mk_real ▸ Cardinal.aleph_one_le_continuum : Cardinal.aleph 1 ≤ #ℝ)
  exact ⟨A, fun S hS ↦ GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch hMA hCH hA.le hS,
    hA⟩

variable {A : Set ℝ}

/-- In a separable space, a closed discrete set separated by disjoint open sets is countable. -/
theorem countable_of_separated {X : Type} [TopologicalSpace X] [SeparableSpace X] {D : Set X}
    (U : D → Set X) (hU : ∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x)
    (hdisj : Pairwise fun x y ↦ Disjoint (U x) (U y)) : #D ≤ Cardinal.aleph0 := by
  have : Countable D := Pairwise.countable_of_isOpen_disjoint hdisj (fun x ↦ (hU x).1)
    fun x ↦ ⟨x, (hU x).2⟩
  exact Cardinal.mk_le_aleph0

/-- The axis of the Niemytzki plane over a set of size `ℵ₁` cannot be separated by disjoint open
sets. -/
theorem not_separated_axisOver (hA : #A = Cardinal.aleph 1) :
    ¬ ∃ U : NiemytzkiOver.axisOver A → Set (NiemytzkiOver A),
      (∀ x : NiemytzkiOver.axisOver A, IsOpen (U x) ∧ (x : NiemytzkiOver A) ∈ U x) ∧
        Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  rintro ⟨U, hU, hdisj⟩
  have h := countable_of_separated U hU hdisj
  rw [NiemytzkiOver.mk_axisOver, hA] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- The Model 7a hypotheses give the Niemytzki plane over a `Q`-set of size `ℵ₁`. -/
theorem exists_qSet (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ∃ A : Set ℝ, IsRealQSet A ∧ #A = Cardinal.aleph 1 :=
  exists_isRealQSet_mk_eq_aleph_one h.2.1 h.2.2.1

/-- TBE-OP-1257: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a regular separable
countably paracompact space with an uncountable closed discrete set. -/
theorem not_op1257 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hc := hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver
  have h1 : #(NiemytzkiOver.axisOver A) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hc.to_subtype
  rw [NiemytzkiOver.mk_axisOver, hA] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- TBE-OP-1700: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a separable
first-countable countably paracompact Hausdorff space that is not collectionwise Hausdorff. -/
theorem not_op1700 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.TallSeparableCountablyParacompactCwn := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver)

/-- TBE-OP-3688: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a normal
first-countable `T₁` space with a closed discrete set of size `ℵ₁` that cannot be separated. -/
theorem not_op3688 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) (NiemytzkiOver.normalSpace hQ)
    inferInstance inferInstance _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-3689: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space with a closed discrete set of size `ℵ₁` that cannot be
separated. -/
theorem not_op3689 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonDiamondStarCountablyParacompactFcAlephOneCwh := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  exact not_separated_axisOver hA (hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ) _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver (by rw [NiemytzkiOver.mk_axisOver, hA]))

/-- TBE-OP-4256: in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂` there is a countably
paracompact first-countable Hausdorff space whose extent exceeds its cellularity. -/
theorem not_op4256 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ Opit1SetTheoretic.WatsonInjectiveContinuumCountablyParacompactFcExtentLeCellularity := by
  intro hP
  obtain ⟨A, hQ, hA⟩ := exists_qSet h
  have hle := hP (NiemytzkiOver A) inferInstance inferInstance
    (NiemytzkiOver.countablyParacompactSpace hQ)
  have hc : topCellularity (NiemytzkiOver A) ≤ Cardinal.aleph0 :=
    TbeOp1917.topCellularity_le_aleph0 _
  have he : Cardinal.aleph 1 ≤ topExtent (NiemytzkiOver A) := by
    refine le_csSup ⟨#(NiemytzkiOver A), ?_⟩ ⟨_, NiemytzkiOver.isClosed_axisOver,
      NiemytzkiOver.isDiscrete_axisOver, by rw [NiemytzkiOver.mk_axisOver, hA]⟩
    rintro κ ⟨D, -, -, rfl⟩
    exact Cardinal.mk_set_le D
  have := (le_max_right _ _ |>.trans' he).trans (hle.trans (max_le le_rfl hc))
  exact absurd this (not_le.2 Cardinal.aleph0_lt_aleph_one)

end TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet
