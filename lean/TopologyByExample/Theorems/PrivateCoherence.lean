/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Coherence of the private extension

Limits of a common ultrafilter project to a common point over a Hausdorff base.
Conversely a sequence with two limits lifts to a sequence of isolated leaves
which cannot accumulate in the intersection of the two saturated compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Over a Hausdorff space even arbitrary pairs of compact sets have compact intersection. -/
theorem compact_inter [T2Space X] {K L : Set (PrivateExtension X)}
    (hk : IsCompact K) (hl : IsCompact L) : IsCompact (K ∩ L) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  obtain ⟨a, ha, hfa⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨b, hb, hfb⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  have leaf_mem (x : X) (i : Bool) (h : f.toFilter ≤ 𝓝 (leaf x i)) : leaf x i ∈ K ∩ L := by
    have hm := h ((open_leaf x i).mem_nhds rfl)
    obtain ⟨z, rfl, hz⟩ := Filter.nonempty_of_mem (inter_mem hm (le_principal_iff.mp hf))
    exact hz
  cases a with
  | leaf x i => exact ⟨_, leaf_mem x i hfa, hfa⟩
  | base x =>
    cases b with
    | leaf y i => exact ⟨_, leaf_mem y i hfb, hfb⟩
    | base y =>
      have he : x = y := tendsto_nhds_unique ((continuous_proj.tendsto (base x)).mono_left hfa)
        ((continuous_proj.tendsto (base y)).mono_left hfb)
      subst y
      exact ⟨_, ⟨ha, hb⟩, hfa⟩

/-- The private extension of a Hausdorff space is coherent. -/
theorem coherent [T2Space X] : CoherentSpace (PrivateExtension X) :=
  ⟨fun _ _ hk _ hl _ ↦ compact_inter hk hl⟩

/-- Over a T₁ base, coherence forces uniqueness of sequential limits in the base. -/
theorem not_coherent [T1Space X] (hn : ¬ UniqueSequentialLimitsSpace X) :
    ¬ CoherentSpace (PrivateExtension X) := by
  intro hc
  apply hn
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  let v := fun n ↦ leaf (u n) false
  let K := fun x ↦ saturation (insert (base x) (range v))
  have compact_K (x : X) (ht : Tendsto u atTop (𝓝 x)) : IsCompact (K x) := by
    have hv : Tendsto v atTop (𝓝 (base x)) := by
      refine tendsto_nhds.mpr fun U ho hx ↦ ?_
      exact (ht.eventually (ho.1.eventually_mem hx)).mono fun _ hy ↦ ho.2 _ hy false
    exact IsCompact.saturation hv.isCompact_insert_range
  have base_eq {x y : X} (h : base y ∈ K x) : x = y := by
    by_contra hne
    have hcl : IsClosed ({base y} : Set (PrivateExtension X)) := by
      simpa using embedding.isClosedMap _ (isClosed_singleton (x := y))
    apply h _ ⟨hcl.isOpen_compl, ?_⟩ rfl
    rintro _ (rfl | ⟨n, rfl⟩) he
    · exact hne (base.inj he)
    cases he
  have hk := hc.isCompact_inter _ _ (compact_K a ha) (isSaturated_saturation _)
    (compact_K b hb) (isSaturated_saturation _)
  have hm (x : X) (n : ℕ) : v n ∈ K x := subset_saturation _ (Or.inr (mem_range_self n))
  obtain ⟨z, hz, hcl⟩ := hk.exists_mapClusterPt (u := v) (f := atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun n ↦ ⟨hm a n, hm b n⟩)))
  cases z with
  | base x => exact (base_eq hz.1).trans (base_eq hz.2).symm
  | leaf x i =>
    have hf := mapClusterPt_iff_frequently.mp hcl _ ((open_leaf x i).mem_nhds rfl)
    have he (y : X) (ht : Tendsto u atTop (𝓝 y)) : y = x := by
      by_contra hne
      obtain ⟨n, hn, hnx⟩ := (hf.and_eventually
        (ht.eventually (isOpen_compl_singleton.eventually_mem hne))).exists
      exact hnx (leaf.inj hn).1
    exact (he a ha).trans (he b hb).symm

end TopologyByExample.PrivateExtension
