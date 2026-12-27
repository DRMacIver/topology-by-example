/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Three disjoint intervals meeting a connected set

In a space admitting a continuous injection into the line, at most two
disjoint connected sets can meet both a connected subset and its
complement. Of three disjoint intervals that meet an interval, the
middle one must be contained in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S T A B C : Set X}

/-- A real embedding of a subspace can be represented by an ambient
function whose continuity and injectivity are asserted only there. -/
theorem exists_continuousOn_injOn_real_of_embedding {e : S → ℝ} (he : IsEmbedding e) :
    ∃ f : X → ℝ, ContinuousOn f S ∧ InjOn f S := by
  let f := Function.extend (Subtype.val : S → X) e (fun _ ↦ (0 : ℝ))
  have hf (z : S) : f z = e z := Subtype.val_injective.extend_apply _ _ z
  refine ⟨f, continuousOn_iff_continuous_domRestrict.mpr
    (he.continuous.congr fun z ↦ (hf z).symm), ?_⟩
  intro x hx y hy h
  exact congrArg Subtype.val <| he.injective <|
    (hf ⟨x, hx⟩).symm.trans (h.trans (hf ⟨y, hy⟩))

/-- In a subset admitting a continuous injection into the line, one
of three disjoint connected sets meeting a connected set lies in it. -/
theorem three_intervals {Y : Type*} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    {f : X → Y} (hf : ContinuousOn f S) (hi : InjOn f S)
    (ht : T ⊆ S) (hT : IsPreconnected T)
    (ha : A ⊆ S) (hb : B ⊆ S) (hc : C ⊆ S)
    (hA : IsPreconnected A) (hB : IsPreconnected B) (hC : IsPreconnected C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    (hta : (A ∩ T).Nonempty) (htb : (B ∩ T).Nonempty) (htc : (C ∩ T).Nonempty) :
    A ⊆ T ∨ B ⊆ T ∨ C ⊆ T := by
  have mid {x y z : X} {D : Set X} (hx : x ∈ T) (hy : y ∈ D) (hz : z ∈ T)
      (hd : D ⊆ S) (hD : IsPreconnected D) (hx' : x ∉ D) (hz' : z ∉ D)
      (hxy : f x ≤ f y) (hyz : f y ≤ f z) : D ⊆ T := by
    intro w hw
    have h₁ : f x ≤ f w := by
      by_contra! h
      obtain ⟨u, hu, he⟩ := hD.intermediate_value hw hy (hf.mono hd) ⟨h.le, hxy⟩
      exact hx' (hi (hd hu) (ht hx) he ▸ hu)
    have h₂ : f w ≤ f z := by
      by_contra! h
      obtain ⟨u, hu, he⟩ := hD.intermediate_value hy hw (hf.mono hd) ⟨hyz, h.le⟩
      exact hz' (hi (hd hu) (ht hz) he ▸ hu)
    obtain ⟨u, hu, he⟩ := hT.intermediate_value hx hz (hf.mono ht) ⟨h₁, h₂⟩
    exact hi (ht hu) (hd hw) he ▸ hu
  obtain ⟨x, hx, hxt⟩ := hta
  obtain ⟨y, hy, hyt⟩ := htb
  obtain ⟨z, hz, hzt⟩ := htc
  have h₁ := disjoint_left.mp hab hx
  have h₂ := disjoint_left.mp hac hx
  have h₃ := disjoint_left.mp hbc hy
  have h₄ := disjoint_left.mp hab.symm hy
  have h₅ := disjoint_left.mp hac.symm hz
  have h₆ := disjoint_left.mp hbc.symm hz
  rcases le_total (f x) (f y) with hxy | hyx
  · rcases le_total (f y) (f z) with hyz | hzy
    · exact .inr (.inl (mid hxt hy hzt hb hB h₁ h₆ hxy hyz))
    rcases le_total (f x) (f z) with hxz | hzx
    · exact .inr (.inr (mid hxt hz hyt hc hC h₂ h₃ hxz hzy))
    exact .inl (mid hzt hx hyt ha hA h₅ h₄ hzx hxy)
  · rcases le_total (f x) (f z) with hxz | hzx
    · exact .inl (mid hyt hx hzt ha hA h₄ h₅ hyx hxz)
    rcases le_total (f y) (f z) with hyz | hzy
    · exact .inr (.inr (mid hyt hz hxt hc hC h₃ h₂ hyz hzx))
    exact .inr (.inl (mid hzt hy hxt hb hB h₆ h₁ hzy hyx))

end TopologyByExample
