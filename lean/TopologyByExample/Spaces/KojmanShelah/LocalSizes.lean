/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KojmanShelah.Sizes
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.Spaces.RudinPart02

/-!
# Local π-character and pseudocharacter in the Kojman–Shelah space

At an endpoint, choosing a point below it in each member of a local π-base
gives a witness to closure. An intersection of too few neighbourhoods still
allows that coordinate to move. Both bounds therefore reach the cofinality
of each retained coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker Cardinals

variable (s : Scale)

/-- The π-character of the scale space is the first singular cardinal. -/
theorem piCharacter_eq : piCharacter s.Point = ℵ_ ω := by
  refine le_antisymm ((piCharacter_le_character _).trans_eq s.character_eq) ?_
  refine s.mu_le_of_coordinates fun n hn ↦ ?_
  obtain ⟨x, hx⟩ := s.exists_endpoint hn
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := (piCharacter_le_iff (aleph0_le_piCharacter s.Point)).mp le_rfl x
  have step (U : B) : ∃ y ∈ U.val, y.val.coord n < top n := by
    obtain ⟨hu, p, hp⟩ := ho _ U.property
    have hle : p.val.coord n ≤ top n := by
      rw [← ordinal_le_ordinal, top, ordinal_coordinate]
      exact ordinal_le _
    rcases hle.lt_or_eq with ht | ht
    · exact ⟨p, hp, ht⟩
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 (s.endpoint_closure hn p ht) _ hu hp
    exact ⟨y, hy, hy'⟩
  choose f hf hl using step
  by_contra! h
  refine s.notMem_closure_small hn x hx (B := range f) ?_
    (mk_range_le.trans_lt (hc.trans_lt h)) (mem_closure_iff.2 ?_)
  · rintro _ ⟨i, rfl⟩
    exact hl i
  · intro U hU hxU
    obtain ⟨V, hv, hsub⟩ := hr U hU hxU
    exact ⟨_, hsub (hf ⟨V, hv⟩), mem_range_self _⟩

/-- The pseudocharacter of the scale space is the first singular cardinal. -/
theorem pseudocharacter_eq : pseudocharacter s.Point = ℵ_ ω := by
  refine le_antisymm ((pseudocharacter_le_character _).trans_eq s.character_eq) ?_
  refine s.mu_le_of_coordinates fun n hn ↦ ?_
  obtain ⟨x, hx⟩ := s.exists_endpoint hn
  obtain ⟨U, ho, he, hc⟩ :=
    (pseudocharacter_le_iff (aleph0_le_pseudocharacter s.Point)).mp le_rfl x
  have step (V : U) : ∃ l, x.val ∈ box l x.val.coord ∧
      (Subtype.val ⁻¹' box l x.val.coord : Set s.Point) ⊆ V.val := by
    have hxV : x ∈ V.val :=
      mem_sInter.1 (show x ∈ ⋂₀ U by rw [he]; exact mem_singleton _) _ V.property
    obtain ⟨W, hw, hwV⟩ := isOpen_induced_iff.1 (ho _ V.property)
    rw [← hwV] at hxV ⊢
    obtain ⟨l, hl, hsub⟩ := exists_box_self_subset hw hxV
    exact ⟨l, hl, preimage_mono hsub⟩
  choose l hl hsub using step
  by_contra! h
  obtain ⟨b, hb, hbn, hlb⟩ := s.exists_coordinate_above hn (hc.trans_lt h)
    (fun V ↦ l V n) fun V ↦ (hl V n).1.trans_eq hx
  let y : s.Point := ⟨_, s.replace_mem x hn b hb⟩
  have hy : y.val.coord n = b := Function.update_self _ _ _
  have hmem : y ∈ ⋂₀ U := by
    refine mem_sInter.2 fun V hV ↦ hsub ⟨V, hV⟩ ?_
    intro k
    by_cases hk : k = n
    · subst k
      change l ⟨V, hV⟩ n < y.val.coord n ∧ y.val.coord n ≤ x.val.coord n
      rw [hy, hx]
      exact ⟨hlb _, hbn.le⟩
    · simpa only [y, replaceCoordinate, Function.update_of_ne hk] using hl ⟨V, hV⟩ k
  rw [he, mem_singleton_iff] at hmem
  exact hbn.ne (hy.symm.trans ((congrArg (fun z : s.Point ↦ z.val.coord n) hmem).trans hx))

end TopologyByExample.KojmanShelah.Scale
