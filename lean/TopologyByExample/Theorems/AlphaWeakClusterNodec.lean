/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakCluster
public import TopologyByExample.Theorems.WeakSaturation
public import TopologyByExample.Theorems.NodecCompact
import all TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The strongest α-property in countably paracompact nodec spaces

The points without disjoint neighbourhoods from x form a set converging
to x. Outside this set, every second limit lies in its frontier. In a
nodec space the unwanted points of this frontier can be removed at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Allow a fixed converging set in addition to the decreasing family. -/
theorem one_of_converging_part (K : X → Set X) (hk : ∀ x, Converges x (K x))
    (B : X → ℕ → Set X) (hm : ∀ x, Antitone (B x))
    (hb : ∀ x, ∀ U ∈ 𝓝 x, ∃ n, B x n ⊆ U)
    (hs : ∀ x S, Converges x S → ∀ n, (S \ (K x ∪ B x n)).Finite) :
    Space .one X := by
  constructor
  intro x S hc _
  let A := ⋃ n, S n ∩ (K x ∪ B x n)
  have ha : A ⊆ ⋃ n, S n := iUnion_mono fun _ ↦ inter_subset_left
  have hf (n) : (S n \ A).Finite :=
    (hs x _ (hc n).2.2 n).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, h⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hc n).1).mono ha, ?_, ?_, hf⟩
  · intro he
    exact (hc 0).2.1 (((hf 0).union he).subset fun _ h ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨h, hn⟩)
  intro U hu
  obtain ⟨N, hn⟩ := hb x U hu
  refine ((hk x U hu).union ((finite_Iio N).biUnion (t := fun n ↦ S n \ U)
    fun n _ ↦ (hc n).2.2 U hu)).subset ?_
  rintro z ⟨hz, hzu⟩
  obtain ⟨n, hnz, h | h⟩ := mem_iUnion.mp hz
  · exact .inl ⟨h, hzu⟩
  exact .inr (mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun he ↦ hzu (hn (hm x he h)), hnz, hzu⟩)

variable [CountablyParacompactSpace X]

/-- A neighbourhood can miss only points of its frontier among the
cluster points of the neighbourhood filter. -/
theorem converges_clusterPt_of_nodec (h : NodecSpace X) (x : X) :
    Converges x {y | ClusterPt y (𝓝 x)} := by
  let C := {y | ClusterPt y (𝓝 x)}
  have : CountablyCompactSpace C :=
    isCountablyCompact_iff_countablyCompactSpace.mp (countablyCompact_clusterPt x)
  have hk : IsCompact C :=
    isCompact_iff_compactSpace.mpr (h.of_isEmbedding IsEmbedding.subtypeVal).compact
  intro U hu
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
  have hd : IsNowhereDense (frontier V) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hv.isClosed_compl)
  refine ((hk.inter_right isClosed_frontier).finite
    ((NodecSpace.iff_discrete.mp h _ hd).mono inter_subset_right)).subset ?_
  intro y hy
  refine ⟨hy.1, ?_⟩
  rw [hv.frontier_eq]
  exact ⟨hy.1.mem_closure_of_mem V (hv.mem_nhds hx), fun he ↦ hy.2 (hs he)⟩

/-- After discarding the cluster points of the neighbourhood filter,
the remaining set of points is absorbed by the saturated weak basis. -/
theorem one_of_weak_nodec [RadialMore.Weak X] (h : NodecSpace X) : Space .one X := by
  obtain ⟨B, hr, hm, ho⟩ := RadialMore.Weak.out (X := X)
  refine one_of_converging_part _ (converges_clusterPt_of_nodec h)
    (fun x n ↦ saturation (B x n)) (fun x _ _ hn ↦ WeakLimits.sat_mono (hm x hn)) ?_ ?_
  · intro x U hu
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := (ho V).mp hv x hx
    exact ⟨n, (show saturation (B x n) ⊆ V from sInter_subset_of_mem ⟨hv, hn⟩).trans hs⟩
  intro x S hc n
  let C := {y | ClusterPt y (𝓝 x)}
  let T := S \ (C ∪ saturation (B x n))
  have he : IsClosed C := isClosed_setOfPred_clusterPt
  have hd : IsNowhereDense (frontier C) :=
    isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier he)
  have hu : IsOpen (frontier C \ {x})ᶜ := (h _ (hd.mono sdiff_subset)).isOpen_compl
  have ht : Converges x T := fun V hv ↦
    (hc _ hv).subset (sdiff_subset_sdiff_left sdiff_subset)
  have ha : Disjoint T (saturation {x}) := disjoint_left.mpr fun _ hz h' ↦
    hz.2 (.inr (WeakLimits.sat_mono (singleton_subset_iff.mpr (hr x n)) h'))
  have hiso (y : X) (hy : y ∈ (frontier C \ {x})ᶜ) (V : Set X) (hv : V ⊆ T)
      (hv' : V.Infinite) (hyV : Converges y V) : y = x := by
    have hxV : Converges x V := fun W hw ↦ (ht _ hw).subset (sdiff_subset_sdiff_left hv)
    have hyC : y ∈ C := cluster_of_common_limit hv' hxV hyV
    have hny : y ∉ interior C := by
      intro hi'
      exact hv' ((hyV _ (mem_interior_iff_mem_nhds.mp hi')).subset
        fun _ hz ↦ ⟨hz, fun h ↦ (hv hz).2 (.inl h)⟩)
    exact by_contra fun h ↦ hy ⟨⟨subset_closure hyC, hny⟩, h⟩
  by_contra hi
  obtain ⟨z, hz, hzb⟩ := WeakLimits.hit_sat hm ho hi ht ha hu
    (show x ∈ (frontier C \ {x})ᶜ from fun h ↦ h.2 rfl) hiso n
  exact hz.2 (.inr hzb)

end TopologyByExample.Alpha
