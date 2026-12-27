/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Pattern

/-!
# Recursive systems of path decompositions

Each state admits a full decomposition through any of its points.
Every allowed pattern may be dominated by one realizable in each state.
Domination between two supplies of patterns then suffices to embed any
state of the first system into any state of the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

open BetterQuasiOrder

variable {T : Type} [PartialOrder T]

namespace Realization

variable {A B : Set T} {S U : Set (Set T)} {w v : Pattern T}

/-- A full source decomposition and a matching target realization determine
a legitimate step in the coinductive comparison. -/
theorem split (d : Realization A S w) (f : Realization B U v) (h : Matches w v)
    {a} (ha : d.Through a) (code : T → ℕ) (hc : Injective code)
    (hm : ∀ x ∈ A, code a ≤ code x) :
    Nonempty (Split (fun X Y ↦ X ∈ S ∧ Y ∈ U) code A B) := by
  obtain ⟨e, he, hl⟩ := h
  obtain ⟨hcov, k, hak, hk⟩ := ha
  choose p hp using fun x : A ↦ hcov _ x.property
  refine ⟨⟨w.carrier, d.piece, f.piece ∘ e, p, hp, (fun i ↦ f.sub (e i)), ?_, ?_⟩⟩
  · intro i j hij x hx y hy u hu t ht
    rcases hij.lt_or_gt with hlt | hgt
    · exact (d.cross hlt _ hx _ hy).1.trans
        ((hl i).node_iff.trans (f.cross (he hlt) _ hu _ ht).1.symm)
    · exact iff_of_false (d.cross hgt _ hy _ hx).2 (f.cross (he hgt) _ ht _ hu).2
  · intro i
    have hmatch := hl i
    generalize hi : w.label i = q at hmatch
    generalize hj : v.label (e i) = q' at hmatch
    cases hmatch with
    | node =>
      exact .inl (.of_small (d.node i hi).1 (f.node _ hj).2)
    | side h =>
      left
      rw [comp_apply, d.side _ _ hi, f.side _ _ hj]
      exact h
    | recur =>
      refine .inr ⟨⟨d.recur _ hi, f.recur _ hj⟩, fun x hx ↦
        ⟨a, d.sub _ hak, (hm x (d.sub _ hx)).lt_of_ne ?_⟩⟩
      intro heq
      obtain rfl := hc heq
      obtain rfl := d.unique hak hx
      rw [hi] at hk
      contradiction

end Realization

/-- A recursive description by a supply of generated path patterns. -/
structure Recipe (A : Set T) where
  /-- States where recursion may continue. -/
  states : Set (Set T)
  /-- The tree to be described is the initial state. -/
  root : A ∈ states
  /-- Supply of patterns. -/
  pool : Set (Pattern T)
  /-- Every pattern has a well-founded construction as a word. -/
  generated : ∀ w ∈ pool, Word.Generated Letter.Below w
  /-- The initial tree realizes every pattern exactly. -/
  start : ∀ w ∈ pool, Nonempty (Realization A states w)
  /-- Every allowed pattern is dominated by one realizable in each state. -/
  realize : ∀ X ∈ states, ∀ w ∈ pool, ∃ v, Matches w v ∧ Nonempty (Realization X states v)
  /-- Each point of each state lies on the spine of some full decomposition. -/
  split : ∀ X ∈ states, ∀ x ∈ X, ∃ w ∈ pool, ∃ d : Realization X states w, d.Through x

namespace Recipe

variable {A B : Set T}

/-- The explicitly named side trees in a recipe. -/
def children (d : Recipe A) : Set (Set T) :=
  {X | ∃ w ∈ d.pool, ∃ i, w.label i = .side X}

/-- Every child is a subset of the tree being described. -/
theorem subset (d : Recipe A) {X} (hx : X ∈ d.children) : X ⊆ A := by
  obtain ⟨w, hw, i, hi⟩ := hx
  obtain ⟨r⟩ := d.start _ hw
  rw [← r.side _ _ hi]
  exact r.sub _

/-- Embed one recursively described tree into another by dominating
their sets of patterns. -/
theorem embeds [Countable T] (d : Recipe A) (f : Recipe B)
    (h : Dominates Matches d.pool f.pool) : Embeds A B := by
  refine Embeds.of_split (fun X Y ↦ X ∈ d.states ∧ Y ∈ f.states) ?_ ⟨d.root, f.root⟩
  intro X Y hxy code hc x hx hm
  obtain ⟨w, hw, r, hr⟩ := d.split _ hxy.1 _ hx
  obtain ⟨v, hv, he⟩ := h _ hw
  obtain ⟨_, hl, ⟨s⟩⟩ := f.realize _ hxy.2 _ hv
  exact r.split s (he.trans hl fun _ _ _ h g ↦ h.trans g) hr code hc hm

end Recipe

/-- A construction step uses the explicitly named side trees of one recipe. -/
def Rule (A : Set T) (C : Set (Set T)) : Prop := ∃ d : Recipe A, C = d.children

/-- Trees given by recipes whose dependencies on explicit side trees are
well founded. -/
abbrev Generated (A : Set T) := Built Rule A

end TopologyByExample.TreeEmbedding
