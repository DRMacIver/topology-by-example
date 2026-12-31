/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Covers
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Pairs of equal colour converging to the diagonal

An open neighbourhood of the diagonal contains every pair of equal
colour in a common sufficiently high cone. If the indexing is
injective, there are uncountably many distinct off-diagonal pairs
approaching the diagonal this way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Order

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y) [SecondCountableTopology Y]

/-- Each open neighbourhood of the diagonal contains every pair of
equal colour above a common sufficiently high node. -/
theorem diagonal_level {U : Set (X × X)} (ho : IsOpen U) (hd : diagonal X ⊆ U) :
    ∃ a, ∀ s, a ≤ P.tree.height s → ∀ x y, P.tree.Prefix s x → P.tree.Prefix s y →
      P.colour (P.point x) = P.colour (P.point y) → (P.point x,P.point y) ∈ U := by
  have ex (x : X) : ∃ V, IsOpen V ∧ x ∈ V ∧ V ×ˢ V ⊆ U := by
    obtain ⟨V,W,hv,hw,hx,hy,hs⟩ := isOpen_prod_iff.mp ho x x (hd rfl)
    exact ⟨V ∩ W,hv.inter hw,⟨hx,hy⟩,fun _ h ↦ hs ⟨h.1.1,h.2.2⟩⟩
  choose V hv hm hs using ex
  obtain ⟨a,_,-,h⟩ := P.control V hv
  refine ⟨a,fun s ha x y hx hy he ↦ ?_⟩
  obtain ⟨i,-,W,-,hw,ht⟩ := h s ha x hx (mem_iUnion.mpr ⟨_,hm _⟩)
  exact hs i ⟨ht x hx hw,ht y hy (he ▸ hw)⟩

omit [SecondCountableTopology Y] in
/-- Two distinct comparable nodes of any prescribed colour can be found
above any level. -/
theorem comparable (t : Y) (a : OmegaOne) :
    ∃ x y, a ≤ P.tree.height x ∧ P.tree.Prefix x y ∧ x ≠ y ∧
      P.colour (P.point x) = t ∧ P.colour (P.point y) = t := by
  obtain ⟨s,hs⟩ := P.tree.onto a
  obtain ⟨x,hx,he⟩ := P.full s t
  obtain ⟨u,hu,hxu⟩ := P.tree.normal x (succ (P.tree.height x)) (le_succ _)
  obtain ⟨y,hy,he'⟩ := P.full u t
  have hl : P.tree.height x < P.tree.height y :=
    ((lt_succ _).trans_eq hu.symm).trans_le (P.tree.height_le hy)
  exact ⟨x,y,hs ▸ P.tree.height_le hx,P.tree.trans hxu hy,ne_of_apply_ne _ hl.ne,he,he'⟩

/-- If distinct nodes index distinct points then the diagonal is not
small. The witnessing pairs can be taken in a single colour fibre. -/
theorem not_small_diagonal (hi : Injective P.point) : ¬ SmallDiagonal X := by
  obtain ⟨s⟩ := P.tree.nonempty
  choose x y hx hp hn he he' using P.comparable (P.colour (P.point s))
  let f (a : OmegaOne) := (P.point (x a),P.point (y a))
  have hc : ¬ (range f).Countable := by
    intro h
    have hb := ((h.image Prod.fst).preimage hi).image P.tree.height
    obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable hb
    refine (lt_succ a).not_ge ((hx _).trans (ha ?_))
    exact mem_image_of_mem _ (mem_image_of_mem Prod.fst (mem_range_self (succ a)))
  intro h
  obtain ⟨S,hs,hu,hd⟩ := SmallDiagonal.iff_on.mp h _ (range_subset_iff.mpr
    (fun a h ↦ hn a (hi h))) hc
  obtain ⟨a,ha⟩ := P.diagonal_level isClosed_closure.isOpen_compl
    (fun _ hm ht ↦ hd ht hm)
  refine hu (((OmegaOne.countable_Iio a).image f).mono fun z hz ↦ ?_)
  obtain ⟨i,rfl⟩ := hs hz
  refine ⟨i,show i < a from lt_of_not_ge fun hia ↦ ?_,rfl⟩
  exact ha (x i) (hia.trans (hx i)) _ _ (P.tree.refl _) (hp i)
    ((he i).trans (he' i).symm) (subset_closure hz)

end Presentation

end TopologyByExample.ProjectiveTree
