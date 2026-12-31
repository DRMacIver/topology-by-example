/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Saturation

/-!
# Neighbourhoods of fibres

Agreement at a countable height is tested by a countable family of
clopen sets. Saturation makes the closure of a countable set of
terminal paths determined by just such a projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}}

theorem Splits.at_closed (h : Splits V H (aleph1In V)) :
    ∀ p ∈ branches V, ∀ a ∈ aleph1In V, ∀ x ∈ ends V, ¬ (space V H).At p a x →
      ∃ b ∈ base V H (aleph1In V), x ∈ b ∧ ∀ y ∈ b, ¬ (space V H).At p a y := by
  intro p hp a ha x hx hn
  have haV := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In.mem ha
  have hs := isOrdinal_aleph1In.subset_of_mem ha
  have hp' := mem_paths.mpr (mem_branches.mp hp).1
  obtain ⟨b, hb, hxb, hpb⟩ := (h.sub hs).separate haV ho (mem_paths.mpr (mem_ends.mp hx).1)
    hp' fun he ↦ hn (at_iff.mpr ⟨hp, ha, hx, he⟩)
  refine ⟨_, base_mono h.mem haV aleph1In_mem hs hb, hxb, fun y hy he ↦ ?_⟩
  exact hpb ((h.sub hs).agree haV ho (base_sub hb hy) hp' (at_iff.mp he).2.2.2 hb hy)

theorem Splits.small (h : Splits V H (aleph1In V)) :
    ∀ p ∈ branches V, ∀ b ∈ base V H (aleph1In V), p ∈ b →
      ∃ a ∈ aleph1In V, ∀ x ∈ ends V, (space V H).At p a x → x ∈ b := by
  intro p hp b hb hm
  obtain ⟨a, ha, hba⟩ := base_bound h.mem hb
  exact ⟨_, ha, fun x hx he ↦ (h.sub (isOrdinal_aleph1In.subset_of_mem ha)).agree
    (trans aleph1In_mem ha) (isOrdinal_aleph1In.mem ha) (mem_paths.mpr (mem_branches.mp hp).1)
    (mem_paths.mpr (mem_ends.mp hx).1) (at_iff.mp he).2.2.2.symm hba hm⟩

theorem Splits.thin (h : Splits V H (aleph1In V)) :
    ∀ p ∈ branches V, ∀ a ∈ aleph1In V,
      ∃ C ∈ V, C ⊆ base V H (aleph1In V) ∧ IsCountableIn V C ∧
        (∀ b ∈ C, p ∈ b) ∧ ∀ x ∈ ends V, (∀ b ∈ C, x ∈ b) → (space V H).At p a x := by
  intro p hp a ha
  have hpV := trans branches_mem hp
  have haV := trans aleph1In_mem ha
  have hs := isOrdinal_aleph1In.subset_of_mem ha
  have hB := base_mem h.mem haV
  let C := ZFSet.sep (fun b ↦ p ∈ b) (base V H a)
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) hB
  refine ⟨C, hC, fun _ hb ↦ base_mono h.mem haV aleph1In_mem hs (ZFSet.mem_sep.mp hb).1,
    isCountableIn_of_subset hC hB ZFSet.sep_subset (countable_base h.mem ha),
    fun _ hb ↦ (ZFSet.mem_sep.mp hb).2, fun x hx hxc ↦ at_iff.mpr ⟨hp, ha, hx, ?_⟩⟩
  by_contra hn
  obtain ⟨b, hb, hpb, hxb⟩ := (h.sub hs).separate haV (isOrdinal_aleph1In.mem ha)
    (mem_paths.mpr (mem_branches.mp hp).1) (mem_paths.mpr (mem_ends.mp hx).1) (Ne.symm hn)
  exact hxb (hxc b (ZFSet.mem_sep.mpr ⟨hb, hpb⟩))

theorem Saturated.sat (hs : Saturated V H) (h : Splits V H (aleph1In V)) :
    ∀ D ∈ V, D ⊆ ends V → IsCountableIn V D → ∀ p ∈ branches V, (space V H).Adh D p →
      ∃ a ∈ aleph1In V, ∀ x ∈ ends V, (space V H).At p a x → (space V H).Adh D x := by
  intro D hD hd hc p hp had
  obtain ⟨a, ha, hh⟩ := hs D hD hd hc
  have haV := trans aleph1In_mem ha
  have hsub := isOrdinal_aleph1In.subset_of_mem ha
  have hn : Near V H a D p := near_down h.mem haV aleph1In_mem hsub had
  refine ⟨_, ha, fun x hx he ↦ ?_⟩
  have hx' := mem_paths.mpr (mem_ends.mp hx).1
  exact hh x hx' (near_congr (h.sub hsub) haV (isOrdinal_aleph1In.mem ha)
    (mem_paths.mpr (mem_branches.mp hp).1) hx' (at_iff.mp he).2.2.2.symm hn)

theorem Saturated.zero (hs : Saturated V H) (h : Splits V H (aleph1In V)) :
    ∀ D ∈ V, D ⊆ ends V → IsCountableIn V D →
      ∃ C ∈ V, C ⊆ base V H (aleph1In V) ∧ IsCountableIn V C ∧
        ∀ x ∈ paths V, ¬ (space V H).Adh D x ↔ ∃ b ∈ C, x ∈ b := by
  intro D hD hd hc
  obtain ⟨a, ha, hh⟩ := hs D hD hd hc
  have haV := trans aleph1In_mem ha
  have hB := base_mem h.mem haV
  have hsub := base_mono h.mem haV aleph1In_mem (isOrdinal_aleph1In.subset_of_mem ha)
  let C := ZFSet.sep (fun b ↦ ∀ y ∈ D, y ∉ b) (base V H a)
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) hB
  refine ⟨C, hC, fun _ hb ↦ hsub (ZFSet.mem_sep.mp hb).1,
    isCountableIn_of_subset hC hB ZFSet.sep_subset (countable_base h.mem ha), fun x hx ↦ ?_⟩
  constructor
  · intro hn
    have he : ¬ Near V H a D x := fun h ↦ hn (hh x hx h)
    unfold Near at he
    push Not at he
    obtain ⟨b, hb, hxb, he⟩ := he
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, he⟩, hxb⟩
  · rintro ⟨b, hb, hxb⟩ had
    obtain ⟨hb, hd⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨y, hy, hyb⟩ := had b (hsub hb) hxb
    exact hd _ hy hyb

end TopologyByExample.Forcing.Tracked
