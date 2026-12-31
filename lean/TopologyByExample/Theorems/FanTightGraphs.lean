/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoradialFan
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Theorems.CoverGames

/-!
# Closed graphs from countable fan tightness

Cluster points of convergent sequences are forced by subsequences in
a pseudoradial space. With unique limits, the graph of a map on a
first countable space can then be tested by a single fan selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X A : Type*} [TopologicalSpace X] [TopologicalSpace A]
  [UniqueSequentialLimitsSpace X] [RadialMore.Pseudo X]


/-- No point outside a converging sequence and its limit lies in its closure. -/
theorem closed_convergent {s : ℕ → X} {x : X} (hs : Tendsto s atTop (𝓝 x)) :
    IsClosed (insert x (range s)) := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra he
  have hne : y ≠ x := fun h ↦ he (.inl h)
  have hc : MapClusterPt y atTop s := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hu
    rw [Nat.frequently_atTop_iff_infinite]
    intro hf
    let F := insert x (s '' {i | s i ∈ U})
    have hF : IsClosed F := ((hf.image s).insert x).isClosed
    have hny : y ∉ F := fun h ↦ he (insert_subset_insert (image_subset_range _ _) h)
    obtain ⟨z, ⟨hz, hz'⟩, h⟩ := mem_closure_iff_nhds.mp hy _
      (inter_mem hu (hF.isOpen_compl.mem_nhds hny))
    rcases h with h | ⟨n, rfl⟩
    · exact hz' (.inl h)
    exact hz' (.inr ⟨n, hz, rfl⟩)
  obtain ⟨z, hz, φ, hφ, ht⟩ := RadialMore.Pseudo.subsequence_in_open
    isClosed_singleton.isOpen_compl (show y ∈ ({x} : Set X)ᶜ from hne) hc
  exact hz (UniqueSequentialLimitsSpace.eq_of_tendsto ht (hs.comp hφ.tendsto_atTop))

variable [FirstCountableTopology A] [hf : FanTightness .fin X]

/-- Every continuous map on a first countable space has closed graph. -/
theorem closed_graph {f : A → X} (hc : Continuous f) :
    IsClosed {p : A × X | f p.1 = p.2} := by
  refine isClosed_of_closure_subset ?_
  rintro ⟨a, x⟩ hx
  obtain ⟨B, hb⟩ := (𝓝 a).exists_antitone_basis
  by_contra hn
  let D (n) := f '' B n \ {x}
  have ht (n : ℕ) : x ∈ closure (D n) := by
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    have ha : a ∈ f ⁻¹' ({x} : Set X)ᶜ := hn
    have hm := inter_mem (hb.mem n)
      ((isClosed_singleton.isOpen_compl.preimage hc).mem_nhds ha)
    obtain ⟨⟨b, y⟩, ⟨⟨h, h'⟩, hu'⟩, hy⟩ := mem_closure_iff_nhds.mp hx _
      (prod_mem_nhds hm hu)
    exact ⟨f b, (show f b = y from hy).symm ▸ hu', ⟨b, h, rfl⟩, h'⟩
  obtain ⟨C, hs, h, hcl⟩ := (strong_of_pseudoradial hf).out x D ht
  change ∀ n, ∃ y, C n = {y} at h
  choose y he using h
  have hy (n) : y n ∈ D n := hs n ((he n).symm ▸ mem_singleton _)
  choose b hB hf' using fun n ↦ (hy n).1
  have hb' : Tendsto b atTop (𝓝 a) := by
    intro V hv
    exact (hb.eventually_subset hv).mono fun n h ↦ h (hB n)
  have hlim : Tendsto y atTop (𝓝 (f a)) := ((hc.tendsto a).comp hb').congr hf'
  have hm : x ∈ insert (f a) (range y) :=
    (closed_convergent hlim).closure_subset_iff.mpr (iUnion_subset fun n ↦
      (he n).subset.trans (singleton_subset_iff.mpr (.inr (mem_range_self n)))) hcl
  rcases hm with h | ⟨n, h⟩
  · exact hn (Eq.symm h)
  exact (hy n).2 h

/-- A compact first countable domain makes the map closed. -/
theorem closed_map [CompactSpace A] {f : A → X} (hc : Continuous f) : IsClosedMap f := by
  intro C hC
  have he : f '' C = Prod.snd '' ({p : A × X | f p.1 = p.2} ∩ (C ×ˢ univ)) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨(y, f y), ⟨rfl, hy, trivial⟩, rfl⟩
    rintro ⟨⟨y, z⟩, ⟨h, hy, -⟩, rfl⟩
    exact ⟨y, hy, h⟩
  rw [he]
  exact isClosedMap_snd_of_compactSpace _ ((closed_graph hc).inter (hC.prod isClosed_univ))

end TopologyByExample.FanTightness
