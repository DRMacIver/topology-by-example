/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.TwoSidedGapConstruction

/-!
# Coding a capturing Hausdorff gap by two sequences of functions

Use the points at height one in ℕ × ℕ for the two sides of the gap.
Every point below them lies in every lower set. Every point above them
lies in every upper set. This preserves strict growth, tightness, and
the absence of an interpolating subset of the plane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal
open TopologyByExample.OpenProblems.Opit1SetTheoretic

namespace TopologyByExample.OpenProblems.Resolved.TightGap

private def row (n : ℕ) : ℕ × ℕ := (n, 1)

private theorem injective_row : Function.Injective row :=
  fun _ _ h ↦ congrArg Prod.fst h

/-- When the tower number is ℵ₁, the tightness conditions of TBE-OP-2560 can
be realized with no set almost separating the lower and upper regions. -/
public theorem exists_inseparable (ht : towerNumber = ℵ₁) :
    ∃ f g : OmegaOne → ℕ → ℕ,
      (∀ α β, α < β →
        ({p : ℕ × ℕ | p.2 ≤ f α p.1 ∧ f β p.1 < p.2}.Finite ∧
         {p : ℕ × ℕ | p.2 ≤ f β p.1 ∧ f α p.1 < p.2}.Infinite) ∧
        ({p : ℕ × ℕ | g α p.1 ≤ p.2 ∧ p.2 < g β p.1}.Finite ∧
         {p : ℕ × ℕ | g β p.1 ≤ p.2 ∧ p.2 < g α p.1}.Infinite)) ∧
      (∀ α β, {p : ℕ × ℕ | p.2 ≤ f α p.1 ∧ g β p.1 ≤ p.2}.Finite) ∧
      (∀ D : Set (ℕ × ℕ), D.Infinite →
        (∀ α, {p ∈ D | p.2 ≤ f α p.1}.Finite) →
        ∃ β, {p ∈ D | g β p.1 ≤ p.2}.Infinite) ∧
      ∀ L : Set (ℕ × ℕ), ¬∀ α,
        {p : ℕ × ℕ | p.2 ≤ f α p.1 ∧ p ∉ L}.Finite ∧
        {p ∈ L | g α p.1 ≤ p.2}.Finite := by
  classical
  obtain ⟨G, hG⟩ := TwoSidedGap.exists_captures_iff.mpr ht
  let A := G.layer false
  let B := G.layer true
  let f (a : OmegaOne) (n : ℕ) : ℕ := if n ∈ A a then 1 else 0
  let g (a : OmegaOne) (n : ℕ) : ℕ := if n ∈ B a then 1 else 2
  have hr (n k : ℕ) (S : Set ℕ) : (n, k) ∈ row '' S ↔ n ∈ S ∧ k = 1 := by
    constructor
    · rintro ⟨m, hm, he⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact ⟨hm, rfl⟩
    rintro ⟨h, rfl⟩
    exact mem_image_of_mem row h
  have hf (a b) : {p : ℕ × ℕ | p.2 ≤ f a p.1 ∧ f b p.1 < p.2} =
      row '' (A a \ A b) := by
    ext ⟨n, k⟩
    simp only [mem_ofPred_eq, f, hr, mem_sdiff]
    split_ifs <;> grind
  have hg (a b) : {p : ℕ × ℕ | g a p.1 ≤ p.2 ∧ p.2 < g b p.1} =
      row '' (B a \ B b) := by
    ext ⟨n, k⟩
    simp only [mem_ofPred_eq, g, hr, mem_sdiff]
    split_ifs <;> grind
  refine ⟨f, g, fun a b hab ↦ ?_, fun a b ↦ ?_, fun D hd ha ↦ ?_, fun L hl ↦ ?_⟩
  · rw [hf, hf, hg, hg]
    exact ⟨⟨(G.mono false hab.le).image _, (G.strict false hab).image injective_row.injOn⟩,
      (G.mono true hab.le).image _, (G.strict true hab).image injective_row.injOn⟩
  · refine ((G.cross (s := false) (t := true) (by decide) a b).image row).subset ?_
    rintro ⟨n, k⟩ ⟨h₁, h₂⟩
    simp only [f, g] at h₁ h₂
    split_ifs at h₁ h₂ with h₁' h₂' <;> try omega
    exact ⟨n, ⟨h₁', h₂'⟩, Prod.ext rfl (by change 1 = k; omega)⟩
  · by_contra hn
    have hb (b) : {p ∈ D | g b p.1 ≤ p.2}.Finite :=
      not_infinite.mp fun hi ↦ hn ⟨b, hi⟩
    have hrow : (row ⁻¹' D).Infinite := by
      intro hc
      apply hd
      refine (((ha ⊥).union (hb ⊥)).union (hc.image row)).subset ?_
      rintro ⟨n, k⟩ h
      rcases lt_trichotomy k 1 with hlt | rfl | hgt
      · exact .inl (.inl ⟨h, by change k ≤ f ⊥ n; omega⟩)
      · exact .inr ⟨n, h, rfl⟩
      · exact .inl (.inr ⟨h, by change g ⊥ n ≤ k; unfold g; split <;> omega⟩)
    obtain ⟨s, a, hi⟩ := hG _ hrow
    cases s
    · apply hi
      refine ((ha a).preimage injective_row.injOn).subset fun n h ↦ ⟨h.1, ?_⟩
      exact le_of_eq (ite_eq_left (show n ∈ A a from h.2.1)).symm
    · apply hi
      refine ((hb a).preimage injective_row.injOn).subset fun n h ↦ ⟨h.1, ?_⟩
      exact le_of_eq (ite_eq_left (show n ∈ B a from h.2.1))
  · apply G.gap (row ⁻¹' L)
    intro a
    constructor
    · refine (((hl a).1.preimage injective_row.injOn).subset fun n h ↦ ⟨?_, h.2⟩)
      exact le_of_eq (ite_eq_left (show n ∈ A a from h.1)).symm
    refine (((hl a).2.preimage injective_row.injOn).subset fun n h ↦ ⟨h.1, ?_⟩)
    exact le_of_eq (ite_eq_left (show n ∈ B a from h.2))

/-- The bound 𝔱 ≤ 𝔟 gives the hypothesis needed for TBE-OP-2560. -/
public theorem nyikos : NyikosBoundingAlephOneImpliesTightGapNatNat := by
  intro hb
  obtain ⟨f, g, h, hc, ht, -⟩ := exists_inseparable
    ((CardinalCharacteristics.towerNumber_le_boundingNumber.trans_eq hb).antisymm
      aleph_one_le_towerNumber)
  exact ⟨f, g, h, hc, ht⟩

end TopologyByExample.OpenProblems.Resolved.TightGap
