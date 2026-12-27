/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Families
public import TopologyByExample.Theorems.BasisMultiplicity

/-!
# Stars in a weakly uniform base

Two distinct points can belong together to only finitely many basic open
sets. At a point which is a limit of a countable set of other points this
already bounds the whole star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Topology TopologicalSpace

variable {X : Type} {B : Set (Set X)}

/-- The intersection of infinitely many basic neighbourhoods of a point
is just the singleton. -/
def WeaklyUniform (B : Set (Set X)) : Prop :=
  ∀ x : X, ∀ H ⊆ B, H.Infinite → (∀ U ∈ H, x ∈ U) → ⋂₀ H = {x}

/-- The family of basic sets containing the given point, indexed by the base. -/
def star (B : Set (Set X)) (x : X) : Set B := {U | x ∈ U.val}

theorem star_finite (h : WeaklyUniform B) {x y : X} (hne : x ≠ y) :
    (star B x ∩ star B y).Finite := by
  by_contra hi
  let H := Subtype.val '' (star B x ∩ star B y)
  have hs : H ⊆ B := by rintro _ ⟨U, _, rfl⟩; exact U.property
  have hH : H.Infinite := Set.Infinite.image Subtype.val_injective.injOn hi
  have hy : y ∈ ⋂₀ H := mem_sInter.mpr (by rintro _ ⟨U, hU, rfl⟩; exact hU.2)
  rw [h x H hs hH (by rintro _ ⟨U, hU, rfl⟩; exact hU.1)] at hy
  exact hne (mem_singleton_iff.mp hy).symm

theorem weaklyUniform_iff :
    WeaklyUniform B ↔ ∀ ⦃x y⦄, x ≠ y → (star B x ∩ star B y).Finite := by
  refine ⟨fun h _ _ ↦ star_finite h, ?_⟩
  intro hf x H hs hi hx
  apply Subset.antisymm _ (singleton_subset_iff.mpr (mem_sInter.mpr hx))
  intro y hy
  by_contra he
  have h := hf (show x ≠ y from Ne.symm he)
  exact hi ((h.image Subtype.val).subset fun U hU ↦
    ⟨⟨U, hs hU⟩, ⟨hx U hU, mem_sInter.mp hy U hU⟩, rfl⟩)

variable [TopologicalSpace X]

/-- Every nonisolated point lies in the closure of a countable set of
other points. -/
def CountableAccumulation (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ IsOpen ({x} : Set X) → ∃ D : Set X, D.Countable ∧ x ∉ D ∧ x ∈ closure D

theorem of_frechet [FrechetUrysohnSpace X] : CountableAccumulation X := by
  intro x hx
  have hc : x ∈ closure ({x}ᶜ : Set X) := by
    rw [closure_compl]
    intro h
    apply hx
    have he : interior ({x} : Set X) = {x} :=
      Subset.antisymm interior_subset (singleton_subset_iff.mpr h)
    exact he ▸ (isOpen_interior (s := ({x} : Set X)))
  obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hc
  refine ⟨range s, countable_range _, ?_, mem_closure_iff_seq_limit.mpr
    ⟨s, mem_range_self, ht⟩⟩
  rintro ⟨n, hn⟩
  exact hs n hn

theorem star_countable (hb : IsTopologicalBasis B) (h : WeaklyUniform B)
    (hc : CountableAccumulation X) {x : X} (hx : ¬IsOpen ({x} : Set X)) :
    (star B x).Countable := by
  obtain ⟨D, hd, hn, hm⟩ := hc x hx
  have hi : (⋃ y ∈ D, star B x ∩ star B y).Countable :=
    hd.biUnion fun y hy ↦ (star_finite h (show x ≠ y from fun e ↦ hn (e.symm ▸ hy))).countable
  refine hi.mono ?_
  intro U hU
  obtain ⟨y, hy, hyd⟩ := mem_closure_iff.mp hm U (hb.isOpen U.property) hU
  exact mem_iUnion₂.mpr ⟨y, hyd, hU, hy⟩

/-- The family to which the thinning theorem is applied. -/
def isolatedStars (B : Set (Set X)) (x : {x : X // IsOpen ({x} : Set X)}) : Set B :=
  star B x.val

theorem isolated_finite (h : WeaklyUniform B) :
    ∀ ⦃x y⦄, x ≠ y → (isolatedStars B x ∩ isolatedStars B y).Finite :=
  fun _ _ he ↦ star_finite h (Subtype.val_injective.ne he)

end TopologyByExample.PointCountable
