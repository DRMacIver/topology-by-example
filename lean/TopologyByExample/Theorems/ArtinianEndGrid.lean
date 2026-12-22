/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalTails
public import TopologyByExample.Theorems.ArtinianProductActions
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.MoreCoherentProducts
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.ArtinianChains
import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.ArtinianOrdinal
import Mathlib.Tactic.TypeStar

/-!
# A locally countable rigid product of lower ordinals

The factors have distinct cardinalities, so a homeomorphism cannot take
a vertical line to a horizontal one. The first factor obstructs countable
compactness, the second obstructs Lindelöfness and countable closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample

namespace RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T0Space X] [T0Space Y] [Countable X] [Uncountable Y] [HereditarilyConnectedSpace Y]

/-- Vertical lines in a product of a countable T₀ space with an uncountable
T₀ chain are preserved by all homeomorphisms. -/
theorem lines_of_countable : PreservesLines X Y := by
  intro e x y z
  have share (s t : Y) : (e (x, s)).1 = (e (x, t)).1 ∨ (e (x, s)).2 = (e (x, t)).2 := by
    rcases HereditarilyConnectedSpace.specializes_or_specializes s t with h | h
    · exact share_coordinate_of_specializes e x h
        fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q
    · exact (share_coordinate_of_specializes e x h
        fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q).imp Eq.symm Eq.symm
  by_contra h
  have hyz := (share y z).resolve_left h
  have same (t : Y) : (e (x, t)).2 = (e (x, z)).2 := by
    rcases share t z with ht | ht
    · exact ((share t y).resolve_left fun hu ↦ h (hu.symm.trans ht)).trans hyz
    · exact ht
  have hi : Function.Injective (fun t : Y ↦ (e (x, t)).1) := fun u v huv ↦
    congrArg Prod.snd (e.injective (Prod.ext huv ((same u).trans (same v).symm)))
  exact not_countable hi.countable

/-- Rigidity of a product with an uncountable rigid chain and a countable
rigid first factor. -/
theorem rigid_of_countable [RigidSpace X] [RigidSpace Y] : RigidSpace (X × Y) := by
  refine ⟨fun e ↦ Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext
    (congrArg (fun f : X ≃ₜ X ↦ f x) (RigidSpace.out (baseOfLines lines_of_countable e y)))
    (congrArg (fun f : Y ≃ₜ Y ↦ f y) (RigidSpace.out (fibreOfLines lines_of_countable e x y)))

end RigidChainProduct

namespace LowerOrdinal

universe u

/-- The product of the first two infinite initial ordinals in their lower topologies. -/
abbrev Grid := LowerOrdinal (ω : Ordinal.{u}) × LowerOrdinal (ω₁ : Ordinal.{u})

/-- This locally countable rigid Artinian space is neither Lindelöf nor
countably compact. Every nonempty closed set is uncountable. -/
theorem grid_properties :
    ArtinianSpace Grid.{u} ∧ T0Space Grid.{u} ∧ RigidSpace Grid.{u} ∧ #Grid.{u} = ℵ₁ ∧
    CoherentSpace Grid.{u} ∧ UltraconnectedSpace Grid.{u} ∧ LocallyCountableSpace Grid.{u} ∧
    ¬LindelofSpace Grid.{u} ∧ ¬CountablyCompactSpace Grid.{u} ∧
    ∀ S : Set Grid.{u}, IsClosed S → S.Nonempty → ¬S.Countable := by
  let X := LowerOrdinal (ω : Ordinal.{u})
  let Y := LowerOrdinal (ω₁ : Ordinal.{u})
  have hx : #X = ℵ₀ := (cardinality _).trans card_omega0
  have hy : #Y = ℵ₁ := (cardinality _).trans (card_omega 1)
  let : Countable X := mk_le_aleph0_iff.mp hx.le
  let : Uncountable Y := aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq hy.symm)
  let : Nonempty X := mk_ne_zero_iff.mp (hx ▸ aleph0_ne_zero)
  let : RigidSpace X := ArtinianSpace.rigid
  let : RigidSpace Y := ArtinianSpace.rigid
  let : CoherentSpace X := HereditarilyConnectedSpace.coherent
  let : CoherentSpace Y := HereditarilyConnectedSpace.coherent
  let : LocallyCountableSpace X := LocallyCountableSpace.of_countable
  let : LocallyCountableSpace Y := (locallyCountable_iff _).mpr le_rfl
  have hnl : ¬ LindelofSpace Y := by
    rw [lindelof_iff, cof_omega_one]
    exact aleph0_lt_aleph_one.not_ge
  refine ⟨ArtinianSpace.prod, inferInstance, RigidChainProduct.rigid_of_countable, ?_,
    coherentSpace_prod_of_alexandrov, ?_, LocallyCountableSpace.prod, ?_, ?_, ?_⟩
  · change #(X × Y) = ℵ₁
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, hx, hy]
    exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero
  · apply ultraconnectedSpace_iff_exists_specializes.mpr
    rintro ⟨x, y⟩ ⟨s, t⟩
    refine ⟨(max x s, max y t), specializes_prod.mpr ?_, specializes_prod.mpr ?_⟩
    · exact ⟨Topology.IsLowerSet.specializes_iff_le.mpr (le_max_left _ _),
        Topology.IsLowerSet.specializes_iff_le.mpr (le_max_left _ _)⟩
    exact ⟨Topology.IsLowerSet.specializes_iff_le.mpr (le_max_right _ _),
      Topology.IsLowerSet.specializes_iff_le.mpr (le_max_right _ _)⟩
  · intro _
    exact hnl (LindelofSpace.of_continuous_surjective
      (continuous_snd (X := X)) Prod.snd_surjective)
  · intro _
    have hcc := CountablyCompactSpace.isCountablyCompact_univ.image
      (continuous_fst (X := X) (Y := Y))
    rw [image_univ, Prod.fst_surjective.range_eq] at hcc
    have hc : CompactSpace X := ⟨(to_countable _).isLindelof.isCompact hcc⟩
    rw [compact_iff, cof_omega0] at hc
    exact lt_irrefl _ hc
  · rintro S hs ⟨⟨x, y⟩, hxy⟩ hc
    let f : Y → Grid.{u} := fun z ↦ (x, z)
    have hh : Continuous f := continuous_const.prodMk continuous_id
    have hi : Function.Injective f := fun _ _ he ↦ congrArg Prod.snd he
    exact uncountableClosed_of_not_lindelof _ hnl _ (hs.preimage hh)
      ⟨y, hxy⟩ (hc.preimage hi)

end LowerOrdinal

end TopologyByExample
