/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Cardinals

/-!
# Tukey reductions of Boolean-valued relational systems

An effective comparison of two covering problems sends challenges forward
and answers back. The comparison holds condition by condition, so a lower
bound transfers even when proposed answers are useful only on part of the
Boolean algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

open Cardinal

namespace BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B]
  {X Y X' Y' X'' Y'' : Type v}

/-- A Boolean Tukey reduction. A solution of the second problem determines
a solution of the first. -/
def Tukey (R : X → Y → B) (S : X' → Y' → B) : Prop :=
  ∃ (f : X → X') (g : Y' → Y), ∀ x y, S (f x) y ≤ R x (g y)

variable {R : X → Y → B} {S : X' → Y' → B} {T : X'' → Y'' → B} {κ : Cardinal.{v}}

theorem Tukey.refl (R : X → Y → B) : Tukey R R := ⟨id, id, fun _ _ => le_rfl⟩

theorem Tukey.trans (h : Tukey R S) (k : Tukey S T) : Tukey R T := by
  obtain ⟨f, g, h⟩ := h
  obtain ⟨f', g', k⟩ := k
  exact ⟨f' ∘ f, g ∘ g', fun x y => (k (f x) y).trans (h x (g' y))⟩

/-- Duality interchanges the two maps and the direction of comparison. -/
theorem Tukey.dual (h : Tukey R S) : Tukey (dual S) (dual R) := by
  obtain ⟨f, g, h⟩ := h
  exact ⟨g, f, fun x y => compl_le_compl (h y x)⟩

/-- The covering truth value can only increase on sending the answers back. -/
theorem Tukey.cover (h : Tukey R S) (s : Set Y') :
    ∃ t : Set Y, #t ≤ #s ∧ covers S s ≤ covers R t := by
  obtain ⟨f, g, h⟩ := h
  refine ⟨g '' s, mk_image_le, le_iInf fun x => iInf_le_of_le (f x) ?_⟩
  exact iSup₂_le fun y hy => le_iSup₂_of_le (g y) (Set.mem_image_of_mem g hy) (h x y)

/-- Preserve exact values under reductions in both directions. -/
theorem Minimum.transfer (h : Minimum R κ) (fore : Tukey R S) (back : Tukey S R) :
    Minimum S κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    obtain ⟨t, ht, hle⟩ := back.cover s
    exact ⟨t, ht.trans hs, top_unique (he.ge.trans hle)⟩
  · intro s hs
    obtain ⟨t, ht, hle⟩ := fore.cover s
    exact bot_unique (hle.trans (h.lower t (ht.trans_lt hs)).le)

end BooleanRelation

end TopologyByExample.Forcing
