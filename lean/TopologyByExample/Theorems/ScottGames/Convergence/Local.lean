/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Upper

/-!
# A coherent core-compact Fréchet d-space is locally compact

One sequence approaches a maximal limit in a neighbourhood way below
a neighbourhood of the other limit. This gives arbitrarily close
approximants above the first limit. The second sequence uses them to
approach the other limit. No product selection hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.External

variable {X : Type*} [TopologicalSpace X]

/-- Use Zorn's lemma on the specialization order. -/
theorem maximal [DSpace X] {D : Set X} (hd : IsClosed D) (hn : D.Nonempty) :
    ∃ x ∈ D, ∀ y ∈ D, SpecLE x y → SpecLE y x := by
  let := specializationPreorder X
  have hb : ∀ c ⊆ D, IsChain (· ≤ ·) c → ∀ u ∈ c, ∃ z ∈ D, ∀ w ∈ c, w ≤ z := by
    intro c hc h u hu
    have hdir : DirectedOn SpecLE c := by
      intro v hv w hw
      obtain ⟨t, ht, hv', hw'⟩ := h.directedOn v hv w hw
      exact ⟨t, ht, specLE_iff_specializes.mpr hv', specLE_iff_specializes.mpr hw'⟩
    obtain ⟨z, hz, he⟩ := DSpace.exists_lub_and_mem_closure c ⟨u, hu⟩ hdir
    exact ⟨z, closure_minimal hc hd he, fun w hw ↦ specLE_iff_specializes.mp (hz.1 w hw)⟩
  obtain ⟨z, _, hz, hmax⟩ := zorn_le_nonempty₀ _ hb hn.some hn.some_mem
  exact ⟨z, hz, fun w hw he ↦ specLE_iff_specializes.mpr
    (hmax hw (specLE_iff_specializes.mp he))⟩

variable [CoreCompactSpace X] [CoherentSpace X] [FrechetUrysohnSpace X]
  {p : Ultrafilter X} {x y : X}

/-- The points above x meet every neighbourhood of y, even after
restriction to an arbitrary closed member of the given ultrafilter. -/
theorem adheres (hp : {z | ClusterPt z (p : Filter X)} ∉ p)
    (hx : ClusterPt x (p : Filter X)) (hy : ClusterPt y (p : Filter X))
    {C U : Set X} (hC : IsClosed C) (hc : C ∈ p) (ho : IsOpen U) (hu : y ∈ U) :
    ∃ z ∈ C ∩ U, SpecLE x z := by
  obtain ⟨V, hv, hvy, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho y hu
  have h : (C ∩ V) ∩ {z | ClusterPt z (p : Filter X)}ᶜ ∈ p :=
    inter_mem (inter_mem hc (Ultrafilter.clusterPt_iff.mp hy (hv.mem_nhds hvy)))
      (Ultrafilter.compl_mem_iff_notMem.mpr hp)
  obtain ⟨s, hs, ht, hn⟩ := escape strong (available_of_mem h hx) fun _ h' ↦ h'.2
  exact upper_open strong ho hw hC (fun n ↦ (hs n).1) ht hn

/-- At a maximal limit x, the second sequence can be chosen
outside the entire limit set and above x. -/
theorem greatest (hp : {z | ClusterPt z (p : Filter X)} ∉ p)
    (hx : ClusterPt x (p : Filter X))
    (hm : ∀ z, ClusterPt z (p : Filter X) → SpecLE x z → SpecLE z x)
    (hy : ClusterPt y (p : Filter X)) : SpecLE y x := by
  by_contra hbad
  have hk : IsCompact (saturation {x} ∩ saturation {y}) := CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton x) (isSaturated_saturation _)
    (isCompact_saturation_singleton y) (isSaturated_saturation _)
  rw [saturation_singleton_eq, saturation_singleton_eq] at hk
  obtain ⟨C, hc, hC, hd⟩ := exists_closed_mem_disjoint_of_no_clusterPt hk p.toFilter
    (fun z hz he ↦ hbad (hz.2.trans (hm z he hz.1)))
  let S := {z ∈ C | SpecLE x z ∧ ¬SpecLE z x}
  have ha : Available p S y := by
    intro T ht hT
    refine mem_closure_iff.mpr fun V hv hy' ↦ ?_
    obtain ⟨z, ⟨⟨hz, he⟩, hv', hn⟩, h⟩ := adheres hp hx hy (hC.inter hT)
      (inter_mem hc ht) (hv.inter isClosed_closure.isOpen_compl) ⟨hy', hbad⟩
    exact ⟨z, hv', ⟨hz, h, hn⟩, he⟩
  obtain ⟨s, hs, ht, hn⟩ := escape strong ha fun z h he ↦ h.2.2 (hm z he h.2.1)
  have ht' : Tendsto s atTop (𝓝 x) :=
    tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun n ↦
      specLE_iff_forall_isOpen.mp (hs n).2.1 U ho hu
  obtain ⟨z, hz, hxz, hyz⟩ := upper_two hC (fun n ↦ (hs n).1) ht' ht hn
  exact disjoint_left.mp hd hz ⟨hxz, hyz⟩

theorem locally_compact [DSpace X] : LocallyCompactSpace X := by
  apply locallyCompactSpace_of_greatest_external_limit
  rintro f _ rfl hf hn
  obtain ⟨x, hx, hm⟩ := maximal isClosed_setOfPred_clusterPt hn
  exact ⟨x, hx, fun _ hy ↦ greatest hf hx hm hy⟩

end TopologyByExample.ScottGame.External
