/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.LeafBundle025

/-!
# Disjoint subbands in a T₁ cut-point space

Orient cuts away from a fixed root. A band between two cuts
either contains a whole branch, or can be subdivided by further
cuts separating the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CutPointSpace

open ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X] [T1Space X] {r : X}

private structure Cut (r : X) where
  pt : X
  s : Split r pt

namespace Cut

private def beyond (p : Cut r) : Set X := p.s.nearᶜ

private def band (p q : Cut r) : Set X := p.beyond ∩ q.s.farᶜ

private theorem exists_cut {x : X} (hx : x ≠ r) : ∃ p : Cut r, p.pt = x := by
  obtain ⟨s⟩ := split_exists hx
  exact ⟨⟨x, s⟩, rfl⟩

private theorem choose_far (p : Cut r) : ∃ q : Cut r, q.pt ∈ p.s.far := by
  obtain ⟨x, hx⟩ := p.s.other
  have h : x ≠ r := fun e ↦ disjoint_left.mp p.s.disjoint p.s.root (e ▸ hx)
  obtain ⟨q, rfl⟩ := exists_cut h
  exact ⟨q, hx⟩

omit [T1Space X] in
private theorem inside {p q : Cut r} (h : q.pt ∈ p.s.far) : q.beyond ⊆ p.s.far := by
  obtain ⟨hs, hn⟩ := p.s.nested q.s h
  exact fun _ hx ↦ by_contra fun he ↦ hn ((p.s.only (hs hx) he) ▸ hx)

omit [CutPointSpace X] [T1Space X] in
private theorem outer (p : Cut r) : p.s.far ⊆ p.beyond :=
  fun _ hx hn ↦ disjoint_left.mp p.s.disjoint hn hx

omit [T1Space X] in
private theorem between {p q : Cut r} (h : q.pt ∈ p.s.far) :
    (p.s.far ∩ q.s.near).Nonempty := by
  have hs : univ ⊆ p.s.far ∪ q.s.near := fun _ _ ↦
    or_iff_not_imp_right.mpr fun hn ↦ inside h hn
  obtain ⟨x, -, hx⟩ := isPreconnected_univ _ _ p.s.far_open q.s.near_open hs
    ⟨_, trivial, h⟩ ⟨r, trivial, q.s.root⟩
  exact ⟨x, hx⟩

private theorem intermediate {p q : Cut r} (h : q.pt ∈ p.s.far) :
    ∃ c : Cut r, c.pt ∈ p.s.far ∩ q.s.near := by
  obtain ⟨x, hx, hy⟩ := between h
  have he : x ≠ r := fun e ↦ disjoint_left.mp p.s.disjoint p.s.root (e ▸ hx)
  obtain ⟨c, rfl⟩ := exists_cut he
  exact ⟨c, hx, hy⟩

omit [T1Space X] in
private theorem apart {p q : Cut r} (hp : p.pt ∈ q.s.near) (hq : q.pt ∉ p.s.far) :
    p.beyond ⊆ q.s.near := by
  obtain ⟨a, ha⟩ := p.s.other
  let b : Split a p.pt :=
    ⟨p.s.far, p.s.near, p.s.far_open, p.s.near_open, p.s.disjoint.symm,
      union_comm _ _ ▸ p.s.cover, p.s.far_omit, p.s.near_omit, ha, r, p.s.root⟩
  have hne : q.pt ∈ p.s.near := by
    by_contra hm
    have e : q.pt = p.pt := p.s.only hm hq
    rw [← e] at hp
    exact q.s.near_omit hp
  exact b.near_connected.subset_left_of_subset_union q.s.near_open q.s.far_open q.s.disjoint
    (fun _ hx ↦ q.s.cover fun h ↦ hx ((show _ = q.pt from h).symm ▸ hne))
    ⟨p.pt, p.s.near_omit, hp⟩

omit [T1Space X] in
private theorem nested {p q : Cut r} (h : q.pt ∈ p.s.far) : q.beyond ⊆ p.beyond :=
  (inside h).trans p.outer

