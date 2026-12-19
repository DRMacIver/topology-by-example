/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyOpenEdges

/-!
# Every homeomorphism preserves the direction and label of each edge

Precisely the vertices lack a compact neighbourhood. A small neighbourhood
of a vertex with compact closure would have compact frontier meeting all
incident edges away from their endpoints. But those open edges are disjoint.
The open edges are the components off the vertices. Rigidity on their closures
then identifies all square coordinates, including the marked points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Plan

variable {V E : Type} (P : Plan V E)

local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace

/-- An open neighbourhood of a vertex omitting every other vertex. -/
def star (v : V) := {z : P.Space | UniformFun.toFun z.val.1 v ≠ 0}

theorem open_star (v : V) : IsOpen (P.star v) :=
  isOpen_compl_singleton.preimage ((UniformFun.lipschitzWith_eval v).continuous.comp
    (continuous_fst.comp P.continuous_val))

theorem vertex_mem_star (v w : V) : P.vertex w ∈ P.star v ↔ w = v := by
  change UniformFun.toFun (spike w 1) v ≠ 0 ↔ w = v
  simp [spike, eq_comm]

theorem no_compact (v : V) (K : Set P.Space) (hk : IsCompact K)
    (hn : K ∈ 𝓝 (P.vertex v)) : False := by
  classical
  let φ (z : P.Space) := UniformFun.toFun z.val.1 v
  have hφ : Continuous φ := (UniformFun.lipschitzWith_eval v).continuous.comp
    (continuous_fst.comp P.continuous_val)
  obtain ⟨B, hb, he, hsub⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds (show φ (P.vertex v) ≠ 0 from
      (P.vertex_mem_star v v).mpr rfl))
  let A := K ∩ φ ⁻¹' B
  have ha : A ∈ 𝓝 (P.vertex v) := Filter.inter_mem hn (hφ.continuousAt hb)
  have hc : IsClosed A := hk.isClosed.inter (he.preimage hφ)
  have hs : A ⊆ K ∩ P.star v := fun _ hx ↦ ⟨hx.1, hsub hx.2⟩
  let U := interior A
  have hu : IsOpen U := isOpen_interior
  have hvu : P.vertex v ∈ U := mem_interior_iff_mem_nhds.mpr ha
  have hm : closure U ⊆ K ∩ P.star v := (closure_minimal interior_subset hc).trans hs
  have hf : IsCompact (closure U ∩ Uᶜ) :=
    (hk.of_isClosed_subset isClosed_closure (hm.trans inter_subset_left)).inter_right
      hu.isClosed_compl
  have hcov : closure U ∩ Uᶜ ⊆ ⋃ e, P.strip e := by
    intro z hz
    apply mem_iUnion.mpr
    apply P.cover
    rintro ⟨w, rfl⟩
    have he := (P.vertex_mem_star v w).mp (hm hz.1).2
    exact hz.2 (he ▸ hvu)
  obtain ⟨s, ht⟩ := hf.elim_finite_subcover P.strip P.open_strip hcov
  apply P.many v
  refine s.finite_toSet.subset fun e he ↦ ?_
  by_contra hne
  have hsub : closure U ∩ range (P.put e) ⊆ U := by
    rintro _ ⟨h, x, rfl⟩
    by_contra hn'
    obtain ⟨f, hfs, hf'⟩ := mem_iUnion₂.mp (ht ⟨h, hn'⟩)
    exact hf' (P.signal_other f e (fun he' ↦ hne (he' ▸ hfs)) x)
  have ha' : P.vertex (P.src e) ∈ range (P.put e) := ⟨_, P.put_src e⟩
  have hb' : P.vertex (P.dst e) ∈ range (P.put e) := ⟨_, P.put_dst e⟩
  have hi : P.vertex v ∈ range (P.put e) := by
    rcases he with he | he
    · exact he ▸ ha'
    · exact he ▸ hb'
  have hr := (isPreconnected_range (P.continuous_put e)).subset_of_closure_inter_subset hu
    ⟨_, hi, hvu⟩ hsub
  have hd (w : V) (hw : P.vertex w ∈ range (P.put e)) : w = v :=
    (P.vertex_mem_star v w).mp (hm (subset_closure (hr hw))).2
  exact P.distinct e ((hd _ ha').trans (hd _ hb').symm)

theorem vertex_image (h : P.Space ≃ₜ P.Space) (v : V) :
    h (P.vertex v) ∈ range P.vertex := by
  by_contra hn
  obtain ⟨e, he⟩ := P.cover hn
  have hc := isCompact_range (P.continuous_put e)
  exact P.no_compact v _ (hc.image h.symm.continuous)
    (by
      have hm := h.symm.isOpenMap.image_mem_nhds
        (show range (P.put e) ∈ 𝓝 (h (P.vertex v)) from
          Filter.mem_of_superset ((P.open_strip e).mem_nhds he) (by
            rw [← P.closure_strip]
            exact subset_closure))
      rwa [h.symm_apply_apply] at hm)

private theorem maps_strip (h : P.Space ≃ₜ P.Space) (e f : E)
    (hm : (h '' P.strip e ∩ P.strip f).Nonempty) :
    h '' P.strip e ⊆ P.strip f := by
  have hc := (P.connected_strip e).isPreconnected.image h h.continuous.continuousOn
  refine hc.subset_of_closure_inter_subset (P.open_strip f) hm ?_
  rw [P.closure_strip]
  rintro _ ⟨⟨x, rfl⟩, z, hz, he⟩
  apply (P.signal_ne f x).mpr
  have hn (v) (hv : P.put f x = P.vertex v) : False := by
    apply P.not_vertex e hz
    rw [← h.symm_apply_apply z, he, hv]
    exact P.vertex_image _ _
  exact ⟨fun hx ↦ hn _ (hx.symm ▸ P.put_src f), fun hx ↦ hn _ (hx.symm ▸ P.put_dst f)⟩

private theorem image_edge (h : P.Space ≃ₜ P.Space) (e : E) :
    ∃ f, h '' range (P.put e) = range (P.put f) := by
  obtain ⟨x, hx⟩ := (P.connected_strip e).nonempty
  have hn : h x ∉ range P.vertex := by
    rintro ⟨v, hv⟩
    apply P.not_vertex e hx
    rw [← h.symm_apply_apply x, ← hv]
    exact P.vertex_image _ _
  obtain ⟨f, hf⟩ := P.cover hn
  have he : h '' P.strip e = P.strip f := by
    refine Subset.antisymm (P.maps_strip h e f ⟨_, ⟨_, hx, rfl⟩, hf⟩) ?_
    intro y hy
    have hm := P.maps_strip h.symm f e ⟨x, ⟨_, hf, h.symm_apply_apply x⟩, hx⟩
    exact ⟨_, hm ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  exact ⟨f, by rw [← P.closure_strip, h.image_closure, he, P.closure_strip]⟩

/-- Direction, label and square coordinates are all intrinsic. -/
theorem preserves (h : P.Space ≃ₜ P.Space) (e : E) :
    ∃ f, P.mark f = P.mark e ∧ h (P.vertex (P.src e)) = P.vertex (P.src f) ∧
      h (P.vertex (P.dst e)) = P.vertex (P.dst f) ∧ ∀ x, h (P.put e x) = P.put f x := by
  obtain ⟨f, he⟩ := P.image_edge h e
  let a := (P.embeds e).toIsEmbedding.toHomeomorph
  let b := (P.embeds f).toIsEmbedding.toHomeomorph
  let c := (h.image (range (P.put e))).trans (Homeomorph.setCongr he)
  have hr := RigidSquare.rigidSpace.out (a.trans (c.trans b.symm))
  have fix (x) : h (P.put e x) = P.put f x := by
    have hx : b.symm (c (a x)) = x := DFunLike.congr_fun hr x
    exact congrArg Subtype.val (b.symm_apply_eq.mp hx)
  have ht : P.mark e = P.mark f := by
    by_contra ht
    have hs : P.put f (puncture (P.mark e)) ∈ P.strip f :=
      (P.signal_ne f _).mpr ⟨puncture_injective.ne ht, puncture_injective.ne (P.nz e)⟩
    rw [← fix, P.put_src] at hs
    exact P.not_vertex f hs (P.vertex_image _ _)
  refine ⟨f, ht.symm, ?_, ?_, fix⟩
  · rw [← P.put_src, fix, ht, P.put_src]
  · rw [← P.put_dst, fix, P.put_dst]

end Plan

end TopologyByExample.Cayley
