/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Branches

/-!
# Requirements on one level of the tree

The first coordinate chooses a hereditary family of finite sets of
labels. In each fiber we prescribe a large set for every allowed word.
Forbidden tails are removed simultaneously across the fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {S : Type}

/-- Words on the labels strictly before `b`. -/
def Past (b : Label κ) := {u : List (Label κ) | ∀ a ∈ u, a < b}

theorem mk_past (hκ : ℵ₀ ≤ κ) (b : Label κ) : #(Past b) ≤ κ := by
  let f (u : Past b) : List (Iio b) := u.val.attachWith _ u.property
  have he (u : Past b) : (f u).map Subtype.val = u.val :=
    List.attachWith_map_subtype_val u.property
  have hf : Injective f := by
    intro u v h
    apply Subtype.ext
    rw [← he, h, he]
  exact (mk_le_of_injective hf).trans ((mk_list_le_max _).trans (max_le hκ (mk_before b)))

/-- A fiber coordinate and a point of the tree ground. -/
abbrev Ground (κ : Cardinal.{0}) (S : Type) := S × Square κ

namespace Tower

variable (T : Tower κ) {a b : Label κ} {u v : List (Label κ)} {U : Set (Ground κ S)}

/-- The copy indexed by the word, placed in a specified fiber. -/
def block (s : S) (u : List (Label κ)) := Prod.mk s '' T.branch u

theorem block_size (hκ : ℵ₀ ≤ κ) (s : S) (u : List (Label κ)) :
    #(T.block s u) = κ :=
  (mk_image_eq (f := Prod.mk s) (fun _ _ h ↦ congrArg Prod.snd h)).trans (T.branch_size hκ u)

theorem block_prefix (s : S) (u v : List (Label κ)) :
    T.block s (u ++ v) ⊆ T.block s u :=
  image_mono (T.branch_prefix u v)

/-- At a label, avoid all tails corresponding to words of earlier labels. -/
def Avoids (b : Label κ) (U : Set (Ground κ S)) : Prop :=
  ∀ v ∈ Past b, Below κ (U ∩ Prod.snd ⁻¹' T.after v b)

theorem block_tail (hκ : ℵ₀ ≤ κ) (s : S) (hu : u ∈ Past b) (hv : v ∈ Past b) :
    Below κ (T.block s (u ++ [b]) ∩ Prod.snd ⁻¹' T.after v b) := by
  apply ((T.branch_after hκ hu hv).image (Prod.mk s)).mono
  rintro _ ⟨⟨x, hx, rfl⟩, ht⟩
  exact ⟨x, ⟨hx, ht⟩, rfl⟩

theorem block_earlier (hκ : ℵ₀ ≤ κ) (s : S) (h : a < b) (ha : a ∉ u)
    (ht : T.Avoids a U) : Below κ (T.block s (u ++ [b]) ∩ U) := by
  obtain ⟨v, hv, he⟩ := T.earlier_tail h ha
  apply ((ht v hv).union (he.image (Prod.mk s)) hκ).mono
  rintro _ ⟨⟨x, hx, rfl⟩, hw⟩
  by_cases hy : x ∈ T.after v a
  · exact Or.inl ⟨hw, hy⟩
  · exact Or.inr ⟨x, ⟨hx, hy⟩, rfl⟩

end Tower

end TopologyByExample.WeakPPoints
