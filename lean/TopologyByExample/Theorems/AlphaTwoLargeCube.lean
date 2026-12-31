/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import Mathlib.Topology.UrysohnsLemma

/-!
# A projection detecting a nonmetrizable dyadic compactum

Extend the binary coordinates of an embedded uncountable cube to real-valued
functions on the entire compactum. Their joint range cannot fit in a
second countable subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower

open CardinalCharacteristics

open CompactHausdorff

/-- The real product used for the projection. -/
abbrev Target := OmegaOne → ℝ

/-- A binary pattern in the real product. -/
def bits (b : OmegaOne → Bool) : Target := fun i ↦ if b i then 1 else 0

theorem not_small {A : Set Target} (ha : range bits ⊆ A) : ¬SecondCountableTopology A := by
  intro hs
  let f : (OmegaOne → Bool) → A := fun b ↦ ⟨bits b, ha (mem_range_self b)⟩
  have hf : Continuous f := (continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      (continuous_apply i)).subtype_mk _
  have hi : Injective f := by
    intro b c h
    refine funext fun i ↦ ?_
    have he : bits b i = bits c i := congrArg (fun z : A ↦ z.val i) h
    cases hb : b i <;> cases hc : c i <;> simp [bits, hb, hc] at he ⊢
  have : SecondCountableTopology (OmegaOne → Bool) :=
    (hf.isClosedEmbedding hi).isEmbedding.secondCountableTopology
  refine not_countablyTight_cantorCube_omegaOne ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range u, range_subset_iff.mpr hu, countable_range _,
    mem_closure_of_tendsto ht (Eventually.of_forall fun k ↦ mem_range_self k)⟩

variable {K : Type*} [TopologicalSpace K]

/-- The projection contains all binary patterns. -/
theorem cube_projection [hD : DyadicSpace K] (hn : ¬MetrizableSpace K) :
    ∃ p : K → Target, Continuous p ∧ range bits ⊆ range p := by
  have : CompactSpace K := hD.out.1
  have : T2Space K := hD.out.2.1
  obtain ⟨e, he⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hn
  let F (i : OmegaOne) (b : Bool) := e '' {x | x i = b}
  have hc (i b) : IsClosed (F i b) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image he.continuous).isClosed
  have hd (i) : Disjoint (F i false) (F i true) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, heq⟩
    have he' := he.injective heq
    exact Bool.false_ne_true (hx.symm.trans ((congrFun he'.symm i).trans hy))
  choose p hp₀ hp₁ _ using fun i ↦
    exists_continuous_zero_one_of_isClosed (hc i false) (hc i true) (hd i)
  refine ⟨fun x i ↦ p i x, continuous_pi fun i ↦ (p i).continuous, ?_⟩
  rintro _ ⟨b, rfl⟩
  refine ⟨e b, funext fun i ↦ ?_⟩
  cases h : b i
  · simpa [bits, h] using hp₀ i (mem_image_of_mem e (show b ∈ {x | x i = false} from h))
  simpa [bits, h] using hp₁ i (mem_image_of_mem e (show b ∈ {x | x i = true} from h))

end TopologyByExample.Alpha.LargeTower
