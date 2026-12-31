/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakBase
public import TopologyByExample.Theorems.AlphaTypeOneSequential
public import TopologyByExample.Theorems.AlphaOneExactCompact
import all TopologyByExample.Theorems.AlphaTypeOneBase
import all TopologyByExample.Theorems.AlphaTypeOneSequential
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactClosuresAndCuts
import TopologyByExample.Theorems.LeafBundle027

/-!
# Hemicompactness from a weak base at infinity

If every closed countably compact subset is compact, countable
paracompactness upgrades the weak stages to genuine compact sets
cofinal over all compact subsets. Normality with R₀ also suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open RadialMore CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The points whose closures lie in a stage have countably compact closure.
An escaping sequence of these points would have closed range after adjoining
their individual closures, hence compact range after the same enlargement. -/
private theorem stage_countablyCompact
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X)
    {E : Set X} (hc : ∀ F ⊆ E, IsClosed F → IsCompact F) :
    IsCountablyCompact (closure {x : X | closure {x} ⊆ E}) := by
  by_contra hb
  obtain ⟨G, hm, he, hg⟩ := Alpha.escaping_family h hb
  choose u hu using hg
  have hs : closure (range u) ⊆ E := by
    intro x hx
    obtain ⟨i, hi⟩ : ∃ i, x ∉ closure (G i) := by
      by_contra! hn
      exact (he ▸ mem_iInter.mpr hn : x ∈ (∅ : Set X))
    have hsub : closure (range u) ⊆ (⋃ j ∈ Iio i, closure {u j}) ∪ closure (G i) := by
      refine closure_minimal ?_ (((finite_Iio i).isClosed_biUnion fun _ _ ↦
        isClosed_closure).union isClosed_closure)
      rintro _ ⟨j, rfl⟩
      rcases lt_or_ge j i with hj | hj
      · exact Or.inl (mem_iUnion₂.mpr ⟨j, hj, subset_closure rfl⟩)
      exact Or.inr (subset_closure (hm hj (hu j).1))
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp ((hsub hx).resolve_right hi)
    exact (hu j).2 hj
  have hk := hc _ hs isClosed_closure
  have hcov : closure (range u) ⊆ ⋃ i, (closure (G i))ᶜ := by
    rw [← compl_iInter, he, compl_empty]
    exact subset_univ _
  have hmon : Monotone (fun i ↦ (closure (G i))ᶜ) := fun _ _ h ↦
    compl_subset_compl.mpr (closure_mono (hm h))
  obtain ⟨i, hi⟩ := hk.elim_directed_cover _ (fun _ ↦ isClosed_closure.isOpen_compl)
    hcov hmon.directed_le
  exact hi (subset_closure (mem_range_self i)) (subset_closure (hu i).1)

/-- A weak base at infinity detects hemicompactness by the closed
countably compact subspace test. -/
theorem hemi_of_weak [Weak (OnePoint X)]
    (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X)
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    Hemicompact X := by
  obtain ⟨E, -, hco, ht⟩ := stages_of_weak (X := X)
  refine ⟨fun n ↦ closure {x : X | closure {x} ⊆ E n},
    fun n ↦ hc _ isClosed_closure (stage_countablyCompact h (ht n)), fun K hk ↦ ?_⟩
  have hcl : IsCompact (closure K) := by
    rcases h with h | ⟨h, hr⟩
    · exact hc _ isClosed_closure (CountablyParacompactSpace.countablyCompact_closure hk)
    exact hk.closure
  obtain ⟨n, hn⟩ := hco _ isClosed_closure hcl
  exact ⟨n, fun x hx ↦ subset_closure (show closure {x} ⊆ E n from
    (closure_mono (singleton_subset_iff.mpr hx)).trans hn)⟩

/-- No ordinary convergent sequence escapes closed compact sets if
compact sets have compact closure. -/
theorem closed_compact_of_sequential [SequentialSpace (OnePoint X)]
    (h : ∀ K : Set X, IsCompact K → IsCompact (closure K))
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
  obtain ⟨u, hu, ht⟩ := Alpha.closed_escape hf he
  choose v hv heq using hu
  obtain ⟨x, -, φ, hφ, hvx⟩ := hs hv
  have hcl := isClosed_image_coe.mpr ⟨isClosed_closure, h _ hvx.isCompact_insert_range⟩
  apply infty_notMem_image_coe (hcl.mem_of_tendsto (ht.comp hφ.tendsto_atTop) ?_)
  refine Eventually.of_forall fun n ↦ ?_
  change u (φ n) ∈ _
  rw [← heq]
  exact mem_image_of_mem _ (subset_closure (mem_insert_of_mem _ (mem_range_self n)))

/-- Normal R₀ spaces satisfy the compact closure hypothesis directly. -/
theorem hemi_normal [Weak (OnePoint X)] [NormalSpace X] [R0Space X] : Hemicompact X := by
  have : SequentialSpace (OnePoint X) := RadialMore.sequential
  exact hemi_of_weak (.inr ⟨inferInstance, inferInstance⟩)
    (compact_closed_of_sequential (X := X))

variable [Weak (OnePoint X)] [CountablyParacompactSpace X]

/-- In the R₁ case compact sets have compact closure. -/
theorem hemi_preregular [R1Space X] : Hemicompact X := by
  have : SequentialSpace (OnePoint X) := RadialMore.sequential
  exact hemi_of_weak (.inl inferInstance) compact_closed_of_sequential

/-- Uniqueness of sequential limits on the compactification implies
strong KC once a weak base is available. -/
theorem hemi_unique [UniqueSequentialLimitsSpace (OnePoint X)] : Hemicompact X := by
  have : SequentialSpace (OnePoint X) := RadialMore.sequential
  have hs : StronglyKCSpace (OnePoint X) := SequenceLimits.stronglyKC
  exact hemi_of_weak (.inl inferInstance) fun F _ ↦ (strong_iff.mp hs).2 F

end TopologyByExample.OnePointTests
