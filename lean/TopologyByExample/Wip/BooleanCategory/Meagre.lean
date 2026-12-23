/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanCategory.Mixing
public import TopologyByExample.Forcing.Boolean.Tukey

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

/-- A predicate respects equality of real names even on a single Boolean piece. -/
def Extensional (M : RealName B → B) : Prop :=
  ∀ x y, realEq x y ⊓ M x ≤ M y

/-- Truth value of containment in a coded meagre set. -/
def meagreValue (M : RealName B → B) : B :=
  ⨆ c : MeagreCode B, ⨅ x, M x ⇨ sectionValue x c

/-- A single cover works wherever the predicate is meagre. -/
theorem meagreValue_cover (M : RealName B → B) :
    ∃ c : MeagreCode B, ∀ x, meagreValue M ⊓ M x ≤ sectionValue x c := by
  obtain ⟨b, hle, hd, he⟩ := disjoint_refinement (fun c : MeagreCode B =>
    ⨅ x, M x ⇨ sectionValue x c)
  refine ⟨MeagreCode.mix b id, fun x => ?_⟩
  rw [meagreValue, ← he, iSup_inf_eq]
  refine iSup_le fun c => le_trans ?_ (MeagreCode.le_section_mix hd id c x)
  exact le_inf inf_le_left (le_himp_iff.mp ((hle c).trans (iInf_le _ x)))

theorem meagreValue_eq_top_iff {M : RealName B → B} :
    meagreValue M = ⊤ ↔ ∃ c : MeagreCode B, ∀ x, M x ≤ sectionValue x c := by
  constructor
  · intro h
    obtain ⟨c, hc⟩ := meagreValue_cover M
    exact ⟨c, fun x => by simpa only [h, top_inf_eq] using hc x⟩
  · rintro ⟨c, hc⟩
    exact top_unique (le_iSup_of_le c (le_iInf fun x => (himp_eq_top_iff.mpr (hc x)).ge))

/-- An extensional set of real names forced to be meagre. -/
structure MeagreSet (B : Type u) [CompleteBooleanAlgebra B] where
  /-- Membership predicate. -/
  val : RealName B → B
  /-- Equal reals belong on the same Boolean region. -/
  extensional : Extensional val
  /-- The set has a meagre cover. -/
  meagre : meagreValue val = ⊤

/-- Membership in the meagre ideal, with the real as first argument. -/
def membership (x : RealName B) (M : MeagreSet B) : B := M.val x

/-- The meagre set represented by a code. -/
def MeagreCode.asSet (c : MeagreCode B) : MeagreSet B where
  val x := sectionValue x c
  extensional := c.extensional
  meagre := meagreValue_eq_top_iff.mpr ⟨c, fun _ => le_rfl⟩

theorem codes_cofinal (M : MeagreSet B) :
    ∃ c : MeagreCode B, ∀ x, membership x M ≤ sectionValue x c :=
  meagreValue_eq_top_iff.mp M.meagre

theorem codes_to_sets : Tukey (@sectionValue B _) (@membership B _) := by
  choose g hg using (@codes_cofinal B _)
  exact ⟨id, g, fun x y => hg y x⟩

theorem sets_to_codes : Tukey (@membership B _) (@sectionValue B _) :=
  ⟨id, MeagreCode.asSet, fun _ _ => le_rfl⟩

end TopologyByExample.Forcing.BooleanCategory
