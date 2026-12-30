/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Category
public import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Separation.GDelta
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.SparseTwin007

/-!
# Large nowhere dense sets inside nonmeagre sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Cardinal hiding univ

/-- A nonmeagre set with the Baire property in a crowded Polish space
contains a nowhere dense compact set of cardinality continuum. -/
theorem thin_compact {X : Type} [TopologicalSpace X] [PolishSpace X] [PerfectSpace X]
    {A : Set X} (ha : BaireMeasurableSet A) (hn : ¬ IsMeagre A) :
    ∃ K ⊆ A, IsCompact K ∧ IsNowhereDense K ∧ #K = 𝔠 := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨U, ho, hu⟩ := ha.residualEq_isOpen
  rw [eventuallyEqSet_iff] at hu
  obtain ⟨T, ht, hD, hT, hs⟩ := mem_residual_iff.mp hu
  let B := U ∩ (⋂₀ T) ∩ Dᶜ
  have hb : IsGδ B := (ho.isGδ.inter ⟨T, ht, hT, rfl⟩).inter hc.isGδ_compl
  have hsub : B ⊆ A := fun x hx ↦ (hs hx.1.2).mpr hx.1.1
  have hunc : ¬ B.Countable := by
    intro h
    apply hn
    have ht' : (⋂₀ T) ∈ residual X := mem_residual_iff.mpr ⟨T, ht, hD, hT, Subset.rfl⟩
    filter_upwards [ht', LuzinCH.isMeagre_of_countable h,
      LuzinCH.isMeagre_of_countable hc] with x hx hx' hx'' ha'
    exact hx' ⟨⟨(hs hx).mp ha', hx⟩, hx''⟩
  have := hb.polishSpace
  have hu' : ¬ (univ : Set B).Countable := fun h ↦
    hunc (countable_coe_iff.mp (countable_univ_iff.mp h))
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu'
  let g := (Subtype.val : B → X) ∘ f
  have hk := isCompact_range (continuous_subtypeVal.comp hf)
  have hkb : range g ⊆ B := range_subset_iff.mpr fun a ↦ (f a).property
  refine ⟨range g, hkb.trans hsub, hk, hk.isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (hd.mono fun x hx h ↦ (hkb h).2 hx)), ?_⟩
  rw [mk_range_eq _ (Subtype.val_injective.comp hi), mk_arrow, lift_id,
    mk_nat, mk_bool, lift_aleph0, two_power_aleph0]

open BooleanLuzin

/-- In the refinement, a Borel set of second category contains a
closed discrete continuum-sized subspace closed in the ambient space. -/
theorem thin_discrete {A : Set Full} (ha : BaireMeasurableSet A) (hn : ¬ IsMeagre A) :
    ∃ K ⊆ A, IsClosed K ∧ IsDiscrete K ∧ #K = 𝔠 := by
  have hp : PerfectSpace Branch := perfectSpace_pi_of_infinite
  have hb := (borel_iff A).mp ((borel_nodec (nodec dense_univ) _).mp ha)
  obtain ⟨B, hs, _, hm, hk⟩ := thin_compact hb (mt (meagre_iff dense_univ).mpr hn)
  let K := (project : Full → Branch) ⁻¹' B
  have h : project '' K = B := image_preimage_eq _ onto
  have hd : IsNowhereDense K := (nowhere_iff dense_univ).mpr (h.symm ▸ hm)
  exact ⟨K, fun _ hx ↦ project_injective.mem_set_image.mp (hs hx), nodec dense_univ K hd,
    NodecSpace.iff_discrete.mp (nodec dense_univ) K hd,
    by rw [← mk_image_eq project_injective, h, hk]⟩

end TopologyByExample.RigidTraces
