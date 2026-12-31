/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneBase
public import TopologyByExample.Theorems.AlphaGroupSelection
public import TopologyByExample.Theorems.AlphaOnePointFrechet
public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Theorems.AlphaOnePointFrechet
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet

/-!
# Local compactness forced by selection at infinity

Let K be compact with a countable outer base. A sequence selected from
the successive base neighbourhoods has relatively compact range whenever
compact sets have compact closures. Fréchet selection and α₄ at infinity
then force one of these neighbourhoods to be relatively compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- It suffices to have selection at infinity on a neighbourhood base at K. -/
private theorem compact_neighbourhood_of_base [Space .four (OnePoint X)]
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    {K : Set X} (hk : IsCompact K) (hb : (𝓝ˢ K).IsCountablyGenerated)
    (h : ∀ W ∈ 𝓝ˢ K, ∃ V ∈ 𝓝ˢ K, V ⊆ W ∧
      (∞ ∈ closure (((↑) : X → OnePoint X) '' V) →
        ∞ ∈ seqClosure (((↑) : X → OnePoint X) '' V))) :
    ∃ L ∈ 𝓝ˢ K, IsCompact L := by
  obtain ⟨B, -, hd⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose V hV hs he using fun n ↦ h _ (hd.mem n)
  by_contra! hn
  have ha (n) : ∞ ∈ closure (((↑) : X → OnePoint X) '' V n) := by
    by_contra hbad
    obtain ⟨F, ⟨-, hfc⟩, hsub⟩ := hasBasis_nhds_infty.mem_iff.mp
      (isClosed_closure.isOpen_compl.mem_nhds hbad)
    refine hn F (mem_of_superset (hV n) fun x hx ↦ ?_) hfc
    by_contra hy
    exact hsub (Or.inl ⟨x, hy, rfl⟩) (subset_closure ⟨x, hx, rfl⟩)
  choose u hu ht using fun n ↦ he n (ha n)
  obtain ⟨i, j, hi, ht'⟩ := sequence_diagonal ht
  choose v hv he using fun n ↦ hu (i n) (j n)
  let L := K ∪ ⋃ n, ({v n} : Set X)
  have hl : IsCompact L := by
    refine compact_pieces hk (fun _ ↦ isCompact_singleton) fun W hw ↦ ?_
    obtain ⟨m, hm⟩ := hd.mem_iff.mp hw
    exact (hi.tendsto_atTop.eventually (eventually_ge_atTop m)).mono fun n hn ↦
      singleton_subset_iff.mpr (hm (hd.antitone hn (hs _ (hv n))))
  have ho := isOpen_compl_image_coe.mpr ⟨isClosed_closure, hc L hl⟩
  obtain ⟨n, hn⟩ := (ht'.eventually (ho.mem_nhds infty_notMem_image_coe)).exists
  exact hn ⟨v n, subset_closure (.inr (mem_iUnion.mpr ⟨n, rfl⟩)), he n⟩

/-- Selection at infinity forces compact neighbourhoods of all compact
sets of countable outer character. -/
theorem compact_neighbourhood_of_four [Space .four (OnePoint X)]
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    (h : ∀ A : Set (OnePoint X), ∞ ∈ closure A → ∞ ∈ seqClosure A)
    {K : Set X} (hk : IsCompact K) (hb : (𝓝ˢ K).IsCountablyGenerated) :
    ∃ L ∈ 𝓝ˢ K, IsCompact L :=
  compact_neighbourhood_of_base hc hk hb fun W hw ↦ ⟨W, hw, Subset.rfl, h _⟩

/-- The pointwise version gives weak local compactness. -/
theorem local_of_escape [Space .four (OnePoint X)]
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    (h : ∀ A : Set (OnePoint X), ∞ ∈ closure A → ∞ ∈ seqClosure A)
    (ht : PointwiseCountableType X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hx, hk, hb⟩ := ht x
  obtain ⟨L, hn, hl⟩ := compact_neighbourhood_of_four hc h hk hb
  exact ⟨L, hl, nhds_le_nhdsSet hx hn⟩

/-- In an R₁ space the closure condition is automatic. -/
theorem local_of_four_r1 [R1Space X] [Space .four (OnePoint X)]
    [FrechetUrysohnSpace (OnePoint X)] (ht : PointwiseCountableType X) :
    WeaklyLocallyCompactSpace X :=
  local_of_escape (fun _ hk ↦ hk.closure) (fun _ h ↦ mem_closure_iff_seq_limit.mp h) ht

/-- The KC axiom also suffices since compact sets are already closed. -/
theorem local_of_four_kc [KCSpace X] [Space .four (OnePoint X)]
    [FrechetUrysohnSpace (OnePoint X)] (ht : PointwiseCountableType X) :
    WeaklyLocallyCompactSpace X :=
  local_of_escape (fun K hk ↦ by rw [(KCSpace.isClosed_of_isCompact K hk).closure_eq]; exact hk)
    (fun _ h ↦ mem_closure_iff_seq_limit.mp h) ht

end TopologyByExample.Alpha

namespace TopologyByExample.Alpha

/-- Dieudonné completeness suffices for the Fréchet selection at infinity. -/
theorem local_of_four_dieudonne {X : Type*} [t : TopologicalSpace X] [DieudonneCompleteSpace X]
    [Space .four (OnePoint X)] (ht : PointwiseCountableType X) :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨u, rfl, hu⟩ := DieudonneCompleteSpace.out (X := X)
  exact local_of_escape (fun _ hk ↦ hk.closure) (fun _ h ↦ frechet_at_infty h) ht

end TopologyByExample.Alpha
