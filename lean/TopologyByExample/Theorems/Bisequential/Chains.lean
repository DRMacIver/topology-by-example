/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Supports

/-!
# A forcing of finite chains of supports

A condition also specifies a depth. On inserting a support below
an old one, the old compact set must escape the indicated initial
segment of the new open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

namespace Setup

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

open Code

namespace Support

variable (M : D.Support)

theorem nonempty : M.val.Nonempty :=
  ⟨_, (M.inter_mem (empty_subset _) finite_empty).2⟩

/-- A support recorded by an enumeration. -/
def enum : ℕ → Code X :=
  (M.count.exists_eq_range M.nonempty).choose

theorem range_enum : range M.enum = M.val :=
  (M.count.exists_eq_range M.nonempty).choose_spec.symm

theorem enum_inj : Function.Injective (enum (D := D)) := by
  intro M N h
  have : M.val = N.val := M.range_enum.symm.trans ((congrArg range h).trans N.range_enum)
  cases M
  cases N
  congr

theorem ordinal_bound : ∃ b, rank ⁻¹' M.val ⊆ Iio b := by
  have h := M.count.preimage (show Function.Injective (@rank X) from fun _ _ ↦ rank.inj)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable h
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨β, fun _ h ↦ (hα h).trans_lt hβ⟩

/-- An ordinal above all ordinals named in the support. -/
def ht : OmegaOne := M.ordinal_bound.choose

theorem lt_ht {α : OmegaOne} (h : rank α ∈ M.val) : α < M.ht :=
  M.ordinal_bound.choose_spec h

/-- Naming both a support and its height. -/
def atoms : Set (Code X) := {model M.enum, rank M.ht}

theorem finite_atoms : M.atoms.Finite := (finite_singleton _).insert _

theorem lt_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.ht < N.ht :=
  N.lt_ht (h (mem_insert_of_mem _ rfl))

theorem subset_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.val ⊆ N.val := by
  rw [← M.range_enum]
  exact N.model_mem (h (mem_insert _ _))

theorem count_supports {s : Set (Code X)} (hs : s.Countable) :
    {N : D.Support | N.atoms ⊆ s}.Countable :=
  (hs.preimage (show Function.Injective (fun N : D.Support ↦ model N.enum)
    from fun _ _ h ↦ enum_inj (model.inj h))).mono fun _ hn ↦ hn (mem_insert _ _)

end Support

/-- A finite chain of supports with a lower bound on the escape
required of new insertions. -/
structure Chain (D : Setup X) where
  /-- The supports in the chain. -/
  val : Set D.Support
  /-- Finiteness. -/
  finite : val.Finite
  /-- At most one support at each height. -/
  uniq : val.InjOn Support.ht
  /-- Later supports record all earlier ones. -/
  nested : ∀ M ∈ val, ∀ N ∈ val, M.ht < N.ht → M.atoms ⊆ N.val
  /-- How many terms of each new cover must be escaped. -/
  depth : ℕ

namespace Chain

/-- The empty chain of depth zero is a condition. -/
instance : Nonempty (D.Chain) :=
  ⟨⟨∅, finite_empty, fun _ h ↦ h.elim, fun _ h ↦ h.elim, 0⟩⟩

variable (p : D.Chain)

theorem nested_le {M N : D.Support} (hm : M ∈ p.val) (hn : N ∈ p.val)
    (he : M.ht ≤ N.ht) : M.val ⊆ N.val := by
  rcases he.eq_or_lt with h | h
  · rw [p.uniq hm hn h]
  · exact M.subset_of_atoms (p.nested M hm N hn h)

/-- The codes needed to specify the chain, apart from its depth. -/
def atoms : Set (Code X) := ⋃ M ∈ p.val, M.atoms

theorem atoms_spec {s : Set (Code X)} : p.atoms ⊆ s ↔ ∀ M ∈ p.val, M.atoms ⊆ s :=
  iUnion₂_subset_iff

theorem finite_atoms : p.atoms.Finite := p.finite.biUnion fun M _ ↦ M.finite_atoms

theorem count_chains {s : Set (Code X)} (h : s.Countable) :
    {p : D.Chain | p.atoms ⊆ s}.Countable := by
  have hinj : Function.Injective (fun r : D.Chain ↦ (r.val, r.depth)) := by
    rintro ⟨_, _, _, _, _⟩ ⟨_, _, _, _, _⟩ he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    rfl
  have hc := countable_ofPred_finite_subset (Support.count_supports (D := D) h)
  apply ((hc.prod countable_univ).preimage hinj).mono
  exact fun r hr ↦ ⟨⟨r.finite, fun M hm ↦ r.atoms_spec.mp hr M hm⟩, mem_univ _⟩

/-- Extend a chain, requiring the old compact sets to escape sufficiently
many members of the new covers below them. -/
def extendsChain (r : D.Chain) : Prop :=
  p.val ⊆ r.val ∧ p.depth ≤ r.depth ∧ ∀ M ∈ r.val, M ∉ p.val →
    ∀ N ∈ p.val, M.ht < N.ht → ∀ n < p.depth, ¬N.K ⊆ M.U n

theorem ext_trans {p r s : D.Chain} (h : p.extendsChain r) (g : r.extendsChain s) :
    p.extendsChain s := by
  refine ⟨h.1.trans g.1, h.2.1.trans g.2.1, ?_⟩
  intro M hm hn N hN hl n hk
  by_cases he : M ∈ r.val
  · exact h.2.2 M he hn N hN hl n hk
  exact g.2.2 M hm he N (h.1 hN) hl n (hk.trans_le h.2.1)

/-- Conditions are ordered by extension of chains and increase of depth. -/
instance : Preorder D.Chain where
  le := extendsChain
  le_refl p := ⟨Subset.rfl, le_rfl, fun _ h hn ↦ (hn h).elim⟩
  le_trans _ _ _ := ext_trans

end Chain

end Setup

end TopologyByExample.Bisequential
