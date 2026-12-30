/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Basic
public import Mathlib.Topology.Bases

/-!
# Recognising continuous maps from traces of a dense graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y]

/-- Every neighbourhood of the proposed value contains the outputs
of the code throughout some open set containing the marked tails. -/
def Predicts (d : ℕ → Z × Y) (s : I → ℕ → Z) (y : Y) : Prop :=
  ∀ V : Set Y, IsOpen V → y ∈ V →
    ∃ O, IsOpen O ∧ Tails s O ∧ ∀ n, (d n).1 ∈ O → (d n).2 ∈ V

/-- A code with dense inputs predicts at most one value for each mark family. -/
theorem Predicts.unique [T2Space Y] [Nonempty I] {d : ℕ → Z × Y}
    {s : I → ℕ → Z} {y y' : Y} (h : Predicts d s y) (h' : Predicts d s y')
    (hd : DenseRange fun n ↦ (d n).1) : y = y' := by
  by_contra he
  obtain ⟨U, V, hu, hv, hy, hy', hdis⟩ := t2_separation he
  obtain ⟨O, ho, ht, hs⟩ := h U hu hy
  obtain ⟨P, hp, ht', hs'⟩ := h' V hv hy'
  let i := Classical.arbitrary I
  obtain ⟨n, hm, hm'⟩ := ((ht i).and (ht' i)).exists
  obtain ⟨m, ha, hb⟩ := hd.exists_mem_open (ho.inter hp) ⟨s i n, hm, hm'⟩
  exact disjoint_left.mp hdis (hs m ha) (hs' m hb)

variable [TopologicalSpace X] {j : X → Z} {s : X → I → ℕ → Z}

/-- A continuous map provides such a code. Only the ambient space needs
a countability hypothesis. -/
theorem Trace.code [SecondCountableTopology Z] [Nonempty Z] (h : Trace j s)
    (hd : DenseRange j) {f : X → Y} (hf : Continuous f) :
    ∃ d : ℕ → Z × Y, (DenseRange fun n ↦ (d n).1) ∧
      ∀ x, Predicts d (s x) (f x) := by
  obtain ⟨D, hD, hc, hn⟩ := (show Dense (range j) from hd).exists_countable_dense_subset
  obtain ⟨a, ha⟩ := hc.exists_eq_range hn.nonempty
  choose g hg using fun n ↦ (show a n ∈ range j from hD (ha.symm ▸ mem_range_self n))
  refine ⟨fun n ↦ (a n, f (g n)), show Dense (range a) from ha ▸ hn, ?_⟩
  intro x V hv hy
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp (hv.preimage hf) x hy
  exact ⟨O, ho, ht, fun n hm ↦ hs (show j (g n) ∈ O by rw [hg]; exact hm)⟩

end TopologyByExample.SequenceApex
