/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Small
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import TopologyByExample.Theorems.AlphaThreeBounds
import TopologyByExample.Cardinals.StandardOrdered
import TopologyByExample.Cardinals.Inequalities

/-!
# Compact fibres and pseudocharacter on the first derivative

For a compact fibre one can test pseudocharacter on the part in the
first derivative of the domain. Complements of the open sets isolating
a point give a small compact cover of the punctured set. Thus a bound
below 𝔟 suffices for lifting four α-properties, even with no bound on
the sizes of the fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {x : X} {F : Set X}
    {Y : Type*} [TopologicalSpace Y] {k : Kind} {f : X → Y}

private theorem puncture_le_psi (h : IsCompact F) (x : X) :
    lindelofDegree ↥(F \ {x}) ≤ pseudocharacter F := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp h
  by_cases hx : x ∈ F
  · let y : F := ⟨x, hx⟩
    let g : ↥(F \ {x}) → F := fun z ↦ ⟨z.val, z.property.1⟩
    have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp IsEmbedding.subtypeVal
    have ha := aleph0_le_pseudocharacter F
    obtain ⟨U, hu, he, hb⟩ := (pseudocharacter_le_iff ha).mp le_rfl y
    let K (i : U) := g ⁻¹' i.valᶜ
    apply Standard.lindelofDegree_le_of_compact_cover ha hb K
    · intro i
      have hr : i.valᶜ ⊆ range g := by
        intro z hz
        have hn : z.val ≠ x := fun h' ↦ hz ((show z = y from Subtype.ext h').symm ▸
          mem_sInter.mp (he.symm ▸ mem_singleton y) _ i.property)
        exact ⟨⟨z.val, z.property, hn⟩, rfl⟩
      apply hg.isCompact_iff.mpr
      rw [image_preimage_eq_of_subset hr]
      exact (hu _ i.property).isClosed_compl.isCompact
    intro z
    by_contra! hn
    have hz : g z ∈ ⋂₀ U := mem_sInter.mpr fun u h' ↦ not_not.mp (hn ⟨u, h'⟩)
    rw [he, mem_singleton_iff] at hz
    exact z.property.2 (congrArg Subtype.val hz)
  rw [sdiff_singleton_eq_self hx]
  exact (lindelofDegree_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_pseudocharacter F)

private theorem small_psi_of_small (h : #F < Cardinal.lift.{u} boundingNumber) :
    pseudocharacter F < Cardinal.lift.{u} boundingNumber := by
  apply (pseudocharacter_le_card _).trans_lt
  refine max_lt ?_ h
  rw [← Cardinal.lift_aleph0.{u, 0}]
  exact Cardinal.lift_lt.mpr aleph0_lt_boundingNumber

/-- A compact subspace has α₁ if its intersection with the first
derivative has pseudocharacter less than 𝔟. -/
theorem one_of_compact_derived_psi (hc : IsCompact F)
    (hp : pseudocharacter ↥(F ∩ cbDerivedSet univ) < Cardinal.lift.{u} boundingNumber) :
    Space .one F :=
  one_of_compact_punctures hc fun x _ ↦
    (puncture_le_psi (hc.inter_right isClosed_cbDerivedSet_univ) x).trans_lt hp

/-- A compact subspace with fewer than 𝔟 globally non-isolated points has α₁. -/
theorem one_of_compact_small_derived (hc : IsCompact F)
    (hs : #(F ∩ cbDerivedSet univ : Set X) < Cardinal.lift.{u} boundingNumber) :
    Space .one F :=
  one_of_compact_derived_psi hc (small_psi_of_small hs)

/-- A compact Hausdorff space has α₁ if its first derivative has
pseudocharacter less than 𝔟. -/
theorem one_of_derived_psi [CompactSpace X]
    (hp : pseudocharacter ↥(cbDerivedSet (univ : Set X)) < Cardinal.lift.{u} boundingNumber) :
    Space .one X := by
  apply (space_iff (Homeomorph.Set.univ X)).mp
  apply one_of_compact_derived_psi isCompact_univ
  rwa [univ_inter]

/-- Lifting at one point is automatic if the non-isolated part of the
compact fibre has pseudocharacter less than 𝔟. -/
theorem Selects.lift_compact (h : Selects k (f x)) (hk : k ≠ .half) (hf : Continuous f)
    (hc : IsClosedMap f) (hF : IsCompact (f ⁻¹' {f x}))
    (hp : pseudocharacter ↥((f ⁻¹' {f x}) ∩ cbDerivedSet univ) <
      Cardinal.lift.{u} boundingNumber) : Selects k x :=
  h.lift_puncture hk hf hc
    ((puncture_le_psi (hF.inter_right isClosed_cbDerivedSet_univ) x).trans_lt hp)
    (((one_of_compact_derived_psi hF hp).weaken (l := k) (Nat.zero_le _)).out _)

/-- Four properties lift through closed continuous maps with compact
fibres of small pseudocharacter on the first derivative. -/
theorem of_compact_fibres (hk : k ≠ .half) (hf : Continuous f) (hc : IsClosedMap f)
    (hF : ∀ y, IsCompact (f ⁻¹' {y}))
    (hp : ∀ y, pseudocharacter ↥((f ⁻¹' {y}) ∩ cbDerivedSet univ) <
      Cardinal.lift.{u} boundingNumber) (h : Space k Y) : Space k X :=
  ⟨fun x ↦ Selects.lift_compact (h.out (f x)) hk hf hc (hF _) (hp _)⟩

/-- For compact fibres it is enough to impose finite multiplicity only
on the first derivative to obtain an equivalence, in four cases. -/
theorem compact_finite_derived_iff (hk : k ≠ .half) (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) (hF : ∀ y, IsCompact (f ⁻¹' {y}))
    (hfin : ∀ y, ((f ⁻¹' {y}) ∩ cbDerivedSet univ).Finite) :
    Space k X ↔ Space k Y := by
  rw [image_fibres_iff hk hf hc hs hfin]
  exact and_iff_left fun y ↦ (one_of_compact_small_derived (hF y)
    (small_of_countable (hfin y).countable)).weaken (Nat.zero_le _)

end TopologyByExample.Alpha
