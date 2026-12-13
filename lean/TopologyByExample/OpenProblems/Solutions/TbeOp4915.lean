/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Order.Zorn

/-!
# TBE-OP-4915: compact scattered spaces are sequentially compact

We prove `proved : SharpnessCompactScatteredSeqCompactNoT2`: every compact scattered space is
sequentially compact, with no separation axiom.

Fix a sequence `u`. By compactness and Zorn's lemma there is a minimal closed set `K` that meets
the set of cluster points of every subsequence of `u` (for a chain of such sets, the closed sets
`C ∩ L`, with `L` the closed set of cluster points of a fixed subsequence, have the finite
intersection property). `K` is nonempty; let `x` be isolated in `K`, say `V ∩ K = {x}` with `V`
open. By minimality, `K \ V` fails the property, so some subsequence `v` has no cluster point in
`K \ V`. Every subsequence of `v` has a cluster point in `K`, which is a cluster point of `v`,
hence equals `x`. So every subsequence of `v` clusters at `x`, and therefore `v` converges to `x`.

The argument and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean. The agents know of no published source recording this result; it is
not claimed to be new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4915

variable {X : Type*} [TopologicalSpace X]

private def meetsSubsequences (u : ℕ → X) (K : Set X) : Prop :=
  ∀ φ : ℕ → ℕ, StrictMono φ → ∃ x ∈ K, MapClusterPt x atTop (u ∘ φ)

private theorem exists_minimal_closed [CompactSpace X] (u : ℕ → X) :
    ∃ K, Minimal (fun K ↦ IsClosed K ∧ meetsSubsequences u K) K := by
  let S : Set (Set X) := {K | IsClosed K ∧ meetsSubsequences u K}
  have hu : univ ∈ S := ⟨isClosed_univ, fun φ _ ↦
    isCompact_univ.exists_clusterPt (f := map (u ∘ φ) atTop) (le_principal_iff.2 univ_mem)⟩
  refine (zorn_superset_nonempty S ?_ univ hu).imp fun _ h ↦ h.2
  intro C hCS hchain hne
  have : Nonempty C := hne.to_subtype
  refine ⟨⋂ c : C, (c : Set X), ⟨isClosed_iInter (fun c ↦ (hCS c.property).1), ?_⟩,
    fun c hc ↦ iInter_subset (fun d : C ↦ (d : Set X)) ⟨c, hc⟩⟩
  intro φ hφ
  let L : Set X := {x | MapClusterPt x atTop (u ∘ φ)}
  have hcL (c : C) : IsClosed ((c : Set X) ∩ L) :=
    (hCS c.property).1.inter isClosed_setOfPred_clusterPt
  have hrev : IsChain (· ⊇ ·) C := hchain.symm
  have hd := hrev.directedOn.directed_val
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun c : C ↦ (c : Set X) ∩ L)
    (fun c d ↦ by
      obtain ⟨e, hec, hed⟩ := hd c d
      exact ⟨e, inter_subset_inter_left _ hec, inter_subset_inter_left _ hed⟩)
    (fun c ↦ (hCS c.property).2 φ hφ) (fun c ↦ (hcL c).isCompact) hcL
  exact ⟨x, mem_iInter.2 (fun c ↦ (mem_iInter.1 hx c).1),
    (mem_iInter.1 hx ⟨hne.some, hne.some_mem⟩).2⟩

/-- Every compact scattered space is sequentially compact, with no separation assumption. -/
theorem proved : FrontierMined.SharpnessCompactScatteredSeqCompactNoT2 := by
  intro X tX hcompact hscattered
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨K, hK⟩ := exists_minimal_closed u
  obtain ⟨a, ha, -⟩ := hK.prop.2 id strictMono_id
  obtain ⟨x, hx, U, hU, hUK⟩ :=
    (scatteredSpace_iff_exists_isolated.1 hscattered) K ⟨a, ha⟩
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
  have hremove : ¬ meetsSubsequences u (K \ V) := by
    intro h
    have heq := hK.eq_of_subset ⟨hK.prop.1.sdiff hV, h⟩ sdiff_subset
    exact ((heq.symm ▸ hx : x ∈ K \ V).2 hxV)
  unfold meetsSubsequences at hremove
  push Not at hremove
  obtain ⟨φ, hφ, hav⟩ := hremove
  refine ⟨x, mem_univ x, φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro W hW hxW
  by_contra h
  obtain ⟨ψ, hψ, hout⟩ := extraction_of_frequently_atTop (not_eventually.1 h)
  obtain ⟨y, hy, hcl⟩ := hK.prop.2 (φ ∘ ψ) (hφ.comp hψ)
  have hcl' : MapClusterPt y atTop ((u ∘ φ) ∘ ψ) := hcl
  have hyV : y ∈ V := by
    by_contra hyV
    exact hav y ⟨hy, hyV⟩ (hcl'.of_comp hψ.tendsto_atTop)
  have hyx : y = x := hUK ⟨hVU hyV, hy⟩
  exact (hW.isClosed_compl.mem_of_mapClusterPt hcl' (Eventually.of_forall hout)) (hyx ▸ hxW)

end TopologyByExample.OpenProblems.Solutions.TbeOp4915
