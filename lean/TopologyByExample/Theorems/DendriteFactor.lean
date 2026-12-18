/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CubeFactor
public import TopologyByExample.Theorems.LightDimension
public import TopologyByExample.Theorems.MonotoneCircle
public import TopologyByExample.Theorems.MonotoneLight
import TopologyByExample.Theorems.TinyBundle020

/-!
# Dendrite factorization and asphericity in dimension one

The monotone-light factorization of a map from a Peano continuum to a weak
Hausdorff space of covering dimension at most one has a metrizable, locally
connected intermediate space of dimension at most one. If all maps from
the source to the circle have real lifts, the intermediate space contains
no circle, so it contracts. The case of a cube gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

universe u v

variable {X : Type v} [TopologicalSpace X] [WeakHausdorffSpace X] [DimAtMostOneSpace X]
variable {A : Type u} [TopologicalSpace A] [CompactSpace A] [T2Space A]

private theorem factor [SecondCountableTopology A] [ConnectedSpace A] [LocallyConnectedSpace A]
    (f : C(A, X))
    (hn : ∀ {Y : Type u} [TopologicalSpace Y] [T2Space Y] [DimAtMostOneSpace Y]
      (p : C(A, Y)), Surjective p → (∀ y, IsPreconnected (p ⁻¹' {y})) → NoSimpleClosedCurve Y) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : DendriteSpace Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ (∀ y, IsPreconnected (p ⁻¹' {y})) ∧
        (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f := by
  have : T2Space (range f) := CompactTests.t2_range_of_weakHausdorff f.continuous
  have hd := PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (WeakHausdorffSpace.isClosed_range f.continuous).isClosedEmbedding_subtypeVal
    (DimAtMostOneSpace.out (X := X))
  let g : C(A, range f) := ⟨_, f.continuous.rangeFactorization⟩
  obtain ⟨Y, t, ht, p, q, hp, hc, hl, he⟩ := factorization g
  have : CompactSpace Y := hp.compactSpace p.continuous
  have : DimAtMostOneSpace Y := ⟨coveringDimLe_of_light q hl hd⟩
  have : SecondCountableTopology Y := secondCountable_of_compact_surjection p.continuous hp
  have : ConnectedSpace Y := hp.connectedSpace p.continuous
  have : LocallyConnectedSpace Y :=
    (IsQuotientMap.of_surjective_continuous hp p.continuous).isCoinducing.locallyConnectedSpace
  have hY : DendriteSpace Y :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, hn p hp hc⟩
  let i := ContinuousMap.subtypeVal (range f)
  refine ⟨Y, t, hY, p, i.comp q, hp, hc, ?_, ?_⟩
  · intro x S hS hcon a ha b hb
    have hsub : S ⊆ q ⁻¹' {q a} :=
      fun z hz ↦ Subtype.ext ((show (q z).val = x from hS hz).trans
        (show (q a).val = x from hS ha).symm)
    exact hl _ _ hsub hcon ha hb
  · exact congrArg (i.comp ·) he

/-- Every map from a Peano space whose circle-valued maps admit continuous
arguments into a weak Hausdorff space of dimension at most one factors through a dendrite. -/
theorem dendrite_factor [SecondCountableTopology A] [ConnectedSpace A] [LocallyConnectedSpace A]
    (hl : ∀ h : C(A, Circle), ∃ g : C(A, ℝ), ∀ a, Circle.exp (g a) = h a) (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : DendriteSpace Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ (∀ y, IsPreconnected (p ⁻¹' {y})) ∧
        (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f :=
  factor f fun p hp hc ↦ noSimpleClosedCurve_of_monotone_lifts p hp hc hl

private theorem contract {Y : Type*} [TopologicalSpace Y] (h : DendriteSpace Y) :
    ContractibleSpace Y := by
  obtain ⟨hc, hm, hk, ho, hn⟩ := h
  let := metrizableSpaceMetric Y
  have : LocallyPathConnectedSpace Y :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact hn.contractibleSpace

/-- Contraction of the intermediate space makes the original map nullhomotopic. -/
theorem nullhomotopic [SecondCountableTopology A] [ConnectedSpace A] [LocallyConnectedSpace A]
    (hl : ∀ h : C(A, Circle), ∃ g : C(A, ℝ), ∀ a, Circle.exp (g a) = h a) (f : C(A, X)) :
    f.Nullhomotopic := by
  obtain ⟨Y, t, hY, p, q, _, _, _, he⟩ := dendrite_factor hl f
  have := contract hY
  rw [← he]
  exact ((id_nullhomotopic Y).comp_left p).comp_right q

/-- Every weak Hausdorff space of covering dimension at most one is aspherical. -/
theorem aspherical : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : ContractibleSpace (Fin n → I) := contractible_cube n
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    obtain ⟨Y, t, hY, p, q, _, _, hl, he⟩ :=
      factor f.val (fun p hp hf ↦ noSimpleClosedCurve_of_monotone p hp hf)
    have := contract hY
    exact contract_based hn f p q hl he
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

end TopologyByExample.MonotoneLight
