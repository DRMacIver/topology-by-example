/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CCC
public import TopologyByExample.Forcing.Cichon.Category.Sequential

/-!
# Collapsing a sequential cover

If a first-coordinate choice does not cover, the second coordinates
corresponding to that challenge supply the missing part. In a ccc algebra
countably many such choices suffice to cover every contributing Boolean
piece. This gives the reverse implications for exact infinite minima.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanRelation

open Cardinal

variable {B X Y X' Y' : Type u} [CompleteBooleanAlgebra B]
variable {R : X → Y → B} {S : X' → Y' → B} {κ : Cardinal.{u}}

theorem covers_mono (S : X' → Y' → B) : Monotone (covers S) :=
  fun _ _ h => iInf_mono fun _ => iSup₂_le fun y hy => le_iSup₂_of_le y (h hy) le_rfl

/-- Each cover of the sequential system yields an ordinary cover, with
at most countably many sections of the original family. -/
theorem collapse_cover (hc : BooleanCCC B) (hκ : ℵ₀ ≤ κ)
    (s : Set (Y' × (X' → Y'))) (hs : #s ≤ κ) :
    ∃ t : Set Y', #t ≤ κ ∧ covers (sequential S) s ≤ covers S t := by
  let a := Prod.fst '' s
  let u (f : X') := (fun y => y.2 f) '' s
  let v (f : X') := covers S (u f)
  have hsup : covers (sequential S) s ≤ covers S a ⊔ (⨆ f, v f) := by
    unfold covers
    rw [iInf_sup_eq]
    refine le_iInf fun f => ?_
    refine le_trans ?_ (sup_le_sup_left (le_iSup v f) _)
    dsimp only [v, covers]
    rw [sup_iInf_eq]
    refine le_iInf fun g => iInf_le_of_le (f, g)
      (iSup₂_le fun y hy => sup_le_sup ?_ ?_)
    · exact le_iSup₂_of_le y.1 (Set.mem_image_of_mem _ hy) le_rfl
    · exact le_iSup₂_of_le (y.2 f) (Set.mem_image_of_mem (fun y => y.2 f) hy) le_rfl
  obtain ⟨T, hT, ht, he⟩ := hc.countable_sSup (Set.range v)
  choose f hf using fun x : T => hT x.property
  let t := ⋃ x : T, u (f x)
  have ht' : #t ≤ κ := by
    refine (mk_iUnion_le _).trans (Cardinal.mul_le_of_le hκ ?_ ?_)
    · exact (le_aleph0_iff_set_countable.mpr ht).trans hκ
    · exact ciSup_le' fun _ => mk_image_le.trans hs
  refine ⟨a ∪ t, (mk_union_le _ _).trans
    (Cardinal.add_le_of_le hκ (mk_image_le.trans hs) ht'), hsup.trans (sup_le ?_ ?_)⟩
  · exact covers_mono _ Set.subset_union_left
  · rw [iSup, he]
    refine sSup_le fun x hx => ?_
    have hm : u (f ⟨x, hx⟩) ⊆ a ∪ t :=
      (Set.subset_iUnion (fun z : T => u (f z)) ⟨x, hx⟩).trans Set.subset_union_right
    exact (hf ⟨x, hx⟩).ge.trans (covers_mono S hm)

theorem Minimum.from_sequential (h : Minimum R κ) (hc : BooleanCCC B) (hκ : ℵ₀ ≤ κ)
    (lo : Tukey R S) (hi : Tukey (BooleanRelation.sequential S) R) : Minimum S κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    obtain ⟨t, ht, hle⟩ := hi.cover s
    obtain ⟨u, hu, hle'⟩ := collapse_cover (S := S) hc hκ t (ht.trans hs)
    exact ⟨u, hu, top_unique ((he.ge.trans hle).trans hle')⟩
  · intro s hs
    obtain ⟨t, ht, hle⟩ := lo.cover s
    exact bot_unique (hle.trans (h.lower t (ht.trans_lt hs)).le)

theorem Minimum.from_dual_sequential (h : Minimum (dual R) κ) (hκ : ℵ₀ ≤ κ)
    (lo : Tukey R S) (hi : Tukey (BooleanRelation.sequential S) R) :
    Minimum (dual S) κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    obtain ⟨t, ht, hle⟩ := lo.dual.cover s
    exact ⟨t, ht.trans hs, top_unique (he.ge.trans hle)⟩
  · intro s hs
    obtain ⟨t, ht, hle⟩ := cover_square S s
    obtain ⟨u, hu, hle'⟩ := hi.dual.cover t
    exact bot_unique ((hle.trans hle').trans
      (h.lower u ((hu.trans ht).trans_lt (Cardinal.mul_lt_of_lt hκ hs hs))).le)

end TopologyByExample.Forcing.BooleanRelation
