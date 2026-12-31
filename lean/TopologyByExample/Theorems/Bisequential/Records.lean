/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Concat

/-!
# Recording finite patterns from sets of conditions

The rule attached to a set of conditions records, for each finite
pattern, one end extension realizing that pattern whenever one exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

open OrdinalCopies

namespace Setup

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

open Code

/-- Realize a pattern on newly added supports. Each indexed column
must meet the complements of the first few members of every new cover. -/
def realizes (p : D.Chain) (e d : ℕ) (w : Pattern X) (r : D.Chain) : Prop :=
  p.endExt r ∧ ∀ L ∈ r.val, L ∉ p.val → ∀ c < e, ∀ n < d,
    (column w c ∩ (L.U n)ᶜ).Nonempty

/-- The acceptance test for a finite pattern. -/
def accepts (E : Set D.Chain) (p : D.Chain) (e d : ℕ) (w : Pattern X) : Prop :=
  ∃ r ∈ E, realizes p e d w r

/-- The codes for a witness, if one exists. -/
def witness (E : Set D.Chain) (p : D.Chain) (e d : ℕ) (w : Pattern X) : Set (Code X) :=
  open Classical in
  if h : accepts E p e d w then h.choose.atoms else ∅

theorem count_witness (E : Set D.Chain) (p : D.Chain) (e d : ℕ) (w : Pattern X) :
    (witness E p e d w).Countable := by
  unfold witness
  split
  · exact (Chain.finite_atoms _).countable
  · exact countable_empty

/-- The extra closure rule for a move in the properness game. -/
def records (E : Set D.Chain) (s : Set (Code X)) : Set (Code X) :=
  ⋃ p ∈ {p : D.Chain | p.atoms ⊆ s}, ⋃ t : ℕ × ℕ, insert (rule (accepts E p t.1 t.2))
    (⋃ w ∈ {w | Within w (pt ⁻¹' s)}, witness E p t.1 t.2 w)

/-- Rules closing a support under all witnesses at its recorded patterns. -/
def rules (D : Setup X) : Rules (Set D.Chain) (Code X) where
  base := D.steps
  extra := records
  base_count _ h := D.count_steps h.countable
  extra_count _ _ h := (Chain.count_chains h.countable).biUnion fun _ _ ↦
    countable_iUnion fun _ ↦ ((count_patterns (h.countable.preimage
      (show Function.Injective (@pt X) from fun _ _ ↦ pt.inj))).biUnion
        fun _ _ ↦ count_witness _ _ _ _ _).insert _

/-- The support records the responses to a move. -/
def Records (M : D.Support) (E : Set D.Chain) : Prop :=
  ∀ s ⊆ M.val, s.Finite → records E s ⊆ M.val

variable {E : Set D.Chain} {M : D.Support} {p : D.Chain} {e d : ℕ}

theorem Records.rule_mem (hm : Records M E) (hp : p.atoms ⊆ M.val) :
    rule (accepts E p e d) ∈ M.val :=
  hm _ hp p.finite_atoms (mem_iUnion₂.mpr ⟨p, Subset.rfl,
    mem_iUnion.mpr ⟨(e, d), mem_insert _ _⟩⟩)

theorem Records.realization (hm : Records M E) (hp : p.atoms ⊆ M.val)
    {w : Pattern X} (hw : Within w M.pts) (ha : accepts E p e d w) :
    ∃ r ∈ E, realizes p e d w r ∧ r.atoms ⊆ M.val := by
  let s : Set (Code X) := p.atoms ∪ ((fun a ↦ pt a.2) '' (w : Set (ℕ × X)))
  have hs : s ⊆ M.val := union_subset hp (image_subset_iff.mpr hw)
  have hf : s.Finite := p.finite_atoms.union (w.finite_toSet.image _)
  have hsub : Within w (pt ⁻¹' s) := fun a h ↦ Or.inr ⟨a, h, rfl⟩
  have h : witness E p e d w ⊆ M.val := by
    refine Subset.trans ?_ (hm s hs hf)
    intro x hx
    exact mem_iUnion₂.mpr ⟨p, subset_union_left, mem_iUnion.mpr ⟨(e, d),
      mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨w, hsub, hx⟩)⟩⟩
  rw [witness, dite_eq_left ha] at h
  exact ⟨ha.choose, ha.choose_spec.1, ha.choose_spec.2, h⟩

end Setup

end TopologyByExample.Bisequential
