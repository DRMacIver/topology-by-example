/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SparseTwin047
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Connected.PathConnected

/-!
# Compact Hausdorff probes by greatest ultrafilter limits

The argument localises the filtered-family step of `patchTopology_compact_t2`.
Passing to the Stone space of ultrafilters avoids a separation hypothesis on the target.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Filter Topology

namespace TopologyByExample

universe u
variable {X : Type u} [TopologicalSpace X]

private theorem exists_compact_saturated_nhds [LocallyCompactSpace X]
    {U : Set X} {x : X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ M : Set X, IsCompact M ∧ IsSaturated M ∧ M ∈ 𝓝 x ∧ M ⊆ U := by
  obtain ⟨K, hc, hi, hs⟩ := exists_compact_subset ho hx
  exact ⟨saturation K, IsCompact.saturation hc, isSaturated_saturation _,
    mem_of_superset (mem_interior_iff_mem_nhds.mp hi) (subset_saturation _),
    fun _ hy ↦ hy U ⟨ho, hs⟩⟩

private theorem exists_greatest_limit [WellFilteredSpace X] [CoherentSpace X]
    (u : Ultrafilter X) {K : Set X} (hc : IsCompact K) (hs : IsSaturated K) (hk : K ∈ u) :
    ∃ z : X, (u : Filter X) ≤ 𝓝 z ∧
      ∀ M : Set X, IsCompact M → IsSaturated M → M ∈ u → z ∈ M := by
  let 𝒦 := {M : Set X | IsCompact M ∧ IsSaturated M ∧ M ∈ u}
  have hd : DirectedOn (· ⊇ ·) 𝒦 := by
    intro A hA B hB
    exact ⟨A ∩ B, ⟨CoherentSpace.isCompact_inter A B hA.1 hA.2.1 hB.1 hB.2.1,
      hA.2.1.inter hB.2.1, inter_mem hA.2.2 hB.2.2⟩, inter_subset_left, inter_subset_right⟩
  let bad := ⋃₀ {U : Set X | IsOpen U ∧ U ∉ u}
  have ho : IsOpen bad := isOpen_sUnion fun _ h ↦ h.1
  have hn : ¬ ⋂₀ 𝒦 ⊆ bad := by
    intro hsub
    obtain ⟨M, hM, hm⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
      ⟨K, hc, hs, hk⟩ hd (fun _ h ↦ ⟨h.1, h.2.1⟩) bad ho hsub
    obtain ⟨x, hx, hl⟩ := hM.1.ultrafilter_le_nhds u (le_principal_iff.mpr hM.2.2)
    obtain ⟨U, ⟨hU, hnu⟩, hxU⟩ := mem_sUnion.mp (hm hx)
    exact hnu (hl (hU.mem_nhds hxU))
  obtain ⟨z, hz, hout⟩ := not_subset.mp hn
  refine ⟨z, ?_, fun M hM hsM hu ↦ mem_sInter.mp hz M ⟨hM, hsM, hu⟩⟩
  exact le_nhds_iff.mpr fun U hzU hU ↦ by_contra fun h ↦
    hout (mem_sUnion.mpr ⟨U, ⟨hU, h⟩, hzU⟩)

private theorem upper_of_interval_test {S : Set X} {x y : X} (hx : x ∈ S) (hy : y ⤳ x)
    (h : ∀ f : ULift.{u} unitInterval → X, Continuous f → IsOpen (f ⁻¹' S)) : y ∈ S := by
  classical
  by_contra hn
  let f := ({0} : Set unitInterval).piecewise (fun _ ↦ x) (fun _ ↦ y)
  have hf : Continuous f := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const (fun _ ↦ hy)
  have ho := (h (f ∘ ULift.down) (hf.comp continuous_uliftDown)).preimage continuous_uliftUp
  have he : ULift.up ⁻¹' ((f ∘ ULift.down.{u}) ⁻¹' S) = ({0} : Set unitInterval) := by
    ext t
    by_cases ht : t = 0 <;> simp [f, piecewise, ht, hx, hn]
  rw [he] at ho
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    (IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)).symm ▸ trivial)

/-- Compact Hausdorff probes detect the topology of a well-filtered coherent
core-compact space. No separation axiom or global compactness is needed. -/
theorem compactlyGenerated_of_coreCompact_wellFiltered_coherent
    [CoreCompactSpace X] [WellFilteredSpace X] [CoherentSpace X] :
    CompactlyGeneratedSpace X := by
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  apply compactlyGeneratedSpace_of_isOpen
  intro S h
  have upper {x y : X} (hx : x ∈ S) (hy : y ⤳ x) : y ∈ S :=
    upper_of_interval_test hx hy (h _)
  refine isOpen_iff_ultrafilter.mpr fun x hx u hu ↦ ?_
  obtain ⟨K, hc, hs, hk, -⟩ := exists_compact_saturated_nhds isOpen_univ (mem_univ x)
  let D := {v : Ultrafilter X | K ∈ v}
  have : CompactSpace D := isCompact_iff_compactSpace.mp (ultrafilter_isClosed_basic K).isCompact
  choose f hf hm using fun v : D ↦ exists_greatest_limit v.val hc hs v.property
  have hcont : Continuous f := by
    refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun v hv ↦ ?_
    obtain ⟨M, hMc, hMs, hMv, hMU⟩ := exists_compact_saturated_nhds hU (show f v ∈ U from hv)
    have ho := (ultrafilter_isOpen_basic M).preimage
      (show Continuous (Subtype.val : D → Ultrafilter X) from continuous_subtypeVal)
    exact mem_of_superset (ho.mem_nhds (show M ∈ v.val from hf v hMv))
      fun w hw ↦ hMU (hm w M hMc hMs hw)
  let d : D := ⟨u, hu hk⟩
  have hd : f d ∈ S := by
    apply upper hx
    refine specializes_iff_forall_open.mpr fun U hU hxU ↦ ?_
    obtain ⟨M, hMc, hMs, hMx, hMU⟩ := exists_compact_saturated_nhds hU hxU
    exact hMU (hm d M hMc hMs (hu hMx))
  obtain ⟨V, ho, he⟩ := isOpen_induced_iff.mp (h _ f hcont)
  have hv : u ∈ V := show d ∈ Subtype.val ⁻¹' V from he.symm ▸ (show d ∈ f ⁻¹' S from hd)
  have hp : (pure : X → Ultrafilter X) ⁻¹' V ∈ u :=
    u.tendsto_pure_self (ho.mem_nhds hv)
  refine mem_of_superset (inter_mem (hu hk) hp) fun y hy ↦ ?_
  let e : D := ⟨pure y, hy.1⟩
  have he' : e ∈ f ⁻¹' S := he ▸ (show e ∈ Subtype.val ⁻¹' V from hy.2)
  exact upper he' (specializes_iff_pure.mpr (hf e))

end TopologyByExample
