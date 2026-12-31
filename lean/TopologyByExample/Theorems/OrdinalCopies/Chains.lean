/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Support

/-!
# The forcing order for ordinal copies

A condition is a finite chain of labelled supports. Each label carries
finitely many extra codes. The codes in an older label must be known
to later supports, and the open sets coded in a label constrain the
points that may be inserted below it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

namespace Guide

variable {Y : Type} [TopologicalSpace Y] {D : Guide Y}

open Token

/-- A countable support can itself be recorded by one token. -/
def Support.codes (M : D.Support) : ℕ → Token Y :=
  (M.count.exists_eq_range ⟨_, M.test_mem⟩).choose

theorem Support.range_codes (M : D.Support) : range M.codes = M.val :=
  (M.count.exists_eq_range ⟨_, M.test_mem⟩).choose_spec.symm

theorem Support.codes_inj : Function.Injective (Support.codes (D := D)) := by
  intro M N h
  have : M.val = N.val := M.range_codes.symm.trans ((congrArg range h).trans N.range_codes)
  cases M
  cases N
  congr

theorem Support.ordinal_bound (M : D.Support) : ∃ b, rank ⁻¹' M.val ⊆ Iio b := by
  have h := M.count.preimage (show Function.Injective (@rank Y) from fun _ _ ↦ rank.inj)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable h
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨β, fun _ h ↦ (hα h).trans_lt hβ⟩

/-- A countable ordinal strictly above every ordinal recorded in the support. -/
def Support.height (M : D.Support) : OmegaOne := M.ordinal_bound.choose

theorem Support.lt_height (M : D.Support) {α : OmegaOne} (h : rank α ∈ M.val) :
    α < M.height :=
  M.ordinal_bound.choose_spec h

/-- A support marked with finitely many tokens. -/
structure Label (D : Guide Y) where
  /-- Underlying support. -/
  base : D.Support
  /-- Additional tokens used for the extension relation. -/
  tag : Finset (Token Y)

variable [CountablyCompactSpace Y]

namespace Label

variable (a : D.Label)

/-- The height of a label in the chain. -/
def ht := a.base.height

/-- The point selected by a label. -/
def x := a.base.point

/-- The finite information about the label required in all larger supports. -/
def atoms : Set (Token Y) :=
  insert (model a.base.codes) (insert (rank a.ht) (insert (pt a.x) ↑a.tag))

theorem finite_atoms : a.atoms.Finite :=
  ((a.tag.finite_toSet.insert _).insert _).insert _

variable {a} {b c : D.Label}

theorem lt_of_atoms (h : a.atoms ⊆ b.base.val) : a.ht < b.ht :=
  b.base.lt_height (h (mem_insert_of_mem _ (mem_insert _ _)))

theorem base_mono (h : a.atoms ⊆ b.base.val) : a.base.val ⊆ b.base.val :=
  a.base.range_codes ▸ b.base.model_mem (h (mem_insert _ _))

theorem x_mem (h : a.atoms ⊆ b.base.val) : a.x ∈ b.base.pts :=
  h (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert _ _)))

theorem sep (h : a.atoms ⊆ b.base.val) : b.x ∈ closure (D.away a.x) :=
  closure_mono inter_subset_left (mem_iInter₂.mp b.base.point_mem _
    ⟨D.away_mem _, b.base.away_mem (x_mem h)⟩)

theorem count_labels {s : Set (Token Y)} (hs : s.Countable) :
    {a : D.Label | a.atoms ⊆ s}.Countable := by
  let hM := hs.preimage (show Function.Injective (fun M : D.Support ↦ model M.codes)
    from fun _ _ h ↦ Support.codes_inj (model.inj h))
  have ht := (countable_ofPred_finite_subset hs).preimage
    (show Function.Injective (fun t : Finset (Token Y) ↦ (t : Set _)) from Finset.coe_injective)
  apply ((hM.prod ht).image (fun a ↦ Label.mk a.1 a.2)).mono
  intro a ha
  exact ⟨(a.base, a.tag), ⟨ha (mem_insert _ _), a.tag.finite_toSet, fun _ h ↦
    ha (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ h)))⟩, rfl⟩

end Label

/-- A finite chain of labels. -/
structure Chain (D : Guide Y) [CountablyCompactSpace Y] where
  /-- Labels present in the chain. -/
  val : Set D.Label
  /-- Only finitely many labels have been specified. -/
  finite : val.Finite
  /-- The heights distinguish the labels. -/
  uniq : val.InjOn Label.ht
  /-- Higher supports contain the codes of lower labels. -/
  nested : ∀ a ∈ val, ∀ b ∈ val, a.ht < b.ht → a.atoms ⊆ b.base.val

namespace Chain

instance : Nonempty (D.Chain) :=
  ⟨⟨∅, finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩⟩

theorem val_inj : Function.Injective (Chain.val (D := D)) := by
  rintro ⟨_, _, _, _⟩ ⟨_, _, _, _⟩ h
  congr

variable (p : D.Chain)

