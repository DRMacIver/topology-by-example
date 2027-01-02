/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.TightFree
public import TopologyByExample.Forcing.Internal.Compacta.IsolatedFamily
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Realizations of cuts form an isolated family

At a cut there is a neighborhood missing every point realizing a different cut.
Consequently complete normality supplies open neighborhoods separating the two
parts of any internal partition of the cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace FreePairs

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {d : S.Sequence} (p : FreePairs d) {η x : ZFSet.{u}}

/-- A neighborhood meeting only one class of realizations. -/
theorem isolates (hη : η ∈ aleph1In M) (hx : x ∈ S.carrier)
    (h : RealizesCut M S.opens d.graph p.left p.right η x) :
    ∃ U ∈ S.opens, x ∈ U ∧ ∀ ξ ∈ aleph1In M, ∀ y ∈ U,
      RealizesCut M S.opens d.graph p.left p.right ξ y → ξ = η := by
  have hs := succ_mem_aleph1 hη
  have ha := (p.far hη).symm x hx ((h η hη).1 subset_rfl)
  have hb := p.far hs x hx ((h _ hs).2 (ZFSet.mem_insert _ _))
  obtain ⟨U, hu, hxu, he⟩ := missing_trace ha
  obtain ⟨V, hv, hxv, hf⟩ := missing_trace hb
  refine ⟨_, S.topology.inter hu hv, ZFSet.mem_inter.mpr ⟨hxu, hxv⟩,
    fun ξ hξ y hy hcut ↦ ?_⟩
  rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hη) with
    hlt | heq | hgt
  · obtain ⟨n, hn, h⟩ := (hcut η hη).2 hlt U hu (ZFSet.mem_inter.mp hy).1
    exact (he n hn h).elim
  · exact heq
  · have hs' : insert η η ⊆ ξ := by
      intro i hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact hgt
      · exact (isOrdinal_aleph1In.mem hξ).isTransitive _ hgt hi
    obtain ⟨n, hn, h⟩ := (hcut _ hs).1 hs' V hv (ZFSet.mem_inter.mp hy).2
    exact (hf n hn h).elim

/-- Compactness supplies the points realizing each cut. -/
def isolatedFamily (hc : Compact M S.carrier S.opens) : IsolatedFamily S (aleph1In M) where
  index_mem := aleph1In_mem
  rel := RealizesCut M S.opens d.graph p.left p.right
  definable := by in_model
  realize := fun _ hη ↦ p.realize hc hη
  isolates := fun {_ _} hη hx h ↦ p.isolates hη hx h

end FreePairs

end TopologyByExample.Forcing.Internal
