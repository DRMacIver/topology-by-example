/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrategicSelectionTree
public import TopologyByExample.Theorems.HurewiczSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Multiplying a Hurewicz space by a strategically Menger space

At each history use the next response to turn each cover of the product
into a cover of the Hurewicz factor. Keep all previously used histories
and extend them by the finitely many moves selected in each round.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

open CoverGames CoverGames.PointTree

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem rectangle_response [Nonempty X] {U : Set (Set (X × Y))}
    (hu : IsOpenCover U) (y : Y) (F : Set (Set X) → Set (Set X))
    (hf : ∀ W, Legal .point W → F W ⊆ W ∧ Size.fin.allows (F W)) :
    ∃ (V : Set Y) (W : Set (Set X)) (G : Finset U),
      IsOpen V ∧ y ∈ V ∧ Legal .point W ∧
      ∀ A ∈ F W, ∀ x ∈ A, ∀ z ∈ V, ∃ i ∈ G, (x, z) ∈ (i : Set (X × Y)) := by
  classical
  choose C hc hm using fun x ↦ hu.covers (x, y)
  choose A B ha hx hb hy hs using fun x ↦
    mem_nhds_prod_iff'.mp ((hu.isOpen _ (hc x)).mem_nhds (hm x))
  have hl : Legal .point (range A) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr ha, fun h ↦ False.elim (h rfl), ?_⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (hx x)⟩
  obtain ⟨hr, ht⟩ := hf _ hl
  change (F (range A)).Finite at ht
  choose! d hd using fun S (hS : S ∈ F (range A)) ↦ hr hS
  let J := ht.toFinset.image d
  let i : X → U := fun x ↦ ⟨C x, hc x⟩
  refine ⟨⋂ x ∈ J, B x, range A, J.image i, isOpen_biInter_finset fun x _ ↦ hb x,
    mem_iInter₂.mpr fun x _ ↦ hy x, hl, fun S hS x hxs z hz ↦ ?_⟩
  have hj : d S ∈ J := Finset.mem_image_of_mem _ (ht.mem_toFinset.mpr hS)
  exact ⟨_, Finset.mem_image_of_mem i hj,
    hs (d S) ⟨(hd _ hS).symm ▸ hxs, mem_iInter₂.mp hz _ hj⟩⟩

/-- A strategically Menger factor preserves the Hurewicz property. -/
theorem Hurewicz.prod_strategic (h : Hurewicz Y) (hx : Wins .point .fin .history X) :
    Hurewicz (Y × X) := by
  classical
  apply (Hurewicz.invariant (Homeomorph.prodComm Y X)).mpr
  refine Hurewicz.of_select fun U hu ↦ ?_
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, fun x ↦ isEmptyElim x.1⟩
  obtain ⟨F, hf, hw⟩ := force_point hx
  choose! V W G ho hm hl hr using fun p (hp : Valid p) n y ↦
    rectangle_response (hu n) y _ (hf p hp)
  choose! R hR using fun p (hp : Valid p) ↦ h.select (V p) (ho p hp)
    (fun n y ↦ ⟨y, hm p hp n y⟩)
  let next (n : ℕ) (p : Node X) := (R p n).image (fun t ↦ extend p (W p n t))
  let S (n : ℕ) : Finset (Node X) := Nat.rec {root}
    (fun k s ↦ s ∪ s.biUnion (next k)) n
  have hs : Monotone S := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  refine ⟨fun n ↦ (S n).biUnion fun p ↦ (R p n).biUnion (G p n), ?_⟩
  rintro ⟨x, y⟩
  let T : Set (Node X) := ⋃ n : ℕ, {p | p ∈ S n}
  obtain ⟨p, hp, hv, hh⟩ := hw x T (mem_iUnion.mpr ⟨0, Finset.mem_singleton_self _⟩)
  obtain ⟨k, hk⟩ := mem_iUnion.mp hp
  filter_upwards [hR p hv y, eventually_ge_atTop k] with n ⟨t, ht, hy⟩ hn
  have hp' : p ∈ S n := hs hn hk
  have hext : extend p (W p n t) ∈ T := by
    refine mem_iUnion.mpr ⟨n + 1, Finset.mem_union_right _ ?_⟩
    exact Finset.mem_biUnion.mpr ⟨p, hp', Finset.mem_image_of_mem _ ht⟩
  obtain ⟨A, hA, hxa⟩ := hh _ (hl p hv n t) hext
  obtain ⟨i, hi, hi'⟩ := hr p hv n t A hA x hxa y hy
  exact ⟨i, Finset.mem_biUnion.mpr ⟨p, hp', Finset.mem_biUnion.mpr ⟨t, ht, hi⟩⟩, hi'⟩

end TopologyByExample.SelectionPrinciples