/-- A chain is recorded when all its labels are recorded. -/
def atoms : Set (Token Y) := ⋃ a ∈ p.val, a.atoms

theorem atoms_spec {s : Set (Token Y)} : p.atoms ⊆ s ↔ ∀ a ∈ p.val, a.atoms ⊆ s :=
  iUnion₂_subset_iff

theorem finite_atoms : p.atoms.Finite := p.finite.biUnion fun a _ ↦ a.finite_atoms

theorem count_chains {s : Set (Token Y)} (h : s.Countable) :
    {p : D.Chain | p.atoms ⊆ s}.Countable := by
  apply ((countable_ofPred_finite_subset (Label.count_labels h)).preimage
    (val_inj (D := D))).mono
  exact fun p hp ↦ ⟨p.finite, fun a ha ↦ p.atoms_spec.mp hp a ha⟩

/-- The open neighbourhood shared by new labels immediately below `a`. -/
def window (a : D.Label) : Set Y :=
  {y | ∀ b ∈ p.val, a.ht ≤ b.ht → ∀ V : Set Y, set V ∈ b.tag →
    IsOpen V → a.x ∈ V → y ∈ V}

theorem mem_window (a : D.Label) : a.x ∈ p.window a :=
  fun _ _ _ _ _ _ h ↦ h

theorem open_window (a : D.Label) : IsOpen (p.window a) := by
  let S := {V : Set Y | set V ∈ ⋃ b ∈ p.val, (b.tag : Set (Token Y)) ∧
    IsOpen V ∧ a.x ∈ V ∧ ∃ b ∈ p.val, a.ht ≤ b.ht ∧ set V ∈ b.tag}
  have hs : S.Finite := by
    have ht := p.finite.biUnion fun b _ ↦ b.tag.finite_toSet
    exact (ht.preimage (show Function.Injective (@set Y) from fun _ _ ↦ set.inj).injOn).subset
      fun _ h ↦ h.1
  have he : p.window a = ⋂₀ S := by
    ext y
    constructor
    · intro hy
      refine mem_sInter.mpr ?_
      rintro V ⟨_, hv, hm, b, hb, hl, ht⟩
      exact hy b hb hl V ht hv hm
    · intro hy b hb hl V ht hv hm
      exact mem_sInter.mp hy V ⟨mem_iUnion₂.mpr ⟨b, hb, ht⟩, hv, hm, b, hb, hl, ht⟩
  rw [he]
  exact hs.isOpen_sInter fun _ h ↦ h.2.1

/-- A label is immediately below `a` relative to an old chain if no
old label lies strictly between them. -/
def before (b a : D.Label) : Prop :=
  a ∈ p.val ∧ b.ht < a.ht ∧ ∀ c ∈ p.val, b.ht < c.ht → a.ht ≤ c.ht

/-- The chain `q` is obtained by extending `p` when old labels stay
in place and each new label immediately below an old one belongs to
the corresponding window. -/
def extendsChain (q : D.Chain) : Prop :=
  p.val ⊆ q.val ∧ ∀ b ∈ q.val, b ∉ p.val → ∀ a, p.before b a → b.x ∈ p.window a

theorem ext_trans {p q r : D.Chain} (hp : p.extendsChain q) (hq : q.extendsChain r) :
    p.extendsChain r := by
  refine ⟨hp.1.trans hq.1, ?_⟩
  intro b hb hn a ha
  by_cases h : b ∈ q.val
  · exact hp.2 b h hn a ha
  let C := {c ∈ q.val | b.ht < c.ht}
  have hc : C.Finite := q.finite.subset fun _ h ↦ h.1
  obtain ⟨c, ⟨hcq, hbc⟩, hmin⟩ := Set.exists_min_image C Label.ht hc ⟨a, hp.1 ha.1, ha.2.1⟩
  have hca : c.ht ≤ a.ht := hmin a ⟨hp.1 ha.1, ha.2.1⟩
  have hm : c.x ∈ p.window a := by
    by_cases hc : c ∈ p.val
    · have : c = a := p.uniq hc ha.1 (hca.antisymm (ha.2.2 _ hc hbc))
      rw [this]
      exact p.mem_window a
    · exact hp.2 c hcq hc a ⟨ha.1, lt_of_le_of_ne hca (fun he ↦ hc ((q.uniq hcq
        (hp.1 ha.1) he).symm ▸ ha.1)), fun d hd hcd ↦ ha.2.2 d hd (hbc.trans hcd)⟩
  intro d hd had V ht hv hx
  exact hq.2 b hb h c ⟨hcq, hbc, fun d hd hbd ↦ hmin d ⟨hd, hbd⟩⟩ d (hp.1 hd)
    (hca.trans had) V ht hv (hm d hd had V ht hv hx)

instance : Preorder D.Chain where
  le := extendsChain
  le_refl p := ⟨Subset.rfl, fun _ h hn ↦ (hn h).elim⟩
  le_trans _ _ _ := ext_trans

end Chain

end Guide

end TopologyByExample.OrdinalCopies
