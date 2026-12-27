/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Open
public import TopologyByExample.Spaces.ArcFibres.Connected
public import TopologyByExample.Theorems.TinyBundle008

/-!
# The levels are hereditarily indecomposable

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

theorem nested_at {A B : Set Space} {t : I} (ha : A ⊆ level t) (hb : B ⊆ level t)
    (hca : IsCompact A) (hpa : IsPreconnected A) (hcb : IsCompact B)
    (hpb : IsPreconnected B) (hab : (A ∩ B).Nonempty) : A ⊆ B ∨ B ⊆ A := by
  by_contra! h
  obtain ⟨a, ha', hna⟩ := Set.not_subset.mp h.1
  obtain ⟨b, hb', hnb⟩ := Set.not_subset.mp h.2
  obtain ⟨n, h₁, h₂⟩ := ((close_eventually hcb.isClosed.isOpen_compl (x := a) hna).and
    (close_eventually hca.isClosed.isOpen_compl (x := b) hnb)).exists
  have hlen : dist (coord (n + 1) a) (coord (n + 1) b) ≤ 4 * radius (n + 1) := by
    apply (dist_triangle_right _ _ t).trans
    linarith [dist_of_level (ha ha') (n + 1), dist_of_level (hb hb') (n + 1)]
  obtain ⟨u, v, hu, hv, h₃, h₄⟩ := (fold n).turn _ _ hlen
  have hu' : u ∈ coord (n + 1) '' A ∪ coord (n + 1) '' B := by
    rw [← image_union]
    obtain ⟨p, hpa', hpb'⟩ := hab
    have h' := (hpa.union p hpa' hpb' hpb).image _ (coord (n + 1)).continuous.continuousOn
    exact h'.ordConnected.uIcc_subset (mem_image_of_mem _ (Or.inl ha'))
      (mem_image_of_mem _ (Or.inr hb')) hu
  rcases hu' with ⟨x, hx, rfl⟩ | hu'
  · rw [bond_coord, bond_coord] at h₃
    exact h₂ x (by linarith [rad_pos (n + 1)]) hx
  · have hv' := (hpb.image _ (coord (n + 1)).continuous.continuousOn).ordConnected.uIcc_subset
      hu' (mem_image_of_mem _ hb') hv
    obtain ⟨y, hy, rfl⟩ := hv'
    rw [bond_coord, bond_coord] at h₄
    exact h₁ y (by linarith [rad_pos (n + 1)]) hy

theorem level_nested (t : I) : HasNestedSubcontinua (level t) := by
  rintro A B hca hpa hcb hpb ⟨p, hp, hp'⟩
  have sub (K : Set (level t)) : Subtype.val '' K ⊆ level t := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have h := nested_at (sub A) (sub B) (hca.image continuous_subtypeVal)
    (hpa.image _ continuous_subtypeVal.continuousOn) (hcb.image continuous_subtypeVal)
    (hpb.image _ continuous_subtypeVal.continuousOn)
    ⟨p.val, mem_image_of_mem _ hp, mem_image_of_mem _ hp'⟩
  exact h.imp (image_subset_image_iff Subtype.val_injective).mp
    (image_subset_image_iff Subtype.val_injective).mp

end TopologyByExample.ArcFibres
