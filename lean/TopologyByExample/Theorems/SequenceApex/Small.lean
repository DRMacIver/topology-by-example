/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Real.Cardinality

/-!
# Continuous maps moving points to fewer than continuum many values

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal

variable {X : Type} [TopologicalSpace X]

/-- Every nonempty, relatively open, proper subset of a preconnected
subspace of a completely regular space has at least continuum many points. -/
theorem large_difference [CompletelyRegularSpace X] {A F : Set X} (ha : IsPreconnected A)
    (hf : IsClosed F) (hm : (A ∩ F).Nonempty) (hn : (A \ F).Nonempty) : 𝔠 ≤ #(A \ F : Set X) := by
  obtain ⟨x, hx, hx'⟩ := hn
  obtain ⟨y, hy, hy'⟩ := hm
  obtain ⟨f, hc, hz, ho⟩ := CompletelyRegularSpace.completely_regular x F hf hx'
  let g : X → ℝ := fun z ↦ f z
  have h : Ico (0 : ℝ) 1 ⊆ g '' (A \ F) := by
    intro t ht
    have hg : Continuous g := continuous_subtypeVal.comp hc
    have hz' : g x = 0 := congrArg Subtype.val hz
    have ho' (z : X) (h : z ∈ F) : g z = 1 := congrArg Subtype.val (ho h)
    obtain ⟨z, hz, he⟩ := ha.intermediate_value hx hy hg.continuousOn
      (show t ∈ Icc (g x) (g y) by rw [hz', ho' y hy']; exact ⟨ht.1, ht.2.le⟩)
    exact ⟨z, ⟨hz, fun h ↦ ht.2.ne (he.symm.trans (ho' z h))⟩, he⟩
  rw [← mk_Ico_real (zero_lt_one' ℝ)]
  exact (mk_le_mk_of_subset h).trans mk_image_le

/-- The image of the set of points moved by a map is small. -/
def Small (f : X → X) : Prop := #(f '' {x | f x ≠ x}) < 𝔠

namespace Small

variable [CompletelyRegularSpace X] {f : X → X} (h : Small f)
include h

/-- On a connected subset of a closed set, a continuous map with small
moved image either stays inside that closed set or leaves it entirely. -/
theorem preserves {U F : Set X} (hc : Continuous f) (hu : IsPreconnected U)
    (hf : IsClosed F) (hm : (f '' U ∩ F).Nonempty) (hs : U ⊆ F) : f '' U ⊆ F := by
  intro y hy
  by_contra hn
  have sub : f '' U \ F ⊆ f '' {x | f x ≠ x} := by
    rintro _ ⟨⟨x, hx, rfl⟩, hne⟩
    exact ⟨x, fun he ↦ hne (he.symm ▸ hs hx), rfl⟩
  exact h.not_ge ((large_difference (hu.image _ hc.continuousOn) hf hm
    ⟨y, hy, hn⟩).trans (mk_le_mk_of_subset sub))

/-- Every such map on a connected Tychonoff space is a retraction. -/
theorem idempotent [PreconnectedSpace X] [T2Space X] (hc : Continuous f) :
    ∀ x, f (f x) = f x := by
  intro x
  let F := insert (f (f x)) {y | f y = y}
  have hf : IsClosed F := by
    rw [show F = {f (f x)} ∪ {y | f y = y} by rw [singleton_union]]
    exact isClosed_singleton.union (isClosed_eq hc continuous_id)
  have hm : (range f ∩ F).Nonempty := ⟨_, mem_range_self (f x), Or.inl rfl⟩
  have sub : range f \ F ⊆ f '' {x | f x ≠ x} := by
    rintro _ ⟨⟨z, rfl⟩, hn⟩
    exact ⟨z, fun he ↦ hn (Or.inr (congrArg f he)), rfl⟩
  have hx : f x ∈ F := by
    by_contra hn
    exact h.not_ge ((large_difference (isPreconnected_range hc) hf hm
      ⟨_, mem_range_self x, hn⟩).trans (mk_le_mk_of_subset sub))
  exact hx.elim Eq.symm id

end Small

end TopologyByExample.SequenceApex
