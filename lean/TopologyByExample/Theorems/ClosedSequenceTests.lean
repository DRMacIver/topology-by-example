/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanTightClosures
import all TopologyByExample.Theorems.CompactSequenceBeta

/-!
# Closed images and relative sequential compactness

Countable fan tightness gives closed graphs on compact Hausdorff test
domains if the target has Gδ points and closed sequences. Closed
sequences also control countably compact subspaces of a pseudoradial
space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness.ClosedSequences

variable {X : Type*} [TopologicalSpace X]

/-- A Gδ image point supplies countably many closed neighbourhoods in the
domain whose images shrink to that point. -/
theorem graph [FanTightness .fin X] (h : ClosedSequences X)
    (hg : ∀ x : X, IsGδ ({x} : Set X))
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) : IsClosed {z : K × X | f z.1 = z.2} := by
  refine isClosed_of_closure_subset ?_
  rintro ⟨t, x⟩ hx
  obtain ⟨U, ho, hu⟩ := (hg (f t)).eq_iInter_nat
  have hm (n : ℕ) : f t ∈ U n := mem_iInter.mp (hu ▸ mem_singleton (f t)) n
  choose C hc hcl hs using fun n ↦ exists_mem_nhds_isClosed_subset
    ((ho n).preimage hf |>.mem_nhds (x := t) (hm n))
  let D (n : ℕ) := ⋂ i ≤ n, C i
  have hx' (n) : x ∈ closure (f '' D n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    have hd : D n ∈ 𝓝 t := (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hc i
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, he⟩ := mem_closure_iff_nhds.mp hx _
      (prod_mem_nhds hd hv)
    exact ⟨b, hb, a, ha, he⟩
  refine Eq.symm (h.mem_closures ?_ hx')
  intro W hw
  obtain ⟨V, hvw, hv, ht⟩ := mem_nhds_iff.mp hw
  have cover : (f ⁻¹' V)ᶜ ⊆ ⋃ i, (C i)ᶜ := by
    intro y hy
    by_contra hn
    have he : f y ∈ ({f t} : Set X) := by
      rw [hu]
      exact mem_iInter.mpr fun i ↦ hs i (by
        by_contra hi
        exact hn (mem_iUnion.mpr ⟨i, hi⟩))
    exact hy (show f y ∈ V from (mem_singleton_iff.mp he).symm ▸ ht)
  obtain ⟨s, hsub⟩ := (hv.preimage hf).isClosed_compl.isCompact.elim_finite_subcover
    (fun i ↦ (C i)ᶜ) (fun i ↦ (hcl i).isOpen_compl) cover
  filter_upwards [eventually_ge_atTop (s.sup id)] with n hn
  rintro _ ⟨y, hy, rfl⟩
  apply hvw
  by_contra he
  obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp (hsub (show y ∈ (f ⁻¹' V)ᶜ from he))
  exact hni (mem_iInter₂.mp hy i ((Finset.le_sup (f := id) hi).trans hn))

/-- Closed sequences suffice for the weak Hausdorff test under fan tightness
and countable pseudocharacter. -/
theorem weak [FanTightness .fin X] (h : ClosedSequences X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : WeakHausdorffSpace X := by
  constructor
  intro K _ _ _ f hf
  have he : range f = Prod.snd '' {z : K × X | f z.1 = z.2} := by
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨(a, f a), rfl, rfl⟩
    rintro ⟨⟨a, b⟩, hab, rfl⟩
    exact ⟨a, hab⟩
  rw [he]
  exact isClosedMap_snd_of_compactSpace _ (h.graph hg hf)

/-- Countably compact subsets are sequentially closed. -/
theorem seqClosed (h : ClosedSequences X) {A : Set X} (hc : IsCountablyCompact A) :
    IsSeqClosed A := by
  intro u x hu ht
  obtain ⟨y, hy, hp⟩ := hc.seq_clusterPt u (.of_forall hu)
  exact h.eq_cluster ht hp ▸ hy

/-- Countably compact subsets inherit sequential compactness even when
they are not known to be closed. -/
theorem seqCompact [RadialMore.Pseudo X] [UniqueSequentialLimitsSpace X]
    {A : Set X} (hc : IsCountablyCompact A) : IsSeqCompact A := by
  intro u hu
  obtain ⟨y, -, hp⟩ := hc.seq_clusterPt u (.of_forall hu)
  obtain ⟨x, -, φ, hm, ht⟩ := RadialMore.Pseudo.subsequence_in_open isOpen_univ (mem_univ y) hp
  exact ⟨x, of_pseudo.seqClosed hc (fun n ↦ hu (φ n)) ht, φ, hm, ht⟩

/-- Exclude the Stone–Čech compactification of the naturals by its sequences. -/
theorem no_beta [RadialMore.Pseudo X] [UniqueSequentialLimitsSpace X] :
    ¬ContainsBetaNat X := CompactSequence.no_beta fun _ hk _ ↦ seqCompact hk.isCountablyCompact

end TopologyByExample.FanTightness.ClosedSequences
