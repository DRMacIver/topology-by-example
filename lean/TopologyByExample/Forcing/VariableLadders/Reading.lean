/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Many

/-!
# Positive and negative decisions of old labellings

The labelling of a subset of an old small set can be taken to use
only strips below a single coordinate. Decisions made in the generic
filter agree with the subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

/-- A positive decision at x. -/
def Accept (F x p : ZFSet.{u}) : Prop := ∃ t ∈ apply F x, t ⊆ p

/-- A negative decision at x. -/
def Reject (F x p : ZFSet.{u}) : Prop := ∀ t ∈ apply F x, ¬ IsFunction (p ∪ t)

variable {M : CTM.{u}} {D : Edges.{u}} {B X Y F a b p q x U : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Accept.mono (h : Accept F x p) (hs : p ⊆ q) : Accept F x q :=
  let ⟨t, ht, htp⟩ := h
  ⟨t, ht, fun _ hu ↦ hs (htp hu)⟩

theorem Reject.mono (h : Reject F x p) (hs : p ⊆ q) : Reject F x q :=
  fun t ht hf ↦ h t ht (sub_function hf
    (union_inside (fun _ hx ↦ left_union _ _ (hs hx)) (right_union _ _)))

/-- A table for membership in Y, correct on X. -/
structure Reading (h : Run M D B) (G : Set ZFSet.{u}) (a X Y F : ZFSet.{u}) : Prop
    extends D.Labels M.carrier B X a F where
  /-- Only strips strictly before a have been used. -/
  index : a ∈ aleph2In M.carrier
  /-- A true entry is one with a label in G. -/
  reads : ∀ x ∈ X, x ∈ Y ↔ ∃ t ∈ apply F x, t ∈ G

variable {h : Run M D B}

theorem Reading.larger (hr : Reading h G a X Y F) (hb : b ∈ aleph2In M.carrier) (ha : a ⊆ b) :
    Reading h G b X Y F :=
  ⟨⟨hr.mem, fun _ hx _ ht ↦ (hr.legal _ hx _ ht).larger ha, hr.support⟩, hb, hr.reads⟩

theorem Reading.positive (hr : Reading h G a X Y F) (hG : IsGeneric h.order G)
    (hx : x ∈ X) (hp : p ∈ G) (hy : Accept F x p) : x ∈ Y := by
  obtain ⟨t, ht, hs⟩ := hy
  have hl := (hr.legal _ hx _ ht).larger (isOrdinal_aleph2In.subset_of_mem hr.index)
  have hm := h.legal.mpr hl
  exact (hr.reads _ hx).mpr ⟨t, ht, hG.upward hp hm (h.le.mpr ⟨hG.subset hp, hm, hs⟩)⟩

theorem Reading.negative (hr : Reading h G a X Y F) (hG : IsGeneric h.order G)
    (hx : x ∈ X) (hp : p ∈ G) (hy : Reject F x p) : x ∉ Y := by
  intro hn
  obtain ⟨t, ht, hg⟩ := (hr.reads _ hx).mp hn
  exact hy t ht (h.generic_fn hG hp hg)

theorem Reading.decide (hr : Reading h G a X Y F) (hx : x ∈ X) (hp : p ∈ h.order.P) :
    ∃ q ∈ h.order.P, p ⊆ q ∧ (Accept F x q ∨ Reject F x q) := by
  by_cases ho : Reject F x p
  · exact ⟨p, hp, fun _ hm ↦ hm, .inr ho⟩
  unfold Reject at ho
  push Not at ho
  obtain ⟨t, ht, ht'⟩ := ho
  have hl := (hr.legal _ hx _ ht).larger (isOrdinal_aleph2In.subset_of_mem hr.index)
  exact ⟨_, h.legal.mpr ((h.legal.mp hp).union hl ht'), left_union _ _,
    .inl ⟨_, ht, right_union _ _⟩⟩

theorem Reading.decisions (hr : Reading h G a X Y F) (hG : IsGeneric h.order G)
    (hu : U ∈ M.carrier) (hc : IsCountableIn M.carrier U) (hs : U ⊆ X) :
    ∃ p ∈ G, ∀ x ∈ U, Accept F x p ∨ Reject F x p := by
  have hf := hr.mem
  apply h.many hG hu hc (by unfold Accept Reject; zfdef [Edges.def_fn])
    (fun _ _ _ _ h ↦ Or.imp (fun a ↦ a.mono h) (fun a ↦ a.mono h))
  exact fun _ hx _ hp ↦ hr.decide (hs hx) hp

theorem Reading.prefix (hr : Reading h G a X Y F) (hx : x ∈ X) (hp : IsFunction p)
    (hy : Accept F x p ∨ Reject F x p) :
    Accept F x (part M.carrier p a) ∨ Reject F x (part M.carrier p a) := by
  rcases hy with ⟨t, ht, hs⟩ | hn
  · exact .inl ⟨t, ht, section_sub (hr.legal _ hx _ ht).sub hs⟩
  · exact .inr fun t ht h ↦ hn _ ht (compat_part hp (hr.legal _ hx _ ht).sub h)

theorem Run.reading (h : Run M D B) (hG : IsGeneric h.order G) (hX : X ∈ M.carrier)
    (hs : SmallIn M.carrier X) (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ a F, Reading h G a X Y F := by
  obtain ⟨a, ha, F, hf, hr⟩ := h.valid.labels h.book.mem h.ch hG hX hs hY
  exact ⟨a, F, hf, ha, hr⟩

end TopologyByExample.Forcing.VariableLadders
