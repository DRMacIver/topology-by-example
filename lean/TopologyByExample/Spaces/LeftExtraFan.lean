/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Failure of countable fan tightness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

theorem not_fan (I : Rule) : ¬FanTightness .fin (Line I) := by
  intro h
  let x : Line I := ⟨0⟩
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto x.val
  let A (n : ℕ) := (val : Line I → ℝ) ⁻¹' Ioo (u n) x.val
  have ha (n : ℕ) : x ∈ closure (A n) := by
    refine mem_closure_iff.mpr fun _ ho hx ↦ ?_
    exact left (ho.mem_nhds hx) (hu n)
  obtain ⟨B, hb, hf, hs⟩ := h.out x A ha
  have hfin (n : ℕ) : (B n).Finite := hf n
  let D := ⋃ n, B n
  have hd : D.Countable := countable_iUnion fun n ↦ (hfin n).countable
  have hl (y : Line I) (hy : y ∈ D) : y.val < x.val := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hb n hn).2
  let f (y : D) : ℝ := y.val.val
  have hlim : Tendsto f cofinite (𝓝 x.val) := by
    intro U hU
    obtain ⟨a, b, ⟨ha', hb'⟩, h'⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht.eventually (lt_mem_nhds ha'))
    have he := (finite_Iio N).biUnion (t := B) fun n _ ↦ hfin n
    apply mem_cofinite.mpr
    apply (he.preimage Subtype.val_injective.injOn).subset
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp y.property
    refine mem_iUnion₂.mpr ⟨n, ?_, hn⟩
    exact show n < N from lt_of_not_ge fun hh ↦ hy
      (h' ⟨(hN n hh).trans (hb n hn).1, (hl y y.property).trans hb'⟩)
  have he : range f = val '' D := by
    ext y
    simp [f]
  have hole : Hole I x.val (val '' D) := by
    refine ⟨I.countable (hd.image val), ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hl y hy
    rw [← he]
    exact hlim.isCompact_insert_range_of_cofinite.isClosed
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hs _ (basic isOpen_univ hole)
    ⟨mem_univ _, hole.avoids⟩
  exact hy.2 (mem_image_of_mem _ hy')

end TopologyByExample.LeftDeletion.Line
