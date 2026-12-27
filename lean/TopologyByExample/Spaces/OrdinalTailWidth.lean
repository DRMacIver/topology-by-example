/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailMeagre
public import TopologyByExample.Spaces.ThinBranchLocal

/-!
# Local bases and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals Sapirovskii

theorem withTop_card (I : Type) [Infinite I] : #(WithTop I) = #I := by
  change #(Option I) = _
  rw [mk_option, add_one_eq (aleph0_le_mk _)]

variable {I : Type} [LinearOrder I] [Infinite I] [WellFoundedLT I]

omit [Infinite I] in
theorem must_test {x y : Space I} {K L : Set (WithTop I)} {i : active I}
    (h : box x K ⊆ box y L) (hi : addr i ∈ L) : addr i ∈ K := by
  by_contra hn
  have he := (h (flipped hn x) _ hi).trans (h mem_box _ hi).symm
  change addr i ∈ x.val ∆ {addr i} ↔ _ at he
  simp [mem_symmDiff] at he

theorem width_le {x : Space I} {D : Set (Set (Space I))} (h : IsLocalPiBase x D) :
    width I ≤ #D := by
  obtain ⟨e⟩ := Cardinal.eq.mp ((node_size I).trans (active_card I).symm)
  let f := addr ∘ e
  have hi : Function.Injective f := addr_injective.comp e.injective
  choose y hy using fun d : D ↦ (h.1 _ d.property).2
  choose K hk hs using fun d : D ↦ basic ((h.1 _ d.property).1.mem_nhds (hy d))
  let C (d : D) := f ⁻¹' K d
  have ht : Tests (range C) := by
    refine ⟨forall_mem_range.mpr fun d ↦ (hk d).preimage hi, fun L hl ↦ ?_⟩
    obtain ⟨V, hv, he⟩ := h.2 _ (box_clopen x (hl.image f)).isOpen mem_box
    let d : D := ⟨V, hv⟩
    exact ⟨C d, mem_range_self d, fun t ht ↦
      must_test ((hs d).trans he) (i := e t) (mem_image_of_mem f ht)⟩
  exact ht.le.trans mk_range_le

omit [WellFoundedLT I] in
theorem local_upper (x : Space I) : localCharacter _ x ≤ width I := by
  obtain ⟨e⟩ := Cardinal.eq.mp ((node_size I).trans (withTop_card I).symm)
  obtain ⟨C, hc, he⟩ := tests I
  let g (c : C) := box x (e '' c.val)
  refine (localCharacter_le_of_basis (B := range g) ?_ ?_).trans (mk_range_le.trans he.le)
  · exact forall_mem_range.mpr fun c ↦
      ⟨(box_clopen x ((hc.1 _ c.property).image _)).isOpen, mem_box⟩
  intro U ho hu
  obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds hu)
  obtain ⟨L, hl, h⟩ := hc.2 _ (hk.image e.symm)
  exact ⟨g ⟨L, hl⟩, mem_range_self _, fun y hy ↦ hs (Agree.mono hy (fun i hi ↦
    ⟨_, h (mem_image_of_mem _ hi), e.apply_symm_apply i⟩))⟩

end TopologyByExample.OrdinalTail
