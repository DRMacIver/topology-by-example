/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.TinyBundle039
import all TopologyByExample.Theorems.CutPointExamples
import TopologyByExample.Theorems.CompactMultiplierD
import TopologyByExample.Theorems.TargetSpaceClosures

/-!
# D-spaces under uniform cones and line attachments

An apex neighbourhood leaves at most a closed positive slab to cover.
On attached lines, first cover the zero section. Each real line then
needs a kernel only away from a neighbourhood of zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace UniformCone

/-- The uniform-height cone is a D-space exactly when its base is. -/
theorem vanDouwenDSpace_iff : VanDouwenDSpace (UniformCone X) ↔ VanDouwenDSpace X := by
  refine ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_base, fun h N hn ↦ ?_⟩
  obtain ⟨δ, hδ, hs⟩ := exists_strip_subset ((hn apex).2.mem_nhds (hn apex).1)
  let e := slabMap (X := X) δ hδ
  have he : IsClosedEmbedding e := ⟨isEmbedding_slabMap δ hδ, isClosed_range_slabMap δ hδ⟩
  have : CompactSpace (Icc δ 1) := isCompact_iff_compactSpace.mp isCompact_Icc
  obtain ⟨D, hc, hd, hcov⟩ := h.prod_compact (Y := Icc δ 1) (fun z ↦ e ⁻¹' N (e z))
    (fun z ↦ ⟨(hn _).1, (hn _).2.preimage he.continuous⟩)
  have hk := he.isClosedMap D hc
  have ha : IsClosed ({apex} : Set (UniformCone X)) := isClosed_singleton_apex
  refine ⟨_, ha.union hk, subsingleton_singleton.isDiscrete.union
    (hd.image he.isEmbedding.isInducing) ha hk, eq_univ_of_forall fun z ↦ ?_⟩
  by_cases hz : height z < δ
  · exact mem_iUnion₂.mpr ⟨apex, Or.inl rfl, hs hz⟩
  have hz' : z ∈ range e := by
    rw [show range e = _ from range_slabMap δ hδ]
    exact le_of_not_gt hz
  obtain ⟨x, rfl⟩ := hz'
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, e ⁻¹' N (e y))
  exact mem_iUnion₂.mpr ⟨e y, Or.inr (mem_image_of_mem _ hy), hx⟩

end UniformCone

namespace AttachedLines

private theorem closedDiscrete_traces {S : Set (AttachedLines X)}
    (D : Set X) (hc : IsClosed D) (hd : IsDiscrete D) (hz : zeroSection ⁻¹' S ⊆ D)
    (F : X → Set ℝ) (hf : ∀ x, IsClosed (F x)) (hg : ∀ x, IsDiscrete (F x))
    (hl : ∀ x, line x ⁻¹' S ⊆ F x) : IsClosed S ∧ IsDiscrete S := by
  refine VanDouwenDSpace.closedDiscrete_of_subsets fun T ht ↦ isOpen_compl_iff.mp ?_
  apply open_iff.mpr
  exact ⟨(isClosed_of_subset_discrete_closed ((preimage_mono ht).trans hz) hd hc).isOpen_compl,
    fun x ↦ (isClosed_of_subset_discrete_closed
      ((preimage_mono ht).trans (hl x)) (hg x) (hf x)).isOpen_compl⟩

/-- Attaching a line at every point preserves and reflects the D-space property. -/
theorem vanDouwenDSpace_iff : VanDouwenDSpace (AttachedLines X) ↔ VanDouwenDSpace X := by
  classical
  refine ⟨fun h ↦ h.of_closedEmbedding closedEmbedding, fun h N hn ↦ ?_⟩
  obtain ⟨D, hc, hd, hcov⟩ := h (fun x ↦ zeroSection ⁻¹' N (zeroSection x))
    (fun x ↦ ⟨(hn _).1, (hn _).2.preimage continuous_zeroSection⟩)
  let U := ⋃ x ∈ D, N (zeroSection x)
  have hu : IsOpen U := isOpen_biUnion fun _ _ ↦ (hn _).2
  have hz (x : X) : zeroSection x ∈ U := by
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ y ∈ D, zeroSection ⁻¹' N (zeroSection y))
    exact mem_iUnion₂.mpr ⟨y, hy, hx⟩
  let M (x : X) (t : ℝ) := line x ⁻¹' (if t = 0 then U else N (line x t))
  have hm (x : X) (t : ℝ) : t ∈ M x t ∧ IsOpen (M x t) := by
    unfold M
    split
    · subst t
      exact ⟨hz x, hu.preimage (continuous_line x)⟩
    exact ⟨(hn _).1, (hn _).2.preimage (continuous_line x)⟩
  choose F hf hg hF using fun x ↦ TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1
    (M x) (hm x)
  let S := {p : AttachedLines X | p.height = 0 ∧ p.base ∈ D ∨
    p.height ≠ 0 ∧ p.height ∈ F p.base}
  have hs : IsClosed S ∧ IsDiscrete S := by
    apply closedDiscrete_traces D hc hd _ (fun x ↦ {0} ∪ F x)
      (fun x ↦ isClosed_singleton.union (hf x))
      (fun x ↦ subsingleton_singleton.isDiscrete.union (hg x) isClosed_singleton (hf x))
    · rintro x t (h | h)
      · exact Or.inl h.1
      exact Or.inr h.2
    rintro x (h | h)
    · exact h.2
    exact (h.1 rfl).elim
  refine ⟨S, hs.1, hs.2, eq_univ_of_forall ?_⟩
  rintro ⟨x, t⟩
  obtain ⟨s, hs, hm⟩ := mem_iUnion₂.mp ((hF x).symm ▸ mem_univ t : t ∈ ⋃ s ∈ F x, M x s)
  by_cases hzero : s = 0
  · have ht : line x t ∈ U := by simpa only [M, ite_eq_left hzero, mem_preimage] using hm
    obtain ⟨y, hy, hty⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨zeroSection y, Or.inl ⟨rfl, hy⟩, hty⟩
  exact mem_iUnion₂.mpr ⟨line x s, Or.inr ⟨hzero, hs⟩,
    by simpa only [M, ite_eq_right hzero, mem_preimage, line] using hm⟩

end AttachedLines

end TopologyByExample
