/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.TinyBundle008

/-!
# Alexandrov biconnected spaces are coherent

In an Alexandrov-discrete space every point `a` has a least open neighbourhood
`nhdsKer {a} = {b | b ⤳ a}`, which is compact. A compact saturated set is a finite union of such
sets, so coherence reduces to the compactness of `nhdsKer {a} ∩ nhdsKer {c}`.

Suppose this intersection `W` is not compact. Then neither of `a`, `c` specializes to the other,
and `W` contains points `w₁` and `w₂` with `w₂` not specializing to `w₁` (otherwise
`W = nhdsKer {w₁}`). The pairs `{w₁, a}` and `{w₂, c}` are disjoint, each has two points, and each
is connected since its first point specializes to its second. In a biconnected space the
complement of a connected set with two points is totally disconnected, which is a contradiction.
So an Alexandrov-discrete biconnected space is coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.AlexandrovBiconnectedCoherent

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set whose first point specializes to the second is preconnected. -/
theorem isPreconnected_pair_of_specializes {b a : X} (h : b ⤳ a) :
    IsPreconnected ({b, a} : Set X) := by
  apply (isPreconnected_singleton (x := b)).subset_closure (by simp)
  exact insert_subset (subset_closure (by simp))
    (singleton_subset_iff.2 (specializes_iff_mem_closure.1 h))

variable [AlexandrovDiscrete X]

/-- The least open neighbourhood of a point is compact. -/
theorem isCompact_nhdsKer_singleton (a : X) : IsCompact (nhdsKer {a}) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦
    ⟨a, mem_nhdsKer_singleton.2 (specializes_rfl), ?_⟩
  rw [← principal_nhdsKer_singleton]
  exact hf

/-- A saturated set contains the least open neighbourhood of each of its points. -/
theorem nhdsKer_subset_of_isSaturated {K : Set X} (hK : TopologyByExample.IsSaturated K)
    {x : X} (hx : x ∈ K) : nhdsKer {x} ⊆ K := by
  intro b hb
  rw [← hK]
  intro U hU
  exact (nhdsKer_singleton_subset_iff_mem_nhds.2 (hU.1.mem_nhds (hU.2 hx))) hb

variable [TopologyByExample.BiconnectedSpace X]

/-- In an Alexandrov-discrete biconnected space, the intersection of two least open
neighbourhoods is compact. -/
theorem isCompact_nhdsKer_inter (a c : X) : IsCompact (nhdsKer {a} ∩ nhdsKer {c}) := by
  by_contra hW
  have hac : ¬ a ⤳ c := fun h ↦ hW (by
    rw [inter_eq_left.2 (specializes_iff_nhdsKer_subset.1 h)]
    exact isCompact_nhdsKer_singleton a)
  have hca : ¬ c ⤳ a := fun h ↦ hW (by
    rw [inter_eq_right.2 (specializes_iff_nhdsKer_subset.1 h)]
    exact isCompact_nhdsKer_singleton c)
  obtain ⟨w₁, hw₁a, hw₁c⟩ : (nhdsKer {a} ∩ nhdsKer {c}).Nonempty :=
    ne_empty_iff_nonempty.1 fun h ↦ hW (h ▸ isCompact_empty)
  rw [mem_nhdsKer_singleton] at hw₁a hw₁c
  obtain ⟨w₂, ⟨hw₂a, hw₂c⟩, hw₂⟩ : ∃ w₂ ∈ nhdsKer {a} ∩ nhdsKer {c}, ¬ w₂ ⤳ w₁ := by
    by_contra h
    push Not at h
    refine hW ?_
    have : nhdsKer {a} ∩ nhdsKer {c} = nhdsKer {w₁} := by
      refine Subset.antisymm (fun z hz ↦ mem_nhdsKer_singleton.2 (h z hz)) fun z hz ↦ ?_
      rw [mem_nhdsKer_singleton] at hz
      exact ⟨mem_nhdsKer_singleton.2 (hz.trans hw₁a), mem_nhdsKer_singleton.2 (hz.trans hw₁c)⟩
    rw [this]
    exact isCompact_nhdsKer_singleton w₁
  rw [mem_nhdsKer_singleton] at hw₂a hw₂c
  have hs := isPreconnected_pair_of_specializes hw₁a
  have hns : ¬ ({w₁, a} : Set X).Subsingleton := fun h ↦
    hac ((h (by simp) (by simp) : w₁ = a) ▸ hw₁c)
  have ht := isPreconnected_pair_of_specializes hw₂c
  have htsub : ({w₂, c} : Set X) ⊆ ({w₁, a} : Set X)ᶜ := by
    intro z hz
    rcases hz with rfl | rfl
    · rintro (h | h)
      · exact hw₂ (h ▸ specializes_rfl)
      · exact hac (h ▸ hw₂c)
    · rintro (h | h)
      · exact hca (h ▸ hw₁a)
      · exact hac (h ▸ specializes_rfl)
  have hsub := BiconnectedSpace.isTotallyDisconnected_compl hs hns _ htsub ht
  exact hca ((hsub (by simp) (by simp) : w₂ = c) ▸ hw₂a)

/-- An Alexandrov-discrete biconnected space is coherent. -/
theorem coherentSpace : TopologyByExample.CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ hs₁ hK₂ hs₂ ↦ ?_⟩
  have hcov : ∀ K : Set X, K ⊆ ⋃ x ∈ K, nhdsKer {x} := fun K x hx ↦
    mem_biUnion hx (mem_nhdsKer_singleton.2 (specializes_rfl))
  obtain ⟨F₁, hF₁K, hF₁, hK₁F⟩ := hK₁.elim_finite_subcover_image
    (fun x _ ↦ isOpen_nhdsKer) (hcov K₁)
  obtain ⟨F₂, hF₂K, hF₂, hK₂F⟩ := hK₂.elim_finite_subcover_image
    (fun x _ ↦ isOpen_nhdsKer) (hcov K₂)
  have heq : K₁ ∩ K₂ = ⋃ x ∈ F₁, ⋃ y ∈ F₂, nhdsKer {x} ∩ nhdsKer {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (iUnion₂_subset fun x hx ↦ iUnion₂_subset fun y hy ↦
      inter_subset_inter (nhdsKer_subset_of_isSaturated hs₁ (hF₁K hx))
        (nhdsKer_subset_of_isSaturated hs₂ (hF₂K hy)))
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (hK₁F hz.1)
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (hK₂F hz.2)
    exact mem_biUnion hx (mem_biUnion hy ⟨hzx, hzy⟩)
  rw [heq]
  exact hF₁.isCompact_biUnion fun x _ ↦ hF₂.isCompact_biUnion fun y _ ↦ isCompact_nhdsKer_inter x y

end TopologyByExample.AlexandrovBiconnectedCoherent
