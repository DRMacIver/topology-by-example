/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailRecursion
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Small sets lying in Lindelöf subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Every family of ℵ₁ points lies in a Lindelöf subspace. -/
def Small (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : OmegaOne → X, ∃ D : Set X, IsLindelof D ∧ ∀ a, f a ∈ D

/-- There are no uncountable locally finite families of nonempty open sets. -/
def Pseudo (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (J : Type) (U : J → Set X), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
    LocallyFinite U → Countable J

variable {X : Type} [TopologicalSpace X]

theorem Small.extent (h : Small X) :
    ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  refine countableExtent_iff.mpr fun S hc hd ↦ ?_
  by_contra hn
  have hs : ℵ₁ ≤ #S :=
    aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hn))
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne S).mp (omega_card.trans_le hs)
  obtain ⟨D, hD, he⟩ := h (fun a ↦ (e a).val)
  have ht := (hD.inter_right hc).countable_of_isDiscrete (hd.mono inter_subset_right)
  let f (a : OmegaOne) : ↥(D ∩ S) := ⟨(e a).val, he a, (e a).property⟩
  have hi : Function.Injective f :=
    fun _ _ h ↦ e.injective (Subtype.ext (congrArg (fun s : ↥(D ∩ S) ↦ s.val) h))
  exact aleph0_lt_aleph_one.not_ge
    (omega_card.symm.trans_le ((mk_le_of_injective hi).trans ht.le_aleph0))

theorem Small.pseudo (h : Small X) : Pseudo X := by
  intro J U ho hf
  by_contra hn
  have he : ℵ₁ ≤ #J :=
    aleph_one_le_iff.mpr (lt_of_not_ge (mt mk_le_aleph0_iff.mp hn))
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne J).mp (omega_card.trans_le he)
  choose f hh using fun a ↦ (ho (e a)).2
  obtain ⟨D, hD, hd⟩ := h f
  choose V hv ht using hf
  obtain ⟨C, hc, _, hs⟩ := hD.elim_nhds_subcover V (fun x _ ↦ hv x)
  have hec : (range e).Countable := by
    apply (hc.biUnion (fun x _ ↦ (ht x).countable)).mono
    rintro _ ⟨a, rfl⟩
    obtain ⟨x, hx, hfx⟩ := mem_iUnion₂.mp (hs (hd a))
    exact mem_biUnion hx ⟨_, hh a, hfx⟩
  exact aleph0_lt_aleph_one.not_ge ((omega_card.symm.trans
    (mk_range_eq _ e.injective).symm).trans_le hec.le_aleph0)

variable {I : Type} [LinearOrder I] [Nonempty I] [WellFoundedLT I]

theorem small (h : Short I ∨ Long I) : Small (Space I) := by
  intro f
  rcases h with hs | hl
  · have := hs.lindelof
    exact ⟨_, isLindelof_univ, fun _ ↦ mem_univ _⟩
  choose g hg using fun a ↦ settled (f a)
  obtain ⟨b, hb⟩ := hl.bound g
  exact ⟨_, level_lindelof b, fun a ↦ ((hg a).mono (hb a).le).bounded⟩

end TopologyByExample.OrdinalTail
