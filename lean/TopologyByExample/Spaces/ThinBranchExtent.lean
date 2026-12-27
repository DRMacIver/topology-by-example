/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchDegree
public import TopologyByExample.Spaces.ThinBranchNetwork
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Extent and closed discrete sets of paths

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem closed_paths (B : Set (ℕ → I)) {S : Set I} (hs : S.Countable) :
    ∃ D : Set (Space B), IsClosed D ∧ IsDiscrete D ∧ #D = #(confined B S) := by
  let g (a : confined B S) := branch (B := B) ⟨a.val, a.property.1⟩
  have hi : Function.Injective g := fun _ _ he ↦ Subtype.ext (path_inj (congrArg Row.val he))
  refine ⟨range g, ?_⟩
  rw [← and_assoc]
  refine ⟨?_, mk_range_eq _ hi⟩
  apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
  intro x hx
  let V := box x (over S)
  have hv : IsOpen V := (box_clopen _ (over_countable hs)).isOpen
  obtain ⟨_, ⟨ha, a, rfl⟩, he⟩ := accPt_iff_nhds.mp hx V (hv.mem_nhds mem_box)
  have h : V ∩ {g a}ᶜ ∈ 𝓝 x :=
    (hv.inter isClosed_singleton.isOpen_compl).mem_nhds ⟨mem_box, he.symm⟩
  obtain ⟨_, ⟨⟨hb, hn⟩, b, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _ h
  apply hn
  apply congrArg g
  apply Subtype.ext
  exact path_sub fun t ht ↦ (ha _ (path_over b.property.2 ht)).mpr
    ((hb _ (path_over b.property.2 ht)).mp ht)

theorem extent_eq (B : Set (ℕ → I)) :
    extent (Space B) = lindelofDegree (Space B) := by
  refine le_antisymm (extent_le_lindelofDegree _) ((degree (aleph0_le_extent _)).mpr ?_)
  intro S hs
  obtain ⟨D, hc, hd, he⟩ := closed_paths B hs
  have hb : BddAbove {κ : Cardinal | ∃ E : Set (Space B),
      IsClosed E ∧ DiscreteTopology E ∧ #E = κ} :=
    ⟨#(Space B), by rintro _ ⟨E, _, _, rfl⟩; exact mk_set_le _⟩
  exact (le_csSup hb ⟨D, hc, isDiscrete_iff_discreteTopology.mp hd, he⟩).trans (le_max_right _ _)

theorem no_extent (hb : ¬Thin B) :
    ¬∀ s : Set (Space B), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  apply hb
  intro S hs
  obtain ⟨D, hc, hd, he⟩ := closed_paths B hs
  exact le_aleph0_iff_set_countable.mp (he.symm.trans_le
    (countableExtent_iff.mp h D hc hd).le_aleph0)

end TopologyByExample.ThinBranch
