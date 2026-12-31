/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SequentialB.ClusterSets
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.ConvergentFreeSequence
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Convergent subsequences at limits of free sequences

In a completely normal compact Hausdorff space the limit of a convergent free
sequence of length ω₁ has pseudocharacter at most ℵ₁ in the closure of some
open set whose boundary contains it. If ℵ₁ is less than the pseudointersection
number, every dense sequence has a subsequence converging to that limit.
Consequently the closure of any sequence without convergent subsequences is
countably tight under this cardinal hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CardinalCharacteristics

section DenseSequence

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] {d : ℕ → X}

/-- A dense sequence has a subsequence converging to a boundary point with sufficiently
small pseudocharacter in the closure of the open set. -/
theorem exists_subseq_tendsto_of_boundary {ι : Type} (hc : #ι < pseudoIntersectionNumber)
    (hd : DenseRange d) {U : Set X} (hu : IsOpen U) {p : X} (hp : p ∈ closure U) (hpU : p ∉ U)
    (N : ι → Set X) (hn : ∀ i, N i ∈ 𝓝 p) (hN : ∀ i, IsClosed (N i))
    (hi : closure U ∩ (⋂ i, N i) ⊆ {p}) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ Tendsto (d ∘ f) atTop (𝓝 p) := by
  obtain ⟨s, hs⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (D := {n : ℕ // d n ∈ U}) hc (fun i n ↦ d n.val ∈ N i) fun J ↦ by
      have hJ := (biInter_finset_mem J).mpr fun i _ ↦ hn i
      obtain ⟨O, hO, ho, hpO⟩ := mem_nhds_iff.mp hJ
      obtain ⟨n, hnO, hnU⟩ := hd.exists_mem_open (ho.inter hu) (mem_closure_iff.mp hp O ho hpO)
      exact ⟨⟨n, hnU⟩, mem_iInter₂.mp (hO hnO)⟩
  let t (n : ℕ) := (s n).val
  have ht (n : ℕ) : d (t n) ∈ U := (s n).property
  have hlim : Tendsto (d ∘ t) atTop (𝓝 p) := by
    refine le_nhds_of_unique_clusterPt fun y hy ↦ hi ⟨?_, mem_iInter.mpr fun i ↦ ?_⟩
    · exact isClosed_closure.mem_of_mapClusterPt hy
        (Eventually.of_forall fun n ↦ subset_closure (ht n))
    · exact (hN i).mem_of_mapClusterPt hy (hs i)
  have htend : Tendsto t atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    have hf : (d '' Iio k \ {p}).Finite := ((finite_Iio k).image d).sdiff
    have hpc : p ∈ (d '' Iio k \ {p})ᶜ := fun h ↦ h.2 rfl
    filter_upwards [hlim.eventually (hf.isClosed.isOpen_compl.mem_nhds hpc)] with n h
    refine not_lt.mp fun hn ↦ h ⟨mem_image_of_mem _ hn, ?_⟩
    exact fun he ↦ hpU ((show d (t n) = p from he) ▸ ht n)
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop htend
  exact ⟨t ∘ φ, hm, hlim.comp hφ.tendsto_atTop⟩

/-- Under `ℵ₁ < 𝔭`, any dense sequence has a subsequence tending to the limit of a
convergent free sequence of length ω₁ in a completely normal compact Hausdorff space. -/
theorem exists_subseq_tendsto_of_freeSequence [CompletelyNormalSpace X]
    (hc : ℵ₁ < pseudoIntersectionNumber) (hd : DenseRange d) {x : OmegaOne → X} {p : X}
    (hf : ∀ a, Disjoint (closure (x '' Iio a)) (closure (x '' Ici a)))
    (ht : Tendsto x atTop (𝓝 p)) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ Tendsto (d ∘ f) atTop (𝓝 p) := by
  have hp (a : OmegaOne) : p ∉ closure (x '' Iio a) :=
    fun h ↦ disjoint_left.mp (hf a) h (mem_closure_of_tendsto ht
      ((eventually_ge_atTop a).mono fun b hb ↦ mem_image_of_mem x hb))
  choose N hn hN hsub using fun a ↦ exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (hp a))
  let F := ⋂ a, N a
  have hx (a : OmegaOne) : x a ∉ F := fun h ↦ hsub (Order.succ a)
    (mem_iInter.mp h _) (subset_closure (mem_image_of_mem x (Order.lt_succ a)))
  have hsep : Disjoint (closure (range x)) (F \ {p}) := by
    rw [disjoint_left]
    rintro y hy ⟨hyF, hne⟩
    obtain ⟨U, V, hu, hv, hyU, hpV, huv⟩ := t2_separation (show y ≠ p from hne)
    obtain ⟨a, ha⟩ := eventually_atTop.mp (ht.eventually (hv.mem_nhds hpV))
    refine hsub a (mem_iInter.mp hyF a) (mem_closure_iff.mpr fun W hw hyW ↦ ?_)
    obtain ⟨_, ⟨hzW, hzU⟩, b, rfl⟩ := mem_closure_iff.mp hy _ (hw.inter hu) ⟨hyW, hyU⟩
    exact ⟨x b, hzW, b, lt_of_not_ge fun h ↦ disjoint_left.mp huv hzU (ha b h), rfl⟩
  have hsep' : Disjoint (range x) (closure (F \ {p})) := by
    refine Disjoint.mono_right ?_ (show Disjoint (range x) F from ?_)
    · exact closure_minimal sdiff_subset (isClosed_iInter hN)
    · rw [disjoint_left]
      rintro _ ⟨a, rfl⟩
      exact hx a
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal hsep hsep')
  have hpu : p ∈ closure (U \ {p}) := by
    refine mem_closure_of_tendsto ht (Eventually.of_forall fun a ↦ ⟨hU (mem_range_self a), ?_⟩)
    have hpF : p ∈ F := mem_iInter.mpr fun b ↦ mem_of_mem_nhds (hn b)
    exact fun he ↦ hx a ((show x a = p from he).symm ▸ hpF)
  refine exists_subseq_tendsto_of_boundary (OrdinalCardinalities.omegaOne.trans_lt hc) hd
    (hu.sdiff isClosed_singleton) hpu (fun h ↦ h.2 rfl) N hn hN fun y hy ↦ ?_
  exact by_contra fun h ↦ disjoint_left.mp (huv.closure_left hv)
    (closure_mono sdiff_subset hy.1) (hV ⟨hy.2, h⟩)

end DenseSequence

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {d : ℕ → X}

/-- If `ℵ₁ < 𝔭`, the closure of the range of any sequence without convergent subsequences
in a completely normal compact Hausdorff space is countably tight. -/
theorem NoConvergentSubsequence.countablyTight_closure_range_of_lt_pseudoIntersectionNumber
    [CompletelyNormalSpace X] (hc : ℵ₁ < pseudoIntersectionNumber)
    (hd : NoConvergentSubsequence d) : CountablyTightSpace (closure (range d)) := by
  let K : Set X := closure (range d)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  let u : ℕ → K := fun n ↦ ⟨d n, subset_closure (mem_range_self n)⟩
  have hu : DenseRange u := by
    intro y
    rw [closure_subtype, ← range_comp]
    exact y.property
  change CountablyTightSpace K
  by_contra hn
  obtain ⟨x, p, hf, ht⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn (by
      rintro ⟨S, hs, f, hf, hsur⟩
      let := isCompact_iff_compactSpace.mp hs.isCompact
      exact CompactHausdorff.not_completelyNormal_cantorCube_omegaOne
        (CompactHausdorff.completelyNormalSpace_of_isClosedMap_surjective hf hf.isClosedMap hsur))
  obtain ⟨f, hmono, hlim⟩ := exists_subseq_tendsto_of_freeSequence hc hu hf ht
  exact hd p f hmono ((continuous_subtypeVal.tendsto p).comp hlim)

/-- If `ℵ₁ < 𝔭` and every countably tight compact Hausdorff space is sequentially compact,
then every completely normal compact Hausdorff space is sequentially compact. -/
theorem seqCompactSpace_of_lt_pseudoIntersectionNumber_of_countablyTight
    [CompletelyNormalSpace X] (hc : ℵ₁ < pseudoIntersectionNumber)
    (hs : ∀ (Y : Type) [TopologicalSpace Y], CompactSpace Y → T2Space Y →
      CountablyTightSpace Y → SeqCompactSpace Y) : SeqCompactSpace X := by
  refine ⟨fun d _ ↦ ?_⟩
  by_contra hn
  have hd : NoConvergentSubsequence d := fun z φ hφ hz ↦ hn ⟨z, mem_univ z, φ, hφ, hz⟩
  have := hs (closure (range d)) (isCompact_iff_compactSpace.mp isClosed_closure.isCompact)
    inferInstance (hd.countablyTight_closure_range_of_lt_pseudoIntersectionNumber hc)
  obtain ⟨x, -, φ, hφ, hx⟩ := isSeqCompact_univ (X := closure (range d))
    (x := fun n ↦ ⟨d n, subset_closure (mem_range_self n)⟩) fun _ ↦ mem_univ _
  exact hd x φ hφ ((continuous_subtypeVal.tendsto x).comp hx)

end TopologyByExample
