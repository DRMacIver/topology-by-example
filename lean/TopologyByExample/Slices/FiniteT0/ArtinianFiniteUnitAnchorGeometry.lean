/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitAnchorSum
import TopologyByExample.Theorems.ArtinianSumCore
import TopologyByExample.Theorems.ProjectionAttach
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.ProjectionNegative

/-!
# Replacing the contractible summand in one of two copies

The fresh contractible component has Euler characteristic one, like
the component it replaces. Thus the total Euler characteristic is
twice the original one. Keep the first copy intact for the separation
and dimension tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Anchor

open Set FiniteT0 FastSum IndependentProjection MarkedFibres
open CWComplexes hiding HasEuler

/-- The quotient tests needed after changing the unit component. -/
structure Geometry (X T : Type) [TopologicalSpace X] [TopologicalSpace T] : Prop where
  /-- Failure of normality. -/
  normal : ¬NormalSpace T
  /-- Failure of extremal disconnectedness. -/
  extremal : ¬ExtremallyDisconnected T
  /-- Disconnectedness. -/
  disconnected : ¬PreconnectedSpace T
  /-- The first summand carries a homotopy unit. -/
  unit : AdmitsHSpaceStructure T
  /-- Semiregularity. -/
  semi : SemiregularSpace T ↔ SemiregularSpace X
  /-- Covering dimension. -/
  dim : DimAtMostOneSpace T ↔ DimAtMostOneSpace X
  /-- All nine homotopy and homology tests. -/
  agrees : ∃ v : HomotopyValues, v.Agrees T ∧ v.Agrees X
  /-- Euler characteristic zero. -/
  euler : EulerCharacteristicZeroSpace T ↔ EulerCharacteristicZeroSpace X

variable {X S P U : Type} [TopologicalSpace X] [TopologicalSpace S]
  [TopologicalSpace P] [TopologicalSpace U]

private theorem one [ContractibleSpace X] : HasEuler X 1 :=
  have := contractible_acyclic (X := X)
  have := acyclic_rationallyAcyclic (X := X)
  hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic

private theorem euler [ContractibleSpace P] [ContractibleSpace U] (e : X ≃ₜ (S ⊕ P)) :
    EulerCharacteristicZeroSpace (X ⊕ S ⊕ U) ↔ EulerCharacteristicZeroSpace X := by
  have hu (n : ℤ) : HasEuler (S ⊕ U) n ↔ HasEuler X n := by
    have he : HasEuler X n ↔ HasEuler (S ⊕ P) n :=
      ⟨fun h ↦ h.of_homotopyEquiv e.symm.toHomotopyEquiv,
        fun h ↦ h.of_homotopyEquiv e.toHomotopyEquiv⟩
    rw [he, sum_hasEuler_iff, sum_hasEuler_iff]
    have h₁ (m : ℤ) : HasEuler U m ↔ m = 1 :=
      ⟨fun h ↦ h.unique one, fun h ↦ h.symm ▸ one⟩
    have h₂ (m : ℤ) : HasEuler P m ↔ m = 1 :=
      ⟨fun h ↦ h.unique one, fun h ↦ h.symm ▸ one⟩
    simp only [h₁, h₂]
  rw [← euler_double_iff X, ← hasEuler_zero_iff, ← hasEuler_zero_iff,
    sum_hasEuler_iff, sum_hasEuler_iff]
  simp only [hu]

private theorem common [ContractibleSpace P] [ContractibleSpace U] [Nonempty X] [Nonempty S]
    (e : X ≃ₜ (S ⊕ P)) :
    ∃ v : HomotopyValues, v.Agrees (X ⊕ S ⊕ U) ∧ v.Agrees X := by
  classical
  let v : HomotopyValues :=
    ⟨decide (SimplyConnectedSpace S), decide (AsphericalSpace S),
      decide (AbelianFundamentalGroupSpace S), decide (FiniteFundamentalGroupSpace S),
      decide (TorsionFreeFundamentalGroupSpace S), decide (AcyclicSpace S),
      decide (RationallyAcyclicSpace S), decide (TorsionFreeHomologySpace S),
      decide (TrivialFirstHomologySpace S)⟩
  have hs : v.Agrees S :=
    ⟨decide_eq_true_iff.symm, decide_eq_true_iff.symm, decide_eq_true_iff.symm,
      decide_eq_true_iff.symm, decide_eq_true_iff.symm, decide_eq_true_iff.symm,
      decide_eq_true_iff.symm, decide_eq_true_iff.symm, decide_eq_true_iff.symm⟩
  have hx := (agrees_sum hs (HomotopyValues.agrees_contractible P)).of_homeomorph e
  refine ⟨_, ?_, hx⟩
  simpa only [combine, Bool.and_self] using
    agrees_sum hx (agrees_sum hs (HomotopyValues.agrees_contractible U))

