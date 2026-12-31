/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Chains

/-!
# Initial segments and end extensions of support chains

When adjoining a chain above a given one, there are no new
requirements from old compact sets. Inserting supports lower down
requires the indicated escape conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

namespace Setup.Chain

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

/-- Restrict the chain to the supports satisfying a predicate. -/
def restrict (p : D.Chain) (f : D.Support → Prop) : D.Chain where
  val := {M ∈ p.val | f M}
  finite := p.finite.subset fun _ h ↦ h.1
  uniq := p.uniq.mono fun _ h ↦ h.1
  nested M hm N hn h := p.nested M hm.1 N hn.1 h
  depth := p.depth

/-- Join chains separated by the coding relation. -/
def join (p r : D.Chain) (h : ∀ M ∈ p.val, ∀ N ∈ r.val, M.atoms ⊆ N.val) :
    D.Chain where
  val := p.val ∪ r.val
  finite := p.finite.union r.finite
  uniq := by
    rintro M (hm | hm) N (hn | hn) he
    · exact p.uniq hm hn he
    · exact ((M.lt_of_atoms (h M hm N hn)).ne he).elim
    · exact ((N.lt_of_atoms (h N hn M hm)).ne he.symm).elim
    · exact r.uniq hm hn he
  nested := by
    rintro M (hm | hm) N (hn | hn) hl
    · exact p.nested M hm N hn hl
    · exact h M hm N hn
    · exact (hl.not_ge (N.lt_of_atoms (h N hn M hm)).le).elim
    · exact r.nested M hm N hn hl
  depth := max p.depth r.depth

theorem le_join (p r : D.Chain) (h : ∀ M ∈ p.val, ∀ N ∈ r.val, M.atoms ⊆ N.val) :
    p ≤ p.join r h := by
  refine ⟨subset_union_left, le_max_left _ _, ?_⟩
  rintro M (hm | hm) hM N hn hl
  · exact (hM hm).elim
  · exact (hl.not_ge (N.lt_of_atoms (h N hn M hm)).le).elim

theorem top (p : D.Chain) (M : D.Support) (h : p.atoms ⊆ M.val) (n : ℕ) :
    ∃ r : D.Chain, p ≤ r ∧ M ∈ r.val ∧ n ≤ r.depth := by
  let s : D.Chain :=
    { val := {M}
      finite := finite_singleton _
      uniq := fun _ ha _ hb _ ↦ (mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm
      nested := by
        rintro A (rfl : A = M) B (rfl : B = A) hl
        exact (lt_irrefl _ hl).elim
      depth := n }
  have hs : ∀ A ∈ p.val, ∀ B ∈ s.val, A.atoms ⊆ B.val := by
    rintro A ha B (rfl : B = M)
    exact p.atoms_spec.mp h A ha
  exact ⟨p.join s hs, p.le_join s hs, Or.inr rfl, le_max_right _ _⟩

variable (p : D.Chain) (M : D.Support)

/-- The supports below M. -/
def low := p.restrict fun N ↦ N.ht < M.ht

/-- The supports at and above M. -/
def high := p.restrict fun N ↦ M.ht ≤ N.ht

theorem low_mem (h : M ∈ p.val) : (p.low M).atoms ⊆ M.val :=
  atoms_spec _ |>.mpr fun N hn ↦ p.nested N hn.1 M h hn.2

theorem high_mem (h : M ∈ p.val) {N : D.Support} (hn : N ∈ (p.high M).val) :
    M.val ⊆ N.val :=
  p.nested_le h hn.1 hn.2

/-- An extension inserting no support below an old one. -/
def endExt (s : D.Chain) : Prop :=
  p.val ⊆ s.val ∧ ∀ L ∈ s.val, L ∉ p.val → ∀ N ∈ p.val, N.ht < L.ht

theorem endExt_low : (p.low M).endExt p := by
  refine ⟨fun _ h ↦ h.1, fun L hl hn N hN ↦ ?_⟩
  exact hN.2.trans_le (le_of_not_gt fun h ↦ hn ⟨hl, h⟩)

/-- It suffices to find an end extension of the lower segment whose new
covers are escaped by the upper compact sets. -/
theorem compatible (hm : M ∈ p.val) (s : D.Chain)
    (hs : (p.low M).endExt s) (hc : s.atoms ⊆ M.val)
    (he : ∀ L ∈ s.val, L ∉ (p.low M).val → ∀ N ∈ (p.high M).val,
      ∀ n < p.depth, ¬N.K ⊆ L.U n) : Compatible p s := by
  have h : ∀ A ∈ s.val, ∀ B ∈ (p.high M).val, A.atoms ⊆ B.val :=
    fun A ha _ hb ↦ (s.atoms_spec.mp hc A ha).trans (p.high_mem M hm hb)
  refine ⟨s.join _ h, ⟨?_, le_max_right _ _, ?_⟩, s.le_join _ h⟩
  · intro N hn
    rcases lt_or_ge N.ht M.ht with hl | hl
    · exact Or.inl (hs.1 ⟨hn, hl⟩)
    · exact Or.inr ⟨hn, hl⟩
  · rintro L (hl | hl) hn N hN hlt
    · have hh : L ∉ (p.low M).val := fun h' ↦ hn h'.1
      have hu : M.ht ≤ N.ht :=
        le_of_not_gt fun h' ↦ (hs.2 L hl hh N ⟨hN, h'⟩).not_ge hlt.le
      exact he L hl hh N ⟨hN, hu⟩
    · exact (hn hl.1).elim

end Setup.Chain

end TopologyByExample.Bisequential
