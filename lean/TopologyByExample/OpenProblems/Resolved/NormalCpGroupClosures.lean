/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpGroupClosures
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.Theorems.TinyBundle071

/-!
# Countably compact groups with normal pointwise function space

For a closed C-embedded subspace S of a Tychonoff space X, normality of
Cₚ(X) passes to Cₚ(S). By Deklan Webster's countable box lemma in NormalDense,
closed sets upstairs can be distinguished using only countably many coordinates.
In a finite box the coordinates outside S can be prescribed independently
of the trace on S. The remaining coordinates therefore suffice to separate
the closed sets downstairs in a metrizable image.

This gives the normal version of the subgroup reduction for Problems 9.8.5
and 9.8.6 of Arhangel'skii and Tkachenko.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpGroupClosures

open ArhangelskiiTkachenkoGroups2

section Restriction

variable {X : Type} [TopologicalSpace X]

private def restrict (S : Set X) (g : CpSpace X) : CpSpace S :=
  ⟨g.val ∘ Subtype.val, g.property.comp continuous_subtypeVal⟩

private theorem continuous_restrict (S : Set X) : Continuous (restrict S) := by
  apply Continuous.subtype_mk
  exact continuous_pi fun x ↦ (continuous_apply (x : X)).comp continuous_subtypeVal

private def coord {S : Set X} (E : Set S) (f : CpSpace S) (x : E) : ℝ := f.val x.val

private theorem continuous_coord {S : Set X} (E : Set S) : Continuous (coord E) :=
  continuous_pi fun x ↦ (continuous_apply x.val).comp
    (continuous_subtypeVal : Continuous (Subtype.val : CpSpace S → S → ℝ))

variable [T35Space X] {S : Set X}

private theorem prescribe (hS : IsClosed S) (he : Function.Surjective (restrict S))
    (f : CpSpace S) (g : CpSpace X) (F : Finset X) :
    ∃ b : CpSpace X, restrict S b = f ∧ ∀ x ∈ F, x ∉ S → b.val x = g.val x := by
  obtain ⟨u, rfl⟩ := he f
  obtain ⟨v, hv, hvS⟩ := PointwiseFunctionSpace.exists_interpolant_on
    (F.finite_toSet.sdiff (t := S)) (fun x ↦ g.val x - u.val x) 0 hS.isOpen_compl
    (fun _ hx ↦ hx.2)
  refine ⟨⟨fun x ↦ u.val x + v.toFun x, u.property.add v.toContinuousMap.continuous⟩,
    Subtype.ext (funext fun x ↦ ?_), fun x hx hxs ↦ ?_⟩
  · change u.val x + v.toFun x = u.val x
    rw [hvS x (not_not.mpr x.property), add_zero]
  · change u.val x + v.toFun x = g.val x
    rw [hv x ⟨hx, hxs⟩, add_comm, sub_add_cancel]

