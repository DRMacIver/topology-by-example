/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Completion
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Metrizable
import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
import TopologyByExample.Theorems.CardinalityBounds
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Bounding the critical power by the continuum

A nonminimal power misses a nontrivial closed subgroup of its compact
completion. Inside that subgroup take a nontrivial first countable closed
subgroup, of cardinal at most continuum. Retain one coordinate for each
nonidentity element witnessing that it misses the original group.

The completion argument adapts Lucas Wiman's proof for 0898.
This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace Cardinal Filter
open TbeOp0898 TbeOp1153 QagtPartQ3

private theorem completion_of_dense (G : Type) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (D : Subgroup G) (hd : Dense (D : Set G))
    [CountablyCompactSpace D] :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have htbG : TotallyBounded (univ : Set G) := by
    have h := (totallyBounded_univ_of_countablyCompact (H := D)).image
      (show UniformContinuous (Subtype.val : D → G) from uniformContinuous_subtypeVal)
    rw [image_univ, Subtype.range_coe] at h
    exact hd.closure_eq ▸ h.closure
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) :=
      htbG
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  refine ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, ?_, ?_⟩
  · exact (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  · exact UniformSpace.Completion.denseRange_coe

private theorem small_card (K : Type) [CommGroup K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [FirstCountableTopology K] :
    #K ≤ 𝔠 := by
  let := IsTopologicalGroup.rightUniformSpace K
  have : (uniformity K).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  have : MetrizableSpace K := UniformSpace.metrizableSpace
  let := TopologicalSpace.metrizableSpaceMetric K
  have : SecondCountableTopology K := inferInstance
  exact TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0

variable {G K : Type} [CommGroup G] [CommGroup K] [TopologicalSpace G]
  [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

private def extend (f : G →* K) (I : Type) : (I → G) →* (I → K) where
  toFun x i := f (x i)
  map_one' := funext fun _ ↦ map_one f
  map_mul' x y := funext fun i ↦ map_mul f (x i) (y i)

/-- Nonminimality is witnessed on at most continuum many coordinates. -/
theorem small_failure (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f)
    (I : Type) (h : ¬ IsMinimalGroup (I → G)) :
    ∃ J : Type, #J ≤ 𝔠 ∧ ¬ IsMinimalGroup (J → G) := by
  have he : IsEmbedding (extend f I) :=
    IsEmbedding.piMap (fun _ : I ↦ hf)
  obtain ⟨N, hn, hn', hmiss⟩ : ∃ N : Subgroup (I → K), IsClosed (N : Set (I → K)) ∧
      N ≠ ⊥ ∧ ∀ d, d ≠ 1 → extend f I d ∉ N := by
    by_contra! hbad
    exact h (isMinimalGroup_of_forall_closedSubgroup (extend f I) he.toIsInducing
      he.injective hbad)
  have : CompactSpace N := isCompact_iff_compactSpace.mp hn.isCompact
  obtain ⟨a, ha⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn'
  obtain ⟨M, hc, hne, hfc⟩ := exists_closed_firstCountable_subgroup ha
  have : CompactSpace M := isCompact_iff_compactSpace.mp hc.isCompact
  let J := {x : M // x ≠ 1}
  have aux (x : J) : ∃ i, x.val.val.val i ∉ Set.range f := by
    by_contra! hall
    choose d hd' using hall
    have eq : extend f I d = x.val.val.val := funext hd'
    have hne' : d ≠ 1 := by
      rintro rfl
      apply x.property
      apply Subtype.ext
      apply Subtype.ext
      exact eq.symm.trans (map_one _)
    exact hmiss d hne' (eq.symm ▸ x.val.val.property)
  choose select hsel using aux
  let r : M →* (J → K) :=
    { toFun := fun x j ↦ x.val.val (select j)
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  have hr : Continuous r := continuous_pi fun j ↦
    (continuous_apply (A := fun _ : I ↦ K) (select j)).comp
      (show Continuous (fun x : M ↦ x.val.val) from
        continuous_subtypeVal.comp continuous_subtypeVal)
  have hrn : r.range ≠ ⊥ := by
    intro heq
    obtain ⟨x, hx⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
    let j : J := ⟨x, hx⟩
    have hrx : r x ∈ r.range := ⟨x, rfl⟩
    rw [heq, Subgroup.mem_bot] at hrx
    exact hsel j ⟨1, (map_one f).trans (congrFun hrx j).symm⟩
  refine ⟨J, (mk_le_of_injective (Subtype.val_injective (p := fun x : M ↦ x ≠ 1))).trans
    (small_card M), ?_⟩
  have hj : IsEmbedding (extend f J) := IsEmbedding.piMap (fun _ : J ↦ hf)
  have hjd : DenseRange (extend f J) := DenseRange.piMap (fun _ : J ↦ hd)
  apply not_isMinimalGroup_of_closedSubgroup (extend f J) hj.continuous hjd r.range
    (isCompact_range hr).isClosed hrn
  rintro d ⟨x, hx⟩
  by_cases hx' : x = 1
  · apply hj.injective
    rw [← hx, hx', map_one, map_one]
  · let j : J := ⟨x, hx'⟩
    exact (hsel j ⟨d j, (congrFun hx j).symm⟩).elim

/-- A nonminimal power can already be detected in at most continuum many coordinates. -/
theorem critical_le (hm : IsMinimalGroup G) (hs : IsStronglyPseudocompactGroup G) :
    critPowerMinimality G ≤ 𝔠 := by
  obtain ⟨_, _, D, hd, hc⟩ := hs
  have := hm.1
  have := hm.2.1
  unfold critPowerMinimality
  by_cases h : ∀ I : Type, IsMinimalGroup (I → G)
  · exact (csInf_le (OrderBot.bddBelow _) (Or.inr ⟨rfl, h⟩)).trans
      (one_lt_aleph0.trans aleph0_lt_continuum).le
  push Not at h
  obtain ⟨I, hi⟩ := h
  obtain ⟨K, _, _, _, _, _, f, hf, hfd⟩ := completion_of_dense G D hd
  obtain ⟨J, hj, hj'⟩ := small_failure f hf hfd I hi
  exact (csInf_le (OrderBot.bddBelow _) (Or.inl ⟨J, rfl, hj'⟩)).trans hj

end TopologyByExample.OpenProblems.Solutions.CriticalPowers
