/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Relabel

/-!
# A token representing a countable elementary submodel

Its children enumerate the arrays in the model. Compatibility with
this one token projects all the entries below it and controls all
entries above it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

/-- The local requirements on a token chosen at the height of K. -/
structure Represents (K m : ZFSet.{u}) : Prop where
  /-- The chosen array is a valid token. -/
  valid : m ∈ D.X
  /-- Each child belongs to the model. -/
  inside : ∀ x ∈ A.kids m, x ∈ K
  /-- Every token in K occurs as a child together with its own children. -/
  contains : ∀ x ∈ K, x ∈ D.X → x ∈ A.kids m ∧ A.kids x ⊆ A.kids m
  /-- Heights and label bounds of entries from K are below the chosen height. -/
  height : ∀ x ∈ K, x ∈ D.X → D.ht x ∈ D.ht m ∧ A.bound x ∈ D.ht m

namespace Represents

variable {A} (H : A.Represents K m)
include H

/-- A model token is compatible with the chosen entry. -/
theorem below (hk : x ∈ K) (hx : x ∈ D.X) : D.Link x m := by
  obtain ⟨h, h'⟩ := H.contains _ hk hx
  obtain ⟨hl, hb⟩ := H.height _ hk hx
  exact A.link_under hx H.valid hl ⟨hb, ⟨x, h, (A.equiv _).refl x⟩,
    fun y hy ↦ ⟨y, h' hy, (A.equiv _).refl y⟩⟩

/-- A higher entry must admit every token from the model. -/
theorem above (hk : x ∈ K) (hx : x ∈ D.X) (hy : y ∈ D.X)
    (hle : D.ht m ⊆ D.ht y) (h : D.Link m y) : D.Link x y := by
  have hu : A.toArrays.Included (D.ht y) m y := by
    rcases ((D.ordinal H.valid).subset_iff_eq_or_mem (D.ordinal hy)).mp hle with he | ht
    · rw [← he]
      exact (((A.link H.valid hy).mp h).2.2 he).2.1
    exact (((A.link H.valid hy).mp h).1 ht).2.2
  obtain ⟨h, h'⟩ := H.contains _ hk hx
  obtain ⟨hl, hb⟩ := H.height _ hk hx
  exact A.link_under hx hy (hle hl) ⟨hle hb, hu x h, fun z hz ↦ hu z (h' hz)⟩

/-- Every lower entry has a matching copy in K with the same label. -/
theorem project (hx : x ∈ D.X) (hl : D.ht x ∈ D.ht m) (hc : D.Link x m) :
    ∃ y ∈ K, y ∈ D.X ∧ D.label x = D.label y ∧ A.same (D.ht m) x y := by
  obtain ⟨hb, ⟨y, hy, hs⟩, -⟩ := ((A.link hx H.valid).mp hc).1 hl
  obtain ⟨hv, he⟩ := A.admit hx (A.child H.valid hy) hb (D.countable _ H.valid) hs
  exact ⟨y, H.inside _ hy, hv, he, hs⟩

/-- Put the chosen token above a condition coming from the model. -/
theorem append (hp : p ∈ D.lists) (hk : p ⊆ K) : D.poset.Le (insert m p) p := by
  exact D.append hp H.valid (fun _ hx ↦ D.flip (H.below (hk hx) (D.entry hp hx)))
    fun _ hx ↦ D.ht_sub H.valid (H.height _ (hk hx) (D.entry hp hx)).1

end Represents

end Copies

end TopologyByExample.Forcing.LevelSelection
