/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DenseProjection.Projection

/-!
# Factoring real functions through countable projections

Choose finite cylinders at each point of a countable dense subset to control the
values of the function. An initial segment containing these cylinders' coordinates
suffices to distinguish all pairs of distinct values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.DenseProjection

open TopologicalSpace

open FinallyDense

variable {G : AddSubgroup Cube}

theorem depends [SeparableSpace G] (hp : Full G) (f : G → ℝ) (hf : Continuous f) :
    ∃ b : OmegaOne, ∀ x y : G, proj G b x = proj G b y → f x = f y := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis ℝ
  obtain ⟨D, hd, hD⟩ := exists_countable_dense G
  have aux (U : B) (d : D) :
      ∃ s, f d ∈ U.val → ∀ z : G, z.val ∈ cyl s d.val.val → f z ∈ U.val := by
    by_cases h : f d ∈ U.val
    · obtain ⟨s, hs⟩ := local_cyl d.val
        (((hB.isOpen U.property).preimage hf).mem_nhds h)
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨∅, fun he ↦ (h he).elim⟩
  choose s hs using aux
  have : Countable B := hb.to_subtype
  have : Countable D := hd.to_subtype
  let J := ⋃ U, ⋃ d, (s U d : Set OmegaOne)
  have hc : J.Countable := countable_iUnion fun _ ↦
    countable_iUnion fun _ ↦ Finset.countable_toSet _
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
  refine ⟨b, fun x y he ↦ ?_⟩
  by_contra hne
  obtain ⟨V, W, hv, hw, hx, hy, hdis⟩ := t2_separation hne
  obtain ⟨U, hu, hxu, huv⟩ := hB.mem_nhds_iff.mp (hv.mem_nhds hx)
  have ho : IsOpen ((f ⁻¹' U) ∩ (proj G b ⁻¹' proj G b '' (f ⁻¹' W))) :=
    ((hB.isOpen hu).preimage hf).inter
      (((open_proj hp b) _ (hw.preimage hf)).preimage (continuous_proj _))
  obtain ⟨d, hd, hd', z, hz, hz'⟩ := hD.exists_mem_open ho ⟨x, hxu, y, hy, he.symm⟩
  refine Set.disjoint_left.mp hdis (huv (hs ⟨U, hu⟩ ⟨d, hd⟩ hd' z ?_)) hz
  intro i hi
  have h : i ≤ b := hb (mem_iUnion₂.mpr ⟨⟨U, hu⟩, ⟨d, hd⟩, hi⟩)
  exact congrFun hz' ⟨i, h⟩

theorem factor [SeparableSpace G] (hp : Full G) :
    IsRFactorizableGroup (Multiplicative G) := by
  intro f hf
  let F : G → ℝ := fun x ↦ f (Multiplicative.ofAdd x)
  have hF : Continuous F := hf
  obtain ⟨b, hb⟩ := depends hp F hF
  have : Countable (Iic b) := (OmegaOne.countable_Iic b).to_subtype
  let g := F ∘ invFun (proj G b)
  have he (x : G) : g (proj G b x) = F x := hb _ _ Function.apply_invFun_apply
  have hg : Continuous g :=
    ((open_proj hp b).isQuotientMap (continuous_proj b) (onto hp b)).continuous_iff.mpr
      (show Continuous (g ∘ proj G b) from (funext he : g ∘ proj G b = F).symm ▸ hF)
  exact ⟨Multiplicative (Iic b → ZMod 2), inferInstance, inferInstance,
    (proj G b).toMultiplicative, (fun u ↦ g u.toAdd), inferInstance, inferInstance,
    inferInstance, continuous_proj b, onto hp b, hg, fun x ↦ (he x.toAdd).symm⟩

end TopologyByExample.OpenProblems.Resolved.DenseProjection
