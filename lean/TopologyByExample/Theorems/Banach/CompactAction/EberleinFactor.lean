/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.FactorCode
public import TopologyByExample.Theorems.Banach.CompactAction.StairAction
public import TopologyByExample.Theorems.Banach.CompactAction.NilpotentFactor
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# An equivariant factor of a Hilbert action without an Asplund model

On the weak Hilbert ball, take the factor encoding every continuous
scalar function along a different weak limit of translates of the same
segment. The staircase obstruction excludes every Asplund model of the
factor, hence in particular every reflexive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology TopologicalSpace Set

namespace TopologyByExample.Banach

variable {J L Z : Type*} [Group J] [TopologicalSpace J] [Group L] [TopologicalSpace L]
  [TopologicalSpace Z] {a : J → Z → Z}

/-- Every Hilbert model gives a reflexive model. -/
theorem HasHilbertModel.hasReflexiveModel (h : HasHilbertModel a) : HasReflexiveModel a := by
  obtain ⟨V, _, _, _, π, α, hα⟩ := h
  exact ⟨V, inferInstance, inferInstance, π, α, isReflexive_hilbert V, hα⟩

/-- Restrict a Hilbert model along a continuous group homomorphism. -/
theorem HasHilbertModel.comp (h : HasHilbertModel a) (f : L →* J) (hf : Continuous f) :
    HasHilbertModel (fun g ↦ a (f g)) := by
  obtain ⟨V, _, _, _, π, α, hα⟩ := h
  refine ⟨V, inferInstance, inferInstance, inferInstance, π.comp f hf, α, hα.continuous,
    hα.injective, hα.bounded, fun g x v ↦ ?_⟩
  change α (a (f g) x) v = α x (π.act (f g⁻¹) v)
  rw [map_inv, hα.equivariant]

/-- Every orthogonal representation of a discrete group induces a
continuous action on the weak ball admitting a Hilbert model. -/
theorem WeakUnitBall.action_model {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [DiscreteTopology J] (f : J →* (H ≃ₗᵢ[ℝ] H)) :
    IsContinuousAction (fun g ↦ act (f g)) ∧ HasHilbertModel (fun g ↦ act (f g)) := by
  let : TopologicalSpace (H ≃ₗᵢ[ℝ] H) := ⊥
  have : DiscreteTopology (H ≃ₗᵢ[ℝ] H) := ⟨rfl⟩
  have ha := WeakUnitBall.isContinuousAction (E := H)
  obtain ⟨π, α, hα⟩ := WeakUnitBall.exists_model (H := H)
  have hm : HasHilbertModel (WeakUnitBall.act (E := H)) :=
    ⟨H, inferInstance, inferInstance, inferInstance, π, α, hα⟩
  have hf : Continuous f := continuous_of_discreteTopology
  refine ⟨⟨ha.1.comp ((hf.comp continuous_fst).prodMk continuous_snd), ?_, ?_⟩, hm.comp f hf⟩
  · intro z
    change act (f 1) z = z
    rw [map_one]
    rfl
  · intro g h z
    change act (f (g * h)) z = _
    rw [map_mul]
    rfl

namespace EberleinFactor

/-- A compact Hausdorff Hilbert action has a compact Hausdorff factor
that admits no Asplund model. -/
theorem exists_factor :
    ∃ (G X Y : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : TopologicalSpace X)
      (_ : TopologicalSpace Y) (a : G → X → X) (b : G → Y → Y) (q : X → Y),
      IsTopologicalGroup G ∧ T2Space G ∧ CompactSpace X ∧ T2Space X ∧
      CompactSpace Y ∧ T2Space Y ∧ IsContinuousAction a ∧ HasHilbertModel a ∧
      IsContinuousAction b ∧ Continuous q ∧ Function.Surjective q ∧
      (∀ g x, q (a g x) = b g (q x)) ∧ ¬HasAsplundModel b := by
  let : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  have : CompactSpace X := WeakUnitBall.compactSpace
  let f : G →* (H ≃ₗᵢ[ℝ] H) :=
    { toFun := Subtype.val, map_one' := rfl, map_mul' := fun _ _ ↦ rfl }
  obtain ⟨ha, hm⟩ : IsContinuousAction action ∧ HasHilbertModel action :=
    WeakUnitBall.action_model f
  let q := rangeFactorization code
  have hq : Continuous q := continuous_code.subtype_mk _
  have hqs : Function.Surjective q := rangeFactorization_surjective
  obtain ⟨b, hb, he⟩ := ha.exists_factor (hq.isClosedMap.isQuotientMap hq hqs) (by
    intro g x y h
    have hh : code x = code y := congrArg Subtype.val h
    apply Subtype.ext
    funext k
    exact (code_action g x k).trans ((congrFun hh _).trans (code_action g y k).symm))
  refine ⟨G, X, range code, inferInstance, inferInstance, inferInstance, inferInstance,
    action, b, q, inferInstance, inferInstance, inferInstance, inferInstance,
    isCompact_iff_compactSpace.mp (isCompact_range continuous_code), inferInstance,
    ha, hm, hb, hq, hqs, he, ?_⟩
  refine not_hasAsplundModel_of_curve (hq.comp continuous_source)
    (fun i ↦ q ∘ target i) letter (fun i t ↦ ?_) (fun i s hs t ht h ↦ ?_) ?_
  · exact ((hq.tendsto _).comp (tendsto_source i t)).congr'
      (Eventually.of_forall fun n ↦ he (letter i n) _)
  · exact Subtype.ext ((code_target_iff i hs ht).mpr h)
  · intro i hi₀ hi₁ h
    have hh := (code_target_iff i (left_mem_Icc.mpr zero_le_one)
      (right_mem_Icc.mpr zero_le_one)).mp (congrArg Subtype.val h)
    exact zero_ne_one (hi₀.symm.trans (hh.trans hi₁))

end EberleinFactor

end TopologyByExample.Banach
