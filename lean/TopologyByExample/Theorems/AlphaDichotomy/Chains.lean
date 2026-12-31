/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Labels

/-!
# Finite chains with point membership requirements

Inserting a new support below an old one requires its chosen point
to belong to the set attached to the old support. A chain splits at any
of its supports. A replacement for the lower part can be combined with
the upper part whenever these membership requirements hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

namespace System

variable {X : Type u} {D : System X}

open Code

/-- Finite chains ordered by height, with all earlier supports recorded by later ones. -/
structure Chain (D : System X) where
  /-- The supports. -/
  val : Set D.Support
  /-- Finiteness. -/
  finite : val.Finite
  /-- Heights distinguish supports. -/
  uniq : val.InjOn Support.ht
  /-- Later supports record all earlier ones. -/
  nested : ∀ M ∈ val, ∀ N ∈ val, M.ht < N.ht → M.atoms ⊆ N.val

namespace Chain

/-- The empty chain is a condition. -/
instance : Nonempty D.Chain :=
  ⟨⟨∅, finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩⟩

variable (p : D.Chain)

theorem nested_le {M N : D.Support} (hm : M ∈ p.val) (hn : N ∈ p.val)
    (he : M.ht ≤ N.ht) : M.val ⊆ N.val := by
  rcases he.eq_or_lt with h | h
  · rw [p.uniq hm hn h]
  · exact M.subset_of_atoms (p.nested M hm N hn h)

/-- The codes needed to specify the chain. -/
def atoms : Set (Code X) := ⋃ M ∈ p.val, M.atoms

theorem atoms_spec {s : Set (Code X)} : p.atoms ⊆ s ↔ ∀ M ∈ p.val, M.atoms ⊆ s :=
  iUnion₂_subset_iff

theorem finite_atoms : p.atoms.Finite := p.finite.biUnion fun M _ ↦ M.finite_atoms

theorem count_chains {s : Set (Code X)} (h : s.Countable) :
    {p : D.Chain | p.atoms ⊆ s}.Countable := by
  have hinj : Function.Injective (fun r : D.Chain ↦ r.val) := by
    rintro ⟨_, _, _, _⟩ ⟨_, _, _, _⟩ (rfl : _ = _)
    rfl
  have hc := countable_ofPred_finite_subset (Support.count_supports (D := D) h)
  apply (hc.preimage hinj).mono
  exact fun r hr ↦ ⟨r.finite, fun M hm ↦ r.atoms_spec.mp hr M hm⟩

/-- Extension with the membership requirement for inserted points. -/
def extendsChain (r : D.Chain) : Prop :=
  p.val ⊆ r.val ∧ ∀ M ∈ r.val, M ∉ p.val → ∀ N ∈ p.val, M.ht < N.ht → M.point ∈ N.side

theorem ext_trans {p r s : D.Chain} (h : p.extendsChain r) (g : r.extendsChain s) :
    p.extendsChain s := by
  refine ⟨h.1.trans g.1, ?_⟩
  intro M hm hn N hN hl
  by_cases he : M ∈ r.val
  · exact h.2 M he hn N hN hl
  exact g.2 M hm he N (h.1 hN) hl

/-- Conditions are ordered by extension of chains. -/
instance : Preorder D.Chain where
  le := extendsChain
  le_refl p := ⟨Subset.rfl, fun _ h hn ↦ (hn h).elim⟩
  le_trans _ _ _ := ext_trans

/-- Restrict the chain to the supports satisfying a predicate. -/
def restrict (f : D.Support → Prop) : D.Chain where
  val := {M ∈ p.val | f M}
  finite := p.finite.subset fun _ h ↦ h.1
  uniq := p.uniq.mono fun _ h ↦ h.1
  nested M hm N hn h := p.nested M hm.1 N hn.1 h

/-- Join chains separated by the coding relation. -/
def join (r : D.Chain) (h : ∀ M ∈ p.val, ∀ N ∈ r.val, M.atoms ⊆ N.val) :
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

theorem le_join (r : D.Chain) (h : ∀ M ∈ p.val, ∀ N ∈ r.val, M.atoms ⊆ N.val) :
    p ≤ p.join r h := by
  refine ⟨subset_union_left, ?_⟩
  rintro M (hm | hm) hM N hn hl
  · exact (hM hm).elim
  · exact (hl.not_ge (N.lt_of_atoms (h N hn M hm)).le).elim

theorem top (M : D.Support) (h : p.atoms ⊆ M.val) :
    ∃ r : D.Chain, p ≤ r ∧ M ∈ r.val := by
  let s : D.Chain :=
    { val := {M}
      finite := finite_singleton _
      uniq := fun _ ha _ hb _ ↦ (mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm
      nested := by
        rintro A (rfl : A = M) B (rfl : B = A) hl
        exact (lt_irrefl _ hl).elim }
  have hs : ∀ A ∈ p.val, ∀ B ∈ s.val, A.atoms ⊆ B.val := by
    rintro A ha B (rfl : B = M)
    exact p.atoms_spec.mp h A ha
  exact ⟨p.join s hs, p.le_join s hs, Or.inr rfl⟩

variable (M : D.Support)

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

/-- Compatibility with an end extension of the lower segment. -/
theorem compatible (hm : M ∈ p.val) (s : D.Chain)
    (hs : (p.low M).endExt s) (hc : s.atoms ⊆ M.val)
    (he : ∀ L ∈ s.val, L ∉ (p.low M).val → ∀ N ∈ (p.high M).val,
      L.point ∈ N.side) : Compatible p s := by
  have h : ∀ A ∈ s.val, ∀ B ∈ (p.high M).val, A.atoms ⊆ B.val :=
    fun A ha _ hb ↦ (s.atoms_spec.mp hc A ha).trans (p.high_mem M hm hb)
  refine ⟨s.join _ h, ⟨?_, ?_⟩, s.le_join _ h⟩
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

end Chain

end System

end TopologyByExample.AlphaDichotomy
