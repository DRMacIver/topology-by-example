/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
import TopologyByExample.Theorems.SparseTwin010
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma

/-!
# Zero-dimensional perfect images of M₀ spaces

An M₀ basis expresses each open set as a countable union of clopen sets.
This gives normality, so the two tests for dimension zero agree in the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PerfectImagesOfMZero

variable {X : Type} [TopologicalSpace X]

private theorem decomposition (h : Opit2Ch01To17.IsM0Space X) {U : Set X}
    (hu : IsOpen U) : ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ U = ⋃ n, V n := by
  obtain ⟨-, -, ι, B, hb, hbase⟩ := h
  let J (n : ℕ) := {i | B n i ⊆ U}
  refine ⟨fun n => ⋃ i ∈ J n, B n i, ?_, ?_⟩
  · intro n
    refine ⟨?_, isOpen_iUnion fun i => isOpen_iUnion fun _ => ((hb n).2 i).isOpen⟩
    apply isClosed_of_closure_subset
    rw [(hb n).1]
    exact iUnion₂_mono fun i _ => ((hb n).2 i).isClosed.closure_subset
  · refine Subset.antisymm ?_ (iUnion_subset fun n => iUnion₂_subset fun i hi => hi)
    intro x hx
    obtain ⟨S, hs, hxs, hsu⟩ := hbase.exists_subset_of_mem_open hx hu
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hs
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hsu, hxs⟩⟩

private theorem normal (h : Opit2Ch01To17.IsM0Space X) : NormalSpace X := by
  refine ⟨fun A B ha hb hd => ?_⟩
  obtain ⟨U, hu, eu⟩ := decomposition h hb.isOpen_compl
  obtain ⟨V, hv, ev⟩ := decomposition h ha.isOpen_compl
  let sep (s t : ℕ → Set X) := ⋃ n, s n \ ⋃ m ∈ Finset.range (n + 1), t m
  have ho {s t : ℕ → Set X} (hs : ∀ n, IsClopen (s n)) (ht : ∀ n, IsClopen (t n)) :
      IsOpen (sep s t) := isOpen_iUnion fun n => (hs n).isOpen.sdiff
    (isClosed_biUnion_finset fun i _ => (ht i).isClosed)
  have inc {s t : ℕ → Set X} {x : X} (hs : x ∈ ⋃ n, s n) (ht : x ∉ ⋃ n, t n) :
      x ∈ sep s t := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    refine mem_iUnion.mpr ⟨n, hn, fun hx => ht ?_⟩
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion.mpr ⟨i, hi⟩
  refine ⟨sep U V, sep V U, ho hu hv, ho hv hu, ?_, ?_, disjoint_left.mpr ?_⟩
  · exact fun x hx => inc (eu ▸ disjoint_left.mp hd hx) (ev ▸ fun hn => hn hx)
  · exact fun x hx => inc (ev ▸ disjoint_left.mp hd.symm hx) (eu ▸ fun hn => hn hx)
  · intro x hx hy
    obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hy
    rcases le_total m n with hmn | hnm
    · exact hn' (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le hmn), hm⟩)
    · exact hm' (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hnm), hn⟩)

private theorem dimZero [NormalSpace X] (h : StronglyZeroDimensional X) :
    CoveringDimLe 0 X := by
  intro k U hu hc
  obtain ⟨V, hv, -, hs⟩ := exists_iUnion_eq_closure_subset hu (fun _ => toFinite _) hc
  choose f hf hg _ using fun i => exists_continuous_zero_one_of_isClosed
    (hu i).isClosed_compl isClosed_closure (disjoint_compl_left_iff_subset.mpr (hs i))
  have hcov : (⋃ i, {x | f i x ≠ 0}) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨i, (show f i x = 1 from hg i (subset_closure hi)).trans_ne one_ne_zero⟩
  obtain ⟨m, D, hd, hdc⟩ := h k f hcov
  obtain ⟨p, hp, hpd⟩ := Dimension.exists_continuous_fin_of_clopen_cover D
    (fun j => (hd j).1) hdc
  refine ⟨m, fun j => p ⁻¹' {j}, fun j => ⟨(isOpen_discrete _).preimage hp, ?_⟩,
    eq_univ_of_forall fun x => mem_iUnion.mpr ⟨p x, rfl⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (hd j).2
    refine ⟨i, fun x hx => ?_⟩
    change p x = j at hx
    subst j
    by_contra hn
    exact hi (hpd x) (hf i hn)
  · intro x
    exact ncard_le_one_iff_subsingleton.mpr fun i hi j hj =>
      (show p x = i from hi).symm.trans hj

private theorem stronglyZero (h : CoveringDimLe 0 X) : StronglyZeroDimensional X := by
  intro k f hc
  obtain ⟨m, D, hd, he, hm⟩ := h k _ (fun i => isOpen_ne_fun (f i).continuous continuous_const) hc
  refine ⟨m, D, fun j => ⟨⟨?_, (hd j).1⟩, (hd j).2⟩, he⟩
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he ▸ mem_univ x)
  refine ⟨D i, fun y hy hy' => ?_, (hd i).1, hi⟩
  have hij : i = j := ncard_le_one_iff_subsingleton.mp (hm y) hy hy'
  exact hx (hij ▸ hi)

/-- A perfect image of an M₀ space is normal, so testing dimension with
finite cozero covers or finite open covers gives the same question. -/
public theorem gruenhage :
    Opit2Ch01To17.GruenhageStronglyZeroDimPerfectImageM0IsM0 ↔
      PearlTopologyProceedings1.PearlClassic4ZeroDimPerfectImageOfM0IsM0 := by
  constructor
  · intro h A B t u f ha hr ht hf hd
    exact h B hr ht (stronglyZero hd) ⟨A, t, f, ha, hf⟩
  · rintro h B u hr ht hd ⟨A, t, f, ha, hf⟩
    have := normal ha
    have := normalSpace_of_closed_continuous_surjective hf.1 hf.2.1 hf.2.2.1
    exact h A B f ha hr ht hf (dimZero hd)

end TopologyByExample.OpenProblems.Resolved.PerfectImagesOfMZero
