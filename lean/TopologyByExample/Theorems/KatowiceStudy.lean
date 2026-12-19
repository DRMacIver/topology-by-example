/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KatowiceStudyLocal

/-!
# Which local homeomorphisms exist between discrete remainders?

A subset of a discrete remainder is the image of a local homeomorphism
from another infinite discrete remainder if and only if it is a basic
clopen represented by a set of the domain's underlying cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology Cardinal PaperOmegaStar

namespace TopologyByExample.DiscreteRemainder

universe u

variable {X Y : Type u}

/-- The highest minimum in the clopen of an infinite set is attained
at the cardinality of that set. -/
public theorem exists_maximal_in_patch {A : Set X} (ha : A.Infinite) :
    ∃ p ∈ patch A, minMember p = #A := by
  have : Infinite A := infinite_coe_iff.mpr ha
  obtain ⟨q, hq⟩ := exists_uniform A
  have he := (isClopen_patch A).isOpen.isOpenEmbedding_subtypeVal.comp
    (patchHomeomorph A).isOpenEmbedding
  exact ⟨_, (patchHomeomorph A q).property,
    (minMember_localHomeomorph he.isLocalHomeomorph q).trans hq⟩

/-- The least member cardinality, as a function on a nonempty clopen,
has maximum equal to the size of the representative. -/
public theorem isGreatest_minMember_image_patch {A : Set X} (ha : A.Infinite) :
    IsGreatest (minMember '' patch A) (#A) := by
  refine ⟨exists_maximal_in_patch ha, ?_⟩
  rintro _ ⟨_, hp, rfl⟩
  exact minMember_le hp

variable [Infinite X]

/-- Every local homeomorphism of discrete remainders is subject to the same
cardinal inequality as an injection of their underlying sets. -/
public theorem mk_le_of_localHomeomorph {f : FreeUltrafilters X → FreeUltrafilters Y}
    (hf : IsLocalHomeomorph f) : #X ≤ #Y := by
  obtain ⟨p, hp⟩ := exists_uniform X
  exact ((minMember_localHomeomorph hf p).trans hp).symm.le.trans (minMember_le_total _)

/-- The first uncountable remainder admits no local homeomorphism to the
countable remainder. -/
public theorem no_localHomeomorph_omegaOne :
    ¬ ∃ f : FreeUltrafilters PaperOmegaStar.OmegaOne → FreeUltrafilters ℕ,
      IsLocalHomeomorph f := by
  have : Infinite PaperOmegaStar.OmegaOne := by
    by_contra! h
    exact omegaOne_uncountable inferInstance
  rintro ⟨_, hf⟩
  exact omegaOne_uncountable (Cardinal.mk_le_aleph0_iff.mp
    ((mk_le_of_localHomeomorph hf).trans_eq Cardinal.mk_nat))

/-- Existence of a local homeomorphism recovers the cardinal comparison. -/
public theorem exists_localHomeomorph_iff :
    (∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsLocalHomeomorph f) ↔ #X ≤ #Y := by
  refine ⟨fun ⟨_, hf⟩ ↦ mk_le_of_localHomeomorph hf, fun h ↦ ?_⟩
  obtain ⟨i⟩ := (Cardinal.le_def _ _).mp h
  obtain ⟨f, hf⟩ := exists_openEmbedding i.injective
  exact ⟨f, hf.isLocalHomeomorph⟩

/-- The same comparison characterises the existence of an open embedding. -/
public theorem exists_openEmbedding_iff :
    (∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsOpenEmbedding f) ↔ #X ≤ #Y := by
  refine ⟨fun ⟨_, hf⟩ ↦ mk_le_of_localHomeomorph hf.isLocalHomeomorph, fun h ↦ ?_⟩
  obtain ⟨i⟩ := (Cardinal.le_def _ _).mp h
  exact exists_openEmbedding i.injective

/-- Every clopen with a representative of the correct size is the image of
an open embedding. -/
public theorem openEmbedding_of_patch (U : Set (FreeUltrafilters Y))
    (h : ∃ B : Set Y, patch B = U ∧ #B = #X) :
    ∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsOpenEmbedding f ∧ range f = U := by
  obtain ⟨B, rfl, hb⟩ := h
  have : Infinite B := aleph0_le_mk_iff.mp ((aleph0_le_mk X).trans_eq hb.symm)
  obtain ⟨e⟩ := (homeomorphic_iff (X := X) (Y := B)).mpr
    (by simpa only [lift_id] using hb.symm)
  let g := e.trans (patchHomeomorph B)
  refine ⟨Subtype.val ∘ g, ((isClopen_patch B).isOpen.isOpenEmbedding_subtypeVal.comp
    g.isOpenEmbedding), ?_⟩
  rw [range_comp, g.surjective.range_eq, image_univ, Subtype.range_coe]

/-- An infinite discrete remainder maps by a local homeomorphism onto a
prescribed subset precisely for the clopens of the right size. -/
public theorem exists_localHomeomorph_range_iff (U : Set (FreeUltrafilters Y)) :
    (∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsLocalHomeomorph f ∧ range f = U) ↔
      ∃ B : Set Y, patch B = U ∧ #B = #X := by
  constructor
  · rintro ⟨f, hf, rfl⟩
    obtain ⟨B, hB⟩ := exists_patch (U := range f)
      ⟨(isCompact_range hf.continuous).isClosed, hf.isOpenMap.isOpen_range⟩
    obtain ⟨p, hp⟩ := exists_uniform X
    have hm : B ∈ (f p).val := show f p ∈ patch B from hB.symm ▸ mem_range_self p
    obtain ⟨q, hq, he⟩ := exists_maximal_in_patch (infinite_of_mem hm)
    obtain ⟨r, rfl⟩ := show q ∈ range f from hB ▸ hq
    refine ⟨B, hB, le_antisymm ?_ ?_⟩
    · exact (he.symm.trans (minMember_localHomeomorph hf r)).le.trans (minMember_le_total _)
    · exact ((minMember_localHomeomorph hf p).trans hp).symm.le.trans (minMember_le hm)
  · intro h
    obtain ⟨f, hf, he⟩ := openEmbedding_of_patch (X := X) U h
    exact ⟨f, hf.isLocalHomeomorph, he⟩

/-- Local homeomorphisms and open embeddings between discrete remainders
have the same possible images. -/
public theorem exists_openEmbedding_range_iff (U : Set (FreeUltrafilters Y)) :
    (∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsOpenEmbedding f ∧ range f = U) ↔
      ∃ B : Set Y, patch B = U ∧ #B = #X :=
  ⟨fun ⟨f, hf, he⟩ ↦ (exists_localHomeomorph_range_iff (X := X) U).mp
    ⟨f, hf.isLocalHomeomorph, he⟩, openEmbedding_of_patch U⟩

variable [Infinite Y]

/-- Surjective local homeomorphisms exist precisely for equal cardinals. -/
public theorem exists_surjective_localHomeomorph_iff :
    (∃ f : FreeUltrafilters X → FreeUltrafilters Y, IsLocalHomeomorph f ∧
      Function.Surjective f) ↔ #X = #Y := by
  constructor
  · rintro ⟨f, hf, honto⟩
    obtain ⟨q, hq⟩ := exists_uniform Y
    obtain ⟨p, rfl⟩ := honto q
    exact le_antisymm (mk_le_of_localHomeomorph hf)
      ((hq.symm.trans (minMember_localHomeomorph hf p)).le.trans (minMember_le_total _))
  · intro h
    obtain ⟨e⟩ := (homeomorphic_iff (X := X) (Y := Y)).mpr (by simpa only [lift_id] using h)
    exact ⟨e, e.isLocalHomeomorph, e.surjective⟩

/-- A homeomorphism preserves the locus of uniform ultrafilters. -/
public theorem uniform_homeomorph_iff (e : FreeUltrafilters X ≃ₜ FreeUltrafilters Y)
    (p : FreeUltrafilters X) :
    (∀ B ∈ (e p).val, #B = #Y) ↔ ∀ A ∈ p.val, #A = #X := by
  have h : #X = #Y := by
    simpa only [lift_id] using (homeomorphic_iff (X := X) (Y := Y)).mp ⟨e⟩
  rw [uniform_iff, uniform_iff, minMember_localHomeomorph e.isLocalHomeomorph, h]

end TopologyByExample.DiscreteRemainder
