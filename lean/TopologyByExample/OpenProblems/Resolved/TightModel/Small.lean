/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Thinning
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Spread
import TopologyByExample.Theorems.SplittingCompactness
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Small compacta of countable spread

We use the discrete-subspace form of the sequential compactness principle motivated
by Dow and Tall, arXiv:1607.04756 and its revision. No assertion
about freeness in an ambient space is required. The splitting number gives sequential
compactness and the principle then forces sequentially closed subsets to be compact.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Cardinals Cardinals.Standard CardinalCharacteristics

/-- The weak discrete-subspace conclusion, restricted to weight at most ℵ₁.
We state it contrapositively. -/
def SmallPPI : Prop :=
  ∀ (K : Type) [TopologicalSpace K] [T2Space K] [RegularSpace K] [SeqCompactSpace K]
    [CountableSpread K], weight K ≤ ℵ₁ → CompactSpace K

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Small compact Hausdorff spaces of countable spread are sequential under
the weak principle and the splitting number bound. -/
theorem sequential_small [CountableSpread X] (hp : SmallPPI) (hs : ℵ₁ < splittingNumber)
    (hw : weight X ≤ ℵ₁) : SequentialSpace X := by
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  have : SeqCompactSpace X :=
    seqCompactSpace_of_basis_lt_splittingNumber hb ((hB.trans hw).trans_lt hs)
  refine ⟨fun A ha ↦ ?_⟩
  have hc : IsSeqCompact A := by
    intro f hf
    obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq f
    exact ⟨x, ha (fun n ↦ hf (φ n)) ht, φ, hφ, ht⟩
  have : SeqCompactSpace A := isSeqCompact_iff_seqCompactSpace.mp hc
  have : CountableSpread A := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact (isCompact_iff_compactSpace.mpr (hp A ((weight_subtype_le A).trans hw))).isClosed

/-- Stationary thinning of rows contradicts countable spread in a Fréchet compactum. -/
theorem no_rows [CountableSpread X] [FrechetUrysohnSpace X] (hp : P22)
    (hb : ℵ₁ < boundingNumber) {I : Type} (hi : #I ≤ ℵ₁)
    (y : Idx → X) (hy : Injective y) (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i))
    (hm : ∀ a, y a ∈ ⋃ i, U i) (hc : ∀ i, {a | y a ∈ U i}.Countable) : False := by
  have hs : IsStationary (Set.univ : Set Idx) := isStationary_univ_iff.mpr inferInstance
  obtain ⟨E, -, hE, hf⟩ := stationary_thinning hp hb hi hs (y := y) ho hl
    (fun a _ ↦ hm a) (fun i ↦ (hc i).mono fun _ h ↦ h.2)
  have hd : IsDiscrete (y '' E) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨V, hV, hv, ht⟩ := hf _ (hm a)
    let F := y '' {b ∈ E | y b ∈ V} \ {y a}
    have hF : IsClosed F := (ht.image y).sdiff.isClosed
    refine ⟨V \ F, hV.sdiff hF, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨⟨hv, fun h ↦ h.2 rfl⟩, mem_image_of_mem y ha⟩)⟩
    rintro _ ⟨hz, b, hb, rfl⟩
    exact of_not_not fun hn ↦ hz.2 ⟨⟨b, ⟨hb, hz.1⟩, rfl⟩, hn⟩
  exact not_countable_of_isStationary hE
    (((CountableSpread.out _ hd).preimage hy).mono (subset_preimage_image y E))

omit [T2Space X] in
/-- Strict positivity of a continuous function gives an open Lindelöf set in a compactum. -/
theorem lindelof_pos {f : X → ℝ} (hf : Continuous f) : IsLindelof {x | 0 < f x} := by
  let K (n : ℕ) := {x | 1 / ((n : ℝ) + 1) ≤ f x}
  have he : {x | 0 < f x} = ⋃ n, K n := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < f x from hx)
      exact mem_iUnion.mpr ⟨n, hn.le⟩
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact lt_of_lt_of_le (show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity) hn
  rw [he]
  exact isLindelof_iUnion_isCompact fun _ ↦ (isClosed_le continuous_const hf).isCompact

end TopologyByExample.TightReflection
