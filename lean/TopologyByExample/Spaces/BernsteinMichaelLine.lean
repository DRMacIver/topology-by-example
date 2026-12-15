/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BernsteinUncountableClosed
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Compactness.Lindelof

/-!
# The real line with the points of a Bernstein set isolated

Choose a Bernstein set `B ⊆ ℝ`: both `B` and its complement meet every uncountable closed subset
of `ℝ`. Refine the usual topology of the real line by making every point of `B` isolated. The
usual topology is coarser and metrizable, and the uncountably many isolated points of `B` violate
the countable chain condition. For Lindelöfness, given an open cover, the points outside `B` are
covered by usual open sets inside members of the cover; countably many of them already cover their
union `W`, and `ℝ \ W` is a closed subset of `B`, hence countable.

The declarations are in the namespace `TopologyByExample.BernsteinMichaelLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.BernsteinMichaelLine

open TopologyByExample.BernsteinUncountableClosed

/-- The real line in which the points of the Bernstein set are isolated. -/
@[ext]
structure Pt : Type where
  /-- The underlying real number. -/
  val : ℝ

/-- Open sets: every point outside the Bernstein set has a usual neighbourhood inside. -/
instance : TopologicalSpace Pt where
  IsOpen s := ∀ x ∈ s, x.val ∉ bern → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ Pt.val ⁻¹' U ⊆ s
  isOpen_univ x _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter s t hs ht x hx hb := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1 hb
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2 hb
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy ↦ ⟨hUs hy.1, hVt hy.2⟩⟩
  isOpen_sUnion S hS x hx hb := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS x hxs hb
    exact ⟨U, hU, hxU, hUs.trans (subset_sUnion_of_mem hsS)⟩

/-- The space is submetrizable. -/
theorem submetrizableSpace : SubmetrizableSpace Pt := by
  have hc : Continuous Pt.val := ⟨fun U hU x hx _ ↦ ⟨U, hU, hx, subset_rfl⟩⟩
  refine ⟨⟨TopologicalSpace.induced Pt.val inferInstance, continuous_iff_le_induced.1 hc, ?_⟩⟩
  exact @Topology.IsEmbedding.metrizableSpace Pt ℝ (TopologicalSpace.induced Pt.val inferInstance)
    _ _ Pt.val (@Topology.IsEmbedding.mk Pt ℝ (TopologicalSpace.induced Pt.val inferInstance) _
      Pt.val (@Topology.IsInducing.mk Pt ℝ (TopologicalSpace.induced Pt.val inferInstance) _
        Pt.val rfl) fun _ _ h ↦ Pt.ext h)

/-- The space does not satisfy the countable chain condition. -/
theorem not_ccc : ¬(∀ S : Set (Set Pt), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let S : Set (Set Pt) := (fun x ↦ {x}) '' (Pt.val ⁻¹' bern)
  have hS := h S (by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨fun y hy hyb ↦ ?_, singleton_nonempty x⟩
    rw [mem_singleton_iff.1 hy] at hyb
    exact absurd hx hyb) (by
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hxy
    exact disjoint_singleton.2 fun h ↦ hxy (by rw [h]))
  have hc : (Pt.val ⁻¹' bern).Countable :=
    (hS.preimage (f := fun x : Pt ↦ ({x} : Set Pt)) singleton_injective).mono
      fun x hx ↦ show ({x} : Set Pt) ∈ S from ⟨x, hx, rfl⟩
  apply not_countable_bern
  have : bern = Pt.val '' (Pt.val ⁻¹' bern) := by
    ext r
    exact ⟨fun hr ↦ ⟨⟨r⟩, hr, rfl⟩, fun ⟨x, hx, hxr⟩ ↦ hxr ▸ hx⟩
  rw [this]
  exact hc.image _

/-- The space is Lindelöf. -/
theorem lindelofSpace : LindelofSpace Pt := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  have hx : ∀ x : {x : Pt // x.val ∉ bern}, ∃ i, ∃ V : Set ℝ,
      IsOpen V ∧ x.val.val ∈ V ∧ Pt.val ⁻¹' V ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x.val))
    obtain ⟨V, hV, hxV, hVU⟩ := hU i x.val hi x.property
    exact ⟨i, V, hV, hxV, hVU⟩
  choose idx V hV hxV hVU using hx
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable V hV
  have hWc : ((⋃ x, V x)ᶜ).Countable := by
    by_contra hunc
    obtain ⟨r, hrW, hrb⟩ := meets_compl (isOpen_iUnion hV).isClosed_compl hunc
    exact hrW (mem_iUnion.2 ⟨⟨⟨r⟩, hrb⟩, hxV _⟩)
  have hy : ∀ r : ↥((⋃ x, V x)ᶜ), ∃ i, (⟨r.val⟩ : Pt) ∈ U i := fun r ↦
    mem_iUnion.1 (hcov (mem_univ _))
  choose jdx hjdx using hy
  have : Countable ↥((⋃ x, V x)ᶜ) := hWc.to_subtype
  refine ⟨idx '' T ∪ range jdx, (hT.image _).union (countable_range _), fun z _ ↦ ?_⟩
  by_cases hz : z.val ∈ ⋃ x, V x
  · rw [← hTU] at hz
    obtain ⟨x, hxT, hzx⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨idx x, Or.inl ⟨x, hxT, rfl⟩, hVU x hzx⟩
  · exact mem_iUnion₂.2 ⟨jdx ⟨z.val, hz⟩, Or.inr ⟨_, rfl⟩, hjdx _⟩

end TopologyByExample.BernsteinMichaelLine
