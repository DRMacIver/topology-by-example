/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Size

/-!
# Retaining witnesses through further restrictions

A property of a domain may survive in every smaller domain containing a
specified seed. This applies to escaping sequences and families of common
bounds. It also applies to finitely many such requirements together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {Y : Set X} {b d κ : Cardinal.{u}} {P Q : Set X → Prop}

/-- The property `P` holds in every restriction of `Y` retaining a fixed
subset of size at most `κ`. -/
def Retain (κ : Cardinal.{u}) (P : Set X → Prop) (Y : Set X) : Prop :=
  ∃ s ⊆ Y, #s ≤ κ ∧ ∀ Z ⊆ Y, s ⊆ Z → P Z

/-- It suffices to retain the union of two seeds. -/
theorem Retain.and (h : Retain κ P Y) (hκ : ℵ₀ ≤ κ) (h' : Retain κ Q Y) :
    Retain κ (fun Z ↦ P Z ∧ Q Z) Y := by
  obtain ⟨s, hs, hs', hp⟩ := h
  obtain ⟨t, ht, ht', hq⟩ := h'
  exact ⟨s ∪ t, union_subset hs ht, Size.union hκ hs' ht', fun Z hZ hu ↦
    ⟨hp Z hZ (subset_union_left.trans hu), hq Z hZ (subset_union_right.trans hu)⟩⟩

/-- A finite collection of requirements on the seed. -/
theorem Retain.all {I : Type} [Finite I] (hκ : ℵ₀ ≤ κ)
    {F : I → Set X → Prop} (h : ∀ i, Retain κ (F i) Y) :
    Retain κ (fun Z ↦ ∀ i, F i Z) Y := by
  choose s hs hsize hP using h
  exact ⟨⋃ i, s i, iUnion_subset hs, Size.finite hκ hsize, fun Z hZ hu i ↦
    hP i Z hZ ((subset_iUnion s i).trans hu)⟩

/-- A requirement depending on a fixed side condition. -/
theorem Retain.conditional {q : Prop} (h : q → Retain κ P Y) :
    Retain κ (fun Z ↦ q → P Z) Y := by
  by_cases hq : q
  · obtain ⟨s, hs, hs', hp⟩ := h hq
    exact ⟨s, hs, hs', fun Z hZ hu _ ↦ hp Z hZ hu⟩
  · exact ⟨∅, empty_subset Y, (mk_eq_zero (∅ : Set X)).le.trans zero_le,
      fun _ _ _ h' ↦ (hq h').elim⟩

/-- An escaping sequence survives in every restriction retaining its range. -/
theorem Escape.retain {E : X → X → Prop} (h : Escape E b Y) (hb : b ≤ κ) :
    Retain κ (Escape E b) Y := by
  obtain ⟨f, hf, htail⟩ := h
  exact ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans ((mk_ord_toType b).le.trans hb),
    fun _ hZ hu ↦ ⟨f, fun j ↦ hu (mem_range_self j), fun y hy ↦ htail y (hZ hy)⟩⟩

/-- Retain two sequences and a family of bounds to preserve both endpoints. -/
theorem Witnesses.retain {R E : X → X → Prop} (h : Witnesses R E b d Y)
    (hκ : ℵ₀ ≤ κ) (hb : b ≤ κ) (hd : d ≤ κ) :
    Retain κ (Witnesses R E b d) Y := by
  obtain ⟨s, hs, hs', he⟩ := (h.left.retain hb).and hκ (h.right.retain hd)
  obtain ⟨D, hD, hD', hbd⟩ := h.bounds
  refine ⟨s ∪ D, union_subset hs hD, Size.union hκ hs' (hD'.trans hd), ?_⟩
  intro Z hZ hu
  obtain ⟨hl, hr⟩ := he Z hZ (subset_union_left.trans hu)
  exact ⟨⟨D, subset_union_right.trans hu, hD',
    fun t ht ht' ↦ hbd t (ht.trans hZ) ht'⟩, hl, hr⟩

end TopologyByExample.Forcing.Thinning
