/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Integer potentials and hereditary unicoherence

We formulate the part of the tree condition used in the fixed-point argument.
On a pair of closed sets, each two-valued continuous function on the overlap
must be a difference of continuous integer-valued functions on the pieces.
Allowing pairs that need not cover the space gives hereditary unicoherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

/-- Every clopen partition of a closed overlap is realized by a difference
of two continuous integer-valued potentials. -/
def Split (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (R B G D : Set X), IsClosed R → IsClosed B → IsClosed G → IsClosed D →
    R ∩ B = G ∪ D → Disjoint G D →
    ∃ a b : X → ℤ, ContinuousOn a R ∧ ContinuousOn b B ∧
      (∀ x ∈ G, a x - b x = 1) ∧ (∀ x ∈ D, a x - b x = 0)

variable {X : Type*} [TopologicalSpace X]

lemma integer_constant {a : X → ℤ} {s : Set X} (hs : IsPreconnected s)
    (ha : ContinuousOn a s) {x y : X} (hx : x ∈ s) (hy : y ∈ s) :
    a x = a y :=
  (hs.image a ha).subsingleton (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- Closed connected sets in a split space have preconnected intersection. -/
theorem Split.inter (h : Split X) {R B : Set X} (hr : IsClosed R) (hb : IsClosed B)
    (hR : IsPreconnected R) (hB : IsPreconnected B) : IsPreconnected (R ∩ B) := by
  rw [isPreconnected_closed_iff]
  rintro C D hc hd hcov ⟨x, hx, hxc⟩ ⟨y, hy, hyd⟩
  by_contra hn
  have he : R ∩ B = (R ∩ B ∩ C) ∪ (R ∩ B ∩ D) := by
    rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hcov]
  have hdis : Disjoint (R ∩ B ∩ C) (R ∩ B ∩ D) :=
    Set.disjoint_left.mpr fun z h1 h2 => hn ⟨z, h1.1, h1.2, h2.2⟩
  obtain ⟨a, b, ha, hb', h1, h0⟩ := h _ _ _ _ hr hb
    ((hr.inter hb).inter hc) ((hr.inter hb).inter hd) he hdis
  have hf := h1 x ⟨hx, hxc⟩
  rw [integer_constant hR ha hx.1 hy.1, integer_constant hB hb' hx.2 hy.2,
    h0 y ⟨hy, hyd⟩] at hf
  exact zero_ne_one hf

/-- The arc between two points of a closed connected set lies in that set. -/
theorem Split.arc [T2Space X] (h : Split X) {s : Set X}
    (hs : IsClosed s) (hc : IsPreconnected s) {γ : I → X}
    (hγ : Continuous γ) (hi : Injective γ) {a b t : I}
    (ha : γ a ∈ s) (hb : γ b ∈ s) (hat : a ≤ t) (htb : t ≤ b) : γ t ∈ s := by
  have hpre : IsPreconnected (γ ⁻¹' s) := by
    rw [← (hγ.isClosedEmbedding hi).isEmbedding.isInducing.isPreconnected_image,
      image_preimage_eq_inter_range]
    exact h.inter hs (isCompact_range hγ).isClosed hc (isPreconnected_range hγ)
  exact hpre.ordConnected.out ha hb ⟨hat, htb⟩

end TopologyByExample.TreeDeformation
