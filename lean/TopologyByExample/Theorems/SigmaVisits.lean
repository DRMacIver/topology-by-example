/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.ClosedPseudocharacterCompact
import TopologyByExample.Theorems.NodecSequences
import TopologyByExample.Theorems.LocalToGlobal
import TopologyByExample.Theorems.CompactCharacterCoherence
import all TopologyByExample.Theorems.PseudocompactSelectionsProducts
import Mathlib.Tactic.TypeStar

/-!
# Countable pracompactness and networks modulo compact sets

Diagonalise a sequence against the countable family of sets. For each
set, the subsequence tends to its neighbourhood filter or avoids some
neighbourhood eventually. A cluster point then gives a compact target
with the subsequence eventually in each of its neighbourhoods.
Sequentially compact witnesses also yield convergent selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountablyPracompactSpace

variable {X : Type*} [TopologicalSpace X]

private theorem decide_network {N : Set (Set X)} (hn : N.Countable) (u : ℕ → X) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ x, MapClusterPt x atTop (u ∘ φ) → ∀ V ∈ N, x ∈ V →
        Tendsto (u ∘ φ) atTop (𝓝ˢ V) := by
  let p (V : Set X) (φ : ℕ → ℕ) := Tendsto (u ∘ φ) atTop (𝓝ˢ V) ∨
    ∃ W ∈ 𝓝ˢ V, ∀ᶠ n in atTop, u (φ n) ∉ W
  have thin (V : Set X) (φ : ℕ → ℕ) (_ : StrictMono φ) :
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ p V (φ ∘ ψ) := by
    by_cases h : Tendsto (u ∘ φ) atTop (𝓝ˢ V)
    · exact ⟨id, strictMono_id, .inl h⟩
    obtain ⟨W, hw, ht⟩ := not_tendsto_iff_exists_frequently_notMem.mp h
    obtain ⟨ψ, hψ, hm⟩ := extraction_of_frequently_atTop ht
    exact ⟨ψ, hψ, .inr ⟨W, hw, Eventually.of_forall hm⟩⟩
  have stable (V : Set X) (φ ψ : ℕ → ℕ) (hφ : StrictMono φ) (hψ : StrictMono ψ)
      (hm : ∀ᶠ n in atTop, ψ n ∈ range φ) (h : p V φ) : p V ψ := by
    rcases h with h | ⟨W, hw, h⟩
    · refine .inl (tendsto_iff_forall_eventually_mem.mpr fun U hu ↦ ?_)
      exact eventually_thin hφ hψ hm (p := fun n ↦ u n ∈ U) (h.eventually hu)
    exact .inr ⟨W, hw, eventually_thin hφ hψ hm (p := fun n ↦ u n ∉ W) h⟩
  obtain ⟨φ, hφ, hd⟩ := diagonal hn p thin stable
  refine ⟨φ, hφ, fun x hx V hv hV ↦ ?_⟩
  rcases hd V hv with ht | ⟨W, hw, ht⟩
  · exact ht
  exact False.elim ((mapClusterPt_iff_frequently.mp hx W
    (mem_nhdsSet_iff_forall.mp hw x hV)) ht)

/-- Countable pracompactness with a countable network modulo compact sets
gives compact sets meeting infinitely many terms of any open sequence. -/
theorem weaklyCompactBounded_of_lindelofSigma (h : CountablyPracompactSpace X)
    (hs : LindelofSigma X) : WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨D, hd, hc⟩ := h
  obtain ⟨N, hm, hk⟩ := hs
  choose u hu hf using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  obtain ⟨φ, hφ, ht⟩ := decide_network hm u
  obtain ⟨x, hx⟩ := hc (u ∘ φ) fun n ↦ hf (φ n)
  obtain ⟨K, hxk, hK, hb⟩ := hk x
  have ht' : Tendsto (u ∘ φ) atTop (𝓝ˢ K) := by
    refine tendsto_iff_forall_eventually_mem.mpr fun V hv ↦ ?_
    obtain ⟨O, hO, hko, hov⟩ := mem_nhdsSet_iff_exists.mp hv
    obtain ⟨W, hw, hs, he⟩ := hb O (hO.mem_nhdsSet.mpr hko)
    exact ((ht x hx W hw (hs hxk)).eventually (hO.mem_nhdsSet.mpr he)).mono fun _ hy ↦ hov hy
  exact ⟨_, HasCountableTypeAt.compact_union_range hK ht', hφ.tendsto_atTop.frequently
    (Eventually.of_forall fun n ↦ ⟨u (φ n), hu _, .inr (mem_range_self n)⟩).frequently⟩

/-- For an ordinary countable network the selected subsequence can converge. -/
theorem selectivelySequential_of_network (h : CountablyPracompactSpace X)
    [CountableNetwork X] : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨D, hd, hc⟩ := h
  obtain ⟨N, hm, hb⟩ := CountableNetwork.out (X := X)
  choose u hu hf using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  obtain ⟨φ, hφ, ht⟩ := decide_network hm u
  obtain ⟨x, hx⟩ := hc (u ∘ φ) fun n ↦ hf (φ n)
  refine ⟨u, hu, x, φ, hφ, tendsto_nhds.mpr fun V hv hV ↦ ?_⟩
  obtain ⟨W, hw, hxw, hs⟩ := hb x V hv hV
  exact (ht x hx W hw hxw).eventually (hv.mem_nhdsSet.mpr hs)

