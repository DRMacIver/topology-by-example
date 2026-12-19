/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairsStabilizers

/-!
# Quasicomponents in countable dense homogeneous spaces

A homeomorphism fixing a point preserves its quasicomponent and hence its frontier.
In a separable countable dense homogeneous space this forces every quasicomponent
with more than one point to be clopen. In particular, total disconnectedness implies
total separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.CdhStabilizer

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X] [CountableDenseHomogeneousSpace X]

/-- A quasicomponent with at least two points is clopen. -/
public theorem isClopen_quasicomponent_of_nontrivial {x : X}
    (hn : {y | ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U}.Nontrivial) :
    IsClopen {y | ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U} := by
  classical
  let Q := {y | ∀ U : Set X, IsClopen U → x ∈ U → y ∈ U}
  have hQ : IsClosed Q := by
    have he : Q = ⋂ U : {U : Set X // IsClopen U ∧ x ∈ U}, (U : Set X) := by
      ext y
      exact ⟨fun hy ↦ mem_iInter.mpr fun U ↦ hy U U.property.1 U.property.2,
        fun hy U hU hx ↦ mem_iInter.mp hy ⟨U, hU, hx⟩⟩
    rw [he]
    exact isClosed_iInter fun U ↦ U.property.1.isClosed
  apply isClopen_iff_frontier_eq_empty.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro y hy
  obtain ⟨p, hp, hpy⟩ := hn.exists_ne y
  -- Move y off the frontier while fixing p.
  have hd : Dense (frontier Q)ᶜ := interior_eq_empty_iff_dense_compl.mp (interior_frontier hQ)
  have : SeparableSpace ((frontier Q)ᶜ : Set X) :=
    isClosed_frontier.isOpen_compl.isOpenEmbedding_subtypeVal.separableSpace
  obtain ⟨E, hE, hc, he⟩ := hd.exists_countable_dense_subset
  obtain ⟨g, hg, hge⟩ := exists_homeomorph_fixing_finset_subset {p} (countable_singleton y)
    (singleton_subset_iff.mpr (by rw [Finset.coe_singleton]; exact hpy.symm)) hc he
  -- Each clopen neighbourhood of p contains all of Q.
  have hfix : g p = p := hg p (Finset.mem_singleton_self _)
  have hsub (f : X ≃ₜ X) (hf : f p = p) : Q ⊆ f ⁻¹' Q := by
    intro z hz U hU hx
    have hpU : p ∈ f ⁻¹' U := by
      rw [mem_preimage, hf]
      exact hp U hU hx
    exact hz _ (hU.preimage f.continuous) (by
      by_contra h
      exact hp _ (hU.preimage f.continuous).compl h hpU)
  have heq : g ⁻¹' Q = Q := by
    refine Subset.antisymm ?_ (hsub g hfix)
    intro z hz
    have hm : g z ∈ g.symm ⁻¹' Q := hsub g.symm (g.symm_apply_eq.mpr hfix.symm) hz
    rwa [mem_preimage, g.symm_apply_apply] at hm
  have hgy : g y ∈ frontier Q := by
    change y ∈ g ⁻¹' frontier Q
    rw [g.preimage_frontier, heq]
    exact hy
  exact hE (hge (mem_image_of_mem _ (mem_singleton y))) hgy

/-- Points in different components of a separable CDH space have a clopen separator. -/
public theorem exists_isClopen_of_notMem_connectedComponent {x y : X}
    (hy : y ∉ connectedComponent x) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∉ U := by
  by_contra hn
  let Q := {z | ∀ U : Set X, IsClopen U → x ∈ U → z ∈ U}
  have hx : x ∈ Q := fun _ _ h ↦ h
  have hyQ : y ∈ Q := fun U hU hxU ↦ by_contra fun h ↦ hn ⟨U, hU, hxU, h⟩
  have hQ : IsClopen Q := isClopen_quasicomponent_of_nontrivial
    ⟨x, hx, y, hyQ, fun e ↦ hy (e ▸ mem_connectedComponent)⟩
  have hc : IsPreconnected Q := by
    apply hQ.isPreconnected_iff.mpr
    rintro A B ha hb ⟨a, hA⟩ ⟨b, hB⟩ hd he
    have ha' : a ∈ Q := by rw [he]; exact Or.inl hA
    have hb' : b ∈ Q := by rw [he]; exact Or.inr hB
    rw [he] at hx
    exact hx.elim (fun h ↦ disjoint_left.mp hd (hb' A ha h) hB)
      (fun h ↦ disjoint_left.mp hd hA (ha' B hb h))
  exact hy (hc.subset_connectedComponent hx hyQ)

/-- Every separable totally disconnected CDH space is totally separated. -/
public theorem totallySeparatedSpace [TotallyDisconnectedSpace X] : TotallySeparatedSpace X :=
  totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦
    exists_isClopen_of_notMem_connectedComponent (by
      rw [connectedComponent_eq_singleton]
      exact hxy.symm)

end TopologyByExample.CdhStabilizer
