/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import Mathlib.Analysis.Normed.Group.Constructions

/-!
# Disjoining compact subsets of flats in two charts

Arbitrarily small displacement is symmetric in the two compact
sets, by inverting the isotopy at every time. This lets us move
the set with smaller supporting dimension first.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

/-- Compacta on finitely many flats in two charts can be separated
by arbitrarily small isotopies fixed outside an arbitrary open
neighbourhood of the intersection. -/
@[expose] def FlatDisjunction (X : Type) [MetricSpace X] (m k l : ℕ) : Prop :=
  ∀ {e f : (Fin m → ℝ) → X}, IsOpenEmbedding e → IsOpenEmbedding f →
    ∀ {K L : Set (Fin m → ℝ)}, IsCompact K → IsCompact L → OnFlats k K → OnFlats l L →
    ∀ {O : Set X}, IsOpen O → e '' K ∩ f '' L ⊆ O → ∀ {ε : ℝ}, 0 < ε →
      ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
        Disjoint (H.map 1 '' (e '' K)) (f '' L)

variable {m k l : ℕ} {X : Type} [MetricSpace X]

theorem FlatDisjunction.symm (h : FlatDisjunction X m k l) :
    FlatDisjunction X m l k := by
  intro e f he hf K L hk hl hK hL O ho hs ε hε
  obtain ⟨H, hH, hd, ha⟩ := h hf he hl hk hL hK ho (by rwa [inter_comm]) hε
  refine ⟨H.inverse, Isotopy.inverse_mem_supportedIn hH, fun t x ↦ ?_, ?_⟩
  · have ht := hd t ((H.map t).symm x)
    rw [Homeomorph.apply_symm_apply, dist_comm] at ht
    exact ht
  rw [Set.disjoint_left] at ha ⊢
  rintro _ ⟨y, hy, rfl⟩ hz
  exact ha ⟨_, hz, (H.map 1).apply_symm_apply y⟩ hy

end TopologyByExample.FixedPointIndex
