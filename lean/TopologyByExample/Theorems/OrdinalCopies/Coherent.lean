/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Thinning
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Right-separated compact sets in coherent spaces

In a coherent R₀ space, a compact saturated subset of the saturation of a
right-separated family has a largest represented index if it is nonempty.
Applied over compact neighbourhoods of a point in a compact Hausdorff domain,
this shows that the saturation of a compact right-separated set is closed in
a compactly generated target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

variable {I : Type} [LinearOrder I] {u : I → X} [R0Space X]

private theorem SeparatedToRight.greatest (h : SeparatedToRight u)
    {S : Set I} {W : Set X} (hw : IsCompact W) (hs : IsSaturated W) (hn : W.Nonempty)
    (hwS : W ⊆ saturation (u '' S)) :
    ∃ i, IsGreatest {i ∈ S | u i ∈ W} i := by
  classical
  choose U hu hm hh using h
  let J := {i ∈ S | u i ∈ W}
  let V (j : J) := U j.val
  have cover : W ⊆ ⋃ j, V j := by
    intro x hx
    obtain ⟨_, ⟨i, hi, rfl⟩, hix⟩ := mem_saturation_iff.mp (hwS hx)
    have he := specLE_iff_specializes.mp hix
    have hiw := isSaturated_iff_forall_specLE.mp hs x hx _ (specLE_iff_specializes.mpr he.symm)
    exact mem_iUnion.mpr ⟨⟨i, hi, hiw⟩, he.mem_open (hu i) (hm i)⟩
  obtain ⟨s, hc⟩ := hw.elim_finite_subcover V (fun j ↦ hu _) cover
  have sn : s.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨j, hj, _⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨j, hj⟩
  let m := s.max' sn
  refine ⟨m.val, m.property, ?_⟩
  intro i hi
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hc hi.2)
  exact le_trans (le_of_not_gt fun h ↦ hh j.val i h hm) (Finset.le_max' s j hj)

variable [WellFoundedLT I] [CoherentSpace X] [CompactlyGeneratedSpace X]

/-- A compact interval image of a right-separated well-ordered family has
closed saturation. In fact any compact subimage works. -/
theorem SeparatedToRight.closed_saturation (h : SeparatedToRight u)
    {S : Set I} (hk : IsCompact (u '' S)) : IsClosed (saturation (u '' S)) := by
  classical
  let C := saturation (u '' S)
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦
    isClosed_of_closure_subset fun z hz ↦ ?_
  let W (L : Set K) := C ∩ saturation (g '' L)
  have choose_max (L : Set K) (hn : L ∈ 𝓝 z) (hc : IsClosed L) :
      ∃ i, IsGreatest {i ∈ S | u i ∈ W L} i := by
    have hw := CoherentSpace.isCompact_inter _ _ (IsCompact.saturation hk)
      (isSaturated_saturation _) (IsCompact.saturation (hc.isCompact.image hg))
      (isSaturated_saturation _)
    obtain ⟨b, hb, hbc⟩ := mem_closure_iff_nhds.mp hz L hn
    exact h.greatest hw ((isSaturated_saturation _).inter (isSaturated_saturation _))
      ⟨g b, hbc, subset_saturation _ (mem_image_of_mem _ hb)⟩ inter_subset_left
  let M := {i | ∃ L ∈ 𝓝 z, IsClosed L ∧ IsGreatest {i ∈ S | u i ∈ W L} i}
  have hM : M.Nonempty := by
    obtain ⟨i, hi⟩ := choose_max univ univ_mem isClosed_univ
    exact ⟨i, univ, univ_mem, isClosed_univ, hi⟩
  obtain ⟨m, hm, hmin⟩ := wellFounded_lt.has_min M hM
  obtain ⟨L, hl, hc, hmax⟩ := hm
  have hz' : g z ∈ closure {u m} := by
    by_contra he
    obtain ⟨P, hp, hpc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hl ((isClosed_closure.isOpen_compl.preimage hg).mem_nhds he))
    obtain ⟨j, hj, htop⟩ := choose_max P hp hpc
    have hlower : m ≤ j := le_of_not_gt (hmin j ⟨P, hp, hpc, hj, htop⟩)
    obtain ⟨_, ⟨b, hb, rfl⟩, hbj⟩ := mem_saturation_iff.mp hj.2.2
    have hupper : j ≤ m := hmax.2 ⟨hj.1, hj.2.1, mem_saturation_iff.mpr
      ⟨g b, mem_image_of_mem _ (hsub hb).1, hbj⟩⟩
    exact (hsub hb).2 ((le_antisymm hlower hupper).symm ▸ hbj)
  exact mem_saturation_iff.mpr ⟨u m, mem_image_of_mem _ hmax.1.1,
    specLE_iff_specializes.mpr (specializes_iff_mem_closure.mpr hz').symm⟩

end TopologyByExample.OrdinalCopies
