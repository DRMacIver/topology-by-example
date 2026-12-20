/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveys
import TopologyByExample.Theorems.DomainProducts

/-!
# Products of well-filtered reflections

Adapt the proof of TBE-OP-2270 by Lucas Wiman with Claude to the well-filtered
subcategory. Products belong to this subcategory by the domain theory library.
To factor a continuous map, take generic points of images of products of inverse
images of point closures. The Sierpiński space detects open sets in each factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.WFReflectionProducts

open Set Function Topology SpmAndArxivSurveys Solutions.GenericPoints
open Solutions.TbeOp2270 (exists_mem_pi_inter mem_closure_singleton_pi_iff)

private abbrev target (X : Type) (t : TopologicalSpace X) :=
  @T0Space X t ∧ @IsWellFilteredSpace X t

private theorem bridge {X : Type} [TopologicalSpace X] :
    WellFilteredSpace X ↔ IsWellFilteredSpace X := by
  constructor
  · intro h F U hn hu hk hd hs
    refine h.exists_subset_of_sInter_subset F hn ?_
      (fun k h => ⟨(hk k h).1, Eq.symm (hk k h).2⟩) U hu hs
    intro a ha b hb
    obtain ⟨c, hc, h⟩ := hd a ha b hb
    exact ⟨c, hc, h.trans inter_subset_left, h.trans inter_subset_right⟩
  · intro h
    constructor
    intro F hn hd hk U hu hs
    refine h F U hn hu (fun k h => ⟨(hk k h).1, Eq.symm (hk k h).2⟩) ?_ hs
    intro a ha b hb
    obtain ⟨c, hc, hca, hcb⟩ := hd a ha b hb
    exact ⟨c, hc, subset_inter hca hcb⟩

private theorem propTarget : target Prop inferInstance := by
  have : SoberSpace Prop := soberSpace_of_finite_of_t0Space
  exact ⟨inferInstance, bridge.mp wellFilteredSpace_of_soberSpace⟩

section

variable {X R : Type} [TopologicalSpace X] [TopologicalSpace R] {μ : X → R}
    (hμ : IsReflectionIn target X R μ)
include hμ

private theorem liftOpen {U : Set X} (hu : IsOpen U) :
    ∃ V : Set R, IsOpen V ∧ μ ⁻¹' V = U := by
  obtain ⟨g, ⟨hg, he⟩, _⟩ := hμ.2.2 Prop propTarget (· ∈ U) (isOpen_iff_continuous_mem.mp hu)
  exact ⟨{x | g x}, continuous_Prop.mp hg, ext fun x => Iff.of_eq (congrFun he x)⟩

private theorem fibre {W : Set R} (ho : IsOpen W) (r : R) :
    (μ ⁻¹' closure {r} ∩ μ ⁻¹' W).Nonempty ↔ r ∈ W := by
  constructor
  · rintro ⟨x, hx, hw⟩
    exact mem_closure_singleton_iff.mp hx W ho hw
  · intro hr
    by_contra he
    let B : Set R := W ∩ (closure {r})ᶜ
    have hb : IsOpen B := ho.inter isClosed_closure.isOpen_compl
    obtain ⟨g, _, uniq⟩ := hμ.2.2 Prop propTarget (fun x => μ x ∈ W)
      ((isOpen_iff_continuous_mem.mp ho).comp hμ.2.1)
    have h₁ := uniq (· ∈ W) ⟨isOpen_iff_continuous_mem.mp ho, rfl⟩
    have h₂ := uniq (· ∈ B) ⟨isOpen_iff_continuous_mem.mp hb, funext fun x =>
      propext ⟨fun h => h.1, fun h => ⟨h, fun hx => he ⟨x, hx, h⟩⟩⟩⟩
    have ht : r ∈ B := Eq.mp (congrFun (h₁.trans h₂.symm) r) hr
    exact ht.2 (subset_closure rfl)

