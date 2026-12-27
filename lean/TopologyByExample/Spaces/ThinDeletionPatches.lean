/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionGrids
public import TopologyByExample.Spaces.ThinDeletionLargeGDelta

/-!
# Punctured connected rectangles

Avoid the projections of any set of size below the
continuum. The fibres left in a rectangle form a dense grid.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PerfectSpace X] [PolishSpace X]
  {κ : Cardinal.{0}}

theorem big_open {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) : #U = 𝔠 := by
  have : PolishSpace U := ho.isGδ.polishSpace
  have : Uncountable U := by
    rw [uncountable_iff_not_countable]
    intro hc
    exact CountableDeletion.uncountable_open (X := X)
      (fun ⟨x, hx⟩ ↦ not_isOpen_singleton x hx) U ho hn (to_countable _)
  exact polish_size _

theorem avoid {U E : Set X} (ho : IsOpen U) (he : #E < 𝔠) :
    U ⊆ closure (U \ E) := by
  intro p hp
  apply mem_closure_iff.mpr
  intro V hv hvp
  by_contra h
  have hs : V ∩ U ⊆ E := fun x hx ↦ by_contra fun hx' ↦ h ⟨x, hx.1, hx.2, hx'⟩
  exact he.not_ge ((big_open (hv.inter ho) ⟨p, hvp, hp⟩).ge.trans (mk_le_mk_of_subset hs))

theorem punctured_patch {U V : Set X} {E : Set (X × X)} (hu : IsOpen U) (hv : IsOpen V)
    (hc : IsConnected U) (hc' : IsConnected V) (he : #E < 𝔠) :
    IsPreconnected (toBase (J := ideal (X × X) κ) ⁻¹' (U ×ˢ V \ E)) := by
  let A := U \ Prod.fst '' E
  let B := V \ Prod.snd '' E
  have ha : U ⊆ closure A := avoid hu (mk_image_le.trans_lt he)
  have hb : V ⊆ closure B := avoid hv (mk_image_le.trans_lt he)
  have hag : A.Nonempty := closure_nonempty_iff.mp (hc.1.mono ha)
  have hbg : B.Nonempty := closure_nonempty_iff.mp (hc'.1.mono hb)
  let G := A ×ˢ V ∪ U ×ˢ B
  have hd : U ×ˢ V ⊆ closure G := by
    refine subset_trans ?_ (closure_mono (subset_union_left (s := A ×ˢ V)))
    rw [closure_prod_eq]
    exact prod_mono ha subset_closure
  have hs : G ⊆ U ×ˢ V \ E := by
    rintro ⟨x, y⟩ (⟨⟨hx, hn⟩, hy⟩ | ⟨hx, hy, hn⟩)
    · exact ⟨⟨hx, hy⟩, fun h ↦ hn ⟨_, h, rfl⟩⟩
    exact ⟨⟨hx, hy⟩, fun h ↦ hn ⟨_, h, rfl⟩⟩
  refine connected_over ?_ (hu.prod hv) (sdiff_subset.trans subset_closure)
    (hd.trans (closure_mono hs))
  exact (grid hc.2 hc'.2 hag hbg sdiff_subset sdiff_subset).subset_closure hs
    (sdiff_subset.trans hd)

end TopologyByExample.ThinDeletion
