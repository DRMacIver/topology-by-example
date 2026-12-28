/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinActive

/-!
# Two sequential closures suffice

First capture limits along the incident tails. The old trace
then needs just one more sequential closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology Space

variable (G : Graph)

theorem anchor_limit {a : G.base.extra} {i : Bool} {S : Set G.Space}
    (h : old (G.anchor a i) ∈ closure S) : old (G.anchor a i) ∈ seqClosure S := by
  choose u hu using fun n ↦ mem_closure_iff_nhds.mp h _ (G.tail_nhds a i n)
  refine ⟨u, fun n ↦ (hu n).2, tendsto_def.mpr fun U hv ↦ ?_⟩
  obtain ⟨n, _, hn⟩ := (G.tail_basis a i).mem_iff.mp hv
  filter_upwards [eventually_ge_atTop n] with m hm
  apply hn
  have hh := (hu m).1
  cases he : u m with
  | old x => rw [he] at hh; exact G.old_tail.mpr (G.old_tail.mp hh)
  | node e j =>
    rw [he] at hh
    obtain ⟨h₁, h₂, h₃⟩ := G.node_tail.mp hh
    exact G.node_tail.mpr ⟨h₁, hm.trans h₂, h₃⟩

theorem second_closure (S : Set G.Space) : seqClosure (seqClosure S) = closure S := by
  refine le_antisymm (seqClosure_subset_closure.trans
    (closure_minimal seqClosure_subset_closure isClosed_closure)) ?_
  let C := closure (old ⁻¹' seqClosure S)
  let F := S ∪ old '' C
  have hc : IsClosed F := by
    apply isOpen_compl_iff.mp
    rw [G.open_iff, preimage_compl]
    have he : old ⁻¹' F = C := by
      unfold F
      rw [preimage_union, preimage_image_eq _ G.old_embedding.injective,
        union_eq_self_of_subset_left]
      exact fun _ h ↦ subset_closure (subset_seqClosure h)
    rw [he]
    refine ⟨isClosed_closure.isOpen_compl, fun a i ha ↦ ?_⟩
    have hn : old (G.anchor a i) ∉ closure S := fun h ↦
      ha (Or.inr (mem_image_of_mem _ (subset_closure (G.anchor_limit h))))
    obtain ⟨n, hn⟩ := G.incident_nhds (isClosed_closure.isOpen_compl.mem_nhds hn)
    refine ⟨n, fun e he hk hm ↦ ?_⟩
    rcases hm with h | ⟨_, _, hh⟩
    · exact hn e he hk (subset_closure h)
    cases hh
  refine (closure_minimal (show S ⊆ F from subset_union_left) hc).trans ?_
  rintro _ (h | ⟨x, hx, rfl⟩)
  · exact subset_seqClosure (subset_seqClosure h)
  obtain ⟨u, hu, hv⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨old ∘ u, hu, G.continuous_old.continuousAt.tendsto.comp hv⟩

theorem sequential : SequentialSpace G.Space := by
  refine ⟨fun S hs ↦ ?_⟩
  rw [← closure_eq_iff_isClosed, ← G.second_closure, hs.seqClosure_eq, hs.seqClosure_eq]

end TopologyByExample.IncidentTwins.Graph
