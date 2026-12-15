/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneDoubleUniform
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cellularity and extent in the uniform ultrafilter doubled Cantor space

The ultrafilter core and the open Cantor copy form a dense union.
Any disjoint open family has at most one member meeting the core,
and only countably many meeting the Cantor copy. A horizontal layer
of the core remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

private theorem open_core : IsOpenEmbedding core := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr ?_) core_injective ?_
  · intro U ho
    rcases (core ⁻¹' U).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · rw [h]
      exact isOpen_empty
    exact Or.inl (ho.1 ⟨x, hx⟩)
  intro A ha
  rcases UniformUltrafilterOmegaOne.isOpen_iff.mp ha with h | rfl
  · exact uniformDoubleDiagram.open_d _ h
  simp

theorem uniformDouble_tightness : ℵ₁ ≤ tightness UniformUltrafilterDoubledCantor :=
  uniform_tightness.trans (tightness_le_of_isEmbedding open_core.isEmbedding)

theorem uniformDouble_extent : ℵ₁ ≤ extent UniformUltrafilterDoubledCantor := by
  let g : OmegaOne → UniformUltrafilterDoubledCantor := fun a ↦ core (a, 0)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 0) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_zero 0 hx
  have hop (S : Set UniformUltrafilterDoubledCantor) (hs : (range g)ᶜ ⊆ S) : IsOpen S := by
    have hb (c) : base c ∈ S := hs (by simp [g])
    have ht (c) : dup c ∈ S := hs (by simp [g])
    have hf : core ⁻¹' S ∈ F := mem_of_superset hm (preimage_mono hs)
    refine ⟨fun _ ↦ hf, ?_, fun _ _ ↦ ⟨Set.univ, isOpen_univ, mem_univ _,
      fun c _ ↦ ht c, fun c _ _ ↦ hb c, hf⟩⟩
    rw [show base ⁻¹' S = Set.univ from eq_univ_of_forall hb]
    exact isOpen_univ
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

theorem uniformDouble_cellularity : cellularity UniformUltrafilterDoubledCantor ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := Doubled.c_basis
  have : Countable B := mk_le_aleph0_iff.mp hc
  rw [cellularity_le_iff le_rfl]
  intro U ho hd
  have h (u : U) : ∃ i : Option B,
      (i = none → core ⁻¹' u.val ∈ F) ∧
      ∀ b, i = some b → b.val.Nonempty ∧ base '' b.val ⊆ u.val := by
    obtain ⟨hU, hx⟩ := ho _ u.property
    rcases hx with ⟨x | x | x, hx⟩
    · exact ⟨none, fun _ ↦ hU.1 ⟨x, hx⟩, by simp⟩
    · obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ base ⁻¹' u.val from hx) hU.2.1
      refine ⟨some ⟨V, hv⟩, by simp, fun b h ↦ ?_⟩
      obtain rfl := Option.some.inj h
      exact ⟨⟨x, hm⟩, image_subset_iff.mpr hs⟩
    obtain ⟨_, _, _, _, _, hf⟩ := hU.2.2 x hx
    exact ⟨none, fun _ ↦ hf, by simp⟩
  choose f hf hg using h
  have hi : Function.Injective f := by
    intro u v huv
    by_contra hn
    have hd' : Disjoint u.val v.val :=
      hd u.property v.property (fun he ↦ hn (Subtype.ext he))
    cases hfu : f u with
    | none =>
      obtain ⟨i, hu, hv⟩ := Ultrafilter.nonempty_of_mem
        (inter_mem (hf u hfu) (hf v (huv.symm.trans hfu)))
      exact disjoint_left.mp hd' hu hv
    | some b =>
      obtain ⟨⟨x, hx⟩, hu⟩ := hg u b hfu
      have hv := (hg v b (huv.symm.trans hfu)).2
      exact disjoint_left.mp hd' (hu (mem_image_of_mem _ hx)) (hv (mem_image_of_mem _ hx))
  exact (mk_le_of_injective hi).trans mk_le_aleph0

assert_standard_axioms uniformDouble_extent
assert_standard_axioms uniformDouble_cellularity

end TopologyByExample.Cardinals.Standard
