/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSplice
public import TopologyByExample.Spaces.OrdinalTailAtoms
public import TopologyByExample.Cardinals.Basic

/-!
# The exact cellularity of an uncountable ordinal-tail group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

theorem upper : cellularity (Space I) ≤ ℵ₁ := by
  apply (cellularity_le_iff aleph0_lt_aleph_one.le).mpr
  intro D ho hd
  obtain ⟨C, hc, he⟩ := select_open (fun d : D ↦ d.val) (fun d ↦ (ho _ d.property).1)
  have hm (d : D) : d ∈ C := by
    obtain ⟨x, hx⟩ := (ho _ d.property).2
    obtain ⟨y, hy, he'⟩ := mem_closure_iff.mp (he (mem_iUnion.mpr ⟨d, hx⟩)) _
      (ho _ d.property).1 hx
    obtain ⟨e, heC, hy'⟩ := mem_iUnion₂.mp he'
    have h : d = e := Subtype.ext (of_not_not fun hn ↦
      Set.disjoint_left.mp (hd d.property e.property hn) hy hy')
    exact h.symm ▸ heC
  rwa [eq_univ_of_forall hm, mk_univ] at hc

theorem lower : ℵ₁ ≤ cellularity (Space I) := by
  obtain ⟨f⟩ : Nonempty (OmegaOne ↪ active I) :=
    (Cardinal.le_def _ _).mp (omega_card.trans_le
      ((aleph_one_le_iff.mpr aleph0_lt_mk).trans_eq (active_card I).symm))
  let U (a : OmegaOne) := box (single (f a)) ((addr ∘ f) '' Iic a)
  have hd (a b : OmegaOne) (h : a < b) : Disjoint (U a) (U b) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    have hp := (hx _ (mem_image_of_mem _ self_mem_Iic)).mpr (mem_singleton _)
    exact h.ne (f.injective (addr_injective ((hy _ (mem_image_of_mem _ h.le)).mp hp)))
  have hd' (a b : OmegaOne) (h : a ≠ b) : Disjoint (U a) (U b) :=
    h.lt_or_gt.elim (hd a b) (fun h' ↦ (hd b a h').symm)
  have hi : Function.Injective U := by
    intro a b he
    by_contra h
    have ha : single (f a) ∈ U a := mem_box
    exact Set.disjoint_left.mp (hd' a b h) ha (he ▸ ha)
  rw [← omega_card, ← mk_range_eq U hi]
  refine mk_le_cellularity (forall_mem_range.mpr fun a ↦
    ⟨(box_clopen _ ((OmegaOne.countable_Iic a).image _)).isOpen, _, mem_box⟩) ?_
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
  exact hd' _ _ (fun he ↦ h (congrArg _ he))

theorem cellularity_eq (I : Type) [LinearOrder I] [WellFoundedLT I] [Uncountable I] :
    cellularity (Space I) = ℵ₁ := le_antisymm upper lower

theorem not_ccc :
    ¬∀ S : Set (Set (Space I)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ aleph0_lt_aleph_one.not_ge (lower.trans_eq (cellularity_eq_aleph0_iff.mpr h))

end TopologyByExample.OrdinalTail
