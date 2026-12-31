/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Factor
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Connected colours and clopen sets

On high cones both sides of a clopen set are described by open
colour conditions, so they give complementary open sets in the
colour space. Connectedness forces one side to be empty there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y) [SecondCountableTopology Y]

/-- On each sufficiently high cone a given clopen set is the inverse
image of a clopen subset of the colour space. -/
theorem clopen_on_cones {A : Set X} (ha : IsClopen A) :
    ∃ a, ∀ s, a ≤ P.tree.height s →
      ∃ V, IsClopen V ∧ ∀ x, P.tree.Prefix s x → (P.point x ∈ A ↔ P.colour (P.point x) ∈ V) := by
  obtain ⟨a,ha'⟩ := P.open_on_cones ha.isOpen
  obtain ⟨b,hb⟩ := P.open_on_cones ha.compl.isOpen
  refine ⟨max a b,fun s hs ↦ ?_⟩
  obtain ⟨V,hv,he⟩ := ha' s ((le_max_left _ _).trans hs)
  obtain ⟨W,hw,hf⟩ := hb s ((le_max_right _ _).trans hs)
  have hc : Vᶜ = W := by
    ext t
    obtain ⟨x,hx,rfl⟩ := P.full s t
    exact (not_congr (he x hx).symm).trans (hf x hx)
  exact ⟨V,⟨isOpen_compl_iff.mp (hc.symm ▸ hw),hv⟩,he⟩

include P in
/-- Strong zero-dimensionality descends to the colour space. -/
theorem strongly_zero_dimensional [StronglyZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace Y := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨U,hu,hA,hB⟩ := StronglyZeroDimensionalSpace.out _ _
    (ha.preimage P.continuous) (hb.preimage P.continuous) (hd.preimage P.colour)
  obtain ⟨a,h⟩ := P.clopen_on_cones hu
  obtain ⟨s,hs⟩ := P.tree.onto a
  obtain ⟨V,hv,he⟩ := h s hs.ge
  refine ⟨V,hv,fun y hy ↦ ?_,fun y hy ↦ ?_⟩
  · obtain ⟨x,hx,rfl⟩ := P.full s y
    exact (he x hx).mp (hA hy)
  obtain ⟨x,hx,rfl⟩ := P.full s y
  exact fun hm ↦ hB hy ((he x hx).mpr hm)

/-- Every nonempty clopen set contains every colour when the colour
space is connected. -/
theorem clopen_projects [PreconnectedSpace Y] {A : Set X} (ha : IsClopen A)
    (hn : A.Nonempty) (y : Y) : ∃ x ∈ A, P.colour x = y := by
  obtain ⟨x,hx⟩ := hn
  obtain ⟨u,rfl⟩ := P.onto x
  obtain ⟨s,V,-,-,hm,hsub⟩ := P.refine_open _ ha.isOpen _ hx
  obtain ⟨a,h⟩ := P.clopen_on_cones ha
  obtain ⟨t,ht,hst⟩ := P.tree.normal s (max (P.tree.height s) a) (le_max_left _ _)
  obtain ⟨W,hw,he⟩ := h t (ht.symm ▸ le_max_right _ _)
  obtain ⟨v,hv,heq⟩ := P.full t (P.colour (P.point u))
  have hn' : W.Nonempty := ⟨_,(he v hv).mp
    (hsub v (P.tree.trans hst hv) (heq.symm ▸ hm))⟩
  obtain ⟨z,hz,rfl⟩ := P.full t y
  exact ⟨_,(he z hz).mpr ((hw.eq_univ hn').symm.subset (mem_univ _)),rfl⟩

include P in
/-- There cannot be a clopen base if the colour space is nontrivial,
connected and T₁. -/
theorem not_zero_dimensional [PreconnectedSpace Y] [Nontrivial Y] [T1Space Y] :
    ¬ ZeroDimensionalSpace X := by
  intro h
  obtain ⟨s⟩ := P.tree.nonempty
  obtain ⟨a,b,hab⟩ := exists_pair_ne Y
  obtain ⟨x,-,rfl⟩ := P.full s a
  have hx : P.point x ∈ P.colour ⁻¹' ({b}ᶜ : Set Y) := hab
  obtain ⟨C,hc,hm,hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx
    (isClosed_singleton.isOpen_compl.preimage P.continuous)
  obtain ⟨z,hz,he⟩ := P.clopen_projects hc ⟨_,hm⟩ b
  exact hs hz he

end Presentation

end TopologyByExample.ProjectiveTree
