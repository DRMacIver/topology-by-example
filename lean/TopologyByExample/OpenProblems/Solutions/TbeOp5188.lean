/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5188: regular, comp normal, not perf normal, path connected, 1st cnt, Lindelöf

We prove the row using `ConnectedEberleinComb.Space`. It is a compact (hence Lindelöf and regular),
first-countable, hereditarily paracompact Hausdorff (hence completely normal) space. It is path
connected via its continuous horizontal base `[0, 1]` and vertical hairs `{t} × [0, 1]`, and it is
not perfectly normal because a compact perfectly normal space is hereditarily Lindelöf and hence
satisfies the countable chain condition. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5188

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem completelyNormalSpace_of_hereditarilyParacompactSpace {X : Type*}
    [TopologicalSpace X] [T2Space X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let S : Set X := (closure A ∩ closure B)ᶜ
  have hSopen : IsOpen S := (isClosed_closure.inter isClosed_closure).isOpen_compl
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  have : NormalSpace S := inferInstance
  let A' : Set S := Subtype.val ⁻¹' closure A
  let B' : Set S := Subtype.val ⁻¹' closure B
  have hdisj : Disjoint A' B' := Set.disjoint_left.2 fun x hxA hxB ↦ x.property ⟨hxA, hxB⟩
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) hdisj
  have hAS : A ⊆ S := fun x hx ⟨_, hxB⟩ ↦ Set.disjoint_left.1 hBA hx hxB
  have hBS : B ⊆ S := fun x hx ⟨hxA, _⟩ ↦ Set.disjoint_left.1 hAB hxA hx
  refine separatedNhds_iff_disjoint.1 ⟨Subtype.val '' U, Subtype.val '' V,
    hSopen.isOpenMap_subtypeVal U hUo, hSopen.isOpenMap_subtypeVal V hVo,
    fun x hx ↦ ⟨⟨x, hAS hx⟩, hAU (subset_closure hx), rfl⟩,
    fun x hx ↦ ⟨⟨x, hBS hx⟩, hBV (subset_closure hx), rfl⟩,
    Set.disjoint_image_of_injective Subtype.val_injective hUV⟩

private theorem pathPreconnectedSpace_comb : PathPreconnectedSpace ConnectedEberleinComb.Space := by
  have hI : ∀ t : unitInterval, Joined (0 : unitInterval) t := fun t ↦
    ⟨{ toFun := fun u ↦ ⟨(u : ℝ) * (t : ℝ),
        mul_nonneg u.property.1 t.property.1,
        (mul_le_mul_of_nonneg_left t.property.2 u.property.1).trans (by simpa using u.property.2)⟩
       continuous_toFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _
       source' := Subtype.ext (by simp)
       target' := Subtype.ext (by simp) }⟩
  refine ⟨fun x y ↦ ?_⟩
  have hbase : ∀ t : unitInterval, Joined (⟨0, 0⟩ : ConnectedEberleinComb.Space) ⟨t, 0⟩ := fun t ↦
    (hI t).map ConnectedEberleinComb.continuous_baseMap
  have hhair : ∀ t s : unitInterval, Joined (⟨t, 0⟩ : ConnectedEberleinComb.Space) ⟨t, s⟩ :=
    fun t s ↦ (hI s).map (ConnectedEberleinComb.continuous_hairMap t)
  exact ((hbase x.base).trans (hhair x.base x.height)).symm.trans
    ((hbase y.base).trans (hhair y.base y.height))

private theorem not_perfectlyNormalSpace_comb :
    ¬PerfectlyNormalSpace ConnectedEberleinComb.Space := fun _ ↦ by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : HereditarilyLindelofSpace ConnectedEberleinComb.Space :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact ConnectedEberleinComb.not_countableChainCondition
    countableChainCondition_of_hereditarilyLindelofSpace

/-- TBE-OP-5188 holds: `ConnectedEberleinComb.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x049RegularAndCompletelyNormalAndNotPerfectlyNormalHCB66CF := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  have : FirstCountableTopology ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.firstCountableTopology
  have : HereditarilyParacompactSpace ConnectedEberleinComb.Space :=
    ConnectedEberleinComb.hereditarilyParacompactSpace
  refine ⟨ConnectedEberleinComb.Space, inferInstance,
    completelyNormalSpace_of_hereditarilyParacompactSpace,
    inferInstance, inferInstance,
    pathPreconnectedSpace_comb,
    not_perfectlyNormalSpace_comb,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5188
