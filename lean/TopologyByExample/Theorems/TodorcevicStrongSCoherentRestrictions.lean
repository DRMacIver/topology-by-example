/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Card

/-!
# Countably many restrictions of the coherent ordinal sequence

The canonical coherent finite-to-one sequence has only countably many
restrictions to each fixed countable initial segment. This reuses its existing
construction rather than constructing a second special tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TodorcevicStrongS

/-- Finite modifications of a function between countable types form a countable set. -/
theorem countable_finite_modifications {α β : Type*} [Countable α] [Countable β]
    (g : α → β) : {f : α → β | {x | f x ≠ g x}.Finite}.Countable := by
  classical
  let encode (f : {f : α → β | {x | f x ≠ g x}.Finite}) : Finset (α × β) :=
    (f.property.image fun x ↦ (x, f.val x)).toFinset
  have hencode : Function.Injective encode := by
    intro f h he
    apply Subtype.ext
    funext x
    by_cases hx : f.val x = g x
    · by_contra hh
      have hhx : h.val x ≠ g x := fun h' ↦ hh (hx.trans h'.symm)
      have hm : (x, h.val x) ∈ encode h := by
        simp only [encode, Finite.mem_toFinset]
        exact mem_image_of_mem _ hhx
      rw [← he] at hm
      have hm' : (x, h.val x) ∈ (fun y ↦ (y, f.val y)) '' {y | f.val y ≠ g y} :=
        by simpa only [encode, Finite.mem_toFinset] using hm
      obtain ⟨y, hy, hxy⟩ := hm'
      have hyx : y = x := congrArg Prod.fst hxy
      exact hy (hyx ▸ hx)
    · have hm : (x, f.val x) ∈ encode f := by
        simp only [encode, Finite.mem_toFinset]
        exact mem_image_of_mem _ hx
      rw [he] at hm
      have hm' : (x, f.val x) ∈ (fun y ↦ (y, h.val y)) '' {y | h.val y ≠ g y} :=
        by simpa only [encode, Finite.mem_toFinset] using hm
      obtain ⟨y, _, hxy⟩ := hm'
      have hyx : y = x := congrArg Prod.fst hxy
      exact (hyx ▸ congrArg Prod.snd hxy).symm
  exact hencode.countable

/-- The raw coherent sequence restricted to a fixed countable initial segment. -/
def coherentRestriction (a b : OmegaOne) : Iio a → ℕ :=
  fun x ↦ OmegaOne.coherentSeq b x.val

/-- All later coherent functions differ from the fixed one on only finitely many points. -/
theorem finite_coherentRestriction_ne {a b : OmegaOne} (hab : a ≤ b) :
    {x : Iio a | coherentRestriction a b x ≠ coherentRestriction a a x}.Finite := by
  rcases hab.eq_or_lt with rfl | hab
  · simp only [ne_eq, not_true_eq_false, ofPred_false]
    exact finite_empty
  · exact (OmegaOne.finite_coherentSeq_ne hab).preimage
      (fun _ _ _ _ h ↦ Subtype.val_injective h) |>.subset (fun x hx ↦ ⟨x.property, hx⟩)

/-- There are only countably many restrictions of later coherent functions. -/
theorem countable_coherentRestrictions (a : OmegaOne) :
    (range fun b : Ici a ↦ coherentRestriction a b.val).Countable := by
  let := (OmegaOne.countable_Iio a).to_subtype
  apply (countable_finite_modifications (coherentRestriction a a)).mono
  rintro _ ⟨b, rfl⟩
  exact finite_coherentRestriction_ne b.property

end TopologyByExample.TodorcevicStrongS
