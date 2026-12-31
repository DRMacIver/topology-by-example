/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneTests
import all TopologyByExample.Theorems.AlphaTypeOneLocal
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.TinyBundle025

/-!
# Sequentiality at infinity

For closed subsets of the ground space, sequentiality of its
compactification already provides Fréchet selection at infinity.
On a regular space these closed sets include a neighbourhood base
at each compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [SequentialSpace (OnePoint X)]

/-- The only possible new limit of a closed subset is infinity. -/
private theorem closed_escape {F : Set X} (hf : IsClosed F)
    (he : ∞ ∈ closure (((↑) : X → OnePoint X) '' F)) :
    ∞ ∈ seqClosure (((↑) : X → OnePoint X) '' F) := by
  by_contra hn
  have hc : IsClosed (((↑) : X → OnePoint X) '' F) := by
    refine IsSeqClosed.isClosed fun u y hu ht ↦ ?_
    cases y with
    | infty => exact (hn ⟨u, hu, ht⟩).elim
    | coe x =>
      have hx : x ∈ closure F := by
        rw [isOpenEmbedding_coe.isEmbedding.closure_eq_preimage_closure_image]
        exact mem_closure_of_tendsto ht (Eventually.of_forall hu)
      exact mem_image_of_mem _ (hf.closure_eq ▸ hx)
  exact infty_notMem_image_coe (hc.closure_eq ▸ he)

/-- In a regular space compact sets have closed neighbourhood bases, so
sequentiality suffices in the compact neighbourhood test. -/
theorem local_of_four_regular [RegularSpace X] [Space .four (OnePoint X)]
    (ht : PointwiseCountableType X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hx, hk, hb⟩ := ht x
  suffices ∃ L ∈ 𝓝ˢ K, IsCompact L by
    obtain ⟨L, hn, hl⟩ := this
    exact ⟨L, hl, nhds_le_nhdsSet hx hn⟩
  refine compact_neighbourhood_of_base (fun _ h ↦ h.closure) hk hb fun W hw ↦ ?_
  obtain ⟨O, ho, hko, how⟩ := mem_nhdsSet_iff_exists.mp hw
  obtain ⟨U, V, hu, hv, hku, hov, hd⟩ := SeparatedNhds.of_isCompact_isClosed hk
    ho.isClosed_compl (disjoint_left.mpr fun _ h h' ↦ h' (hko h))
  exact ⟨Vᶜ, mem_nhdsSet_iff_exists.mpr ⟨U, hu, hku, disjoint_left.mp hd⟩,
    (compl_subset_comm.mp hov).trans how, closed_escape hv.isClosed_compl⟩

omit [SequentialSpace (OnePoint X)] in
/-- In an R₁ ground space a sequence converging to an ordinary point
is contained in a closed compact set. -/
private theorem not_escape_r1 [R1Space X] {v : ℕ → X} {x : X}
    (ht : Tendsto v atTop (𝓝 x)) :
    ¬Tendsto (fun n ↦ (v n : OnePoint X)) atTop (𝓝 ∞) := by
  intro he
  have hc := isClosed_image_coe.mpr ⟨isClosed_closure, ht.isCompact_insert_range.closure⟩
  exact infty_notMem_image_coe (hc.mem_of_tendsto he (Eventually.of_forall fun n ↦
    mem_image_of_mem _ (subset_closure (mem_insert_of_mem _ (mem_range_self n)))))

/-- Every closed countably compact set is compact if the ground space
is R₁ and its one-point compactification is sequential. -/
theorem compact_closed_of_sequential [R1Space X]
    (F : Set X) (hf : IsClosed F) (hc : IsCountablyCompact F) : IsCompact F := by
  have : SequentialSpace X := CompactHausdorff.onePoint_sequential_reflection
  have : SequentialSpace F :=
    CompactHausdorff.sequentialSpace_of_isClosedEmbedding hf.isClosedEmbedding_subtypeVal
  have : CountablyCompactSpace F := isCountablyCompact_iff_countablyCompactSpace.mp hc
  have hs : IsSeqCompact F := isSeqCompact_iff_seqCompactSpace.mpr inferInstance
  by_contra hn
  have he : ∞ ∈ closure (((↑) : X → OnePoint X) '' F) := by
    by_contra h
    exact hn (hf.closure_eq ▸ infty_notMem_closure_image_iff.mp h)
  obtain ⟨u, hu, ht⟩ := closed_escape hf he
  choose v hv heq using hu
  obtain ⟨x, -, φ, hφ, hvx⟩ := hs hv
  apply not_escape_r1 hvx
  simpa only [Function.comp_def, heq] using ht.comp hφ.tendsto_atTop

/-- In particular a countably compact R₁ space with sequential compactification is compact. -/
theorem compact_of_onePoint_sequential_r1 [R1Space X] [CountablyCompactSpace X] :
    CompactSpace X :=
  ⟨compact_closed_of_sequential univ isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

/-- Countable paracompactness or normality now gives the two selection tests. -/
theorem onePoint_sequential_test [R1Space X] (h : CountablyParacompactSpace X ∨ NormalSpace X) :
    (FrechetUrysohnSpace X → FrechetUrysohnSpace (OnePoint X)) ∧
      (PointwiseCountableType X → Space .four (OnePoint X) → WeaklyLocallyCompactSpace X) :=
  onePoint_cover_test (h.imp_right fun hn ↦ ⟨hn, inferInstance⟩) compact_closed_of_sequential

end TopologyByExample.Alpha
