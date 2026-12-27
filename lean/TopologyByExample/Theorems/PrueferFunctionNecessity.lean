/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionSupports
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Extracting finite sets from a point-countable π-base

For a fixed continuous function use a countable dense family of
postcompositions. Each π-basic set hit by one of these can account
for only finitely many points of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open PointwiseFunctionSpace Cardinals

variable {X : Type} [TopologicalSpace X]

theorem hereditary [SecondCountableTopology X] : HereditarilySeparableSpace (Cp X) := by
  have := CountableKNetwork.of_secondCountable (X := X)
  have := countableNetwork (Y := ℝ) (CountableKNetwork.network (X := X)) inferInstance
  exact CountableNetwork.hereditarilySeparable

theorem dense_line : SeparableSpace (Cp ℝ) := by
  have := hereditary (X := ℝ)
  exact CompactHausdorff.hereditarilySeparable_separable

/-- A point-countable π-base meets any countable family in only countably
many of its members. -/
theorem countable_hits {Z : Type} {B : Set (Set Z)}
    (hb : ∀ z, {U ∈ B | z ∈ U}.Countable) {D : Set Z} (hd : D.Countable) :
    {U : B | ∃ z ∈ D, z ∈ U.val}.Countable := by
  refine ((hd.biUnion fun z _ ↦ hb z).preimage Subtype.val_injective).mono ?_
  rintro U ⟨z, hz, hu⟩
  exact mem_biUnion hz ⟨U.property, hu⟩

theorem tests_of_piBase [CompletelyRegularSpace X] [T1Space X] [Nonempty X]
    (hp : PointCountablePiBase (Cp X)) : FiniteTests X := by
  classical
  obtain ⟨B, hb, hc⟩ := hp
  obtain ⟨S, hs, hv⟩ := supports_of_piBase hb
  choose P hP using hv
  refine ⟨fun x ↦ S (P x), fun x ↦ (hs _).1, hP, fun f ↦ ?_⟩
  have := dense_line
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense (Cp ℝ)
  let t := precomp (Y := ℝ) f.toContinuousMap
  have hh := countable_hits hc (hd.image t)
  refine (hh.biUnion fun U _ ↦ (hs U).1.countable).mono fun x hx ↦ ?_
  obtain ⟨g, hg⟩ := (hs (P x)).postcompose (f := f) hx
  have ho : IsOpen (t ⁻¹' (P x).val) :=
    (hb.1 _ (P x).property).1.preimage (continuous_precomp _)
  obtain ⟨q, hq, he⟩ := hd'.exists_mem_open ho ⟨g, hg⟩
  have hm : P x ∈ {U : B | ∃ z ∈ t '' D, z ∈ U.val} :=
    ⟨_, mem_image_of_mem _ hq, he⟩
  exact mem_biUnion hm (hP x)

end TopologyByExample.PrueferFunction
