/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaTags
public import TopologyByExample.Spaces.RankedPCardinal

/-!
# Size of the set of admitted labels under the piecewise rule

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable (A : Type) [Nonempty A]

theorem exists_large : ∃ S ∈ supports A, #S = 𝔠 := by
  obtain ⟨K, hk, he⟩ := leaves A
  obtain ⟨d, hd⟩ := tag_labels hk
  let a := Classical.arbitrary A
  let f (S : 𝒫 K) := d S a
  have hi : Function.Injective f := fun S T h ↦
    Subtype.ext (((hd S a).2.1.symm.trans (congrArg supp h)).trans (hd T a).2.1)
  have hf := one_per_pattern (g := f) hk (fun S ↦ (hd S a).2.1) (fun S ↦ (hd S a).2.2)
  exact ⟨range f, hf, by rw [mk_range_eq f hi, mk_powerset, he, two_power_aleph0]⟩

theorem many_patterns : 2 ^ 𝔠 ≤ #(supports A) := by
  obtain ⟨S, hs, hm⟩ := exists_large A
  rw [← hm, ← mk_powerset]
  exact mk_le_mk_of_subset (fun _ h ↦ restrict_mem hs h)

theorem many_tags : #A ^ 𝔠 ≤ #(supports A) := by
  obtain ⟨K, hk, he⟩ := leaves A
  obtain ⟨d, hd⟩ := tag_labels hk
  let g (f : 𝒫 K → A) := range (fun S ↦ d S (f S))
  have hi : Function.Injective g := by
    intro f f' h
    funext S
    obtain ⟨T, ht⟩ := (show d S (f S) ∈ g f' from h ▸ (show d S (f S) ∈ g f from
      mem_range_self S))
    have hst : T = S := Subtype.ext (((hd T (f' T)).2.1.symm.trans
      (congrArg supp ht)).trans (hd S (f S)).2.1)
    subst T
    exact ((hd S (f S)).1.symm.trans (congrArg tag ht.symm)).trans (hd S (f' S)).1
  have hs : range g ⊆ supports A := by
    rintro _ ⟨f, rfl⟩
    exact one_per_pattern hk (fun S ↦ (hd S (f S)).2.1) (fun S ↦ (hd S (f S)).2.2)
  have h := mk_le_mk_of_subset hs
  rwa [mk_range_eq g hi, mk_arrow, lift_id, lift_id, mk_powerset, he, two_power_aleph0] at h

theorem coords_card : #(coords A) = size A := by
  refine le_antisymm ((mk_set_le _).trans (label_le A)) ?_
  apply le_trans _ (show #(supports A) ≤ #(coords A) from mk_image_le)
  rcases le_total #A 2 with ha | ha
  · rw [size, max_eq_left ha]
    exact many_patterns A
  rw [size, max_eq_right ha]
  exact many_tags A

end TopologyByExample.RankedSigma
