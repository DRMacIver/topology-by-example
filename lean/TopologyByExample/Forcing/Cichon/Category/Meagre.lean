/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Mixing
public import TopologyByExample.Forcing.Boolean.IdealTukey
public import TopologyByExample.Forcing.Cichon.Category.Ideal
public import TopologyByExample.Forcing.Cichon.Preparation.Extensional

/-!
# Membership in a meagre set of reals

A name for a set is a Boolean predicate on real names that respects equality
on each Boolean piece. Meagreness is expressed by the existence of a cover by
a coded meagre set. Mixing produces one such code on the entire Boolean
region where a cover exists. Membership therefore has the same covering
and uniformity numbers as the simpler problem using only codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open BooleanRelation Preparation

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The meagre ideal on Baire space has the dense-open codes as a basis. -/
theorem meagreBasis : IdealBasis (@realEq B _) (@sectionValue B _) where
  refl := realEq_refl
  symm := realEq_symm
  trans := realEq_trans
  extensional := MeagreCode.extensional
  mix b hd := ⟨MeagreCode.mix b id, MeagreCode.le_section_mix hd id⟩
  singleton := section_singleton
  countable := section_countable
  proper := section_proper

/-- Truth value of containment in a coded meagre set. -/
def meagreValue (M : RealName B → B) : B := bounded sectionValue M

/-- A single cover works wherever the predicate is meagre. -/
theorem meagreValue_cover (M : RealName B → B) :
    ∃ c : MeagreCode B, ∀ x, meagreValue M ⊓ M x ≤ sectionValue x c :=
  meagreBasis.mix.witness M

theorem meagreValue_eq_top_iff {M : RealName B → B} :
    meagreValue M = ⊤ ↔ ∃ c : MeagreCode B, ∀ x, M x ≤ sectionValue x c :=
  meagreBasis.mix.bounded_eq_top_iff

/-- An extensional set of real names forced to be meagre. -/
abbrev MeagreSet (B : Type u) [CompleteBooleanAlgebra B] :=
  IdealMember (@realEq B _) (@sectionValue B _)

/-- Membership in the meagre ideal, with the real as first argument. -/
def membership (x : RealName B) (M : MeagreSet B) : B := member x M

/-- The meagre set represented by a code. -/
def MeagreCode.asSet (c : MeagreCode B) : MeagreSet B := meagreBasis.asSet c

theorem codes_cofinal (M : MeagreSet B) :
    ∃ c : MeagreCode B, ∀ x, membership x M ≤ sectionValue x c :=
  meagreBasis.cover M

theorem codes_to_sets : Tukey (@sectionValue B _) (@membership B _) :=
  meagreBasis.codes_to_sets

theorem sets_to_codes : Tukey (@membership B _) (@sectionValue B _) :=
  meagreBasis.sets_to_codes

end TopologyByExample.Forcing.BooleanCategory