private theorem inhabitedFibre (r : R) : (μ ⁻¹' closure {r}).Nonempty :=
  ((fibre hμ isOpen_univ r).mpr trivial).mono inter_subset_left

private theorem imageFibre (r : R) : HasImageProp target (μ ⁻¹' closure {r}) := by
  intro Y _ hy f hf
  obtain ⟨g, ⟨hg, he⟩, _⟩ := hμ.2.2 Y hy f hf
  refine ⟨g r, fun V hv => ?_⟩
  change r ∈ g ⁻¹' V ↔ _
  rw [← fibre hμ (hv.preimage hg), ← preimage_comp, he, image_inter_nonempty_iff]

end

variable {ι : Type} {X R : ι → Type} [∀ i, TopologicalSpace (X i)]
    [∀ i, TopologicalSpace (R i)] {μ : ∀ i, X i → R i}

private def fibres (μ : ∀ i, X i → R i) (r : ∀ i, R i) :=
  pi univ fun i => μ i ⁻¹' closure {r i}

private theorem generic {Z : Type} [TopologicalSpace Z] (hz : target Z inferInstance)
    (h : ∀ i, IsReflectionIn target (X i) (R i) (μ i))
    {f : (∀ i, X i) → Z} (hf : Continuous f) (r : ∀ i, R i) :
    ∃ z : Z, IsGen z (f '' fibres μ r) := by
  have hd : DirectedGenerics target :=
    fun Y _ hy => directedGenerics_wellFiltered Y hy.2
  exact hasImageProp_pi hd (fun i => inhabitedFibre (h i) (r i))
    (fun i => imageFibre (h i) (r i)) Z hz f hf

/-- The well-filtered T₀ reflection preserves arbitrary products, as asked in TBE-OP-1853. -/
public theorem proved : XuZhaoWellFilteredReflectionPreservesProducts := by
  intro ι X _ _ R _ μ h
  have : ∀ i, T0Space (R i) := fun i => (h i).1.1
  have : ∀ i, WellFilteredSpace (R i) := fun i => bridge.mpr (h i).1.2
  refine ⟨⟨inferInstance, bridge.mp wellFilteredSpace_pi⟩,
    continuous_pi fun i => (h i).2.1.comp (continuous_apply i), ?_⟩
  intro Z _ hz f hf
  have : T0Space Z := hz.1
  choose g hg using generic hz h hf
  refine ⟨g, ⟨?_, ?_⟩, ?_⟩
  · apply continuous_def.mpr
    intro V hv
    apply isOpen_iff_forall_mem_open.mpr
    intro r hr
    obtain ⟨_, ⟨x, hx, rfl⟩, hxv⟩ := (hg r V hv).mp hr
    obtain ⟨I, U, hu, hsub⟩ := isOpen_pi_iff.mp (hv.preimage hf) x hxv
    choose! W hw he using fun i hi => liftOpen (h i) (hu i hi).1
    refine ⟨(I : Set ι).pi W, ?_, isOpen_set_pi I.finite_toSet hw, ?_⟩
    · intro s hs
      obtain ⟨y, hy, hyu⟩ := exists_mem_pi_inter (U := U)
        (fun i => inhabitedFibre (h i) (s i)) I fun i hi => by
          rw [← he i hi]
          exact (fibre (h i) (hw i hi) (s i)).mpr (hs i hi)
      exact (hg s V hv).mpr ⟨f y, mem_image_of_mem f hy, hsub hyu⟩
    · intro i hi
      refine (fibre (h i) (hw i hi) (r i)).mp ⟨x i, hx i trivial, ?_⟩
      rw [he i hi]
      exact (hu i hi).2
  · funext x
    apply (hg _).eq
    intro V hv
    refine ⟨fun h => ⟨f x, ⟨x, (fun i _ => subset_closure rfl), rfl⟩, h⟩, ?_⟩
    rintro ⟨_, ⟨y, hy, rfl⟩, hfy⟩
    have hyx : y ∈ closure ({x} : Set (∀ i, X i)) := by
      apply mem_closure_singleton_pi_iff.mpr
      intro i
      apply mem_closure_singleton_iff.mpr
      intro U hu hU
      obtain ⟨W, hw, rfl⟩ := liftOpen (h i) hu
      exact mem_closure_singleton_iff.mp (hy i trivial) W hw hU
    exact mem_closure_singleton_iff.mp hyx _ (hv.preimage hf) hfy
  · rintro g' ⟨hc, rfl⟩
    funext r
    refine IsGen.eq ?_ (hg r)
    intro V hv
    constructor
    · intro hr
      obtain ⟨I, W, hw, hs⟩ := isOpen_pi_iff.mp (hv.preimage hc) r hr
      obtain ⟨x, hx, hxw⟩ := exists_mem_pi_inter (U := fun i => μ i ⁻¹' W i)
        (fun i => inhabitedFibre (h i) (r i)) I fun i hi =>
          (fibre (h i) (hw i hi).1 _).mpr (hw i hi).2
      exact ⟨_, mem_image_of_mem _ hx, hs (fun i hi => hxw i hi)⟩
    · rintro ⟨_, ⟨x, hx, rfl⟩, hfx⟩
      have he : (fun i => μ i (x i)) ∈ closure ({r} : Set (∀ i, R i)) :=
        mem_closure_singleton_pi_iff.mpr fun i => hx i trivial
      exact mem_closure_singleton_iff.mp he _ (hv.preimage hc) hfx

end TopologyByExample.OpenProblems.Resolved.WFReflectionProducts
