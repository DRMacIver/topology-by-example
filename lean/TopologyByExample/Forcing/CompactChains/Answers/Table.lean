/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Answers.Response

/-!
# Tables of requests and responses

Names in a fixed countable set are evaluated by a relation. A request
gives a name of a promise and a set of ordinals. Its response gives
the name of an index and a smaller set of ordinals. The full table
of valid responses belongs to any model containing the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K β N J X E : ZFSet.{u}}

/-- A name and a restriction in a request, paired with the same data for a response. -/
abbrev entry (a A b B : ZFSet.{u}) := ZFSet.pair (ZFSet.pair a A) (ZFSet.pair b B)

theorem Params.table (h : Params V θ K R k I) (hJ : Model V β J) (hK : K ∈ J)
    (hX : X ∈ J) (hN : N ∈ J) (hE : E ∈ J) :
    ∃ T ∈ J, T ⊆ ZFSet.prod (ZFSet.prod X N) (ZFSet.prod X N) ∧
    ∀ a ∈ X, ∀ A ∈ N, ∀ b ∈ X, ∀ B ∈ N, entry a A b B ∈ T ↔
      ∃ f ∈ K, ZFSet.pair a f ∈ E ∧ ∃ t ∈ K, ZFSet.pair b t ∈ E ∧ Answer V R k I K A f B t := by
  have hn : ∃ x, x ∈ J := ⟨K, hK⟩
  have hw := hJ.prod_mem hX hN
  let Reads (z : ZFSet.{u}) := ∃ u ∈ ZFSet.prod X N, ∃ v ∈ ZFSet.prod X N,
    z = ZFSet.pair u v ∧ ∃ a ∈ X, ∃ A ∈ N, u = ZFSet.pair a A ∧
      ∃ b ∈ X, ∃ B ∈ N, v = ZFSet.pair b B ∧
        ∃ f ∈ K, ZFSet.pair a f ∈ E ∧ ∃ t ∈ K, ZFSet.pair b t ∈ E ∧ Answer V R k I K A f B t
  have hd : BDef J (fun ρ ↦ Reads (ρ 0)) := by
    unfold Reads
    bdef hn
    exact h.bounded_answer hJ hK (.var hn 4) (.var hn 1) (.var hn 2) (.var hn 0)
  refine ⟨_, sep_mem_model hJ (hJ.prod_mem hw hw) hd, ZFSet.sep_subset,
    fun a ha A hA b hb B hB ↦ ?_⟩
  have hu := ZFSet.pair_mem_prod.mpr ⟨ha, hA⟩
  have hv := ZFSet.pair_mem_prod.mpr ⟨hb, hB⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)]
  constructor
  · rintro ⟨u, -, v, -, he, _, _, _, _, rfl, _, _, _, _, rfl, h⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact h
  · exact fun h ↦ ⟨_, hu, _, hv, rfl, a, ha, A, hA, rfl, b, hb, B, hB, rfl, h⟩

end TopologyByExample.Forcing.CompactPoints.Cells
