/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Layers
public import TopologyByExample.Theorems.TinyBundle047
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Assigning a scale to the pieces of one layer

When the bounding number is the first uncountable cardinal, every
pointwise bounded part of an increasing unbounded scale is countable.
A layer split into at most that many open pieces therefore admits
coordinates as required for the separation argument, provided each
piece has a countable compact cover avoiding the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures.Frame

open Set Filter Cardinal Topology

open CardinalCharacteristics

variable {X I : Type} [TopologicalSpace X] {D : Frame I X} {A : I → Set X}

/-- At most `ℵ₁` relatively open, pairwise disjoint pieces, each inside a σ-compact
set missing the tip. -/
def Pieces (t : X) (A : Set X) : Prop :=
  ∃ J : Type, #J ≤ ℵ₁ ∧ ∃ (l : A → J) (K : J → Set X),
    (∀ x, ∀ᶠ y in 𝓝 x, l y = l x) ∧ (∀ j, IsSigmaCompact (K j)) ∧
    (∀ j, t ∉ K j) ∧ ∀ x, x.val ∈ K (l x)

theorem Pieces.mono {t : X} {A B : Set X} (ha : Pieces t A) (h : B ⊆ A) : Pieces t B := by
  obtain ⟨J, hj, l, K, hl, hk, ht, hs⟩ := ha
  exact ⟨J, hj, l ∘ inclusion h, K, fun x ↦
    (continuous_inclusion h).continuousAt.eventually (hl (inclusion h x)), hk, ht, fun _ ↦ hs _⟩

private theorem small_scale (hb : boundingNumber = ℵ₁) (J : Type) (hj : #J ≤ ℵ₁) :
    ∃ r : J → ℕ → ℕ, ∀ g : ℕ → ℕ, {j | ∀ n, r j n ≤ g n}.Countable := by
  obtain ⟨f, -, hi, hu⟩ := exists_bounding_scale
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hj.trans_eq (cardinal_boundingIndex.trans hb).symm)
  refine ⟨f ∘ e, fun g ↦ ?_⟩
  have he : ∃ a, ¬ f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hu ⟨g, fun _ hz ↦ by obtain ⟨a, rfl⟩ := hz; exact h a⟩
  obtain ⟨a, ha⟩ := he
  have hc : (Iio a).Countable := le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb))
  refine (hc.preimage e.injective).mono fun j h ↦ ?_
  change e j < a
  refine lt_of_not_ge fun hle ↦ ha ?_
  rcases hle.eq_or_lt with h' | h'
  · rw [h']
    exact Eventually.of_forall h
  exact (hi a (e j) h').mono fun n hn ↦ hn.le.trans (h n)

/-- A scale gives the coordinates on a single layer. -/
theorem graded_of_pieces (hb : boundingNumber = ℵ₁) (h : ∀ i, Pieces (D.tip i) (A i)) :
    D.Graded A := by
  choose J hj l K hl hk ht hs using h
  choose r hr using fun i ↦ small_scale hb (J i) (hj i)
  let f (i : I) (n : ℕ) : C(A i, ℝ) :=
    ⟨fun x ↦ (r i (l i x) n : ℝ), continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_const (y := (r i (l i x) n : ℝ))).congr
        ((hl i x).mono fun y hy ↦ by dsimp; rw [hy])⟩
  refine ⟨f, fun i g ↦ ?_⟩
  let S := {j | ∀ n, r i j n ≤ g n}
  have hc : IsSigmaCompact (⋃ j ∈ S, K i j) :=
    isSigmaCompact_biUnion (hr i g) fun j _ ↦ hk i j
  obtain ⟨L, hL, he⟩ := hc
  refine ⟨L, hL, fun n hn ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨j, _, hh⟩ := mem_iUnion₂.mp (he ▸
      (show D.tip i ∈ ⋃ n, L n from mem_iUnion.mpr ⟨n, hn⟩))
    exact ht i j hh
  · rw [he]
    exact mem_iUnion₂.mpr ⟨l i x, fun n ↦ Nat.cast_le.mp (hx n), hs i x⟩

end TopologyByExample.CoherentNormality.Punctures.Frame
