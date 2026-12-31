/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
import all TopologyByExample.Theorems.TriageBatch10Theorems

/-!
# A clopen test for copies of βℕ

A clopen set containing the image of a free ultrafilter under an
embedding of βℕ contains an entire copy. This localises the character
obstruction to one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A copy of βℕ reflects into some member of every clopen cover. -/
theorem beta_at_clopen [ContainsBetaNat X] :
    ∃ x : X, ∀ V : Set X, IsClopen V → x ∈ V → ContainsBetaNat V := by
  obtain ⟨f, hf⟩ := ContainsBetaNat.out (X := X)
  let p := Filter.hyperfilter ℕ
  refine ⟨f p, fun V hv hm ↦ ?_⟩
  let S := {n : ℕ | f (pure n) ∈ V}
  have hs : S ∈ p := ((hf.continuous.tendsto p).comp p.tendsto_pure_self).eventually_mem
    (hv.isOpen.mem_nhds hm)
  have hi : S.Infinite := fun h ↦ h.notMem_hyperfilter hs
  let e : ℕ → ℕ := Subtype.val ∘ hi.natEmbedding S
  have he : Injective e := Subtype.val_injective.comp (hi.natEmbedding S).injective
  have hfe := hf.comp (isEmbedding_ultrafilter_map_of_injective he)
  have hmem (u : Ultrafilter ℕ) : f (u.map e) ∈ V := by
    apply hv.isClosed.mem_of_tendsto
      ((hf.continuous.tendsto _).comp (u.map e).tendsto_pure_self)
    exact show S ∈ u.map e from Ultrafilter.mem_map.mpr
      (Eventually.of_forall fun n ↦ (hi.natEmbedding S n).property)
  let g (u : Ultrafilter ℕ) : V := ⟨f (u.map e), hmem u⟩
  exact ⟨g, IsEmbedding.subtypeVal.isInducing.of_comp_iff.mp hfe.isInducing,
    fun _ _ h ↦ hfe.injective (congrArg Subtype.val h)⟩

/-- No orbit of a Čech-complete α₄ space with open abelian orbits
can contain βℕ. -/
theorem no_beta_of_cech [CechCompleteSpace X] [AbelianHomeomorphismGroup X]
    [OpenOrbitsSpace X] [Space .four X] : ¬ ContainsBetaNat X := by
  intro h
  obtain ⟨x, hx⟩ := beta_at_clopen (X := X)
  obtain ⟨hg, ht⟩ := group_orbit x
  have : Space .four (orbit x) := of_embedding IsEmbedding.subtypeVal
  exact CompactGroup.no_beta ht (hx _ (clopen_orbit x) (mem_orbit_self x))

end TopologyByExample.Alpha.SemitopologicalGroups