variable [Finite X] [T0Space X] [AdmitsHSpaceStructure X]

private theorem geometry [Finite S] [Nonempty S] [T0Space S] [Nonempty X] [Finite P] [T0Space P]
    [ContractibleSpace P] [Finite U] [T0Space U] [SemiregularSpace U] [ContractibleSpace U]
    (hd : DimAtMostOneSpace U) (e : X ≃ₜ (S ⊕ P)) (hn : ¬NormalSpace X)
    (he : ¬ExtremallyDisconnected X) : Geometry X (X ⊕ S ⊕ U) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : PartialOrder S := specializationOrder S
  let : Topology.IsUpperSet S := isUpperSet_specializationOrder S
  let : PartialOrder P := specializationOrder P
  let : Topology.IsUpperSet P := isUpperSet_specializationOrder P
  let : PartialOrder U := specializationOrder U
  let : Topology.IsUpperSet U := isUpperSet_specializationOrder U
  refine ⟨fun h ↦ hn (normalSpace_sum_iff.mp h).1,
    fun h ↦ he (extremallyDisconnected_sum_iff.mp h).1, not_preconnectedSpace_sum,
    hSpace_sum_iff.mpr (Or.inl inferInstance), ?_, ?_, common e, euler e⟩
  · rw [semiregularSpace_sum_iff, semiregularSpace_sum_iff]
    exact ⟨And.left, fun h ↦ ⟨h,
      (semiregularSpace_sum_iff.mp ((Homeomorph.semiregularSpace_iff e).mp h)).1,
      inferInstance⟩⟩
  rw [dimAtMostOneSpace_sum_iff, dimAtMostOneSpace_sum_iff]
  exact ⟨And.left, fun h ↦ ⟨h,
    (dimAtMostOneSpace_sum_iff.mp ((Homeomorph.dimAtMostOneSpace_iff e).mp h)).1, hd⟩⟩

/-- Replace the contractible summand in one of two copies, retaining the
old order data and the signature needed for the marking. -/
theorem replace [RigidSpace X] (f : Frame X False) (hn : ¬NormalSpace X)
    (he : ¬ExtremallyDisconnected X) (hc : ¬PreconnectedSpace X) (A : Prop) :
    ∃ (T : Type) (_ : TopologicalSpace T) (_ : Finite T) (_ : T0Space T),
      Geometry X T ∧ Nonempty (UnitSites T A) := by
  obtain ⟨S, P, _, _, _, _, _, _, _, _, _, ⟨e⟩⟩ := ArtinianSpace.split_rigid_unit hc
  obtain ⟨U, _, _, _, _, _, _, ha⟩ := component A
  have : Nonempty X := ⟨f.a⟩
  have : T0Space U := t0Space_of_isUpperSet
  have : ContractibleSpace U :=
    (contractible_iff_id_nullhomotopic _).mpr ⟨⊥, (Contracts.rooted _).homotopic⟩
  have hd : DimAtMostOneSpace U := by
    refine dimAtMostOneSpace_iff.mpr fun x ↦ ?_
    apply le_trans (ncard_le_one_iff_subsingleton.mpr ?_) (by decide)
    intro u hu v hv
    exact (le_bot_iff.mp (hu.1 bot_le)).trans (le_bot_iff.mp (hv.1 bot_le)).symm
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : PartialOrder S := specializationOrder S
  let : Topology.IsUpperSet S := isUpperSet_specializationOrder S
  exact ⟨X ⊕ S ⊕ U, inferInstance, inferInstance, inferInstance,
    geometry hd e hn he, positions f e ha⟩

end TopologyByExample.FinitePoset.Extended.Anchor
