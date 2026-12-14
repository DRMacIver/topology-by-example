/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.UniformConeTransfers
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.UniformConeMetacompact
import TopologyByExample.Theorems.WeakSeparationSum

/-!
# Uniform cones with KC square

We test the diagonal images of compact sets on closed slabs above the apex.
The height map handles the remaining points. The cone over the cocountable reals
gives a contractible example failing Hausdorffness, sobriety and semiregularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample
namespace UniformCone

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eq_apex_of_height_eq_zero {z : UniformCone X} (hz : height z = 0) :
    z = apex := by
  cases z with
  | none => rfl
  | some p => exact (p.2.property.1.ne' hz).elim

/-- A uniform cone over a space with KC square has KC square. -/
theorem kcSquare [KCSquare X] : KCSquare (UniformCone X) := by
  apply kcSquare_iff_isClosed_diag.mpr
  intro K hK
  apply isClosed_of_closure_subset
  rintro ⟨x, y⟩ hxy
  cases x with
  | none =>
    have hc : IsClosed ((fun z : UniformCone X ↦ (height z, height z)) '' K) :=
      (hK.image (continuous_height.prodMk continuous_height)).isClosed
    have hm : ((0 : ℝ), height y) ∈ (fun z : UniformCone X ↦ (height z, height z)) '' K := by
      refine closure_minimal ?_ (hc.preimage (continuous_height.prodMap continuous_height)) hxy
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨z, hz, rfl⟩
    obtain ⟨z, hz, he⟩ := hm
    have hz0 : height z = 0 := congrArg Prod.fst he
    have hy0 : height y = 0 := (congrArg Prod.snd he).symm.trans hz0
    exact ⟨z, hz, Prod.ext (eq_apex_of_height_eq_zero hz0)
      ((eq_apex_of_height_eq_zero hz0).trans (eq_apex_of_height_eq_zero hy0).symm)⟩
  | some p =>
    obtain ⟨δ, hδ, hp⟩ := exists_between p.2.property.1
    let e := slabMap (X := X) δ hδ
    have he : IsClosedEmbedding e :=
      ⟨isEmbedding_slabMap δ hδ, isClosed_range_slabMap δ hδ⟩
    have : KCSquare (Icc δ 1) := kcSquare_of_t2Space
    have hprod : KCSquare (X × Icc δ 1) := CoreProductTransfers.kcSquare_prod
    have hc := (he.prodMap he).isClosedMap _
      (kcSquare_iff_isClosed_diag.mp hprod _ (he.isCompact_preimage hK))
    let U := {q : UniformCone X × UniformCone X | δ < height q.1}
    have hU : IsOpen U := isOpen_lt continuous_const (continuous_height.comp continuous_fst)
    have hm : (of p, y) ∈ Prod.map e e '' (Function.diag '' (e ⁻¹' K)) := by
      refine closure_minimal ?_ hc (hU.inter_closure ⟨hp, hxy⟩)
      rintro _ ⟨hu, z, hz, rfl⟩
      have hr : z ∈ range e := (range_slabMap δ hδ).symm ▸
        (show z ∈ {w | δ ≤ height w} from (show δ < height z from hu).le)
      obtain ⟨a, rfl⟩ := hr
      exact ⟨(a, a), ⟨a, hz, rfl⟩, rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, heq⟩ := hm
    exact ⟨e a, ha, heq⟩

/-- Sobriety passes from a cone to its closed height-one copy of the base. -/
theorem soberSpace_of [SoberSpace (UniformCone X)] : SoberSpace X where
  toQuasiSober := isClosedEmbedding_base.quasiSober
  toT0Space := t0Space_of

/-- Semiregularity passes from a cone to its open positive part and then to the base. -/
theorem semiregularSpace_of [SemiregularSpace (UniformCone X)] : SemiregularSpace X := by
  have : SemiregularSpace (X × ConeHeight) :=
    SemiregularSpace.of_isOpenEmbedding isOpenEmbedding_of
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  exact CoreProductTransfers.semiregularSpace_of_prod_left (Y := ConeHeight)

end UniformCone

namespace CocountableReal

/-- The cone over the cocountable real line has KC square. -/
theorem cone_kcSquare : KCSquare (UniformCone (CocountableTopology ℝ)) := by
  have : KCSquare (CocountableTopology ℝ) := kcSquare_of_t1Space_of_anticompactSpace
  exact UniformCone.kcSquare

/-- The cone contains a nontrivial hyperconnected subspace. -/
theorem cone_not_t2Space : ¬ T2Space (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : T2Space (CocountableTopology ℝ) := UniformCone.t2Space_of
  exact not_subsingleton (CocountableTopology ℝ) subsingleton_of_preirreducibleSpace_of_t2Space

/-- The cone contains a closed nontrivial hyperconnected T₁ subspace. -/
theorem cone_not_soberSpace : ¬ SoberSpace (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : SoberSpace (CocountableTopology ℝ) := UniformCone.soberSpace_of
  exact not_subsingleton (CocountableTopology ℝ) subsingleton_of_hyperconnected_t1_sober

/-- Semiregularity would force the cocountable real line to be indiscrete. -/
theorem cone_not_semiregularSpace : ¬ SemiregularSpace (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : SemiregularSpace (CocountableTopology ℝ) := UniformCone.semiregularSpace_of
  have : IndiscreteTopology (CocountableTopology ℝ) :=
    indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
  exact IndiscreteTopology.not_t0Space (X := CocountableTopology ℝ) inferInstance

end CocountableReal
end TopologyByExample
