/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Spaces.SorgenfreyPlane

/-!
# Two-point transitivity and the countable power of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Set Topology OpenProblems.Solutions.ClopenTranslationSwap

/-- On a homogeneous totally separated space the stabilizer of a point acts
transitively on the remaining points. -/
theorem separated_stabilizer {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]
    [HomogeneousSpace X] (p x y : X) (hx : x ≠ p) (hy : y ≠ p) :
    ∃ f : X ≃ₜ X, f p = p ∧ f x = y := by
  by_cases he : x = y
  · exact ⟨Homeomorph.refl X, rfl, he⟩
  obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
  obtain ⟨A, ha, hxa, hya⟩ := exists_isClopen_of_totally_separated he
  obtain ⟨B, hb, hxb, hpb⟩ := exists_isClopen_of_totally_separated hx
  obtain ⟨C, hc, hyc, hpc⟩ := exists_isClopen_of_totally_separated hy
  let D := (A ∩ B) ∩ e ⁻¹' (Aᶜ ∩ C)
  have hd : IsClopen D := (ha.inter hb).inter ((ha.compl.inter hc).preimage e.continuous)
  have hxd : x ∈ D := ⟨⟨hxa, hxb⟩, show e x ∈ Aᶜ ∩ C by rw [hxy]; exact ⟨hya, hyc⟩⟩
  have dis : ∀ z ∈ D, e z ∉ D := fun _ hz hz' ↦ hz.2.1 hz'.1.1
  refine ⟨clopenSwap e D hd dis, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxd).trans hxy⟩
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hpb h.1.2
  · exact fun h ↦ hpc (e.apply_symm_apply p ▸ (show e (e.symm p) ∈ C from h.2.2))

/-- Homogeneity implies two-point transitivity in a totally separated space. -/
theorem stronglyTwoHomogeneous_of_totallySeparated {X : Type*} [TopologicalSpace X]
    [TotallySeparatedSpace X] [HomogeneousSpace X] : StronglyTwoHomogeneousSpace X where
  out a b x y hab hxy := by
    obtain ⟨e, h⟩ := HomogeneousSpace.out a x
    obtain ⟨f, hx, hy⟩ := separated_stabilizer x (e b) y
      (by rw [← h]; exact e.injective.ne hab.symm) hxy.symm
    exact ⟨e.trans f, by simp [h, hx], hy⟩

/-- The plane sits as a closed subspace by repeating its second coordinate. -/
theorem SorgenfreyLine.closedDiscrete_countablePower :
    ∃ s : Set (ℕ → SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧
      Cardinal.continuum ≤ Cardinal.mk s := by
  let f : SorgenfreyLine × SorgenfreyLine → ℕ → SorgenfreyLine :=
    fun p n ↦ if n = 0 then p.1 else p.2
  let g : (ℕ → SorgenfreyLine) → SorgenfreyLine × SorgenfreyLine := fun u ↦ (u 0, u 1)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using (continuous_fst (X := SorgenfreyLine)
        (Y := SorgenfreyLine))
    · simp only [f, ite_eq_right hn]
      exact continuous_snd
  have hg : Continuous g := (continuous_apply _).prodMk (continuous_apply _)
  have hl : Function.LeftInverse g f := by intro p; simp [g, f]
  have he : IsClosedEmbedding f := by
    refine ⟨IsEmbedding.of_leftInverse hl hg hf, ?_⟩
    have eq : range f = {u | f (g u) = u} := by
      ext u
      exact ⟨by rintro ⟨p, rfl⟩; exact congrArg f (hl p), fun h ↦ ⟨g u, h⟩⟩
    rw [eq]
    exact isClosed_eq (hf.comp hg) continuous_id
  obtain ⟨s, hs, hd, hc⟩ := exists_closed_discrete_continuum_le_prod
  exact ⟨f '' s, he.isClosedMap s hs, hd.image he.isEmbedding.isInducing,
    by rwa [Cardinal.mk_image_eq he.injective]⟩

end TopologyByExample
