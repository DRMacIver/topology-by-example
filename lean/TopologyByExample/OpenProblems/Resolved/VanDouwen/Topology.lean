/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Filter
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Sequences

/-!
# The topology defined by the filter

The resulting group topology refines the initial topology. A sequentially
closed set has closed intersection with each compact expression, since
on such an expression the initial and final topologies agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- The original metrizable topology. -/
abbrev initial : TopologicalSpace G := inferInstance

variable {l : Filter G}

theorem Admissible.topology (h : Admissible l) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ t ≤ initial ∧ @nhds G t 0 = l := by
  have add : ∀ U ∈ l, ∃ V ∈ l, Double V U := by
    intro U hU
    obtain ⟨V,hV,W,hW,hvw⟩ := mem_prod_iff.mp (h.add.eventually hU)
    exact ⟨V ∩ W,inter_mem hV hW,fun x hx y hy ↦ hvw (mk_mem_prod hx.1 hy.2)⟩
  let B : AddGroupFilterBasis G := addGroupFilterBasisOfComm l.sets
    ⟨univ,univ_mem⟩ (fun _ _ hx hy ↦ ⟨_,inter_mem hx hy,subset_rfl⟩)
    (fun _ hu ↦ h.zero hu) (fun U hu ↦ by
      obtain ⟨V,hV,hadd⟩ := add U hu
      refine ⟨V,hV,?_⟩
      rintro _ ⟨x,hx,y,hy,rfl⟩
      exact hadd x hx y hy) (fun U hu ↦ by
      refine ⟨U,hu,fun x hx ↦ ?_⟩
      change -x ∈ U
      rwa [neg_eq_of_add_eq_zero_left (twice x)])
  have hb : B.toFilterBasis.filter = l := by
    ext U
    exact ⟨fun ⟨_,hv,hs⟩ ↦ mem_of_superset hv hs,fun hu ↦ ⟨U,hu,subset_rfl⟩⟩
  refine ⟨B.topology,B.isTopologicalAddGroup,le_of_nhds_le_nhds (fun x ↦ ?_),
    B.nhds_zero_eq.trans hb⟩
  rw [B.nhds_eq,AddGroupFilterBasis.N,hb]
  have ht : Tendsto (fun y : G ↦ x + y) (𝓝 0) (𝓝 x) := by
    simpa only [Pi.add_apply,id_eq,add_zero] using! (continuous_const.add continuous_id : Continuous
      (fun y : G ↦ x + y)).tendsto 0
  exact ht.mono_left h.finer

private theorem image_closed {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] [FirstCountableTopology Y] {i : X → Y} (hi : Injective i) (hc : Continuous i)
    {K A : Set X} (hk : IsCompact K) (ha : IsSeqClosed A) : IsClosed (i '' (K ∩ A)) := by
  apply isSeqClosed_iff_isClosed.mp
  intro a p hm ht
  obtain ⟨x,hx,rfl⟩ := (hk.image hc).isClosed.mem_of_tendsto ht
    (.of_forall fun n ↦ image_mono inter_subset_left (hm n))
  choose b hb he using hm
  refine ⟨x,⟨hx,ha (fun n ↦ (hb n).2) ?_⟩,rfl⟩
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  have hcl := ((hk.inter_right ho.isClosed_compl).image hc).isClosed
  have hx' : i x ∉ i '' (K ∩ Uᶜ) := by
    rintro ⟨y,hy,hxy⟩
    exact hy.2 ((hi hxy).symm ▸ hu)
  filter_upwards [ht.eventually (hcl.isOpen_compl.mem_nhds hx')] with n hn
  exact by_contra fun h ↦ hn ⟨b n,⟨(hb n).1,h⟩,he n⟩

private theorem first_initial : @FirstCountableTopology G initial := by
  have : FirstCountableTopology D := ⟨fun x ↦ by rw [nhds_discrete]; infer_instance⟩
  exact (IsEmbedding.subtypeVal (p := fun x : P ↦ x ∈ group)).firstCountableTopology

theorem open_on_of_seq {t : TopologicalSpace G} (hg : @IsTopologicalAddGroup G t _)
    (ht : t ≤ initial) {S : Seqs} (hs : ∀ z ∈ S, Tendsto z atTop (@nhds G t 0))
    {A : Set G} (ha : @IsSeqClosed G t A) : OpenOn S Aᶜ := by
  intro b
  have he := @image_closed G G t initial _ first_initial id injective_id (continuous_id_of_le ht)
    b.val A (b.compact_in hg hs) ha
  simpa only [image_id,Set.sdiff_compl] using he

end TopologyByExample.OpenProblems.Resolved.VanDouwen
