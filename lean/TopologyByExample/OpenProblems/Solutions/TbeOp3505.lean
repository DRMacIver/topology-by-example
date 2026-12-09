/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TbeOp3505.OnePointLindelof

/-!
# A Tychonoff real-harmonic space which fails Michael's q-space condition

We use the one-point Lindelöfization constructed for Problem 2722.
Countably many neighborhoods of the exceptional point still contain an infinite sequence
of distinct isolated points. This sequence has no cluster point.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The supporting harmonic-space construction was written by Gemini under his direction.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3505

open Set Filter Topology Opit2Ch01To17 OnePointLindelof

private theorem not_q : ¬ IsMichaelQSpace OnePointLindelof.LindelofSpace := by
  classical
  intro h
  obtain ⟨U, hU, hcl⟩ := h ⟨none⟩
  let bad := ⋃ n, {a : Idx | (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∉ U n}
  have hb : bad.Countable := countable_iUnion fun n ↦ (hU n).1 (hU n).2
  have hinf : badᶜ.Infinite := by
    intro hfin
    have hc := hb.union hfin.countable
    rw [union_compl_self] at hc
    exact not_countable_idx (countable_univ_iff.mp hc)
  let e := hinf.natEmbedding
  let s : ℕ → OnePointLindelof.LindelofSpace := fun n ↦ ⟨some (e n).val⟩
  have hs : ∀ n, s n ∈ U n := by
    intro n
    by_contra hn
    exact (e n).property (mem_iUnion.mpr ⟨n, hn⟩)
  obtain ⟨⟨y⟩, hy⟩ := hcl s hs
  cases y with
  | none =>
    let V := (range s)ᶜ
    have ho : IsOpen V := by
      apply isOpen_iff_lindelof.mpr
      intro _
      apply (countable_range fun n ↦ (e n).val).mono
      intro a ha
      obtain ⟨n, hn⟩ : (⟨some a⟩ : OnePointLindelof.LindelofSpace) ∈ range s := not_not.mp ha
      exact ⟨n, Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hn)⟩
    have hm : (⟨none⟩ : OnePointLindelof.LindelofSpace) ∈ V := by rintro ⟨n, hn⟩; cases hn
    obtain ⟨n, _, hn⟩ := frequently_atTop.mp
      (mapClusterPt_iff_frequently.mp hy V (ho.mem_nhds hm)) 0
    exact hn (mem_range_self n)
  | some a =>
    have hf := frequently_atTop'.mp (mapClusterPt_iff_frequently.mp hy _ <|
      (isOpen_singleton_some a).mem_nhds (mem_singleton _))
    obtain ⟨n, _, hn⟩ := hf 0
    obtain ⟨m, hm, he⟩ := hf n
    have hnm : s n = s m := (mem_singleton_iff.mp hn).trans (mem_singleton_iff.mp he).symm
    have heq : (e n).val = (e m).val :=
      Option.some.inj (congrArg OnePointLindelof.LindelofSpace.val hnm)
    exact hm.ne (e.injective (Subtype.ext heq))

private theorem isbell_eq : isbellTopology OnePointLindelof.LindelofSpace ℝ = tIsbell := by
  unfold isbellTopology tIsbell
  congr 1
  ext S
  simp only [mem_ofPred_eq, sUnion_eq_biUnion]
  rfl

/-- The same real-harmonic witness that is not locally compact also fails the q-space condition. -/
theorem proved : GeorgiouIliadisMynardTychonoffRHarmonicNotQSpace := by
  refine ⟨OnePointLindelof.LindelofSpace, inferInstance, inferInstance, ?_, ?_, not_q⟩
  · unfold IsZConsonant
    rw [isbell_eq]
    exact le_antisymm
      (compactOpen_le_tPointwise.trans (tPointwise_le_tSplit.trans tSplit_le_tIsbell))
      tIsbell_le_compactOpen
  · unfold IsZConcordant
    rw [isbell_eq]
    exact le_antisymm
      ((tIsbell_le_compactOpen.trans compactOpen_le_tPointwise).trans tPointwise_le_tSplit)
      tSplit_le_tIsbell

end TopologyByExample.OpenProblems.Solutions.TbeOp3505