omit [T1Space X] in
private theorem trans {p q c : Cut r} (h : q.pt ∈ p.s.far) (hc : c.pt ∈ q.s.far) :
    c.pt ∈ p.s.far := inside h (q.outer hc)

omit [T1Space X] in
private theorem separate {p c d q : Cut r} (h : d.pt ∈ c.s.far) :
    Disjoint (p.band c) (d.band q) :=
  disjoint_left.mpr fun _ hx hy ↦ hx.2 (inside h hy.1)

private def family (r : X) : Set (Set X) :=
  {F | ∃ p q : Cut r, q.pt ∈ p.s.far ∧ p.band q = F}

private theorem fork {p q : Cut r} (h : q.pt ∈ p.s.far) :
    ∃ A ∈ family r, ∃ B ∈ family r, A ⊆ p.band q ∧ B ⊆ p.band q ∧ Disjoint A B := by
  by_cases hb : ∀ c : Cut r, c.pt ∈ p.s.far ∩ q.s.near → q.pt ∈ c.s.far
  · obtain ⟨c, hc⟩ := intermediate h
    obtain ⟨d, hd⟩ := intermediate (hb c hc)
    have hdq := hb d ⟨trans hc.1 hd.1, hd.2⟩
    exact ⟨_, ⟨p, c, hc.1, rfl⟩, _, ⟨d, q, hdq, rfl⟩,
      fun _ hx ↦ ⟨hx.1, fun hy ↦ hx.2 (inside (hb c hc) (q.outer hy))⟩,
      fun _ hx ↦ ⟨nested (trans hc.1 hd.1) hx.1, hx.2⟩, separate hd.1⟩
  push Not at hb
  obtain ⟨c, hc, hnc⟩ := hb
  have hsub : c.beyond ⊆ p.band q := fun _ hx ↦
    ⟨nested hc.1 hx, disjoint_left.mp q.s.disjoint (apart hc.2 hnc hx)⟩
  obtain ⟨d, hd⟩ := c.choose_far
  obtain ⟨e, he⟩ := d.choose_far
  obtain ⟨f, hf⟩ := e.choose_far
  exact ⟨_, ⟨c, d, hd, rfl⟩, _, ⟨e, f, hf, rfl⟩, fun _ hx ↦ hsub hx.1,
    fun _ hx ↦ hsub (nested (trans hd he) hx.1), separate he⟩

end Cut

/-- A T₁ cut-point space has a family of closed sets with nonempty
interiors, each containing two disjoint members of the family. -/
theorem closed_bands :
    ∃ F : Set (Set X), F.Nonempty ∧ ∀ A ∈ F, IsClosed A ∧ (interior A).Nonempty ∧
      ∃ B ∈ F, ∃ C ∈ F, B ⊆ A ∧ C ⊆ A ∧ Disjoint B C := by
  obtain ⟨r⟩ := (inferInstance : Nonempty X)
  have hn : ({r}ᶜ : Set X).Nonempty := by
    by_contra! h
    exact cut r (h.symm ▸ isPreconnected_empty)
  obtain ⟨x, hx⟩ := hn
  obtain ⟨p, -⟩ := Cut.exists_cut (show x ≠ r from hx)
  obtain ⟨q, hq⟩ := p.choose_far
  refine ⟨Cut.family r, ⟨_, p, q, hq, rfl⟩, ?_⟩
  rintro _ ⟨a, b, h, rfl⟩
  refine ⟨a.s.near_open.isClosed_compl.inter b.s.far_open.isClosed_compl, ?_, Cut.fork h⟩
  have hsub : a.s.far ∩ b.s.near ⊆ a.band b := fun _ hy ↦
    ⟨a.outer hy.1, disjoint_left.mp b.s.disjoint hy.2⟩
  exact (Cut.between h).mono (interior_maximal hsub (a.s.far_open.inter b.s.near_open))

end TopologyByExample.CutPointSpace
