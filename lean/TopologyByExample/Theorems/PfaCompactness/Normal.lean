/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Lift

/-!
# Complete normality of the coordinated tower space

For a subset of the ordinal remainder take the union of the corresponding layers.
A missing ordinal interval gives an open neighborhood disjoint from that union. Thus
separated subsets give separated unions in the original space. Lift the resulting
open neighborhoods and put back the isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

open GammaNSpace

variable {X : Type*} [TopologicalSpace X] {B : Blocks X} {d : ℕ → X}
    {A : OmegaOne → Set ℕ}

private def region (B : Blocks X) (E : Set (GammaN A)) : Set X :=
  ⋃ α : OmegaOne, ⋃ (_ : idx α ∈ E), B.layer α

private theorem layer_misses (ha : Tower B d A) {α : OmegaOne} {E : Set (GammaN A)}
    (hα : idx α ∉ closure E) : Disjoint (B.layer α) (closure (region B E)) := by
  have h := isClosed_closure.isOpen_compl.mem_nhds hα
  obtain ⟨⟨g, F⟩, hg, hgE⟩ := (hasBasis_nhds_idx ha.increasing α).mem_iff.mp h
  have hv {γ} (hγ : idx γ ∈ E) (hle : γ ≤ α) : (γ : WithBot OmegaOne) ≤ g :=
    le_of_not_gt fun hgt ↦ hgE (idx_mem_basic.mpr ⟨hgt, hle⟩) (subset_closure hγ)
  have ht : Disjoint (B.layer α) (B.tail α) := (B.disjoint α).mono_left inter_subset_left
  cases g with
  | bot =>
    refine ht.mono_right (closure_minimal ?_ isClosed_closure)
    refine iUnion₂_subset fun γ hγ _ hy ↦ ?_
    have haγ : α < γ := lt_of_not_ge fun hle ↦
      (WithBot.bot_lt_coe γ).not_ge (hv hγ hle)
    exact mem_iInter₂.mp hy.2 α haγ
  | coe β =>
    have hl : Disjoint (B.layer α) (B.initial β) := by
      refine (B.disjoint β).symm.mono_left fun _ hy ↦ ?_
      exact mem_iInter₂.mp hy.2 β (WithBot.coe_lt_coe.mp hg)
    refine (disjoint_union_right.mpr ⟨hl, ht⟩).mono_right
      (closure_minimal ?_ (isClosed_closure.union isClosed_closure))
    refine iUnion₂_subset fun γ hγ _ hy ↦ ?_
    rcases le_or_gt γ α with hle | hlt
    · exact Or.inl (B.mono (WithBot.coe_le_coe.mp (hv hγ hle)) hy.1)
    exact Or.inr (mem_iInter₂.mp hy.2 α hlt)

private theorem region_disjoint (ha : Tower B d A) {E F : Set (GammaN A)}
    (h : Disjoint E (closure F)) : Disjoint (region B E) (closure (region B F)) := by
  rw [disjoint_left]
  intro y hy hcl
  obtain ⟨α, hα, hym⟩ := mem_iUnion₂.mp hy
  exact disjoint_left.mp (layer_misses ha (fun hF ↦ disjoint_left.mp h hα hF)) hym hcl

private def restore (E F W : Set (GammaN A)) : Set (GammaN A) :=
  (W \ closure F) ∪ (E ∩ range (nat : ℕ → GammaN A))

private theorem open_restore (ha : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (E F : Set (GammaN A)) {W : Set (GammaN A)} (hw : IsOpen W) : IsOpen (restore E F W) := by
  refine (hw.sdiff isClosed_closure).union ?_
  have he : E ∩ range (nat : ℕ → GammaN A) = nat '' {i | nat i ∈ E} := by
    ext x
    exact ⟨by rintro ⟨h, i, rfl⟩; exact ⟨i, h, rfl⟩,
      by rintro ⟨i, h, rfl⟩; exact ⟨h, mem_range_self i⟩⟩
  rw [he]
  exact isOpen_image_nat ha _

private theorem subset_restore {E F : Set (GammaN A)} (h : Disjoint E (closure F))
    {U : Set X} (hu : region B E ⊆ U) : E ⊆ restore E F (liftOpen B d A U) := by
  intro x hx
  cases x with
  | nat i => exact Or.inr ⟨hx, mem_range_self i⟩
  | idx α =>
    have hl : B.layer α ⊆ U := fun _ hy ↦ hu (mem_iUnion₂.mpr ⟨α, hx, hy⟩)
    exact Or.inl ⟨hl, fun hcl ↦ disjoint_left.mp h hx hcl⟩

/-- A coordinated tower yields a completely normal γℕ-space. -/
theorem normal_gamma [CountablyCompactSpace X] [CompletelyNormalSpace X] (ha : Tower B d A) :
    CompletelyNormalSpace (GammaN A) := by
  constructor
  intro E F hEF hFE
  have hr₁ := (region_disjoint ha hEF.symm).symm
  have hr₂ := region_disjoint ha hFE
  obtain ⟨U, V, hu, hv, he, hf, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hr₁ hr₂)
  refine separatedNhds_iff_disjoint.mp ⟨_, _,
    open_restore ha.increasing E F (isOpen_liftOpen ha hu),
    open_restore ha.increasing F E (isOpen_liftOpen ha hv),
    subset_restore hFE he, subset_restore hEF.symm hf, ?_⟩
  rw [disjoint_left]
  rintro x (⟨hx, hxf⟩ | hx) (⟨hy, hye⟩ | hy)
  · exact disjoint_left.mp (liftOpen_disjoint hd) hx hy
  · exact hxf (subset_closure hy.1)
  · exact hye (subset_closure hx.1)
  · exact disjoint_left.mp hFE hx.1 (subset_closure hy.1)

end TopologyByExample.CompactHausdorff.FreeTower
