/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Join
import Mathlib.Topology.Metrizable.Basic

/-!
# The wedge of two cell-like compacta is cell-like

In an embedding of the union into the cube we contract both
pieces to the intersection, fixing that point throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

variable {A B W : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace W]
  [CompactSpace A] [CompactSpace B] [T2Space A] [T2Space B]
  [CompactSpace W] [MetrizableSpace W]

/-- Two embedded copies of cell-like compacta meeting at a single
point form a cell-like compactum. -/
theorem Compactum.wedge (hA : Compactum A) (hB : Compactum B)
    {a : A → W} {b : B → W}
    (ha : Continuous a) (hb : Continuous b) (ia : Injective a) (ib : Injective b)
    (h : ∀ w, (∃ x, a x = w) ∨ ∃ y, b y = w) (u : A) (v : B)
    (he : ∀ x y, a x = b y ↔ x = u ∧ y = v) : Compactum W := by
  let := metrizableSpaceMetric W
  have : Nonempty W := ⟨a u⟩
  obtain ⟨e, hi⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := W)
  refine of_contraction hi.continuous hi.injective ?_
  intro U hu hs
  have eu := (he u v).mpr ⟨rfl, rfl⟩
  obtain ⟨F, hf, hf', hf₀, hf₁, hfu⟩ :=
    hA.pointed (hi.continuous.comp ha) hu ((range_comp_subset_range _ _).trans hs) u
  obtain ⟨G, hg, hg', hg₀, hg₁, hgv⟩ :=
    hB.pointed (hi.continuous.comp hb) hu ((range_comp_subset_range _ _).trans hs) v
  have match' (x : A) (y : B) (t : I) (ex : a x = b y) : F (x, t) = G (y, t) := by
    obtain ⟨rfl, rfl⟩ := (he x y).mp ex
    exact (hfu t).trans ((congrArg e eu).trans (hgv t).symm)
  obtain ⟨H, hc, ha', hb'⟩ := Pointed.glue ha hb ia ib h hf hg match'
  refine ⟨e (a u), H, hs (mem_range_self _), hc, ?_, ?_, ?_⟩
  · rintro ⟨w, t⟩
    rcases h w with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (ha' x t).symm ▸ hf' (x, t)
    · exact (hb' y t).symm ▸ hg' (y, t)
  · intro w
    rcases h w with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (ha' x 0).trans (hf₀ x)
    · exact (hb' y 0).trans (hg₀ y)
  · intro w
    rcases h w with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (ha' x 1).trans (hf₁ x)
    · exact (hb' y 1).trans ((hg₁ y).trans (congrArg e eu.symm))

end TopologyByExample.CellLike
