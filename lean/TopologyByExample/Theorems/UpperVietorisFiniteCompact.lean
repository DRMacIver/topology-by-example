/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperVietorisFiniteBasis
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compact families in the nonempty finite upper Vietoris hyperspace

A compact family has compact union. Over a Hausdorff space any two limits
of the same ultrafilter have a nonempty intersection which is itself a
limit. This suffices for coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.FiniteUpper

variable {X : Type*} [TopologicalSpace X]

/-- The union of a compact family is compact in the original space. -/
theorem compact_union {K : Set (FiniteUpper X)} (hk : IsCompact K) :
    IsCompact (⋃ A ∈ K, (A.val : Set X)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let V (s : Finset ι) := box (⋃ i ∈ s, U i)
  have hv (s) : IsOpen (V s) := open_box (isOpen_biUnion fun i _ ↦ ho i)
  have hm : Monotone V := fun _ _ hst _ hx ↦ Set.Subset.trans hx (biUnion_subset_biUnion_left hst)
  have hcov : K ⊆ ⋃ s, V s := by
    intro A ha
    exact mem_iUnion.mpr (A.val.finite_toSet.isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem ha).trans hc))
  obtain ⟨s, hs⟩ := hk.elim_directed_cover V hv hcov hm.directed_le
  exact ⟨s, iUnion₂_subset fun _ hx ↦ hs hx⟩

/-- Compact neighbourhoods of singletons yield compact neighbourhoods in the base. -/
theorem weaklyLocallyCompact_of_upper [WeaklyLocallyCompactSpace (FiniteUpper X)] :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (one x)
  obtain ⟨G, hg, ho, hm⟩ := mem_nhds_iff.mp hx
  obtain ⟨U, hu, hxu, hs⟩ := ho _ hm
  refine ⟨_, compact_union hk, mem_of_superset (hu.mem_nhds (one_mem.mp hxu)) fun y hy ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨one y, hg (hs (one_mem.mpr hy)), by simp [one]⟩

/-- A common filter at two finite sets contains every box around their intersection. -/
private theorem common_box [T2Space X] {f : Filter (FiniteUpper X)} {A B : FiniteUpper X}
    (ha : f ≤ 𝓝 A) (hb : f ≤ 𝓝 B) {U : Set X} (ho : IsOpen U)
    (hs : (A.val : Set X) ∩ (B.val : Set X) ⊆ U) : box U ∈ f := by
  have hd : Disjoint ((A.val : Set X) \ U) ((B.val : Set X) \ U) :=
    disjoint_left.mpr fun _ hx hy ↦ hx.2 (hs ⟨hx.1, hy.1⟩)
  obtain ⟨V, W, hv, hw, hV, hW, hd'⟩ := SeparatedNhds.of_isCompact_isCompact
    (A.val.finite_toSet.isCompact.diff ho) (B.val.finite_toSet.isCompact.diff ho) hd
  have aux {S T : Set X} (h : S \ U ⊆ T) : S ⊆ U ∪ T :=
    fun _ hm ↦ or_iff_not_imp_left.mpr fun hn ↦ h ⟨hm, hn⟩
  refine mem_of_superset (inter_mem (ha ((open_box (ho.union hv)).mem_nhds (aux hV)))
    (hb ((open_box (ho.union hw)).mem_nhds (aux hW)))) ?_
  rintro C ⟨hc, hc'⟩ x hx
  exact of_not_not fun hn ↦ disjoint_left.mp hd' ((hc hx).resolve_left hn)
    ((hc' hx).resolve_left hn)

/-- A Hausdorff base gives a coherent nonempty finite upper hyperspace. -/
theorem coherent [T2Space X] : CoherentSpace (FiniteUpper X) := by
  classical
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨A, ha, hfa⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨B, hb, hfb⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  have hne : (A.val ∩ B.val).Nonempty := by
    by_contra hn
    have hs : (A.val : Set X) ∩ (B.val : Set X) ⊆ ∅ :=
      fun x hx ↦ (hn ⟨x, Finset.mem_inter.mpr hx⟩).elim
    obtain ⟨D, hd⟩ := Filter.nonempty_of_mem (common_box hfa hfb isOpen_empty hs)
    obtain ⟨x, hx⟩ := D.nonempty
    exact hd hx
  let C : FiniteUpper X := ⟨A.val ∩ B.val, hne⟩
  have h₁ : C ⤳ A := spec Finset.inter_subset_left
  have h₂ : C ⤳ B := spec Finset.inter_subset_right
  refine ⟨C, ⟨isSaturated_iff_forall_specLE.mp sk _ ha _ (specLE_iff_specializes.mpr h₁),
    isSaturated_iff_forall_specLE.mp sl _ hb _ (specLE_iff_specializes.mpr h₂)⟩, ?_⟩
  intro T ht
  obtain ⟨G, hg, ho, hc⟩ := mem_nhds_iff.mp ht
  obtain ⟨U, hu, hm, hs⟩ := ho _ hc
  exact mem_of_superset (common_box hfa hfb hu (fun _ h ↦ hm (Finset.mem_inter.mpr h)))
    (hs.trans hg)

end TopologyByExample.FiniteUpper