end TopologyByExample.CountablyPracompactSpace

namespace TopologyByExample

open TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every sequence in a countably compact space with a countable network
admits a convergent subsequence. -/
theorem CountableNetwork.seqCompact [CountableNetwork X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  constructor
  intro u _
  obtain ⟨N, hm, hb⟩ := CountableNetwork.out (X := X)
  obtain ⟨φ, hφ, ht⟩ := CountablyPracompactSpace.decide_network hm u
  have hc := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  obtain ⟨x, hx, hc⟩ := hc.seq_clusterPt (u ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, hx, φ, hφ, tendsto_nhds.mpr fun V hv hV ↦ ?_⟩
  obtain ⟨W, hw, hxw, hs⟩ := hb x V hv hV
  exact (ht x hc W hw hxw).eventually (hv.mem_nhdsSet.mpr hs)

private theorem countable_compacta_seqCompact (hc : CompactSetsCountable X)
    (K : Set X) (hk : IsCompact K) : SeqCompactSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Countable K := (hc K hk).to_subtype
  have : CountableNetwork K := CountableNetwork.of_countable
  exact CountableNetwork.seqCompact

private theorem local_network_seqCompact [LocallyCountableNetwork X]
    (K : Set X) (hk : IsCompact K) : SeqCompactSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : LocallyCountableNetwork K := LocallyCountableNetwork.of_embedding IsEmbedding.subtypeVal
  have : CountableNetwork K := LocallyCountableNetwork.countableNetwork
  exact CountableNetwork.seqCompact

namespace WeaklyCompactBoundedSpace

/-- Sequential compactness of the compact witnesses suffices
to obtain convergent selections. -/
theorem selectivelySequential (h : WeaklyCompactBoundedSpace X)
    (hc : ∀ K : Set X, IsCompact K → SeqCompactSpace K) :
    SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h U ho hn
  obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop hm
  choose v hv hvk using hφ'
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice hn hφ hv
  obtain ⟨x, -, ψ, hψ, ht⟩ := (isSeqCompact_iff_seqCompactSpace.mpr (hc K hk)) hvk
  refine ⟨u, hu, x, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rwa [← Function.comp_assoc, he]

/-- Countable compact subsets have countable networks. -/
theorem of_countable_compacta (h : WeaklyCompactBoundedSpace X) (hc : CompactSetsCountable X) :
    SelectivelySequentiallyPseudocompactSpace X :=
  h.selectivelySequential (countable_compacta_seqCompact hc)

/-- Local countable networks suffice on each compact witness. -/
theorem of_local_network (h : WeaklyCompactBoundedSpace X) [LocallyCountableNetwork X] :
    SelectivelySequentiallyPseudocompactSpace X :=
  h.selectivelySequential local_network_seqCompact

/-- Countable closed pseudocharacter makes each compact witness first countable. -/
theorem of_closed_pseudocharacter (h : WeaklyCompactBoundedSpace X)
    (hc : CountableClosedPseudocharacter X) : SelectivelySequentiallyPseudocompactSpace X := by
  refine h.selectivelySequential fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hc' : CountableClosedPseudocharacter K :=
    hc.of_injective continuous_subtypeVal Subtype.val_injective
  have : FirstCountableTopology K := hc'.firstCountable_of_countablyCompact
  infer_instance

/-- Compact subsets of a nodec space are again nodec. -/
theorem of_nodec (h : WeaklyCompactBoundedSpace X)
    (hc : NodecSpace X) : SelectivelySequentiallyPseudocompactSpace X := by
  refine h.selectivelySequential fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact (hc.of_isEmbedding IsEmbedding.subtypeVal).seqCompact

end WeaklyCompactBoundedSpace

namespace TotallyCountablyCompactSpace

private theorem seqCompact_of_compacta (h : TotallyCountablyCompactSpace X)
    (hc : ∀ K : Set X, IsCompact K → SeqCompactSpace K) : SeqCompactSpace X := by
  constructor
  intro u _
  obtain ⟨K, hk, φ, hφ, hv⟩ := iff_subseq.mp h u
  obtain ⟨x, -, ψ, hψ, ht⟩ := (isSeqCompact_iff_seqCompactSpace.mpr (hc K hk)) (x := u ∘ φ) hv
  exact ⟨x, mem_univ _, φ ∘ ψ, hφ.comp hψ, ht⟩

/-- Total countable compactness suffices when all compact subsets are countable. -/
theorem seqCompact_of_countable_compacta (h : TotallyCountablyCompactSpace X)
    (hc : CompactSetsCountable X) : SeqCompactSpace X :=
  seqCompact_of_compacta h (countable_compacta_seqCompact hc)

/-- Total countable compactness suffices in the presence of local countable networks. -/
theorem seqCompact_of_local_network (h : TotallyCountablyCompactSpace X)
    [LocallyCountableNetwork X] : SeqCompactSpace X :=
  seqCompact_of_compacta h local_network_seqCompact

end TotallyCountablyCompactSpace

end TopologyByExample
