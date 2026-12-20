/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.OCA
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.TinyBundle002

/-!
# Failure of open coloring on small subspaces of Baire space

The open graph axiom on subsets of the real line applies to subspaces of Baire
space via an embedding. Its regular-space version also implies open coloring on
separable metric spaces, whose discrete subsets are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RestrictedColoringPremises

open SpmAndArxivSurveys Opit2Ch18To37 SetTheory SelectionPrinciples

private theorem restricted (h : AxiomOGA) : OCAAleph1 := by
  intro X _ K ho hs
  let e := (isEmbedding_baireReal.homeomorphImage X).symm
  let f : ↥(baireReal '' X) → (ℕ → ℕ) := fun x => (e x).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hc : Continuous f := continuous_subtypeVal.comp e.continuous
  let G := (Prod.map f f) ⁻¹' K
  have hG : IsOpen G := ho.preimage (hc.prodMap hc)
  rcases h (baireReal '' X) G hG (fun x y hxy => hs (f x) (f y) hxy) with
    ⟨H, hn, hh⟩ | ⟨C, hu, hind⟩
  · left
    refine ⟨f '' H, ?_, ?_, ?_⟩
    · rintro _ ⟨x, _, rfl⟩
      exact (e x).property
    · exact fun hct => hn ((hct.preimage hf).mono (subset_preimage_image f H))
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hh x hx y hy (fun he => hne (congrArg f he))
  · right
    refine ⟨fun n => f '' C n, ?_, ?_⟩
    · intro x hx
      obtain ⟨z, hz⟩ := e.surjective ⟨x, hx⟩
      obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hu z
      exact mem_iUnion.mpr ⟨n, z, hn, congrArg Subtype.val hz⟩
    · rintro n _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hind n x hx y hy (fun he => hne (congrArg f he))

/-- TBE-OP-1535 requires full OCA and hence its restriction. -/
theorem reflection (h : ¬ OCAAleph1) : ¬ HrusakOcaOmegaSplittingReflectionConsistent :=
  fun hp => h (ocaAleph1_of_oca (oca_of_ocat (opit2OpenColoringAxiom_iff_ocat.mp hp.1)))

/-- TBE-OP-1728 implies full OCA on separable metric spaces. -/
theorem regular (h : ¬ OCAAleph1) :
    ¬ OngayValverdeConsistencyOgaRegularNoUncountableDiscrete := by
  intro hp
  apply h
  apply ocaAleph1_of_oca
  intro X _ _
  exact hp X fun D hd => (HereditarilyLindelofSpace.isLindelof D).countable_of_isDiscrete hd

/-- TBE-OP-1730 holds when the restriction fails, since OGA implies the restriction. -/
theorem ars (h : ¬ OCAAleph1) : OngayValverdeOgaImpliesOcaArs :=
  fun ho => (h (restricted ho)).elim

/-- TBE-OP-1961 has false premise when the restriction fails. -/
theorem frechet (h : ¬ OCAAleph1) :
    HrusakOcaOmegaSplittingImpliesSeparableFrechetMetrizable :=
  fun hp => (reflection h hp).elim

end TopologyByExample.OpenProblems.Resolved.RestrictedColoringPremises
