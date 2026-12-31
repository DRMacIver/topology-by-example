/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaNetworkLimits
public import TopologyByExample.Theorems.LocalCountability
import all TopologyByExample.Theorems.AlphaNetworkLimits
import all TopologyByExample.Theorems.CountableWeakBases
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Local k-networks and weak first countability

A countable k-network on a neighbourhood suffices for the α₄ argument
at its centre. In a sequential space the sets obtained on these
neighbourhoods give a weak base for the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable open neighbourhoods in a weakly first countable space
have countable k-networks. -/
theorem RadialMore.Weak.locallyCountableKNetwork [LocallyCountableSpace X]
    [RadialMore.Weak X] : LocallyCountableKNetwork X := by
  constructor
  intro x
  obtain ⟨H, hx, hc⟩ := LocallyCountableSpace.out x
  have : Countable (interior H) := (hc.mono interior_subset).to_subtype
  have : RadialMore.Weak (interior H) :=
    weak_of_openEmbedding isOpen_interior.isOpenEmbedding_subtypeVal inferInstance
  exact ⟨interior H, interior_mem_nhds.mpr hx, RadialMore.Weak.countableKNetwork⟩

namespace LocallyCountableKNetwork

variable [h : LocallyCountableKNetwork X] [Alpha.Space .four X]

/-- A countable k-network near each point upgrades α₄ to α₁. -/
theorem alphaOne : Alpha.Space .one X := by
  apply RadialMore.Weak.local_alphaOne
  intro x
  obtain ⟨S, hs, hk⟩ := h.out x
  have : Alpha.Space .four S := Alpha.of_embedding IsEmbedding.subtypeVal
  have : SigmaLocallyFiniteKNetwork S := SigmaLocallyFiniteKNetwork.of_countable
  exact ⟨S, hs, SigmaLocallyFiniteKNetwork.alphaOne⟩

private theorem sequence_sets (x : X) :
    ∃ B : ℕ → Set X, (∀ n, x ∈ B n) ∧ Antitone B ∧
      (∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U) ∧
      ∀ n (f : ℕ → X), Tendsto f atTop (𝓝 x) → ∃ i, f i ∈ B n := by
  obtain ⟨S, hs, hk⟩ := h.out x
  have : Alpha.Space .four S := Alpha.of_embedding IsEmbedding.subtypeVal
  have : SigmaLocallyFiniteKNetwork S := SigmaLocallyFiniteKNetwork.of_countable
  let p : S := ⟨x, mem_of_mem_nhds hs⟩
  obtain ⟨B, hb, hm, href⟩ := SigmaLocallyFiniteKNetwork.family p
  refine ⟨fun n ↦ Subtype.val '' B n,
    fun n ↦ mem_image_of_mem _ ((hb n).1 (mem_saturation_singleton p)),
    fun _ _ e ↦ image_mono (hm e), ?_, ?_⟩
  · intro U hu hx
    obtain ⟨n, hn⟩ := href _ (hu.preimage continuous_subtypeVal) hx
    exact ⟨n, image_subset_iff.mpr hn⟩
  intro n f hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hf hs)
  let g (i : ℕ) : S := ⟨f (i + N), hN _ (Nat.le_add_left N i)⟩
  have hg : Tendsto g atTop (𝓝 p) :=
    IsInducing.subtypeVal.tendsto_nhds_iff.mpr (hf.comp (tendsto_add_atTop_nat N))
  obtain ⟨i, hi⟩ := (hb n).meets hg
  exact ⟨i + N, g i, hi, rfl⟩

/-- In a sequential α₄ space local countable k-networks give weak first countability. -/
theorem weak [SequentialSpace X] : RadialMore.Weak X := by
  choose B hb hm href hseq using sequence_sets (X := X)
  refine ⟨B, hb, hm, fun U ↦ ⟨fun hu x hx ↦ href x U hu hx,
    fun hU ↦ isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun f x hf ht hx ↦ ?_
  obtain ⟨n, hn⟩ := hU x hx
  obtain ⟨i, hi⟩ := hseq x n f ht
  exact hf i (hn hi)

end LocallyCountableKNetwork

end TopologyByExample
