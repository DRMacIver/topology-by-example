/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinContraction
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The wedge of the two cones is weakly contractible

Write the wedge as the union of the axes in the product. Each coordinate
of a map from a compact finite-dimensional space can be contracted while
fixing the points over the root. At each point at least one coordinate
remains at the root throughout the two simultaneous contractions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open CWComplexes CWManifolds PolishSpaces

/-- The two cones meet at their marked base points. -/
def W := {x : Cone × Cone // x.1 = root ∨ x.2 = root}

instance : TopologicalSpace W := inferInstanceAs (TopologicalSpace (Subtype _))

instance : T2Space W := inferInstanceAs (T2Space (Subtype _))

instance : SecondCountableTopology W := by
  have : SecondCountableTopology Cone := by infer_instance
  exact IsEmbedding.subtypeVal.isInducing.secondCountableTopology

instance : CompactSpace W := by
  have h : IsClosed {x : Cone × Cone | x.1 = root ∨ x.2 = root} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  exact isCompact_iff_compactSpace.mp h.isCompact

instance : CountableDimensionalSpace W := by
  have := countable_dim_cone
  have : CountableDimensionalSpace (Cone × Cone) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- The common point. -/
def hub : W := ⟨(root, root), Or.inl rfl⟩

/-- The projections and their sections. -/
def left : C(W, Cone) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩

/-- Projection to the second cone. -/
def right : C(W, Cone) := ⟨fun x ↦ x.val.2, continuous_subtypeVal.snd⟩

/-- Inclusion of the first cone. -/
def fstAxis : C(Cone, W) := ⟨fun x ↦ ⟨(x, root), Or.inr rfl⟩,
  (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- Inclusion of the second cone. -/
def sndAxis : C(Cone, W) := ⟨fun x ↦ ⟨(root, x), Or.inl rfl⟩,
  (continuous_const.prodMk continuous_id).subtype_mk _⟩

instance : LocallyPathConnectedSpace W := by
  have := locallyPathConnected_cone
  let q : Cone ⊕ Cone → W := Sum.elim fstAxis sndAxis
  have hc : Continuous q := continuous_sum_dom.mpr ⟨fstAxis.continuous, sndAxis.continuous⟩
  have hq : IsQuotientMap q := by
    apply hc.isClosedMap.isQuotientMap hc
    rintro ⟨⟨x, y⟩, h⟩
    change x = root ∨ y = root at h
    rcases h with rfl | rfl
    · exact ⟨.inr y, rfl⟩
    · exact ⟨.inl x, rfl⟩
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  rw [hq.isOpen_preimage.symm]
  refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
  have h : JoinedIn U x (q a) := ha
  exact Filter.mem_of_superset (pathComponentIn_mem_nhds
    ((hu.preimage hc).mem_nhds h.target_mem))
    fun _ h' ↦ h.trans ((JoinedIn.map h' hc.continuousOn).mono (image_preimage_subset _ _))

/-- Every map from a compact finite-dimensional Hausdorff space contracts. -/
theorem null {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [FiniteDimensionalSpace X] (f : C(X, W)) : f.Nullhomotopic := by
  have : EmbeddableInRealLine I := ⟨_, IsEmbedding.subtypeVal⟩
  have := embeddableInRealLine_dimAtMostOne (X := I)
  obtain ⟨m, hm⟩ := FiniteDimensionalSpace.out (X := X)
  have : FiniteDimensionalSpace (I × X) :=
    ⟨_, coveringDimLe_prod_compact DimAtMostOneSpace.out hm⟩
  obtain ⟨H⟩ := relative (left.comp f)
  obtain ⟨G⟩ := relative (right.comp f)
  have h (p : I × X) : H p = root ∨ G p = root := by
    rcases (f p.2).prop with hx | hx
    · exact Or.inl (H.eq_snd p.1 hx)
    · exact Or.inr (G.eq_snd p.1 hx)
  refine ⟨hub, ⟨{
    toFun := fun p ↦ ⟨(H p, G p), h p⟩
    continuous_toFun := (H.continuous.prodMk G.continuous).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (Prod.ext (H.apply_zero x) (G.apply_zero x))
    map_one_left := fun x ↦ Subtype.ext (Prod.ext (H.apply_one x) (G.apply_one x)) }⟩⟩

/-- Every sphere map into the wedge is nullhomotopic. -/
theorem weak : LocalHomotopy.WeakContractible W := by
  refine ⟨⟨hub⟩, fun n f ↦ ?_⟩
  have : CWComplexSpace (EuclSphere n) := by
    cases n with
    | zero =>
      have : Finite (EuclSphere 0) := Finite.of_equiv Bool euclSphereZeroHomeomorphBool.symm.toEquiv
      have : DiscreteTopology (EuclSphere 0) := inferInstance
      exact discrete_cwComplexSpace
    | succ n => exact euclSphere_cwComplexSpace _ (by omega)
  have := cw_compact_finiteDimensional (X := EuclSphere n)
  exact null f

end TopologyByExample.IndependentProjection.Twin
