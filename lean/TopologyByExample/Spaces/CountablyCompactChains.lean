/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConvexVaughanExtension
public import TopologyByExample.Spaces.DenseConvexCubeProduct
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.Consolidated.DeepPart02
public import TopologyByExample.Theorems.CountablyCompactJones

/-!
# Chains of countably compact spaces between two points

Copies of a countably compact space `Y`, indexed by the integers, are joined alternately along two
disjoint closed sets `H` and `K`, and two ends are added
(`TopologyByExample.DoubleJones.Space`). This file takes six spaces for `Y`.

* The long ray, with `H` and `K` single points. The chain is completely normal, first countable,
  sequentially compact, path connected and locally path connected, and it is not weakly locally
  compact.
* Vaughan's space, with the sets of the points that are not in a column, divided by their colour.
  Any neighbourhoods of these sets have closures that meet. So the chain is regular and not
  completely regular. It is first countable and sequentially compact, and it is totally disconnected
  and not totally separated. The half of the chain above a level is totally separated.
* The product of the Franklin–Rajagopalan space `T` with its one-point compactification, with the
  sets `{(x, ∞)}` and `{(x, x)}`. The chain is separable, sequentially compact and regular, and not
  completely regular.
* The convex extension of Vaughan's space, with the two sets of the second item. The chain is first
  countable, sequentially compact, regular, path connected and locally path connected, and not
  completely regular.
* The product of a dense, countably compact, convex proper subset `C` of the continuum cube with the
  cube, with the sets `C × {q}`, for a point `q` outside `C`, and `{(x, x)}`. The chain is
  separable, countably compact, regular, path connected and locally path connected, and not
  completely regular.
* The product of the long ray with the one-point compactification of the strip `L × (0, 1]` over
  the long ray `L`, with the sets of the points `(x, ∞)` and `(x, (x, 1))`. The chain is
  sequentially compact, regular, path connected and locally path connected, and not completely
  regular, not first countable and not separable.

## Main statements

* `TopologyByExample.LongRayChain`, `VaughanChain`, `HalfVaughanChain`,
  `FranklinRajagopalanChain`, `HalfFranklinRajagopalanChain`,
  `ConvexVaughanChain`, `CubeChain`, `LongConeChain`: the spaces.
* `TopologyByExample.VaughanChain.entangled`: neighbourhoods of the two sets in Vaughan's space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces
open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

/-! ### The long ray chain -/

namespace LongRayChain

/-- The base point and another point of the long ray. -/
def data : DoubleJones.Data LongRay where
  H := {⊥}
  K := {LongRay.ofOmegaOne (succ ⊥)}
  closedH := isClosed_singleton
  closedK := isClosed_singleton
  disjoint := by
    rw [disjoint_singleton]
    exact (LongRay.strictMono_ofOmegaOne (lt_succ (⊥ : OmegaOne))).ne

end LongRayChain

/-- The chain of long rays between two points. -/
abbrev LongRayChain : Type := DoubleJones.Space LongRayChain.data

namespace LongRayChain

instance instNonempty : Nonempty LongRayChain := ⟨.pos⟩

/-- The long ray is path connected. -/
theorem pathConnectedSpace_longRay : PathConnectedSpace LongRay :=
  ⟨inferInstance, PathPreconnectedSpace.joined⟩

/-- No countable subset of the long ray is dense. -/
theorem closure_ne_univ {D : Set LongRay} (hD : D.Countable) : closure D ≠ univ := by
  intro h
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hD
  obtain ⟨x, hx⟩ := exists_gt b
  exact hx.not_ge (closure_minimal hb isClosed_Iic (h ▸ mem_univ x))

/-- The long ray chain is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace LongRayChain :=
  have := pathConnectedSpace_longRay
  data.pathConnectedSpace ⟨_, rfl⟩ ⟨_, rfl⟩

/-- The long ray chain is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace LongRayChain :=
  have := pathConnectedSpace_longRay
  have := LongConeOnePoint.locallyPathConnectedSpace_longRay
  data.locallyPathConnectedSpace ⟨_, rfl⟩ ⟨_, rfl⟩

/-- The long ray chain is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace LongRayChain := data.completelyNormalSpace

