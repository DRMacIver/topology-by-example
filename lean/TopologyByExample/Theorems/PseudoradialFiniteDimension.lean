/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeExpand
public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactIntersections
import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Simultaneous limits of subsequences in finite dimension

In a pseudoradial R₀ space, failure of sequential compactness on a countably
compact subset produces subsequences converging simultaneously to arbitrarily
many points with pairwise disjoint closures. Finite dimension rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.RadialMore.Pseudo

variable {X : Type*} [TopologicalSpace X] [Pseudo X] {K : Set X}

private theorem many_limits [R0Space X] (hk : IsCountablyCompact K) {u : ℕ → X}
    (hu : ∀ n, u n ∈ K)
    (hn : ¬ ∃ z ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 z))
    (m : ℕ) : ∃ (φ : ℕ → ℕ) (x : Fin m → X), StrictMono φ ∧
      (∀ i, Tendsto (u ∘ φ) atTop (𝓝 (x i))) ∧
      Pairwise fun i j ↦ Disjoint (closure {x i}) (closure {x j}) := by
  induction m with
  | zero => exact ⟨id, Fin.elim0, strictMono_id, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
  | succ m ih =>
    obtain ⟨φ, x, hφ, hx, hd⟩ := ih
    obtain ⟨p, hp, hcl⟩ := hk.seq_clusterPt (u ∘ φ) (Eventually.of_forall fun _ ↦ hu _)
    let F (i : Fin m) := closure ({x i} : Set X)
    have ho : IsOpen (⋃ i, F i)ᶜ :=
      (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure).isOpen_compl
    have hpo : p ∈ (⋃ i, F i)ᶜ := by
      intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact hn ⟨p, hp, φ, hφ, (hx i).mono_right (specializes_iff_mem_closure.mpr hi)⟩
    obtain ⟨y, hy, ψ, hψ, ht⟩ := subsequence_in_open ho hpo hcl
    have hdis (i) : Disjoint (closure {y}) (F i) := by
      refine disjoint_left.mpr fun w hw hi ↦ hy (mem_iUnion.mpr ⟨i, ?_⟩)
      exact ((specializes_iff_mem_closure.mpr hi).trans
        (specializes_iff_mem_closure.mpr hw).symm).mem_closure
    refine ⟨φ ∘ ψ, Fin.cons y x, hφ.comp hψ, ?_, ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact ht
      | succ i =>
        rw [Fin.cons_succ]
        exact (hx i).comp hψ.tendsto_atTop
    intro i j hij
    cases i using Fin.cases <;> cases j using Fin.cases
    · exact (hij rfl).elim
    · simpa only [Fin.cons_zero, Fin.cons_succ] using hdis _
    · simpa only [Fin.cons_zero, Fin.cons_succ] using (hdis _).symm
    · simpa only [Fin.cons_succ] using hd (fun h ↦ hij (congrArg Fin.succ h))

/-- In finite dimension, symmetric specialisation suffices to make countably
compact subsets of a pseudoradial space sequentially compact. -/
theorem isSeqCompact_of_finiteDimensional [R0Space X] [h : FiniteDimensionalSpace X]
    (hk : IsCountablyCompact K) : IsSeqCompact K := by
  intro u hu
  by_contra hn
  obtain ⟨d, hd⟩ := h.out
  obtain ⟨φ, x, -, hx, hdis⟩ := many_limits hk hu hn (d + 2)
  obtain ⟨U, ho, hs, hem⟩ := Escape.expand hd (fun i ↦ closure {x i})
    (fun _ ↦ isClosed_closure) hdis
  have ht (i) : U i ∈ map (u ∘ φ) atTop :=
    hx i ((ho i).mem_nhds (hs i (subset_closure rfl)))
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem (iInter_mem.mpr ht)
  exact hem z (mem_iInter.mp hz)

omit [Pseudo X] in
private theorem no_beta (hs : ∀ A : Set X, IsCountablyCompact A → IsSeqCompact A) :
    ¬ ContainsBetaNat X := by
  intro h
  obtain ⟨f, hf⟩ := h.out
  have hc := hs _ (isCompact_univ.image hf.continuous).isCountablyCompact
  apply StoneCechNaturals.not_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨_, ⟨p, -, rfl⟩, φ, hφ, hy⟩ := hc (x := f ∘ u) fun n ↦ ⟨u n, trivial, rfl⟩
  exact ⟨p, mem_univ p, φ, hφ, hf.tendsto_nhds_iff.mpr hy⟩

/-- No finite-dimensional pseudoradial R₀ space contains a copy of βℕ. -/
theorem no_beta_of_finiteDimensional [R0Space X] [FiniteDimensionalSpace X] :
    ¬ ContainsBetaNat X :=
  no_beta fun _ ↦ isSeqCompact_of_finiteDimensional

/-- A pseudoradial space with unique sequential limits cannot contain a copy of βℕ. -/
theorem no_beta_of_uniqueSequentialLimits [UniqueSequentialLimitsSpace X] :
    ¬ ContainsBetaNat X :=
  no_beta fun _ ↦ CompactGDelta.seqCompact_of_pseudoradial

end TopologyByExample.RadialMore.Pseudo
