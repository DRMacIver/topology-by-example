/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDuality
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Primary elements of a compact abelian group

Instead of choosing coordinates of a product representation one can test
each point on the full group of continuous circle characters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

/-- The character group, with the group law written multiplicatively. -/
abbrev Chars (K : Type) [CommGroup K] [TopologicalSpace K] :=
  ContinuousMonoidHom K Circle

/-- The points whose values on each character are roots of p-power order. -/
def Primary (p : ℕ) (x : K) : Prop := ∀ χ : Chars K, ∃ n : ℕ, χ x ^ (p ^ n) = 1

theorem Primary.map {L : Type} [CommGroup L] [TopologicalSpace L] {x : K}
    (hx : Primary p x) (f : ContinuousMonoidHom K L) : Primary p (f x) :=
  fun χ ↦ hx (χ.comp f)

theorem later_pow {A : Type*} [Monoid A] {x : A} {i j : ℕ}
    (h : x ^ (p ^ i) = 1) (hl : i ≤ j) : x ^ (p ^ j) = 1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hl
  rw [pow_add, pow_mul, h, one_pow]

theorem Primary.div {x y : K} (hx : Primary p x) (hy : Primary p y) : Primary p (x / y) := by
  intro χ
  obtain ⟨i, hi⟩ := hx χ
  obtain ⟨j, hj⟩ := hy χ
  exact ⟨max i j, by rw [map_div, div_pow, later_pow hi (le_max_left _ _),
    later_pow hj (le_max_right _ _), div_one]⟩

theorem seq_closed {X : Type} [TopologicalSpace X] [T2Space X] {S : Set X}
    (h : IsCountablyCompact S) :
    IsSeqClosed S := by
  intro f x hf hx
  obtain ⟨y, hy, hh⟩ := isCountablyCompact_iff_seq_clusterPt.mp h f (Eventually.of_forall hf)
  have he : y = x := eq_of_nhds_neBot (ClusterPt.mono hh hx).neBot
  rwa [← he]

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

theorem eq_of_chars {x y : K} (h : ∀ χ : Chars K, χ x = χ y) : x = y :=
  CompactAbelian.evaluation_bijective.1 (PontryaginDual.ext h)

theorem char_embedding :
    IsClosedEmbedding (fun x : K ↦ fun χ : Chars K ↦ χ x) :=
  (continuous_pi fun χ ↦ χ.continuous).isClosedEmbedding fun _ _ h ↦
    eq_of_chars (congrFun h)

theorem tendsto_chars {X : Type} {l : Filter X} {f : X → K} {x : K}
    (h : ∀ χ : Chars K, Tendsto (fun i ↦ χ (f i)) l (𝓝 (χ x))) :
    Tendsto f l (𝓝 x) :=
  char_embedding.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr h)

theorem continuous_chars {X : Type} [TopologicalSpace X] {f : X → K}
    (h : ∀ χ : Chars K, Continuous (fun i ↦ χ (f i))) : Continuous f :=
  char_embedding.isInducing.continuous_iff.mpr (continuous_pi h)

end TopologyByExample.MinimalPowers
