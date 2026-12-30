/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionTriangle
public import Mathlib.Topology.UrysohnsLemma

/-!
# Distinguishing two triangles by countably many real functions

A test for each edge gives six test points per triangle. For each pair
of such lists realised in open sets with disjoint closures, choose one
function separating the closures. If the function agreed at corresponding
vertices, both zero and one would occur on every edge of a triangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X : Type*} [TopologicalSpace X] {D : Set X} {m : Operator X}
  {U : Set X} {a b c : X}

private abbrev ListOfTests (D : Set X) := (D × D) × (D × D) × (D × D)

private def Reached (m : Operator X) (U : Set X) (p : D × D) : Prop :=
  ∃ r s, Edge m U r s ∧ p.1.val ∈ m.act r U ∧ p.2.val ∈ m.act s U

private def ReachedAll (m : Operator X) (U : Set X) (k : ListOfTests D) : Prop :=
  Reached m U k.1 ∧ Reached m U k.2.1 ∧ Reached m U k.2.2

private def Matches (m : Operator X) (k : ListOfTests D) (a b c : X) : Prop :=
  Tests m a b k.1.1 k.1.2 ∧ Tests m a c k.2.1.1 k.2.1.2 ∧ Tests m b c k.2.2.1 k.2.2.2

private theorem edge_tests [T2Space X] (h : Edge m U a b)
    (ha : a ∈ closure D) (hb : b ∈ closure D) :
    ∃ p : D × D, Reached m U p ∧ Tests m a b p.1 p.2 := by
  obtain ⟨P, Q, hpo, hqo, hp, hq, hd⟩ := t2_separation h.ne
  obtain ⟨hoa, hma⟩ := m.tend _ _ hpo hp
  obtain ⟨hoq, hq'⟩ := m.tend _ _ hqo hq
  obtain ⟨hob, hmb⟩ := m.tend _ _ hoq hq'
  obtain ⟨hoc, hmc⟩ := m.tend _ _ h.isOpen h.start
  obtain ⟨hod, hmd⟩ := m.tend _ _ h.isOpen h.finish
  obtain ⟨u, ⟨hua, huc⟩, hu⟩ := mem_closure_iff.mp ha _
    (hoa.inter hoc) ⟨hma, hmc⟩
  obtain ⟨v, ⟨hvb, hvd⟩, hv⟩ := mem_closure_iff.mp hb _
    (hob.inter hod) ⟨hmb, hmd⟩
  exact ⟨(⟨u, hu⟩, ⟨v, hv⟩), ⟨a, b, h, huc, hvd⟩, P, Q, hpo, hp, hqo, hq, hd, hua, hvb⟩

private theorem triangle_tests [T2Space X] (h : Triangle m U a b c)
    (ha : a ∈ closure D) (hb : b ∈ closure D) (hc : c ∈ closure D) :
    ∃ k : ListOfTests D, ReachedAll m U k ∧ Matches m k a b c := by
  obtain ⟨p, hp, hp'⟩ := edge_tests h.1 ha hb
  obtain ⟨q, hq, hq'⟩ := edge_tests h.2.1 ha hc
  obtain ⟨r, hr, hr'⟩ := edge_tests h.2.2 hb hc
  exact ⟨(p, q, r), ⟨hp, hq, hr⟩, hp', hq', hr'⟩

private theorem colour_edge {p : D × D} (h : Reached m U p) (ht : Tests m a b p.1 p.2)
    {g : C(X, ℝ)} {r : ℝ} (hg : ∀ x ∈ U, g x = r) : g a = r ∨ g b = r := by
  obtain ⟨x, y, he, hx, hy⟩ := h
  exact (ht.hit he.isOpen he.start he.finish he.hit hx hy).imp (hg a) (hg b)

private def OnEveryEdge (r a b c : ℝ) : Prop :=
  (a = r ∨ b = r) ∧ (a = r ∨ c = r) ∧ (b = r ∨ c = r)

private theorem colours {k : ListOfTests D} (h : ReachedAll m U k) (ht : Matches m k a b c)
    {g : C(X, ℝ)} {r : ℝ} (hg : ∀ x ∈ U, g x = r) :
    OnEveryEdge r (g a) (g b) (g c) :=
  ⟨colour_edge h.1 ht.1 hg, colour_edge h.2.1 ht.2.1 hg, colour_edge h.2.2 ht.2.2 hg⟩

private theorem impossible {a b c : ℝ} (h₀ : OnEveryEdge 0 a b c)
    (h₁ : OnEveryEdge 1 a b c) : False := by
  by_cases h : a = 0
  · have hn : a ≠ 1 := h ▸ zero_ne_one
    have hb := h₁.1.resolve_left hn
    have hc := h₁.2.1.resolve_left hn
    simpa [hb, hc] using h₀.2.2
  · have hb := h₀.1.resolve_left h
    have hc := h₀.2.1.resolve_left h
    simpa [hb, hc] using h₁.2.2

/-- Countably many functions separate at least one pair of corresponding
vertices of any two triangles in open sets with disjoint closures. -/
theorem distinguish_triangles [T4Space X] (m : Operator X) (hd : D.Countable) :
    ∃ F : Set C(X, ℝ), F.Countable ∧
      ∀ a ∈ closure D, ∀ b ∈ closure D, ∀ c ∈ closure D,
      ∀ x ∈ closure D, ∀ y ∈ closure D, ∀ z ∈ closure D,
      ∀ U V, Triangle m U a b c → Triangle m V x y z → Disjoint (closure U) (closure V) →
      ∃ g ∈ F, g a ≠ g x ∨ g b ≠ g y ∨ g c ≠ g z := by
  have := hd.to_subtype
  let S := {p : ListOfTests D × ListOfTests D |
    ∃ U V, ReachedAll m U p.1 ∧ ReachedAll m V p.2 ∧ Disjoint (closure U) (closure V)}
  choose U V hu hv hdis using fun p : S ↦ p.property
  choose g h₀ h₁ _ using fun p ↦ exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure (hdis p)
  refine ⟨range g, countable_range _, ?_⟩
  intro a ha b hb c hc x hx y hy z hz A B hA hB hAB
  obtain ⟨k, hk, hk'⟩ := triangle_tests hA ha hb hc
  obtain ⟨l, hl, hl'⟩ := triangle_tests hB hx hy hz
  let p : S := ⟨(k, l), A, B, hk, hl, hAB⟩
  have hzero := colours (hu p) hk'
    (g := g p) (r := 0) (fun _ h ↦ h₀ p (subset_closure h))
  have hone := colours (hv p) hl'
    (g := g p) (r := 1) (fun _ h ↦ h₁ p (subset_closure h))
  refine ⟨g p, mem_range_self _, ?_⟩
  by_contra! h
  rw [h.1, h.2.1, h.2.2] at hzero
  exact impossible hzero hone

end TopologyByExample.MonotoneContraction
