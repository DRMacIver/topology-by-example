/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarAmbient
public import TopologyByExample.Spaces.CanjarSingleton
public import TopologyByExample.Spaces.CanjarTraces
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A Baire space without the property of Baire

Complementing each bit gives an obstruction to Baire measurability in
the surrounding cube, and to dense Čech-complete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter

variable {p : Ultrafilter ℕ} {J : Type}

/-- The ultrafilter does not have the property of Baire in Cantor space. -/
theorem not_baire_measurable (hp : p.toFilter ≤ cofinite) :
    ¬ BaireMeasurableSet (members p) := by
  have := single_baire p
  let i : Space p → Bits := Subtype.val
  have hi : IsDenseEmbedding i := (dense_members hp).isDenseEmbedding_val
  have he : IsDenseEmbedding (exchange ∘ i) :=
    ⟨⟨exchange.isEmbedding.isInducing.comp hi.isEmbedding.isInducing,
      exchange.surjective.denseRange.comp hi.isDenseInducing.dense exchange.continuous⟩,
      exchange.injective.comp hi.injective⟩
  have hd : Disjoint (range i) (range (exchange ∘ i)) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    apply (opposite_mem p _).mp _ y.property
    change (exchange ∘ i) y ∈ members p
    rw [hy]
    exact x.property
  have h : range i = members p := Subtype.range_val
  exact h ▸ no_baire_property hi he hd

variable [Nonempty J] [Countable J]

/-- Failure of the property of Baire for any nonempty countable power. -/
theorem not_baire_measurable_power (hp : p.toFilter ≤ cofinite) :
    ¬ BaireMeasurableSet (range (ambient (p := p) (J := J))) := by
  have := baire p J
  obtain ⟨he, hf⟩ := dense_pair (J := J) hp
  exact no_baire_property he hf (disjoint_pair p)

/-- Even the dense subspaces of these powers cannot be Čech-complete. -/
theorem no_dense_cech (hp : p.toFilter ≤ cofinite) {D : Set (Power p J)} (hd : Dense D) :
    ¬ CechCompleteSpace D := by
  have := baire p J
  obtain ⟨he, hf⟩ := dense_pair (J := J) hp
  exact no_dense_complete he hf (disjoint_pair p) hd

end TopologyByExample.Canjar