/-- The long ray chain is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace LongRayChain :=
  data.not_weaklyLocallyCompactSpace LongRay.not_compactSpace

/-- The long ray chain is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace LongRayChain := by
  intro h
  obtain ⟨D, hD, hDc⟩ := data.exists_countable_of_separableSpace h
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hD
  let c : LongRay := max b (LongRay.ofOmegaOne (succ ⊥))
  obtain ⟨x, hx⟩ := exists_gt c
  have hxb : b < x := (le_max_left _ _).trans_lt hx
  have hxs : LongRay.ofOmegaOne (succ ⊥) < x := (le_max_right _ _).trans_lt hx
  have hxD : x ∈ closure D := hDc (by
    rintro (h | h)
    · exact not_lt_bot (h ▸ hxs : _ < (⊥ : LongRay))
    · exact hxs.ne' h)
  exact hxb.not_ge (closure_minimal hb isClosed_Iic hxD)

end LongRayChain

/-! ### The chains over Vaughan's space -/

namespace VaughanChain

open VaughanSpace

/-- The points of Vaughan's space outside its columns, divided by their colour. -/
def data : DoubleJones.Data VaughanSpace where
  H := {x | IsExtra true x}
  K := {x | IsExtra false x}
  closedH := isClosed_setOf_isExtra true
  closedK := isClosed_setOf_isExtra false
  disjoint := disjoint_setOf_isExtra

/-- Any neighbourhoods of the two sets have closures that meet. -/
theorem entangled : data.Entangled := by
  intro U W hU hW hHU hKW
  obtain ⟨m₁, hA⟩ := exists_not_bddAbove_of_isOpen true hU hHU
  obtain ⟨m₂, hB⟩ := exists_not_bddAbove_of_isOpen false hW hKW
  obtain ⟨μ, hμ, hμ'⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hA hB
  have hmem : ∀ (S : Set VaughanSpace) (m : ℕ), m ≤ max m₁ m₂ →
      (∀ β < μ, ∃ a ∈ {α | ∀ i, m ≤ i → pt α i ∈ S}, β < a ∧ a < μ) →
      pt μ (max m₁ m₂) ∈ closure S := fun S m hm h ↦
    (mem_closure_iff_nhds_basis (hasBasis_nhds _)).2 fun k hk ↦ by
      obtain ⟨a, ha, h₁, h₂⟩ := h k.1 (hk.lt hμ)
      exact ⟨pt a (max m₁ m₂), ha _ hm, ⟨a, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun h ↦ (h hμ).elim⟩⟩
  exact ⟨_, hmem U m₁ (le_max_left _ _) fun β hβ ↦ (hμ' β hβ).1,
    hmem W m₂ (le_max_right _ _) fun β hβ ↦ (hμ' β hβ).2⟩

/-- No countable set is dense in the union of the columns. -/
theorem not_exists_countable :
    ¬ ∃ D : Set VaughanSpace, D.Countable ∧ (data.H ∪ data.K)ᶜ ⊆ closure D := by
  rintro ⟨D, hD, hDc⟩
  obtain ⟨α, hα⟩ := exists_subset_setOf_rank_le hD
  have h : pt (succ α) 0 ∈ closure D := hDc (by rintro (h | h) <;> exact h)
  exact (lt_succ α).not_ge (closure_minimal hα (isClosed_setOf_rank_le α) h)

end VaughanChain

/-- The chain of copies of Vaughan's space between two points. -/
abbrev VaughanChain : Type := DoubleJones.Space VaughanChain.data

/-- The half of the chain of copies of Vaughan's space above a level. -/
abbrev HalfVaughanChain : Type := VaughanChain.data.Half

namespace VaughanChain

instance instNonempty : Nonempty VaughanChain := ⟨.pos⟩

/-- The Vaughan chain is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace VaughanChain :=
  data.totallyDisconnectedSpace

/-- The two ends of the Vaughan chain are not separated by a continuous real function. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace VaughanChain :=
  DoubleJones.Data.not_completelyRegularSpace entangled

/-- The Vaughan chain is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬ FunctionallyHausdorffSpace VaughanChain :=
  DoubleJones.Data.not_functionallyHausdorffSpace entangled

/-- The Vaughan chain is not totally separated. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace VaughanChain :=
  DoubleJones.Data.not_totallySeparatedSpace entangled

/-- The Vaughan chain is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace VaughanChain := fun h ↦
  not_exists_countable (data.exists_countable_of_separableSpace h)

end VaughanChain

namespace HalfVaughanChain

open VaughanChain

instance instNonempty : Nonempty HalfVaughanChain := ⟨⟨.pos, data.pos_mem_half⟩⟩

/-- The half Vaughan chain is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace HalfVaughanChain :=
  data.totallySeparatedSpace_half

/-- The half Vaughan chain is not completely regular. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace HalfVaughanChain :=
  DoubleJones.Data.not_completelyRegularSpace_half entangled

/-- The half Vaughan chain is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace HalfVaughanChain := fun h ↦
  not_exists_countable (data.exists_countable_of_separableSpace_half h)

end HalfVaughanChain

/-! ### The chains over the Franklin–Rajagopalan plank -/

namespace FranklinRajagopalanChain

/-- The top line and the diagonal of the product of the Franklin–Rajagopalan space with its
one-point compactification. -/
def data : DoubleJones.Data (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  .ofGraph (φ := id) .id OnePoint.continuous_coe (q := .infty) OnePoint.coe_ne_infty

/-- Any neighbourhoods of the top line and the diagonal have closures that meet. -/
theorem entangled : data.Entangled :=
  have : NoncompactSpace FranklinRajagopalan := ⟨fun h ↦ FranklinRajagopalan.not_compactSpace ⟨h⟩⟩
  DoubleJones.Data.entangled_ofGraph .id OnePoint.continuous_coe
    (OnePoint.denseRange_coe _) OnePoint.coe_ne_infty

end FranklinRajagopalanChain

/-- The chain of copies of the Franklin–Rajagopalan plank between two points. -/
abbrev FranklinRajagopalanChain : Type := DoubleJones.Space FranklinRajagopalanChain.data

/-- The half of the chain of copies of the Franklin–Rajagopalan plank above a level. -/
abbrev HalfFranklinRajagopalanChain : Type := FranklinRajagopalanChain.data.Half

namespace FranklinRajagopalanChain

instance instNonempty : Nonempty FranklinRajagopalanChain := ⟨.pos⟩

/-- The Franklin–Rajagopalan chain is separable. -/
theorem separableSpace : SeparableSpace FranklinRajagopalanChain := data.separableSpace

/-- The Franklin–Rajagopalan chain is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace FranklinRajagopalanChain :=
  data.totallyDisconnectedSpace

/-- The two ends of the Franklin–Rajagopalan chain are not separated by a continuous real
function. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace FranklinRajagopalanChain :=
  DoubleJones.Data.not_completelyRegularSpace entangled

/-- The Franklin–Rajagopalan chain is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬ FunctionallyHausdorffSpace FranklinRajagopalanChain :=
  DoubleJones.Data.not_functionallyHausdorffSpace entangled

/-- The Franklin–Rajagopalan chain is not totally separated. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace FranklinRajagopalanChain :=
  DoubleJones.Data.not_totallySeparatedSpace entangled

/-- The Franklin–Rajagopalan chain is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology FranklinRajagopalanChain := fun _ ↦
  FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
    (data.closedEmbedding_chart 0).isEmbedding.firstCountableTopology

end FranklinRajagopalanChain

namespace HalfFranklinRajagopalanChain

open FranklinRajagopalanChain

instance instNonempty : Nonempty HalfFranklinRajagopalanChain := ⟨⟨.pos, data.pos_mem_half⟩⟩

/-- The half Franklin–Rajagopalan chain is separable. -/
theorem separableSpace : SeparableSpace HalfFranklinRajagopalanChain := data.separableSpace_half

/-- The half Franklin–Rajagopalan chain is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace HalfFranklinRajagopalanChain :=
  data.totallySeparatedSpace_half

/-- The half Franklin–Rajagopalan chain is not completely regular. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace HalfFranklinRajagopalanChain :=
  DoubleJones.Data.not_completelyRegularSpace_half entangled

/-- The half Franklin–Rajagopalan chain is not first countable. -/
theorem not_firstCountableTopology :
    ¬ FirstCountableTopology HalfFranklinRajagopalanChain := fun _ ↦
  FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
    ((data.closedEmbedding_chart 0).isEmbedding.codRestrict data.half
      fun y ↦ data.chart_mem_half le_rfl y).firstCountableTopology

end HalfFranklinRajagopalanChain

/-! ### The chain over the convex extension of Vaughan's space -/

namespace ConvexVaughanChain

open VaughanSpace ConvexVaughanExtension

/-- The images in the convex extension of the two sets in Vaughan's space. -/
def data : DoubleJones.Data ConvexVaughanExtension where
  H := inc '' VaughanChain.data.H
  K := inc '' VaughanChain.data.K
  closedH := closed_copy.isClosedMap _ VaughanChain.data.closedH
  closedK := closed_copy.isClosedMap _ VaughanChain.data.closedK
  disjoint := (disjoint_image_iff closed_copy.injective).2 VaughanChain.data.disjoint

/-- Any neighbourhoods of the two sets have closures that meet. -/
theorem entangled : data.Entangled := by
  intro U W hU hW hHU hKW
  obtain ⟨x, hx, hx'⟩ := VaughanChain.entangled _ _ (hU.preimage closed_copy.continuous)
    (hW.preimage closed_copy.continuous) (image_subset_iff.1 hHU) (image_subset_iff.1 hKW)
  exact ⟨inc x, closed_copy.continuous.closure_preimage_subset _ hx,
    closed_copy.continuous.closure_preimage_subset _ hx'⟩

end ConvexVaughanChain

/-- The chain of copies of the convex extension of Vaughan's space between two points. -/
abbrev ConvexVaughanChain : Type := DoubleJones.Space ConvexVaughanChain.data

namespace ConvexVaughanChain

open ConvexVaughanExtension

instance instNonempty : Nonempty ConvexVaughanChain := ⟨.pos⟩

/-- The convex Vaughan chain is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace ConvexVaughanChain :=
  have := ConvexVaughanExtension.pathConnectedSpace
  data.pathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The convex Vaughan chain is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace ConvexVaughanChain :=
  have := ConvexVaughanExtension.pathConnectedSpace
  have := ConvexVaughanExtension.locallyPathConnectedSpace
  data.locallyPathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The two ends of the convex Vaughan chain are not separated by a continuous real function. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace ConvexVaughanChain :=
  DoubleJones.Data.not_completelyRegularSpace entangled

/-- The convex Vaughan chain is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬ FunctionallyHausdorffSpace ConvexVaughanChain :=
  DoubleJones.Data.not_functionallyHausdorffSpace entangled

/-- The convex Vaughan chain is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace ConvexVaughanChain := by
  intro h
  obtain ⟨D, hD, hDc⟩ := data.exists_countable_of_separableSpace h
  have hDK := bounded D hD
  -- the glued sets have empty interior, so the closure of `D` is everything
  have hd : Dense (data.H ∪ data.K)ᶜ := by
    refine Dense.mono ?_ dense_compl_range_inc
    rw [compl_subset_compl]
    exact union_subset (image_subset_range _ _) (image_subset_range _ _)
  have huniv : closure D = univ := by
    rw [← isClosed_closure.closure_eq]
    exact (hd.mono hDc).closure_eq
  rw [huniv] at hDK
  have : CompactSpace ConvexVaughanExtension := ⟨hDK⟩
  exact ConvexVaughanExtension.not_normalSpace inferInstance

end ConvexVaughanChain

/-! ### The chain over a dense convex subset of the continuum cube -/

namespace CubeChain

open DenseConvexCubeProduct

/-- A level set of the product of the convex set with the cube, and the graph of the inclusion. -/
def data : DoubleJones.Data (DenseConvexSet × ContinuumCube) :=
  .ofGraph (φ := id) .id continuous_subtypeVal (q := missing) val_ne_missing

/-- Any neighbourhoods of the two sets have closures that meet. -/
theorem entangled : data.Entangled :=
  DoubleJones.Data.entangled_ofGraph .id continuous_subtypeVal
    (denseRange_val missing) val_ne_missing

end CubeChain

/-- The chain of copies of the product of the dense convex set with the continuum cube. -/
abbrev CubeChain : Type := DoubleJones.Space CubeChain.data

namespace CubeChain

open DenseConvexCubeProduct

instance instNonempty : Nonempty CubeChain := ⟨.pos⟩

/-- The cube chain is separable. -/
theorem separableSpace : SeparableSpace CubeChain := data.separableSpace

/-- The cube chain is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace CubeChain :=
  data.countablyCompactSpace

/-- The cube chain is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace CubeChain :=
  data.pathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The cube chain is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace CubeChain :=
  data.locallyPathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The two ends of the cube chain are not separated by a continuous real function. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace CubeChain :=
  DoubleJones.Data.not_completelyRegularSpace entangled

/-- The cube chain is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬ FunctionallyHausdorffSpace CubeChain :=
  DoubleJones.Data.not_functionallyHausdorffSpace entangled

/-- The cube chain is not sequentially compact. -/
theorem not_seqCompactSpace : ¬ SeqCompactSpace CubeChain := by
  intro _
  have h : SeqCompactSpace (DenseConvexSet × ContinuumCube) := by
    refine ⟨fun u _ ↦ ?_⟩
    obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ data.chart 0 (u n)
    obtain ⟨y, rfl⟩ := (data.closedEmbedding_chart 0).isClosed_range.mem_of_tendsto ha
      (.of_forall fun _ ↦ mem_range_self _)
    exact ⟨y, trivial, φ, hφ, (data.closedEmbedding_chart 0).tendsto_nhds_iff.2 ha⟩
  exact DenseConvexCubeProduct.not_seqCompactSpace h

/-- The cube chain is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology CubeChain := fun _ ↦
  have := countablyCompactSpace
  not_seqCompactSpace inferInstance

end CubeChain

/-! ### The chain over the product of the long ray with the one-point compactified strip -/

namespace LongConeChain

/-- The path at height `1` in the one-point compactification of the strip over the long ray. -/
def top (x : LongRay) : LongConeOnePoint :=
  OnePoint.some (x, ⟨1, zero_lt_one, le_rfl⟩)

/-- The top edge is a continuous image of the long ray. -/
theorem continuous_top : Continuous top :=
  OnePoint.continuous_coe.comp (continuous_id.prodMk continuous_const)

/-- The point at infinity is in the closure of the top edge. -/
theorem infty_mem_closure : (OnePoint.infty : LongConeOnePoint) ∈ closure (range top) := by
  have : NoncompactSpace OmegaOne := ⟨fun h ↦ OmegaOne.not_compactSpace ⟨h⟩⟩
  exact map_mem_closure LongConeOnePoint.isClosedEmbedding_embedOmegaOne.continuous
    (OnePoint.denseRange_coe (OnePoint.infty : OnePoint OmegaOne))
    (by rintro _ ⟨α, rfl⟩; exact ⟨LongRay.ofOmegaOne α, rfl⟩)

/-- The one-point compactification of the strip is Hausdorff. -/
instance instT2Space : T2Space LongConeOnePoint := by
  have : LocallyCompactSpace (Ioc (0 : ℝ) 1) :=
    (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace
  infer_instance

/-- The points over infinity, and the graph of the top edge. -/
def data : DoubleJones.Data LongConeProduct :=
  .ofGraph (φ := id) .id continuous_top (q := .infty) fun _ ↦ OnePoint.coe_ne_infty _

/-- Any neighbourhoods of the two sets have closures that meet. -/
theorem entangled : data.Entangled :=
  DoubleJones.Data.entangled_ofGraph .id continuous_top infty_mem_closure
    fun _ ↦ OnePoint.coe_ne_infty _

/-- The one-point compactification of the strip is path connected. -/
theorem pathConnectedSpace_onePoint : PathConnectedSpace LongConeOnePoint := by
  have := LongConeOnePoint.locallyPathConnectedSpace
  have := LongRayChain.pathConnectedSpace_longRay
  have : PathConnectedSpace (Ioc (0 : ℝ) 1) :=
    isPathConnected_iff_pathConnectedSpace.1 ((convex_Ioc 0 1).isPathConnected ⟨1, by simp⟩)
  have : NoncompactSpace LongOpenStrip := by
    refine ⟨fun h ↦ LongRay.not_compactSpace ⟨?_⟩⟩
    simpa using h.image (continuous_fst (X := LongRay) (Y := Ioc (0 : ℝ) 1))
  exact pathConnectedSpace_iff_connectedSpace.2 inferInstance

/-- The product of the long ray with the compactified strip is path connected. -/
theorem pathConnectedSpace_prod : PathConnectedSpace LongConeProduct :=
  have := LongRayChain.pathConnectedSpace_longRay
  have := pathConnectedSpace_onePoint
  inferInstance

/-- The one-point compactification of the strip is not first countable. -/
theorem not_firstCountableTopology_onePoint : ¬ FirstCountableTopology LongConeOnePoint :=
  fun _ ↦ OmegaOnePlusOne.not_firstCountableTopology
    (LongConeOnePoint.isClosedEmbedding_embedOmegaOne.isEmbedding.firstCountableTopology)

/-- The product of the long ray with the compactified strip is not first countable. -/
theorem not_firstCountableTopology_prod : ¬ FirstCountableTopology LongConeProduct := fun _ ↦
  not_firstCountableTopology_onePoint
    (isEmbedding_prodMkRight (⊥ : LongRay)).firstCountableTopology

/-- The product of the long ray with the compactified strip is not separable. -/
theorem not_separableSpace_prod : ¬ SeparableSpace LongConeProduct := by
  rintro ⟨D, hD, hDd⟩
  exact LongRayChain.closure_ne_univ (hD.image Prod.fst)
    (Prod.fst_surjective.denseRange.dense_image continuous_fst hDd).closure_eq

end LongConeChain

/-- The chain of copies of the product of the long ray with the compactified strip. -/
abbrev LongConeChain : Type := DoubleJones.Space LongConeChain.data

namespace LongConeChain

instance instNonempty : Nonempty LongConeChain := ⟨.pos⟩

/-- The long cone chain is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace LongConeChain :=
  have := pathConnectedSpace_prod
  data.pathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The long cone chain is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace LongConeChain :=
  have := pathConnectedSpace_prod
  have := LongConeOnePoint.locallyPathConnectedSpace_prod
  data.locallyPathConnectedSpace entangled.nonempty_H entangled.nonempty_K

/-- The long cone chain is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace LongConeChain :=
  have := LongConeOnePoint.seqCompactSpace_prod
  inferInstance

/-- The product of the long ray with the compactified strip is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace LongConeProduct :=
  have := LongConeOnePoint.seqCompactSpace_prod
  inferInstance

/-- The two ends of the long cone chain are not separated by a continuous real function. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace LongConeChain :=
  DoubleJones.Data.not_completelyRegularSpace entangled

/-- The long cone chain is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬ FunctionallyHausdorffSpace LongConeChain :=
  DoubleJones.Data.not_functionallyHausdorffSpace entangled

/-- The long cone chain is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology LongConeChain := fun _ ↦
  not_firstCountableTopology_prod
    (data.closedEmbedding_chart 0).isEmbedding.firstCountableTopology

/-- The long cone chain is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace LongConeChain := by
  intro h
  obtain ⟨D, hD, hDc⟩ := data.exists_countable_of_separableSpace h
  refine LongRayChain.closure_ne_univ (hD.image Prod.fst) (eq_univ_iff_forall.2 fun x ↦ ?_)
  have hx : ((x, OnePoint.some (x, ⟨1 / 2, by norm_num, by norm_num⟩)) : LongConeProduct) ∈
      closure D := by
    refine hDc ?_
    rintro (h | ⟨y, hy⟩)
    · exact OnePoint.coe_ne_infty _ h
    · have h1 := congrArg (fun p : LongOpenStrip ↦ (p.2 : ℝ))
        (OnePoint.coe_injective (congrArg Prod.snd hy))
      norm_num at h1
  exact map_mem_closure continuous_fst hx fun p hp ↦ mem_image_of_mem _ hp

end LongConeChain

end TopologyByExample
