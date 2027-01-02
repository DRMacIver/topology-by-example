/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Coupling
public import TopologyByExample.Forcing.Boolean.Quotient.CCC
public import TopologyByExample.Forcing.Boolean.Quotient.Extension
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The rest of an iteration as a forcing order of an intermediate model

An earlier stage of a finite-support iteration is completely embedded in a later one. The quotient
is a forcing order of the intermediate model with the countable chain condition. Its generic
filters are the generic filters of the later stage with the given restriction, and they give the
same extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α γ p q : ZFSet.{u}} {F G : Set ZFSet.{u}}

/-- The identity function of the earlier conditions. -/
private theorem exists_identity (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc (B.poset hγ).P (B.poset hα).P f ∧
      ∀ p ∈ (B.poset hγ).P, apply f p = p :=
  exists_selector_of_definable (B.poset hγ).P_mem (B.poset hα).P_mem (P := fun p y ↦ y = p)
    (by zfdef) fun p hp ↦ ⟨p, domain_mono hα hγ hs hp, rfl⟩

/-- An earlier stage is completely embedded in a later one. -/
noncomputable def stageEmbedding (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α) :
    CompleteEmbedding (B.poset hγ) (B.poset hα) where
  fn := (exists_identity hα hγ hs).choose
  fn_mem := (exists_identity hα hγ hs).choose_spec.1
  isFunc := (exists_identity hα hγ hs).choose_spec.2.1
  map_one := (exists_identity hα hγ hs).choose_spec.2.2 _ (B.poset hγ).one_mem_P
  mono := fun p hp q hq hle ↦ by
    have h := (exists_identity hα hγ hs).choose_spec.2.2
    rw [h p hp, h q hq]
    exact (fsIter_le_iff_of_mem hα hγ hs hp hq).mpr hle
  incompat := fun p hp q hq hn ⟨r, hr, h1, h2⟩ ↦ by
    have h := (exists_identity hα hγ hs).choose_spec.2.2
    rw [h p hp] at h1
    rw [h q hq] at h2
    obtain ⟨G, hG, hrG⟩ := exists_generic M (B.poset hα) hr
    have hK := res_generic hα hγ hs hG
    obtain ⟨t, ht, h3, h4⟩ := hK.directed ⟨hG.upward hrG h1.mem_right h1, hp⟩
      ⟨hG.upward hrG h2.mem_right h2, hq⟩
    exact hn ⟨t, hK.subset ht, h3, h4⟩
  reduction := fun p hp ↦ by
    have h := (exists_identity hα hγ hs).choose_spec.2.2
    refine ⟨restrict p γ, restrict_mem_domain hα hγ hs hp, fun q hq hle ↦ ?_⟩
    rw [h q hq]
    obtain ⟨K, hK, hqK⟩ := exists_generic M (B.poset hγ) hq
    obtain ⟨G, hG, hpG, hr⟩ := exists_extend hα hγ hs hK hp (hK.upward hqK hle.mem_right hle)
    have hqG : q ∈ B.res G γ := hr ▸ hqK
    obtain ⟨r, hr, h1, h2⟩ := hG.directed hqG.1 hpG
    exact ⟨r, hG.subset hr, h1, h2⟩

theorem stageEmbedding_apply (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hp : p ∈ fsDomain M.carrier γ) : apply (stageEmbedding hα hγ hs).fn p = p :=
  (exists_identity hα hγ hs).choose_spec.2.2 p hp

/-- The restriction of a filter is its preimage. -/
theorem stageEmbedding_preimage (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α) :
    (stageEmbedding hα hγ hs).preimage G = B.res G γ := by
  ext p
  constructor
  · rintro ⟨hp, h⟩
    exact ⟨stageEmbedding_apply hα hγ hs hp ▸ h, hp⟩
  · rintro ⟨h, hp⟩
    exact ⟨hp, (stageEmbedding_apply hα hγ hs hp).symm ▸ h⟩

/-- The part of the iteration after `γ`, as a forcing order of the extension by `F`. -/
noncomputable def tail (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hF : IsGeneric (B.poset hγ) F) : ForcingPoset (M.extend _ hF).carrier :=
  (stageEmbedding hα hγ hs).quotient hF

variable (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α) (hF : IsGeneric (B.poset hγ) F)

theorem tail_hasCCC : HasCCC (M.extend _ hF).carrier (tail hα hγ hs hF) :=
  (stageEmbedding hα hγ hs).quotient_hasCCC hF (B.hasCCC hα)

/-- The generic filters of the later part are those of the iteration with the given earlier part. -/
theorem tail_generic_iff :
    IsGeneric (tail hα hγ hs hF) G ↔ IsGeneric (B.poset hα) G ∧ B.res G γ = F := by
  rw [tail, CompleteEmbedding.quotient_generic_iff, stageEmbedding_preimage]

/-- The later part and the whole iteration give the same model. -/
theorem tail_extend (hG : IsGeneric (tail hα hγ hs hF) G) :
    ((M.extend _ hF).extend _ hG).carrier = B.ext α G := by
  have h := (stageEmbedding hα hγ hs).extend_generic_of_quotient hF hG
  exact congrArg CTM.carrier h

/-- Conditions of the later part are conditions of the iteration. -/
theorem tail_subset (hp : p ∈ (tail hα hγ hs hF).P) : p ∈ fsDomain M.carrier α :=
  (((stageEmbedding hα hγ hs).mem_quotient hF).mp hp).1

assert_standard_axioms tail_generic_iff
assert_standard_axioms tail_extend

end TopologyByExample.Forcing.Book
