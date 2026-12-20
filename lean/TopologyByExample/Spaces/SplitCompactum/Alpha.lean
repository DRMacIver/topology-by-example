/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Traces
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Diagonal selection in the splitting compactum

Discard finitely many natural points from each converging set. The remaining
countably many points have second-countable closure, so a simultaneous
diagonal selection is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitCompactum

/-- In fact one converging set captures almost all of each row. -/
theorem alphaOne : Alpha.Space .one Point := by
  constructor
  intro x s hs _
  let D := (⋃ n, s n) \ range principal
  have hc : D.Countable := (countable_iUnion fun i ↦ (hs i).1).mono sdiff_subset
  have hd : SecondCountableTopology (closure D) := secondCountable D hc (fun _ h ↦ h.2)
  have hi (n : ℕ) : (s n \ range principal).Infinite := by
    apply ((hs n).2.1.sdiff (finite_principal (hs n).2.2)).mono
    exact fun _ h ↦ ⟨h.1, fun hh ↦ h.2 ⟨h.1, hh⟩⟩
  have sub (n : ℕ) : s n \ range principal ⊆ D :=
    fun _ h ↦ ⟨mem_iUnion.mpr ⟨n, h.1⟩, h.2⟩
  have hx : x ∈ closure D := by
    by_contra hn
    apply hi 0
    apply ((hs 0).2.2 (closure D)ᶜ (isClosed_closure.isOpen_compl.mem_nhds hn)).subset
    exact fun _ h ↦ ⟨h.1, fun k ↦ k (subset_closure (sub 0 h))⟩
  let y : closure D := ⟨x, hx⟩
  let f : closure D → Point := Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal
  have hf' (n : ℕ) : s n \ range principal ⊆ range f :=
    fun z hz ↦ ⟨⟨z, subset_closure (sub n hz)⟩, rfl⟩
  let t (n : ℕ) := f ⁻¹' s n
  have ht (n : ℕ) : (t n).Countable ∧ (t n).Infinite ∧ Alpha.Converges y (t n) := by
    refine ⟨(hs n).1.preimage hf.injective,
      ((hi n).preimage (hf' n)).mono (preimage_mono sdiff_subset), ?_⟩
    intro U hu
    rw [hf.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact (((hs n).2.2 V hv).preimage hf.injective.injOn).subset
      fun _ h ↦ ⟨h.1, fun hv' ↦ h.2 (hvu hv')⟩
  obtain ⟨A, ha, hca, hia, hta, hka⟩ := Alpha.firstCountable.out y t ht (by simp)
  refine ⟨f '' A, ?_, hca.image f, hia.image hf.injective.injOn, ?_, ?_⟩
  · rintro _ ⟨a, h, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha h)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro U hu
    apply ((hta _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset
    rintro _ ⟨⟨z, hz, rfl⟩, hu⟩
    exact ⟨z, ⟨hz, hu⟩, rfl⟩
  · intro n
    apply ((finite_principal (hs n).2.2).union ((hka n).image f)).subset
    rintro z ⟨hz, hza⟩
    by_cases hp : z ∈ range principal
    · exact Or.inl ⟨hz, hp⟩
    obtain ⟨a, rfl⟩ := hf' n ⟨hz, hp⟩
    exact Or.inr ⟨a, ⟨hz, fun h ↦ hza ⟨a, h, rfl⟩⟩, rfl⟩

/-- In particular the compactum has the α₃ diagonal selection property. -/
theorem alphaThree : Alpha.Space .three Point :=
  Alpha.two_three (Alpha.one_two alphaOne)

end TopologyByExample.SplitCompactum
