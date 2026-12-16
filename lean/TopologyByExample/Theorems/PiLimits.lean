/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Sequences, well-ordered nets and countable compactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequenceLimits

variable {X : Type*} [TopologicalSpace X]

private theorem cofinal {I : Type*} [LinearOrder I] [Nonempty I] {D : Set I}
    (hd : D.Countable) (h : ∀ i : I, ∃ d ∈ D, i ≤ d) :
    ∃ s : ℕ → I, Tendsto s atTop atTop := by
  obtain ⟨i, hi, -⟩ := h (Classical.arbitrary I)
  have : Nonempty D := ⟨⟨i, hi⟩⟩
  have := hd.to_subtype
  obtain ⟨s, hs⟩ := exists_seq_tendsto (atTop : Filter D)
  refine ⟨fun n ↦ s n, tendsto_atTop.2 fun j ↦ ?_⟩
  obtain ⟨d, hd, hj⟩ := h j
  exact (hs.eventually (eventually_ge_atTop (⟨d, hd⟩ : D))).mono fun _ h ↦ hj.trans h

/-- Countable neighbourhoods reduce well-ordered convergence to sequences. -/
theorem sequential [LocallyCountableSpace X] [RadialMore.Pseudo X] : SequentialSpace X := by
  constructor
  intro A ha
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨b, hb⟩ := eventually_atTop.1 (ht hu)
  obtain ⟨s, ht'⟩ := cofinal (hc.preimage (Subtype.val_injective (p := (· ∈ S))))
    fun i ↦ ⟨max b i, hb _ (le_max_left _ _), le_max_right _ _⟩
  exact ha (fun n ↦ hs (s n).property) (ht.comp ht')

/-- Sequential discreteness rules out escaping a countable union of closed sets. -/
theorem pspace [SequentiallyDiscreteSpace X] [RadialMore.Pseudo X] : PSpace X := by
  constructor
  intro A ha
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  apply isClosed_compl_iff.mp
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht hx
  choose b hb using fun n ↦ eventually_atTop.1
    (ht ((hu n).mem_nhds (mem_iInter.mp hx n)))
  have hc (i : S) : ∃ d ∈ range b, i ≤ d := by
    by_contra! h
    exact hs i.property (mem_iInter.mpr fun n ↦ hb n i (h _ (mem_range_self n)).le)
  obtain ⟨s, ht'⟩ := cofinal (countable_range b) hc
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (ht.comp ht')).exists
  change (s n).val = x at hn
  exact hs (s n).property (hn.symm ▸ hx)

/-- Intersect a countably compact set with a convergent sequence and its limit. -/
theorem stronglyKC [SequentialSpace X] [UniqueSequentialLimitsSpace X] : StronglyKCSpace X := by
  have := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace (X := X)
  constructor
  intro A ha
  refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
  have hc : (A ∩ insert x (range u)).Countable :=
    ((countable_range u).insert x).mono inter_subset_right
  have hk := KCSpace.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hcc : IsCountablyCompact (A ∩ insert x (range u)) := by
    refine IsCountablyCompact.of_seq_clusterPt fun v hv ↦ ?_
    obtain ⟨a, ha, hp⟩ := ha.seq_clusterPt v (hv.mono fun _ h ↦ h.1)
    exact ⟨a, ⟨ha, hk.mem_of_mapClusterPt hp (hv.mono fun _ h ↦ h.2)⟩, hp⟩
  have hc' := KCSpace.isClosed_of_isCompact _ (hc.isLindelof.isCompact hcc)
  exact (hc'.mem_of_tendsto ht (.of_forall fun n ↦
    ⟨hu n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

/-- Histories in a countable dense subset suffice to produce a local base. -/
theorem first [WSpace X] [RegularSpace X] [SeparableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let B (p : Σ n : ℕ, Fin n → D) := interior (U p.1 (Subtype.val ∘ p.2))
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  constructor
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (interior_mem_nhds.mpr (hu _ _)) hp⟩
  obtain ⟨F, hf, hf', hs⟩ := exists_mem_nhds_isClosed_subset hv
  by_contra! h
  have he (n : ℕ) (t : Fin n → D) : {y : D | y.val ∈ B ⟨n, t⟩ ∧ y.val ∉ F}.Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (h ⟨n, t⟩ trivial)
    obtain ⟨z, hz, hD⟩ := hd.inter_open_nonempty (B ⟨n, t⟩ ∩ Fᶜ)
      (isOpen_interior.inter hf'.isOpen_compl) ⟨y, hy, fun h ↦ hy' (hs h)⟩
    exact ⟨⟨z, hD⟩, hz⟩
  obtain ⟨s, hplay⟩ := WSpace.play _ he
  have ht := hw (Subtype.val ∘ s) fun n ↦ interior_subset (hplay n).1
  obtain ⟨n, hn⟩ := (ht.eventually hf).exists
  exact (hplay n).2 hn

end TopologyByExample.SequenceLimits
