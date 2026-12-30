/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CechCantor
public import TopologyByExample.Theorems.Sapirovskii.Dyadic
public import TopologyByExample.Theorems.ScatteredImages
public import TopologyByExample.Theorems.CountableTypeGdelta

/-!
# The Hilbert cube as an image of a Čech-complete space

The domain need not be normal. Extend from the compact subspace to a
compactification, then restrict back to the space. The map already covers
the cube on a compact set of countable outer character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- The cube is an extension space for maps defined on compact subspaces of
Tychonoff spaces. The same proof works for every Tietze extension space. -/
theorem extends_from_compact [T35Space X] {Y : Type v} [TopologicalSpace Y]
    [TietzeExtension.{u, v} Y]
    {K : Set X} (hk : IsCompact K) {f : K → Y} (hf : Continuous f) :
    ∃ g : X → Y, Continuous g ∧ ∀ x : K, g x = f x := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let e : X → StoneCech X := stoneCechUnit
  have he : IsDenseEmbedding e := isDenseEmbedding_stoneCechUnit
  have hc : IsClosedEmbedding (e ∘ (Subtype.val : K → X)) :=
    (he.continuous.comp continuous_subtypeVal).isClosedEmbedding
      (he.injective.comp Subtype.val_injective)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hc ⟨f, hf⟩
  exact ⟨g ∘ e, g.continuous.comp he.continuous, fun x ↦
    congrArg (fun t : C(K, Y) ↦ t x) hg⟩

/-- A compact subset mapping onto the Hilbert cube is not scattered. -/
theorem not_scattered_compact_of_cube {K : Set X} (hk : IsCompact K)
    {f : X → ℕ → unitInterval} (hf : Continuous f) (hs : SurjOn f K univ) :
    ¬ ScatteredSpace K := by
  intro h
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hsur : Surjective (f ∘ (Subtype.val : K → X)) := by
    intro y
    obtain ⟨x, hx, he⟩ := hs (mem_univ y)
    exact ⟨⟨x, hx⟩, he⟩
  have hsc := ScatteredSpace.of_continuous_surjective (hf.comp continuous_subtypeVal) hsur
  exact univ_nonempty.ne_empty (hsc.eq_empty_of_preperfect _ PerfectSpace.univ_preperfect)

variable [h : CechCompleteSpace X]

/-- A Čech-complete space is nonscattered iff some continuous map onto the
Hilbert cube is already onto on one compact set of countable character. -/
theorem not_scattered_iff_compact_cube :
    ¬ ScatteredSpace X ↔ ∃ (K : Set X) (f : X → ℕ → unitInterval),
      IsCompact K ∧ (𝓝ˢ K).IsCountablyGenerated ∧ Continuous f ∧ SurjOn f K univ := by
  constructor
  · intro hn
    have := h.t35
    obtain ⟨K, hk, c, hc, hcs⟩ := CechCompleteSpace.exists_compact_surjection hn
    obtain ⟨f, hf, hs⟩ := Sapirovskii.exists_continuous_surjective_bool_cube (ι := ℕ)
    obtain ⟨g, hg, he⟩ := extends_from_compact hk (hf.comp hc)
    obtain ⟨L, hl, hL, hc⟩ := CountableTypeSpace.of_cechComplete K hk
    refine ⟨L, g, hL, hc, hg, ?_⟩
    intro y _
    obtain ⟨x, rfl⟩ := (hs.comp hcs) y
    exact ⟨x, hl x.property, he x⟩
  rintro ⟨K, f, hk, -, hf, hs⟩ _
  exact not_scattered_compact_of_cube hk hf hs
    (ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal)


end TopologyByExample.Independence