/-- Separate L from the lifts of A, retaining only coordinates on S. -/
private theorem avoid [NormalSpace (CpSpace X)] (hS : IsClosed S)
    (he : Function.Surjective (restrict S)) {L : Set (CpSpace X)} {A : Set (CpSpace S)}
    (hl : IsClosed L) (ha : IsClosed A) (hd : Disjoint L (restrict S ⁻¹' A)) :
    ∃ D : Set S, D.Countable ∧ ∀ E : Set S, D ⊆ E → ∀ g ∈ L,
      coord E (restrict S g) ∉ closure (coord E '' A) := by
  classical
  have hden : IsDenseInducing (Subtype.val : CpSpace X → X → ℝ) := by
    refine ⟨⟨rfl⟩, ?_⟩
    refine (PointwiseFunctionSpace.denseRange_toFun (X := X) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  obtain ⟨J, _, F, I, hI, hL, hA⟩ :=
    Resolved.NormalDense.exists_boxes (L := CpSpace X) hden hl
      (ha.preimage (continuous_restrict S)) hd
  let D := ⋃ j : J, (Subtype.val : S → X) ⁻¹' (F j : Set X)
  have hc : D.Countable := countable_iUnion fun j ↦
    (F j).countable_toSet.preimage Subtype.val_injective
  refine ⟨D, hc, fun E hE g hg hm ↦ ?_⟩
  obtain ⟨j, hj⟩ := hL g hg
  let T := {x : E | x.val.val ∈ F j}
  have ht : T.Finite := (F j).finite_toSet.preimage
    (show Function.Injective (fun x : E ↦ x.val.val) from
      Subtype.val_injective.comp Subtype.val_injective).injOn
  let W : Set (E → ℝ) := ⋂ x ∈ T, (fun p : E → ℝ ↦ p x) ⁻¹' I j x.val.val
  have ho : IsOpen W :=
    ht.isOpen_biInter fun x _ ↦
      (hI j x.val.val).preimage (continuous_apply x)
  have hw : coord E (restrict S g) ∈ W := mem_iInter₂.mpr fun x hx ↦ hj x.val.val hx
  obtain ⟨_, hp, f, hf, rfl⟩ := mem_closure_iff.mp hm W ho hw
  obtain ⟨b, hb, hbg⟩ := prescribe hS he f g (F j)
  refine hA b (show restrict S b ∈ A by rw [hb]; exact hf) j fun x hx ↦ ?_
  by_cases hxs : x ∈ S
  · let t : S := ⟨x, hxs⟩
    let y : E := ⟨t, hE (mem_iUnion.mpr ⟨j, hx⟩)⟩
    have hy : y ∈ T := hx
    have hfy : f.val t ∈ I j x := mem_iInter₂.mp hp y hy
    rw [← hb] at hfy
    exact hfy
  · rw [hbg x hx hxs]
    exact hj x hx

/-- Normality of the pointwise function space passes to a closed subspace from
which all continuous real functions extend. -/
theorem normal_of_extensions [NormalSpace (CpSpace X)] (hS : IsClosed S)
    (he : ∀ f : S → ℝ, Continuous f → ∃ g : X → ℝ, Continuous g ∧ ∀ x : S, g x = f x) :
    NormalSpace (CpSpace S) := by
  have sur : Function.Surjective (restrict S) := by
    intro f
    obtain ⟨g, hg, h⟩ := he f.val f.property
    exact ⟨⟨g, hg⟩, Subtype.ext (funext h)⟩
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨U, hu, hau, hub⟩ := normal_exists_closure_subset
    (ha.preimage (continuous_restrict S)) (hb.preimage (continuous_restrict S)).isOpen_compl
    (fun _ hx hy ↦ disjoint_left.mp hd hx hy)
  obtain ⟨D, hd', hD⟩ := avoid hS sur hu.isClosed_compl ha
    (disjoint_left.mpr fun _ hx hy ↦ hx (hau hy))
  obtain ⟨F, hf', hF⟩ := avoid (L := closure U) hS sur isClosed_closure hb
    (disjoint_left.mpr fun _ hx hy ↦ hub hx hy)
  let E := D ∪ F
  have : Countable E := (hd'.union hf').to_subtype
  let p := rangeFactorization (coord E)
  have hp : Continuous p := (continuous_coord E).rangeFactorization
  have hdis : Disjoint (closure (p '' A)) (closure (p '' B)) := by
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    obtain ⟨f, rfl⟩ := (show Function.Surjective p from rangeFactorization_surjective) y
    obtain ⟨g, rfl⟩ := sur f
    have proj (C : Set (CpSpace S)) (h : p (restrict S g) ∈ closure (p '' C)) :
        coord E (restrict S g) ∈ closure (coord E '' C) := by
      apply closure_minimal (t := (Subtype.val : range (coord E) → E → ℝ) ⁻¹'
        closure (coord E '' C)) _ (isClosed_closure.preimage continuous_subtypeVal) h
      rintro _ ⟨z, hz, rfl⟩
      exact subset_closure (mem_image_of_mem (coord E) hz)
    by_cases hg : g ∈ U
    · exact hF E subset_union_right g (subset_closure hg) (proj B hz)
    · exact hD E subset_union_left g hg (proj A hy)
  have hs := normal_separation isClosed_closure isClosed_closure hdis
  exact (hs.preimage hp).mono (fun _ hx ↦ subset_closure (mem_image_of_mem p hx))
    (fun _ hx ↦ subset_closure (mem_image_of_mem p hx))

end Restriction

/-- The normal cases TBE-OP-2798 and TBE-OP-2380 have the same answer. -/
theorem normal_iff :
    CountablyCompactGroupNormalCpAlephZeroMonolithic ↔
      SeparableCountablyCompactGroupNormalCpMetrizable := by
  constructor
  · intro L G _ _ ht hs hd hc hp
    exact metrizable_of_separable_monolithic (L G ht hs hc hp)
  intro M G _ _ ht hs hc hp A hA
  let H := Subgroup.closure A
  let K := H.topologicalClosure
  have : Countable H := (SatD.countable_closure_subgroup hA).to_subtype
  have : SeparableSpace K :=
    ((denseRange_inclusion_iff (subset_closure (s := (H : Set G)))).2
      Subset.rfl).separableSpace (continuous_inclusion _)
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    H.isClosed_topologicalClosure.isCountablyCompact
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  have : T35Space G := ⟨⟩
  have hn : NormalSpace (CpSpace K) :=
    normal_of_extensions H.isClosed_topologicalClosure (extends_from_subgroup K)
  have : MetrizableSpace K := M K inferInstance inferInstance inferInstance inferInstance hn
  let := pseudoMetrizableSpaceUniformity K
  have := pseudoMetrizableSpaceUniformity_countably_generated K
  have : SecondCountableTopology K := UniformSpace.secondCountable_of_separable K
  have hsub : closure A ⊆ (K : Set G) := closure_mono Subgroup.subset_closure
  have : SecondCountableTopology (closure A) :=
    (IsEmbedding.inclusion hsub).secondCountableTopology
  exact ⟨countableBasis _, countable_countableBasis _,
    fun _ ho _ hx ↦ (isBasis_countableBasis _).exists_subset_of_mem_open hx ho⟩

end TopologyByExample.OpenProblems.Solutions.CpGroupClosures
