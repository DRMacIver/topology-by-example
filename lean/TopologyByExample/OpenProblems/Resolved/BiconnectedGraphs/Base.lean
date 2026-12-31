/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import Mathlib.LinearAlgebra.Prod

/-!
# Connected linear graphs over a biconnected group

The graph projection is a continuous bijection to the original
group. Both nondegenerate parts of a connected partition would
project to nondegenerate parts of a connected partition there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

/-- The biconnected vector group used as the domain of the graphs. -/
abbrev G := BiconnectedGroups.Example

/-- In a separable group of size continuum every nonempty open set
also has size continuum. -/
theorem large {U : Set G} (ho : IsOpen U) (hn : U.Nonempty) : 𝔠 ≤ #U := by
  obtain ⟨d,hd⟩ := exists_dense_seq G
  have hs : Surjective (fun p : ℕ × U ↦ d p.1 + p.2.val) := by
    intro x
    have hc : Continuous (fun z : G ↦ x - z) := continuous_const.sub continuous_id
    obtain ⟨u,hu⟩ := hn
    obtain ⟨n,hn⟩ := hd.exists_mem_open (ho.preimage hc)
      ⟨x - u,show x - (x - u) ∈ U by rwa [sub_sub_cancel]⟩
    exact ⟨(n,⟨x - d n,hn⟩),add_sub_cancel _ _⟩
  have h := mk_le_of_surjective hs
  rw [BiconnectedGroups.cardinal_example,mk_prod,lift_id,lift_id,mk_nat] at h
  by_contra! he
  exact h.not_gt (mul_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum he)

variable {Y : Type} [TopologicalSpace Y] [AddCommGroup Y] [Module ℚ Y]

theorem graph_biconnected (f : G →ₗ[ℚ] Y)
    (hc : IsPreconnected (f.graph : Set (G × Y))) : BiconnectedSpace f.graph := by
  let e : f.graph → G := fun z ↦ z.val.1
  have he : Continuous e := continuous_fst.comp continuous_subtypeVal
  have hi : Injective e := by
    intro x y h
    apply Subtype.ext
    refine Prod.ext h ?_
    exact (f.mem_graph_iff _ |>.mp x.property).trans ((congrArg f h).trans
      (f.mem_graph_iff _ |>.mp y.property).symm)
  have hs : Surjective e := fun x ↦ ⟨⟨(x,f x),rfl⟩,rfl⟩
  refine {
    toPreconnectedSpace := isPreconnected_iff_preconnectedSpace.mp hc
    partition_subsingleton := fun A B ha hb hd hu ↦ ?_ }
  have hd' : Disjoint (e '' A) (e '' B) := by
    rw [disjoint_left]
    rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,hy'⟩
    exact disjoint_left.mp hd hx (hi hy' ▸ hy)
  have hu' : e '' A ∪ e '' B = univ := by rw [← image_union,hu,image_univ,hs.range_eq]
  have lift (S : Set f.graph) (h : (e '' S).Subsingleton) : S.Subsingleton :=
    fun _ hx _ hy ↦ hi (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  exact (BiconnectedSpace.partition_subsingleton _ _ (ha.image _ he.continuousOn)
    (hb.image _ he.continuousOn) hd' hu').imp (lift A) (lift B)

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
