/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CCC
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Boolean values of cardinal bounds

Fix two sorts of names and a Boolean-valued relation. We compute the minimum
size of a covering family by an upper and a lower bound. The lower bound
rules out a cover even below a single nonzero condition. Each entry of the
family is a name and can take different values in different generic filters.

Reversing and complementing the relation gives the unbounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v w

open Cardinal

namespace BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B] {X Y : Type v} {κ μ : Cardinal.{v}}

/-- Swap the sorts and negate the relation. -/
def dual (R : X → Y → B) (y : Y) (x : X) : B := (R x y)ᶜ

/-- Boolean value of a specified family covering the first sort of names. -/
def covers (R : X → Y → B) (s : Set Y) : B := ⨅ x, ⨆ y ∈ s, R x y

/-- The Boolean-valued covering problem has minimum size exactly `κ`. -/
structure Minimum (R : X → Y → B) (κ : Cardinal.{v}) : Prop where
  /-- A fixed family of names gives a forced cover. -/
  upper : ∃ s : Set Y, #s ≤ κ ∧ covers R s = ⊤
  /-- No smaller family of names can be a cover on a nonzero condition. -/
  lower : ∀ s : Set Y, #s < κ → covers R s = ⊥

variable {R : X → Y → B} {s : Set Y}

theorem covers_eq_top (h : ∀ x, ∃ y ∈ s, R x y = ⊤) : covers R s = ⊤ := by
  refine top_unique (le_iInf fun x => ?_)
  obtain ⟨y, hy, hy'⟩ := h x
  exact le_iSup₂_of_le y hy hy'.ge

theorem covers_eq_bot (h : ∃ x, ∀ y ∈ s, R x y = ⊥) : covers R s = ⊥ := by
  obtain ⟨x, hx⟩ := h
  exact bot_unique (iInf_le_of_le x (iSup₂_le fun y hy => (hx y hy).le))

theorem Minimum.le [Nontrivial B] (h : Minimum R κ) (hs : #s ≤ μ)
    (hcov : covers R s = ⊤) : κ ≤ μ := by
  by_contra! hμ
  exact top_ne_bot (hcov.symm.trans (h.lower s (hs.trans_lt hμ)))

/-- In a nondegenerate algebra the forced minimum is unique. -/
theorem Minimum.unique [Nontrivial B] (h : Minimum R κ) (h' : Minimum R μ) : κ = μ := by
  obtain ⟨_, hs, hcov⟩ := h.upper
  obtain ⟨_, ht, hcov'⟩ := h'.upper
  exact le_antisymm (h.le ht hcov') (h'.le hs hcov)

/-- A family indexed by a smaller ground set has zero truth value for covering. -/
theorem Minimum.indexed_lower (h : Minimum R κ) {I : Type v} (hI : #I < κ) (f : I → Y) :
    (⨅ x, ⨆ i, R x (f i)) = ⊥ := by
  simpa only [covers, iSup_range] using h.lower (Set.range f) (mk_range_le.trans_lt hI)

/-- Descend strong covering and escaping witnesses from a domain of names
in a larger algebra to all names in a smaller one. -/
theorem minimum_of_range {C : Type w} [CompleteBooleanAlgebra C] {X' Y' : Type v}
    (S : X' → Y' → C) (f : X → X') (g : Y → Y') (hg : Function.Injective g)
    (htop : ∀ x y, S (f x) (g y) = ⊤ → R x y = ⊤)
    (hbot : ∀ x y, S (f x) (g y) = ⊥ → R x y = ⊥)
    (hu : ∃ D ⊆ Set.range g, #D ≤ κ ∧ ∀ x ∈ Set.range f, ∃ y ∈ D, S x y = ⊤)
    (hl : ∀ s ⊆ Set.range g, #s < κ → ∃ x ∈ Set.range f, ∀ y ∈ s, S x y = ⊥) :
    Minimum R κ := by
  constructor
  · obtain ⟨D, hD, hsize, hd⟩ := hu
    refine ⟨g ⁻¹' D, (mk_preimage_of_injective _ _ hg).trans hsize, covers_eq_top ?_⟩
    intro x
    obtain ⟨y, hy, hxy⟩ := hd _ (Set.mem_range_self x)
    obtain ⟨y, rfl⟩ := hD hy
    exact ⟨y, hy, htop x y hxy⟩
  · intro s hs
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hl (g '' s) (Set.image_subset_range g s)
      (mk_image_le.trans_lt hs)
    exact covers_eq_bot ⟨x, fun y hy => hbot x y (hx _ (Set.mem_image_of_mem _ hy))⟩

end BooleanRelation

end TopologyByExample.Forcing
