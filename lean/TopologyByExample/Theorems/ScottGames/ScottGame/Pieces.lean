/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Threshold
public import TopologyByExample.Theorems.ScottGames.SequentialScott.Anchors
import all TopologyByExample.Theorems.FirstCountableScottAnchors

/-!
# When the compact pieces split

If one anchor is present in every refinement, it yields a singleton
refinement in a T₀ space. Otherwise two relatively closed refinements
can be made disjoint. A singleton selects all persistent requirements
at once, without openness or any game hypothesis. We also give a
one-level form of the anchor argument for the binary construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FirstCountableScott.Piece

variable {X : Type*} [TopologicalSpace X] {W V : Window X} {p q : Piece W}

/-- A piece can be refined to a singleton carrier. -/
@[expose] def HasSingleton (p : Piece W) : Prop :=
  ∃ q : Piece W, q.Refines p ∧ ∃ x, q.carrier = {x}

theorem HasSingleton.mono (h : q.HasSingleton) (hq : q.Refines p) : p.HasSingleton := by
  obtain ⟨r, hr, he⟩ := h
  exact ⟨r, hr.trans hq, he⟩

/-- Every request which persists on the larger piece holds at the singleton. -/
theorem of_singleton {x : X} (hq : q.Refines p) (he : q.carrier = {x})
    {D : Set X} (hd : p.Persists D) : x ∈ D := by
  obtain ⟨a, ha, ha'⟩ := hd q hq
  exact (mem_singleton_iff.mp (he ▸ ha : a ∈ ({x} : Set X))) ▸ ha'

theorem strong_of_singleton {x : X} (hq : q.Refines p) (he : q.carrier = {x}) (V : Window X) :
    p.Strong V x := by
  have hm : x ∈ q.carrier := he ▸ mem_singleton x
  have small {U : Set X} (hx : x ∈ U) : q.carrier ⊆ U := he ▸ singleton_subset_iff.mpr hx
  refine ⟨⟨hq.subset hm, fun _ _ hx ↦ ⟨q, hq, small hx⟩⟩, ?_⟩
  intro n d hd hdx U _ hx
  refine ⟨q, hq, small hx, ?_⟩
  intro r hr
  obtain ⟨z, hz⟩ := r.nonempty
  obtain rfl := mem_singleton_iff.mp (he ▸ hr.subset hz : z ∈ ({x} : Set X))
  exact ⟨z, hz, d, interior_subset (V.inside n hd), specLE_refl _, hdx⟩

/-- Only the T₀ axiom is used to isolate the persistent anchor. -/
theorem singleton_of_unavoidable [T0Space X] {a : X} (ha : p.Anchor a)
    (h : ∀ r : Piece W, r.Refines p → a ∈ r.carrier) : p.HasSingleton := by
  have hmin : p.carrier ∩ closure {a} = {a} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨ha.1, specLE_refl _⟩)
    rintro y ⟨hy, hya⟩
    have hay : SpecLE a y := by
      refine specLE_iff_forall_isOpen.mpr fun U ho hu ↦ ?_
      obtain ⟨r, hr, hs⟩ := ha.2 U ho hu
      obtain ⟨C, hc, he⟩ := hr.closed
      have hac : a ∈ C := (show a ∈ p.carrier ∩ C from he ▸ h r hr).2
      exact hs (he ▸ ⟨hy, closure_minimal (singleton_subset_iff.mpr hac) hc hya⟩)
    exact mem_singleton_iff.mpr (SpecLE.antisymm hya hay)
  have covers : ScottDenseLower.Covers W.region p.bound {a} := by
    intro z hz hle
    obtain ⟨r, hr, he⟩ := p.restrict_bound hz hle
    exact ⟨a, mem_singleton _, he ▸ r.below a (h r hr)⟩
  let q : Piece W := ⟨{a}, isCompact_singleton, p.bound, p.mem,
    fun x hx ↦ p.below x ((singleton_subset_iff.mpr ha.1) hx), covers⟩
  exact ⟨q, ⟨⟨_, isClosed_closure, hmin.symm⟩, specLE_refl _⟩, a, rfl⟩

/-- An anchor omitted by one refinement gives a second disjoint refinement. -/
theorem split_of_no_singleton [T0Space X] (h : ¬p.HasSingleton) :
    ∃ l r : Piece W, l.Refines p ∧ r.Refines p ∧ Disjoint l.carrier r.carrier := by
  obtain ⟨a, ha⟩ := p.exists_anchor
  have hh : ¬∀ r : Piece W, r.Refines p → a ∈ r.carrier :=
    fun he ↦ h (singleton_of_unavoidable ha he)
  push Not at hh
  obtain ⟨r, hr, hm⟩ := hh
  obtain ⟨C, hc, he⟩ := hr.closed
  have hn : a ∈ Cᶜ := fun hac ↦ hm (he ▸ ⟨ha.1, hac⟩)
  obtain ⟨l, hl, hs⟩ := ha.2 _ hc.isOpen_compl hn
  exact ⟨l, r, hl, hr, disjoint_left.mpr fun y hy hy' ↦ hs hy (he ▸ hy' : y ∈ p.carrier ∩ C).2⟩

variable [ScottTopologySpace X]

/-- Impose a persistent open requirement and repair level n while
retaining anchors of the original piece. -/
theorem impose (V : Window X) (n : ℕ) {U : Set X} (hu : IsOpen U) (h : p.Persists U)
    (hq : q.Refines p) : ∃ r : Piece W, r.Refines q ∧ r.carrier ⊆ U ∧
      ∀ x ∈ r.carrier, p.Anchor x ∧ p.GoodAt V n x := by
  obtain ⟨s, hs, ha⟩ := q.refine_to_anchors
  obtain ⟨a, hm, hU⟩ := h s (hs.trans hq)
  obtain ⟨s', hs', he⟩ := (ha a hm).2 _ hu hU
  obtain ⟨t, ht, hanc⟩ := s'.refine_to_anchors
  have hsp := hs'.trans hq
  obtain ⟨r, hr, hg⟩ := refine_level (ht.trans hsp) V n
  exact ⟨r, hr.trans (ht.trans hs'), (hr.trans ht).subset.trans he,
    fun x hx ↦ ⟨(hanc x (hr.subset hx)).mono hsp, hg x hx⟩⟩

end TopologyByExample.FirstCountableScott.Piece
