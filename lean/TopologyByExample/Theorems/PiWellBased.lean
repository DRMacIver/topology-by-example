/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.RadialMore

/-!
# Countable neighbourhood traces in well-based spaces and P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem small_trace {x : X}
    (h : ∀ {I : Type u} [Countable I] (U : I → Set X), (∀ i, U i ∈ 𝓝 x) → ⋂ i, U i ∈ 𝓝 x)
    {s : Set X} (hc : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  let A := s \ (𝓝 x).ker
  have := (hc.mono (show A ⊆ s from sdiff_subset)).to_subtype
  have he (y : A) : ∃ U ∈ 𝓝 x, y.val ∉ U := by
    simpa [Filter.mem_ker] using y.property.2
  choose U hu hy using he
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ (𝓝 x).ker) := by
    refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
    · obtain ⟨W, hw, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
      exact ⟨(), trivial, fun _ ha ↦ hs ⟨Filter.mem_ker.mp ha.2 _ hw, ha.1⟩⟩
    · rintro ⟨_, _, hs⟩
      refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, h U hu, fun y ha ↦ hs ⟨ha.2, ?_⟩⟩
      by_contra hn
      exact hy ⟨y, ha.2, hn⟩ (mem_iInter.mp ha.1 _)
  exact hb.isCountablyGenerated

/-- A well-ordered base is countably generated or closed under countable intersections
after passing to the neighbourhood filter. -/
theorem RadialMore.WellBased.alphaOne [RadialMore.WellBased X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  by_cases h : (𝓝 x).IsCountablyGenerated
  · infer_instance
  exact small_trace (fun U hu ↦ RadialMore.inter (RadialMore.WellBased.out x) h hu) hc

/-- Countable intersections of open sets suffice for simultaneous diagonalisation. -/
theorem PSpace.alphaOne [PSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  refine small_trace ?_ hc
  intro I _ U hu
  choose V hv ho hx using fun i ↦ mem_nhds_iff.mp (hu i)
  exact mem_of_superset ((PSpace.isOpen_iInter V ho).mem_nhds (mem_iInter.mpr hx)) (iInter_mono hv)

/-- In an R₀ space of countable π-character, a well-ordered local base can be thinned
to a countable one. -/
theorem RadialMore.WellBased.firstCountable [RadialMore.WellBased X]
    [CountablePiCharacter X] [R0Space X] : FirstCountableTopology X where
  nhds_generated_countable x := by
    by_contra hn
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have := hc.to_subtype
    have he (b : B) : ∃ U ∈ 𝓝 x, ¬ b.val ⊆ U := by
      by_contra! h
      obtain ⟨hopen, y, hy⟩ := ho _ b.property
      have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (by
        rw [R0Space.closure_singleton]
        exact Filter.mem_ker.mpr fun V hv ↦ h V hv hy)
      have hx := hxy.mem_open hopen hy
      have ha : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ b.val) :=
        hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, h U hu⟩,
          fun ⟨_, _, hs⟩ ↦ mem_of_superset (hopen.mem_nhds hx) hs⟩
      exact hn ha.isCountablyGenerated
    choose U hu hmiss using he
    obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp
      (RadialMore.inter (RadialMore.WellBased.out x) hn hu)
    obtain ⟨b, hB, hs⟩ := hb _ hvo hx
    exact hmiss ⟨b, hB⟩ (hs.trans (hv.trans (iInter_subset U _)))

end TopologyByExample
