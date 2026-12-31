/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Bases
public import Mathlib.Topology.Baire.Lemmas

/-!
# A category criterion for traces of external sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  {j : X → Z} {s : X → I → ℕ → Z}

namespace Trace

variable [Nonempty I] (h : Trace j s) (hd : DenseRange j)
include h hd

theorem dense {A : Set X} : Dense A ↔ Dense (j '' A) := by
  refine ⟨hd.dense_image h.continuous, fun ha ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨O, ho, hm, hs⟩ := h.patch hd hu hn
  obtain ⟨_, hz, y, hy, rfl⟩ := ha.inter_open_nonempty O ho hm
  exact ⟨y, hs hz, hy⟩

/-- Refining with external sequences preserves and reflects the test
for Baire subspaces by ambient dense open sets. -/
theorem baire_iff :
    BaireSpace X ↔ ∀ V : ℕ → Set Z, (∀ n, IsOpen (V n)) → (∀ n, Dense (V n)) →
      Dense (range j ∩ ⋂ n, V n) := by
  constructor
  · intro hb V ho hv
    have hd' (n : ℕ) : Dense (j ⁻¹' V n) := by
      refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
      obtain ⟨O, hO, hm, hs⟩ := h.patch hd hu hn
      obtain ⟨x, hx, hy⟩ := hd.exists_mem_open (hO.inter (ho n))
        ((hv n).inter_open_nonempty O hO hm)
      exact ⟨x, hs hx, hy⟩
    refine ((h.dense hd).mp (hb.baire_property _ (fun n ↦ (ho n).preimage h.continuous)
      hd')).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨mem_range_self _, mem_iInter.mpr fun n ↦ mem_iInter.mp hx n⟩
  intro hb
  refine ⟨fun U hu hd' ↦ (h.dense hd).mpr ?_⟩
  choose V ho hs ht using fun n ↦ h.ambient (hu n)
  have hv (n : ℕ) : Dense (V n) := by
    refine dense_iff_inter_open.mpr fun O hO hm ↦ ?_
    obtain ⟨x, hx, hy⟩ := (hd' n).inter_open_nonempty _ (hO.preimage h.continuous)
      (hd.exists_mem_open hO hm)
    let i := Classical.arbitrary I
    obtain ⟨m, hm, hm'⟩ := (((h.tend x i).eventually (hO.mem_nhds hx)).and
      (ht n x hy i)).exists
    exact ⟨_, hm, hm'⟩
  refine (hb V ho hv).mono ?_
  rintro _ ⟨⟨x, rfl⟩, hx⟩
  exact ⟨x, mem_iInter.mpr fun n ↦ hs n (mem_iInter.mp hx n), rfl⟩

end Trace

end TopologyByExample.SequenceApex
