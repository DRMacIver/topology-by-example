/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Cube
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# Left separation in the compactum of membership vectors

The requirement on finite deletions gives points which are active
at one ordinal and vanish at every later ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

variable {X B H : ZFSet.{0}}

private theorem coord (X H : ZFSet.{0}) (i : OmegaOne) :
    Continuous (fun z : cube X H ↦ z.val i) :=
  (continuous_apply i).comp continuous_subtypeVal

theorem Algebra.survives (h : Algebra ambient X B H) (i : OmegaOne) :
    ∃ p : cube X H, p.val i = true ∧ ∀ j, i < j → p.val j ≠ true := by
  classical
  let T (F : Finset (Ioi i)) : Set (cube X H) :=
    {p | p.val i = true} ∩ ⋂ j ∈ F, {p | p.val j.val ≠ true}
  have hclosed (F) : IsClosed (T F) := by
    refine IsClosed.inter (isClosed_eq (coord X H i)
      continuous_const) (isClosed_biInter fun j _ ↦ ?_)
    exact IsOpen.isClosed_compl ((isOpen_discrete ({true} : Set Bool)).preimage
      (coord X H j.val))
  have hne (F) : (T F).Nonempty := by
    let S := (Subtype.val '' (F : Set (Ioi i)) : Set OmegaOne)
    have hs : S.Finite := (Finset.finite_toSet F).image _
    have hh := h.free _ (ords.mem i) _ (finite_indices.mpr hs) (by
      intro d hd
      obtain ⟨_, ⟨j, -, rfl⟩, rfl⟩ := ords.mem_subsetCode.mp hd
      exact lt_iff.mpr j.property)
    unfold Covers at hh
    push Not at hh
    obtain ⟨x, hx, hn⟩ := hh
    have hx' := h.sub _ (apply_mem_codomain h.func (ords.mem i)) hx
    have hp : point H x ∈ cube X H := subset_closure (mem_image_of_mem _ hx')
    exact ⟨⟨_, hp⟩, point_true.mpr hx, mem_iInter₂.mpr fun j hj he ↦
      hn _ (ords.enc_mem.mpr (mem_image_of_mem _ hj)) (point_true.mp he)⟩
  have ht {F G : Finset (Ioi i)} (hg : G ⊆ F) : T F ⊆ T G :=
    fun _ hp ↦ ⟨hp.1, mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hp.2 j (hg hj)⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    T (fun F G ↦ ⟨F ∪ G, ht Finset.subset_union_left, ht Finset.subset_union_right⟩)
    hne (fun F ↦ (hclosed F).isCompact) hclosed
  exact ⟨p, (mem_iInter.mp hp ∅).1, fun j hj ↦
    mem_iInter₂.mp (mem_iInter.mp hp {⟨j, hj⟩}).2 _ (Finset.mem_singleton_self _)⟩

theorem Algebra.not_hs (h : Algebra ambient X B H) : ¬HereditarilySeparableSpace (cube X H) := by
  intro hhs
  choose p hp hm using h.survives
  obtain ⟨D, hs, hc, hd⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (range p)
  choose! f hf using fun z (hz : z ∈ D) ↦ hs hz
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image f)
  obtain ⟨i, hi⟩ := exists_gt b
  have ho : IsOpen {z : cube X H | z.val i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      (coord X H i)
  obtain ⟨z, hz, hzD⟩ := mem_closure_iff.mp (hd (mem_range_self i)) _ ho (hp i)
  exact hm (f z) i ((hb (mem_image_of_mem _ hzD)).trans_lt hi) (by rw [hf z hzD]; exact hz)

end TopologyByExample.Forcing.LabelCovers
