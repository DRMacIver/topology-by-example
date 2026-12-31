/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.CCC
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Tactic.TypeStar

/-!
# Points on uncountably many plays

The dense sets ensure that active labels are unbounded and the histories
at each active label are arbitrarily long. Directedness identifies their
initial segments. Any point common to all the replies at one label avoids
the closures of the initial regions at earlier active labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

open Cardinal

variable {O : Set X} {P : Plan O}

private def request (P : Plan O) (b : OmegaOne × ℕ) : Set (Cond P) :=
  {p | (∃ i ∈ p.s, b.1 < i) ∧ ∀ q ≥ p, b.1 ∈ q.s → b.1 ∈ p.s ∧ b.2 ≤ (p.l b.1).length}

private theorem request_ok (b : OmegaOne × ℕ) :
    IsUpperSet (request P b) ∧ IsCofinal (request P b) := by
  constructor
  · intro p q hpq hp
    obtain ⟨i, hi, hlt⟩ := hp.1
    refine ⟨⟨i, hpq.1 hi, hlt⟩, ?_⟩
    intro r hqr hi'
    obtain ⟨h, hlen⟩ := hp.2 r (hpq.trans hqr) hi'
    exact ⟨hpq.1 h, hlen.trans (hpq.2 _ h).length_le⟩
  · intro p
    obtain ⟨q, hq, i, hi, hlt⟩ := p.add b.1
    by_cases h : ∃ r ≥ q, b.1 ∈ r.s
    · obtain ⟨r, hr, hb⟩ := h
      obtain ⟨t, ht, hlen⟩ := r.grow b.2
      exact ⟨t, ⟨⟨i, ht.1 (hr.1 hi), hlt⟩, fun _ _ _ ↦ ⟨ht.1 hb, hlen _ (ht.1 hb)⟩⟩,
        (hq.trans hr).trans ht⟩
    · exact ⟨q, ⟨⟨i, hi, hlt⟩, fun r hr hb ↦ (h ⟨r, hr, hb⟩).elim⟩, hq⟩

private theorem take_eq {l m : List ℕ} {n : ℕ} (h : l <+: m) (hn : n ≤ l.length) :
    l.take n = m.take n := by
  obtain ⟨s, rfl⟩ := h
  exact (List.take_append_of_le_length hn).symm

private theorem common_point {G : Set (Cond P)} (hg : DirectedOn (· ≤ ·) G)
    {i : OmegaOne} (h : ∀ n : ℕ, ∃ p ∈ G, i ∈ p.s ∧ n ≤ (p.l i).length) :
    ∃ x, ∀ p ∈ G, i ∈ p.s → x ∈ p.reply i := by
  choose p hp hi hn using h
  let f (n : ℕ) := ((p n).l i).take n
  have hmono (m n : ℕ) (hmn : m ≤ n) : f m <+: f n := by
    obtain ⟨q, _, hq, hq'⟩ := hg _ (hp m) _ (hp n)
    unfold f
    rw [take_eq (hq.2 i (hi m)) (hn m), take_eq (hq'.2 i (hi n)) (hn n)]
    exact List.take_prefix_take_left hmn
  obtain ⟨x, hx⟩ := (P.c i).tree.wins f hmono
    (by intro n; simp [f, hn n])
  refine ⟨x, ?_⟩
  intro q hq hiq
  let n := (q.l i).length
  obtain ⟨r, _, hpr, hqr⟩ := hg _ (hp n) _ hq
  have he : q.l i = f n := (List.prefix_iff_eq_take.mp (hqr.2 i hiq)).trans
    (take_eq (hpr.2 i (hi n)) (hn n)).symm
  unfold Cond.reply
  rw [he]
  exact hx n

/-- Simultaneous plays give points avoiding the earlier closed regions. -/
theorem branches [CountableSpread X] (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    (P : Plan O) : ∃ S : Set OmegaOne, (∀ a, ∃ i ∈ S, a < i) ∧
      ∀ i ∈ S, ∃ x ∈ (P.c i).tree.box [], ∀ j ∈ S, j < i →
        x ∉ closure ((P.c j).tree.box []) := by
  have hc : #(range (request P)) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_nat,
      mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero]
  obtain ⟨G, ⟨_, hg, _⟩, hd⟩ := hma (Cond P) (ccc hma P) (range (request P))
    (by rintro _ ⟨b, rfl⟩; exact request_ok b) hc
  let S := {i | ∃ p ∈ G, i ∈ p.s}
  refine ⟨S, ?_, ?_⟩
  · intro a
    obtain ⟨p, hp, ⟨i, hi, hlt⟩, _⟩ := hd _ (mem_range_self (f := request P) (a, 0))
    exact ⟨i, ⟨p, hp, hi⟩, hlt⟩
  intro i hi
  obtain ⟨p, hp, hip⟩ := hi
  have h (n : ℕ) : ∃ q ∈ G, i ∈ q.s ∧ n ≤ (q.l i).length := by
    obtain ⟨q, hq, _, hq'⟩ := hd _ (mem_range_self (f := request P) (i, n))
    obtain ⟨r, _, hpr, hqr⟩ := hg _ hp _ hq
    exact ⟨q, hq, hq' r hqr (hpr.1 hip)⟩
  obtain ⟨x, hx⟩ := common_point hg h
  refine ⟨x, (P.c i).tree.shrink List.nil_prefix (hx p hp hip), ?_⟩
  rintro j ⟨q, hq, hjq⟩ hji hcl
  obtain ⟨r, hr, hpr, hqr⟩ := hg _ hp _ hq
  have hx' := r.safe i (hpr.1 hip) j (hqr.1 hjq) hji (hx r hr (hpr.1 hip))
  obtain ⟨_, hy, hy'⟩ := mem_closure_iff.mp hcl _ (P.c j).isOpen hx'
  exact disjoint_left.mp (P.c j).disj hy' hy

end TopologyByExample.ChoquetSpread
