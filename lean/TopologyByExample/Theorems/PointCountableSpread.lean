/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityRefinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.HighLeverageImplications

/-!
# Point-countable bases in spaces of countable spread

Every subspace is meta-Lindelöf and hence Lindelöf. Colouring the incidence
relation of a point-countable family of nonempty open sets bounds its size
by the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CountableSpread X]

/-- In countable spread, the Lindelöf conclusion from a point-countable basis
holds also in all subspaces. -/
theorem HasPointCountableBase.hereditarilyLindelof (h : HasPointCountableBase X) :
    HereditarilyLindelofSpace X := by
  constructor
  intro S _
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  have hb : HasPointCountableBase S := BasisMultiplicity.pointCountable.mpr
    ((BasisMultiplicity.pointCountable.mp h).of_isInducing IsInducing.subtypeVal)
  have := hb.metaLindelof
  exact isLindelof_iff_lindelofSpace.mpr
    HighLeverage.countableSpread_metaLindelof_implies_lindelof

/-- A point-countable family of nonempty open sets in a space of countable
spread has at most ℵ₁ members. -/
theorem CountableSpread.pointCountable_bound {B : Set (Set X)}
    (ho : ∀ U ∈ B, IsOpen U) (hn : ∀ U ∈ B, U.Nonempty)
    (hp : ∀ x, {U ∈ B | x ∈ U}.Countable) : #B ≤ aleph 1 := by
  classical
  choose x hx using fun U : B ↦ hn _ U.property
  let F (U : B) := {V : B | x U ∈ V.val}
  have hc (U : B) : (F U).Countable := by
    refine ((hp (x U)).preimage (f := (Subtype.val : B → Set X)) Subtype.val_injective).mono ?_
    exact fun V hv ↦ ⟨V.property, hv⟩
  let r : B → B → Prop := WellOrderingRel
  have hw : WellFounded r := WellOrderingRel.isWellOrder.wf
  let step (U : B) (ih : ∀ V, r V U → Prop) := ∀ V (h : r V U), ih V h → U ∉ F V
  let g := hw.fix step
  let T : Set B := {U | g U}
  have ht (U : B) : U ∈ T ↔ ∀ V, r V U → V ∈ T → U ∉ F V :=
    Iff.of_eq (hw.fix_eq step U)
  let C : Type u := (aleph 1).out
  have hC : ¬ Countable C := by
    rw [← mk_le_aleph0_iff, mk_out, not_le]
    exact aleph0_lt_aleph_one
  obtain ⟨c, hcol⟩ := SatN.exists_colouring hC r hw F hc
  have hthin (a : C) : (T ∩ c ⁻¹' {a}).Countable := by
    let D : Set B := T ∩ c ⁻¹' {a}
    apply countable_coe_iff.mp
    refine CountableSpread.countable_index (X := X) (ι := D)
      (fun U ↦ x U.val) (fun U ↦ U.val.val) (fun U ↦ ho _ U.val.property) ?_
    rintro ⟨U, hu, hcu⟩ ⟨V, hv, hcv⟩
    change x V ∈ U.val ↔ _
    constructor
    · intro h
      rcases trichotomous_of WellOrderingRel V U with hlt | heq | hgt
      · exact ((ht U).mp hu V hlt hv h).elim
      · exact Subtype.ext heq.symm
      exact (hcol U V h hgt ((show c U = a from hcu).trans
        (show c V = a from hcv).symm)).elim
    · rintro he
      have he' : U = V := congrArg Subtype.val he
      exact he'.symm ▸ hx V
  have hT : #T ≤ aleph 1 := by
    have hs : T ⊆ ⋃ a : C, T ∩ c ⁻¹' {a} := fun U hu ↦
      mem_iUnion.mpr ⟨c U, hu, rfl⟩
    exact (mk_le_mk_of_subset hs).trans
      (SatN.mk_iUnion_le_aleph_one _ hthin (by rw [mk_out]))
  have hs : (univ : Set B) ⊆ ⋃ U : T, F U := by
    intro U _
    by_cases h : U ∈ T
    · exact mem_iUnion.mpr ⟨⟨U, h⟩, hx U⟩
    rw [ht U] at h
    push Not at h
    obtain ⟨V, -, hv, h⟩ := h
    exact mem_iUnion.mpr ⟨⟨V, hv⟩, h⟩
  exact mk_univ.symm.le.trans ((mk_le_mk_of_subset hs).trans
    (SatN.mk_iUnion_le_aleph_one _ (fun _ ↦ hc _) hT))

/-- Point-countable bases give the continuum weight bound in countable spread. -/
theorem HasPointCountableBase.weight_of_countableSpread (h : HasPointCountableBase X) :
    WeightAtMostContinuum X := by
  obtain ⟨B, hb, hp⟩ := h
  refine ⟨_, hb.sdiff_empty, (CountableSpread.pointCountable_bound (B := B \ {∅})
    (fun _ hu ↦ hb.isOpen hu.1) (fun _ hu ↦ ne_empty_iff_nonempty.mp hu.2)
    (fun x ↦ (hp x).mono ?_)).trans aleph_one_le_continuum⟩
  exact fun _ h ↦ ⟨h.1.1, h.2⟩

end TopologyByExample
