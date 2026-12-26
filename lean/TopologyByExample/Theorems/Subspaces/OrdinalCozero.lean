/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrdinalCovering

/-!
# Cozero complements in subspaces of ordinals

For a continuous real function, put zero on the closure of its cozero set.
Elsewhere use the value at the first subsequent point of the cozero set, or
one if there is none. This is locally constant off the closure. Near a boundary
point the selected points lie in the same small left interval, giving continuity
there. Consequently the entire exterior of the cozero set is cozero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

section WellOrder

variable [LinearOrder Y] [WellFoundedLT Y]

open Classical in
private noncomputable def firstValue (f : Y → ℝ) (s : Set Y) : ℝ :=
  if h : s.Nonempty then f (wellFounded_lt.min s h) else 1

open Classical in
private noncomputable def exteriorValue (f : Y → ℝ) (U : Set Y) (y : Y) : ℝ :=
  if y ∈ closure U then 0 else firstValue f (U ∩ Ici y)

private theorem exterior_zero {U : Set Y} {f : Y → ℝ} (h : f ⁻¹' {0} = Uᶜ) :
    exteriorValue f U ⁻¹' {0} = closure U := by
  classical
  ext y
  change exteriorValue f U y = 0 ↔ _
  by_cases hy : y ∈ closure U
  · simp [exteriorValue, hy]
  rw [exteriorValue, ite_eq_right hy, iff_false_intro hy, iff_false]
  unfold firstValue
  split
  · rename_i hs
    intro he
    have hc : wellFounded_lt.min (U ∩ Ici y) hs ∈ Uᶜ := h ▸ (show
      wellFounded_lt.min (U ∩ Ici y) hs ∈ f ⁻¹' {0} from he)
    exact hc (wellFounded_lt.min_mem _ hs).1
  exact one_ne_zero

private theorem exterior_continuous
    (win : ∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, V ⊆ Iic y ∧ ∀ z ∈ V, Icc z y ⊆ U)
    (ho : ∀ a b : Y, IsOpen (Ioc a b)) {U : Set Y} (hu : IsOpen U)
    {f : Y → ℝ} (hf : Continuous f) (h : f ⁻¹' {0} = Uᶜ) :
    Continuous (exteriorValue f U) := by
  classical
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  intro V hv
  change exteriorValue f U ⁻¹' V ∈ 𝓝 y
  by_cases hy : y ∈ closure U
  · have he : exteriorValue f U y = 0 := by rw [exteriorValue, ite_eq_left hy]
    rw [he] at hv
    have h₀ := mem_of_mem_nhds hv
    by_cases hy' : y ∈ U
    · refine mem_of_superset (hu.mem_nhds hy') fun z hz ↦ ?_
      change exteriorValue f U z ∈ V
      rwa [exteriorValue, ite_eq_left (subset_closure hz)]
    have he' : f y = 0 := show y ∈ f ⁻¹' {0} from h.symm ▸ (show y ∈ Uᶜ from hy')
    obtain ⟨W, hw, hle, hs⟩ := win y _ (hf.continuousAt (he'.symm ▸ hv))
    refine mem_of_superset hw fun z hz ↦ ?_
    change exteriorValue f U z ∈ V
    by_cases hz' : z ∈ closure U
    · rwa [exteriorValue, ite_eq_left hz']
    have hzy : z < y := lt_of_le_of_ne (hle hz) (fun he ↦ hz' (he.symm ▸ hy))
    obtain ⟨u, hu', huU⟩ := mem_closure_iff.mp hy _ (ho z y) ⟨hzy, le_rfl⟩
    have hum : u ∈ U ∩ Ici z := ⟨huU, hu'.1.le⟩
    rw [exteriorValue, ite_eq_right hz', firstValue, dite_eq_left (nonempty_of_mem hum)]
    exact hs z hz ⟨(wellFounded_lt.min_mem _ (nonempty_of_mem hum)).2,
      (WellFoundedLT.min_le hum).trans hu'.2⟩
  obtain ⟨W, hw, hle, hs⟩ := win y _ (isClosed_closure.isOpen_compl.mem_nhds hy)
  refine mem_of_superset hw fun z hz ↦ ?_
  have hz' : z ∉ closure U := hs z hz ⟨le_rfl, hle hz⟩
  have he : U ∩ Ici z = U ∩ Ici y := by
    refine Subset.antisymm ?_ (inter_subset_inter_right U (Ici_subset_Ici.mpr (hle hz)))
    rintro u ⟨huU, huz⟩
    exact ⟨huU, le_of_not_gt fun huy ↦ hs z hz ⟨huz, huy.le⟩ (subset_closure huU)⟩
  change exteriorValue f U z ∈ V
  simpa only [exteriorValue, ite_eq_right hz', ite_eq_right hy, he] using mem_of_mem_nhds hv

end WellOrder

/-- In a subspace of an ordinal the closure of every cozero set is a zero set. -/
public theorem zeroSet_closure_of_ordinal [hX : OrdinalTopologySpace X] {e : Y → X}
    (he : IsEmbedding e) {U : Set Y} (hu : IsCozero U) : ZeroSets.IsZeroSet (closure U) := by
  obtain ⟨o, hw, ht⟩ := hX.out
  let : LinearOrder Y := LinearOrder.lift' e he.injective
  have : WellFoundedLT Y := InvImage.wf e hw
  have ho := hu.isOpen
  obtain ⟨f, hf, h⟩ := hu
  refine ⟨_, exterior_continuous ?_ ?_ ho hf h, exterior_zero h⟩
  · intro y U hU
    rw [he.nhds_eq_comap] at hU
    obtain ⟨A, ha, hs⟩ := mem_comap.mp hU
    obtain ⟨V, ⟨⟨hv, hc⟩, hy⟩, hv'⟩ := (nhds_basis_isOpen_ordConnected (e y)).mem_iff.mp ha
    exact ⟨e ⁻¹' (V ∩ Iic (e y)), he.continuous.continuousAt
      ((hv.inter (WellOrderTopology.open_initial _)).mem_nhds ⟨hy, le_rfl⟩),
      fun _ hz ↦ hz.2, fun _ hz _ hw ↦ hs (hv' (hc.out hz.1 hy hw))⟩
  exact fun a b ↦ (isOpen_Ioi.inter (WellOrderTopology.open_initial (e b))).preimage
    he.continuous (t := Ioc (e a) (e b))

/-- Every space embedded in an ordinal is cozero complemented. -/
public theorem cozeroComplemented_of_ordinal [OrdinalTopologySpace X] {e : Y → X}
    (he : IsEmbedding e) : CozeroComplementedSpace Y := by
  constructor
  intro U hu
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, fun y ↦ ?_⟩
  · rw [IsCozero, compl_compl]
    exact zeroSet_closure_of_ordinal he hu
  by_cases hy : y ∈ closure U
  · exact closure_mono subset_union_left hy
  exact subset_closure (Or.inr hy)

end TopologyByExample.Subspaces
