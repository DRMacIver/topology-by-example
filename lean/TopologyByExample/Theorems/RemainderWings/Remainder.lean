/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RemainderWings.Closure
public import TopologyByExample.Theorems.TinyBundle023

/-!
# Small frontiers in the Stone–Čech remainder

Under CH an open set whose closure fails to be a copy of the full remainder must have
a frontier containing a copy of the Stone–Čech compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RemainderWings

open Set
open Topology TopologicalSpace Filter ClopenPatterns Cardinal

open StoneCechRemainder

theorem closed_copy {K : Set StoneCechRemainder} (hi : K.Infinite) (hc : IsCompact K) :
    ∃ g : Ultrafilter ℕ → K, IsClosedEmbedding g := by
  let v : StoneCechRemainder → Ultrafilter ℕ := Subtype.val
  have hv : IsEmbedding v := IsEmbedding.subtypeVal
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
    (hi.image hv.injective.injOn) (hc.image hv.continuous).isClosed
  let e := hv.homeomorphImage K
  exact ⟨e.symm ∘ f, e.symm.isClosedEmbedding.comp hf⟩

theorem large_frontier (hch : continuum.{0} = aleph 1)
    {U : Set StoneCechRemainder} (ho : IsOpen U) (hn : U.Nonempty)
    (h : ¬Nonempty (closure U ≃ₜ StoneCechRemainder)) :
    ∃ g : Ultrafilter ℕ → frontier U, IsClosedEmbedding g := by
  by_contra he
  apply h
  apply homeomorphic hch countableSeparation infiniteGdeltaInterior weightAtMost_continuum ho hn
  intro K hk hc
  by_contra hi
  obtain ⟨g, hg⟩ := closed_copy hi hc
  let f := inclusion hk ∘ g
  have hf : IsEmbedding f := (IsEmbedding.inclusion hk).comp hg.isEmbedding
  exact he ⟨f, hf.continuous.isClosedEmbedding hf.injective⟩

theorem small_frontier (hch : continuum.{0} = aleph 1)
    {U : Set StoneCechRemainder} (ho : IsOpen U) (hn : U.Nonempty)
    (hb : #(frontier U) < #(Ultrafilter ℕ)) : Nonempty (closure U ≃ₜ StoneCechRemainder) := by
  by_contra h
  obtain ⟨g, hg⟩ := large_frontier hch ho hn h
  exact hb.not_ge (mk_le_of_injective hg.injective)

end TopologyByExample.RemainderWings
