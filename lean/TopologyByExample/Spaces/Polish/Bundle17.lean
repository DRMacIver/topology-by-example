/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SetTheoretic.Bundle11
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle09
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.Polish.Bundle17`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BabelCubeCantor
section _Consolidated_001

/-!
# The Babel cube is the Cantor set times the connected Babel cube

* `ConnectedBabelCube.nonempty_homeomorph_prod_connectedComponents`: for a finite T₀ space `F`,
  the product of the connected Babel cube with `F` is homeomorphic to its product with the
  (finite, discrete) space of components of `F`;
* `BabelCube.nonempty_homeomorph_cantor_prod`: the Babel cube is homeomorphic to the product of
  the Cantor set `ℕ → Bool` with the connected Babel cube;
* `BabelCube.nonempty_homeomorph_connectedComponents`: the space of components of the Babel cube
  is homeomorphic to the Cantor set;
* `BabelCube.nonempty_homeomorph_connectedComponent`: every component of the Babel cube is
  homeomorphic to the connected Babel cube.

The proof: the Babel cube `B` absorbs the connected Babel cube `C`, and `C` is homeomorphic to
its power indexed by the classes. Hence `B` is homeomorphic to `∏ᵢ (Fᵢ × C)`, and each
`Fᵢ × C` to `π₀ Fᵢ × C`, since each component of `Fᵢ` is absorbed by `C`. The product
`∏ᵢ π₀ Fᵢ` of finite discrete spaces, infinitely many with two points or more, is a Cantor set
by Brouwer's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-! ### Disjoint unions over discrete spaces -/

section Sigma

/-- A space with a continuous map to a discrete space is the disjoint union of the fibres. -/
def sigmaFiberHomeomorph {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] (q : X → D) (hq : Continuous q) : (Σ d, {x // q x = d}) ≃ₜ X :=
  (Equiv.sigmaFiberEquiv q).toHomeomorphOfContinuousOpen
    (continuous_sigma fun _ ↦ continuous_subtypeVal)
    (isOpenMap_sigma.2 fun d ↦ ((isOpen_discrete {d}).preimage hq).isOpenMap_subtypeVal)

/-- Homeomorphisms of the summands give a homeomorphism of the disjoint unions. -/
def sigmaCongrRightHomeomorph {ι : Type*} {A B : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [∀ i, TopologicalSpace (B i)] (h : ∀ i, A i ≃ₜ B i) : (Σ i, A i) ≃ₜ Σ i, B i where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (h i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).symm.continuous

/-- A disjoint union of copies of a space indexed by a discrete space is a product. -/
def sigmaConstHomeomorph (D C : Type*) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace C] : (Σ _ : D, C) ≃ₜ D × C where
  toEquiv := Equiv.sigmaEquivProd D C
  continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
  continuous_invFun :=
    continuous_prod_of_discrete_left.2 fun _ ↦ continuous_sigmaMk (σ := fun _ : D ↦ C)

end Sigma

/-! ### Absorbing the components of a finite space -/

/-- The components of a finite space are connected subspaces. -/
theorem connectedSpace_fiber_connectedComponents {F : Type*} [TopologicalSpace F]
    (j : ConnectedComponents F) : ConnectedSpace {x : F // (x : ConnectedComponents F) = j} := by
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe j
  have hs : {y : F | (y : ConnectedComponents F) = x} = connectedComponent x := by
    ext y
    exact ConnectedComponents.coe_eq_coe'
  have h : IsConnected {y : F | (y : ConnectedComponents F) = x} := by
    rw [hs]
    exact isConnected_connectedComponent
  exact isConnected_iff_connectedSpace.1 h

/-- If a space `C` absorbs every nonempty connected finite T₀ space, then for a finite T₀ space
`F`, `C × F` is homeomorphic to `C` times the space of components of `F`. -/
theorem nonempty_homeomorph_prod_connectedComponents_of {C : Type*} [TopologicalSpace C]
    (hC : ∀ (A : Type) [TopologicalSpace A] [T0Space A] [Finite A] [ConnectedSpace A],
      Nonempty ((C × A) ≃ₜ C))
    (F : Type) [TopologicalSpace F] [T0Space F] [Finite F] :
    Nonempty ((C × F) ≃ₜ C × ConnectedComponents F) := by
  have := connectedSpace_fiber_connectedComponents (F := F)
  let h := fun j : ConnectedComponents F ↦ (hC {x : F // (x : ConnectedComponents F) = j}).some
  let e := sigmaFiberHomeomorph (fun x : F ↦ (x : ConnectedComponents F))
    ConnectedComponents.continuous_coe
  exact ⟨((Homeomorph.refl C).prodCongr e.symm).trans <| (Homeomorph.prodComm _ _).trans <|
    Homeomorph.sigmaProdDistrib.trans <|
    (sigmaCongrRightHomeomorph fun j ↦ (Homeomorph.prodComm _ _).trans (h j)).trans <|
    (sigmaConstHomeomorph _ _).trans (Homeomorph.prodComm _ _)⟩

/-! ### The product of the component spaces of the factors -/

/-- A space homeomorphic to the discrete space `Discrete n` has at least two components. -/
theorem nontrivial_connectedComponents {Y : Type*} [TopologicalSpace Y] {n : ℕ}
    (e : Discrete n ≃ₜ Y) : Nontrivial (ConnectedComponents Y) := by
  refine ⟨⟨(e 0 : ConnectedComponents Y), (e 1 : ConnectedComponents Y), fun h ↦ ?_⟩⟩
  have hc := e.symm.continuous
  have := congrArg hc.connectedComponentsLift h
  rw [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe,
    e.symm_apply_apply, e.symm_apply_apply] at this
  exact absurd this (by simp)

/-- The product of the component spaces of the factors is homeomorphic to the Cantor set. -/
theorem nonempty_homeomorph_pi_connectedComponents :
    Nonempty ((∀ i : Index, ConnectedComponents (Factor i)) ≃ₜ (ℕ → Bool)) := by
  classical
  refine PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
    fun ⟨⟨x, hx⟩⟩ ↦ ?_
  have hinf := infinite_of_card (Y := Discrete) (fun m n hmn ↦ by simpa using hmn)
    (p := fun i ↦ Nontrivial (ConnectedComponents (Factor i)))
    fun n i ⟨e⟩ ↦ nontrivial_connectedComponents e
  have hx' := hx.mem_nhds (mem_singleton x)
  rw [nhds_pi, Filter.mem_pi] at hx'
  obtain ⟨I, hI, t, ht, hsub⟩ := hx'
  obtain ⟨j, hj, hjI⟩ := (hinf.sdiff hI).nonempty
  have : Nontrivial (ConnectedComponents (Factor j)) := hj
  obtain ⟨a, ha⟩ := exists_ne (x j)
  have hmem : update x j a ∈ ({x} : Set (∀ i : Index, ConnectedComponents (Factor i))) :=
    hsub fun i hi ↦ by
      have hij : i ≠ j := fun h ↦ hjI (h ▸ hi)
      rw [update_of_ne hij]
      exact mem_of_mem_nhds (ht i)
  have := congrFun (mem_singleton_iff.1 hmem) j
  rw [update_self] at this
  exact ha this

end BabelCube

/-! ### Absorbing components -/

namespace ConnectedBabelCube

/-- For a finite T₀ space `F`, the product of the connected Babel cube with `F` is homeomorphic
to its product with the space of components of `F`. -/
theorem nonempty_homeomorph_prod_connectedComponents (F : Type) [TopologicalSpace F] [T0Space F]
    [Finite F] :
    Nonempty ((ConnectedBabelCube × F) ≃ₜ ConnectedBabelCube × ConnectedComponents F) :=
  BabelCube.nonempty_homeomorph_prod_connectedComponents_of
    (fun A _ _ _ _ ↦ nonempty_homeomorph_prod_finite A) F

/-- The connected Babel cube is homeomorphic to its power indexed by the classes of nonempty
finite T₀ spaces. -/
theorem nonempty_homeomorph_pi_index :
    Nonempty ((BabelCube.Index → ConnectedBabelCube) ≃ₜ ConnectedBabelCube) := by
  have hinf : Infinite BabelCube.Index := Set.infinite_univ_iff.1 <|
    BabelCube.infinite_of_card (Y := BabelCube.Discrete) (fun m n hmn ↦ by simpa using hmn)
      (p := fun _ ↦ True) fun _ _ _ ↦ trivial
  obtain ⟨e⟩ := nonempty_homeomorph_pi_nat
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ ConnectedBabelCube)
    (nonempty_denumerable BabelCube.Index).some.eqv).trans e⟩

end ConnectedBabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- The **Babel cube** is homeomorphic to the product of the Cantor set with the connected Babel
cube. -/
theorem nonempty_homeomorph_cantor_prod :
    Nonempty (BabelCube ≃ₜ (ℕ → Bool) × ConnectedBabelCube) := by
  obtain ⟨h1⟩ := nonempty_homeomorph_prod (fun i : ConnectedIndex ↦ Factor i.val)
  obtain ⟨h2⟩ := ConnectedBabelCube.nonempty_homeomorph_pi_index
  obtain ⟨h3⟩ := nonempty_homeomorph_pi_connectedComponents
  let C := ConnectedBabelCube
  let h4 : (∀ i : Index, Factor i × C) ≃ₜ ∀ i : Index, ConnectedComponents (Factor i) × C :=
    Homeomorph.piCongrRight fun i ↦ (Homeomorph.prodComm _ _).trans
      ((ConnectedBabelCube.nonempty_homeomorph_prod_connectedComponents (Factor i)).some.trans
        (Homeomorph.prodComm _ _))
  exact ⟨h1.symm.trans <| ((Homeomorph.refl BabelCube).prodCongr h2.symm).trans <|
    (piProdHomeomorph Factor fun _ ↦ C).symm.trans <| h4.trans <|
    (piProdHomeomorph _ _).trans (h3.prodCongr h2)⟩

/-! ### Components of a product with a connected space -/

section Components

variable {X K C : Type*} [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace C]

/-- In `K × C` with `C` connected, the points with the same first coordinate lie in one
component. -/
theorem mem_connectedComponent_of_fst_eq [ConnectedSpace C] (φ : X ≃ₜ K × C) {x y : X}
    (h : (φ y).1 = (φ x).1) : y ∈ connectedComponent x := by
  let S : Set X := φ.symm '' range fun c : C ↦ ((φ x).1, c)
  have hS : IsPreconnected S :=
    (isPreconnected_range (continuous_const.prodMk continuous_id)).image _
      φ.symm.continuous.continuousOn
  refine hS.subset_connectedComponent ⟨_, ⟨(φ x).2, rfl⟩, φ.symm_apply_apply x⟩
    ⟨_, ⟨(φ y).2, ?_⟩, φ.symm_apply_apply y⟩
  rw [← h]

/-- In `K × C` with `K` totally disconnected, the points of a component have the same first
coordinate. -/
theorem fst_eq_of_mem_connectedComponent [TotallyDisconnectedSpace K] (φ : X ≃ₜ K × C)
    {x y : X} (h : y ∈ connectedComponent x) : (φ y).1 = (φ x).1 := by
  have hc : Continuous fun z : X ↦ (φ z).1 := continuous_fst.comp φ.continuous
  have := congrArg hc.connectedComponentsLift (ConnectedComponents.coe_eq_coe'.2 h)
  rwa [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe] at this

/-- A compact space homeomorphic to `K × C`, with `K` totally disconnected and Hausdorff and `C`
connected, has `K` as its space of components. -/
theorem nonempty_homeomorph_connectedComponents_of_homeomorph_prod [CompactSpace X] [T2Space K]
    [TotallyDisconnectedSpace K] [ConnectedSpace C] (φ : X ≃ₜ K × C) :
    Nonempty (ConnectedComponents X ≃ₜ K) := by
  have hc : Continuous fun z : X ↦ (φ z).1 := continuous_fst.comp φ.continuous
  have hbij : Bijective hc.connectedComponentsLift := by
    refine ⟨fun a b hab ↦ ?_, fun k ↦ ?_⟩
    · obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
      obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe b
      rw [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe] at hab
      exact ConnectedComponents.coe_eq_coe'.2 (mem_connectedComponent_of_fst_eq φ hab)
    · refine ⟨(φ.symm (k, Classical.arbitrary C) : ConnectedComponents X), ?_⟩
      rw [hc.connectedComponentsLift_apply_coe, φ.apply_symm_apply]
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ hbij)
    hc.connectedComponentsLift_continuous⟩

/-- In a space homeomorphic to `K × C`, with `K` totally disconnected and `C` connected, every
component is homeomorphic to `C`. -/
theorem nonempty_homeomorph_connectedComponent_of_homeomorph_prod [TotallyDisconnectedSpace K]
    [ConnectedSpace C] (φ : X ≃ₜ K × C) (x : X) : Nonempty (connectedComponent x ≃ₜ C) := by
  let k := (φ x).1
  let g : {p : K × C // p.1 = k} ≃ₜ C :=
    { toFun := fun p ↦ p.val.2
      invFun := fun c ↦ ⟨(k, c), rfl⟩
      left_inv := fun p ↦ Subtype.ext (Prod.ext p.property.symm rfl)
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_snd.comp continuous_subtypeVal
      continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _ }
  exact ⟨(φ.subtype (q := fun p : K × C ↦ p.1 = k) fun y ↦
    ⟨fst_eq_of_mem_connectedComponent φ, mem_connectedComponent_of_fst_eq φ⟩).trans g⟩

end Components

/-- The space of components of the Babel cube is homeomorphic to the Cantor set. -/
theorem nonempty_homeomorph_connectedComponents :
    Nonempty (ConnectedComponents BabelCube ≃ₜ (ℕ → Bool)) := by
  obtain ⟨φ⟩ := nonempty_homeomorph_cantor_prod
  exact nonempty_homeomorph_connectedComponents_of_homeomorph_prod φ

/-- Every component of the Babel cube is homeomorphic to the connected Babel cube. -/
theorem nonempty_homeomorph_connectedComponent (x : BabelCube) :
    Nonempty (connectedComponent x ≃ₜ ConnectedBabelCube) := by
  obtain ⟨φ⟩ := nonempty_homeomorph_cantor_prod
  exact nonempty_homeomorph_connectedComponent_of_homeomorph_prod φ x

end BabelCube

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosStars
section _Consolidated_002

/-!
# Three Erdős stars of different dimensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample

open TopologicalSpace FiniteRSW

namespace ErdosStar

local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
local instance : Nonempty RSWSpace :=
  let ⟨x, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  ⟨x⟩

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace RSWSpace :=
  @completelyMetrizableMetric RSWSpace _ rswSpace_completelyMetrizable

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace RSWSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace RSWSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the Rubin–Schori–Walsh–Pol space. -/
public abbrev Space := @ErdosFamily.Space RSWSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip RSWSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The star contains a closed strongly infinite-dimensional subspace. -/
public theorem not_weaklyInfiniteDimensional : ¬ WeaklyInfiniteDimensionalSpace Space :=
  fun _ ↦ rswSpace_not_weaklyInfiniteDimensional
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (ErdosFamily.closed_label (X := RSWSpace)))

end ErdosStar

namespace FiniteErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace (Cut 2) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace (Cut 2) :=
  labelMetric.toUniformSpace

local instance : CompleteSpace (Cut 2) := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the two-coordinate section. -/
public abbrev Space := @ErdosFamily.Space (Cut 2) labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip (Cut 2)

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- A finite cover of the section gives a finite-dimensional star. -/
public theorem finiteDimensional : FiniteDimensionalSpace Space := by
  obtain ⟨ι, _, U, hc, hz⟩ := finite_cover 2
  exact ErdosFamily.finiteDimensional U hc hz

/-- The section obstructs dimension at most one. -/
public theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Space :=
  fun h ↦ not_coveringDimLe 1 (ErdosFamily.dimension_lower h.out)

end FiniteErdosStar

namespace CountableErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace SumSpace :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace SumSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace SumSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the sum of the finite sections. -/
public abbrev Space := @ErdosFamily.Space SumSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip SumSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The sum of the sections gives a countable-dimensional star. -/
public theorem countableDimensional : CountableDimensionalSpace Space :=
  ErdosFamily.countableDimensional

/-- The closed slice has unbounded dimension. -/
public theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact FiniteRSW.not_finiteDimensional ⟨n, ErdosFamily.dimension_lower hn⟩

end CountableErdosStar

end TopologyByExample

end _Consolidated_002

-- Source: TopologyByExample.Spaces.KhalimskyBaireTree
section _Consolidated_003

/-!
# The Khalimsky Baire tree

The *Khalimsky Baire tree* `T_B` is built from a locally finite (degree at most 3) tree `G` coding
`ω^{<ω}` together with the Baire space `ω^ω` of infinite branches. Its points are the vertices and
edges of `G` and the branches `x : ℕ → ℕ`. Vertices are open points; each edge has minimal open
neighbourhood consisting of the edge and its two endpoints; each branch `x` has basic open
neighbourhoods consisting of the cone of `G` above `x|n` together with the cylinder `[x|n]`.

## Main results

* `KhalimskyBaireTree.instT0Space`: T₀.
* `KhalimskyBaireTree.not_t1Space`: not T₁.
* `KhalimskyBaireTree.instStronglyConnectedSpace`: strongly connected.
* `KhalimskyBaireTree.instStronglyParacompactSpace`: strongly paracompact.
* `KhalimskyBaireTree.not_menger`: not Menger.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace KhalimskyBaireTree

/-- Vertices of the degree-3 tree coding `ω^{<ω}`: tree nodes `t` and comb vertices `c_{t,k}`. -/
inductive Vertex : Type
  | node (t : List ℕ)
  | comb (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- Edges of the degree-3 tree: `stem t` joins `node t` to `comb t 0`; `step t k` joins `comb t k`
to `comb t (k + 1)`; `child t k` joins `comb t k` to `node (t ++ [k])`. -/
inductive Edge : Type
  | stem (t : List ℕ)
  | step (t : List ℕ) (k : ℕ)
  | child (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- The `ω^{<ω}`-node to which a vertex belongs. -/
def Vertex.base : Vertex → List ℕ
  | .node t => t
  | .comb t _ => t

/-- The `ω^{<ω}`-node to which an edge belongs. -/
def Edge.base : Edge → List ℕ
  | .stem t => t
  | .step t _ => t
  | .child t _ => t

/-- The first (parent-side) endpoint of an edge. -/
def Edge.fst : Edge → Vertex
  | .stem t => .node t
  | .step t k => .comb t k
  | .child t k => .comb t k

/-- The second (child-side) endpoint of an edge. -/
def Edge.snd : Edge → Vertex
  | .stem t => .comb t 0
  | .step t k => .comb t (k + 1)
  | .child t k => .node (t ++ [k])

lemma Edge.fst_base (e : Edge) : e.fst.base = e.base := by
  cases e <;> rfl

lemma Edge.base_isPrefix_snd_base (e : Edge) : e.base <+: e.snd.base := by
  cases e with
  | stem t => exact List.prefix_refl t
  | step t k => exact List.prefix_refl t
  | child t k => exact List.prefix_append t [k]

/-- The finite set of edges incident to a vertex (at most three). -/
def Vertex.incidentEdges : Vertex → Finset Edge
  | .node t =>
    if h : t = [] then {.stem []} else {.stem t, .child t.dropLast (t.getLast h)}
  | .comb t 0 => {.stem t, .step t 0, .child t 0}
  | .comb t (k + 1) => {.step t k, .step t (k + 1), .child t (k + 1)}

lemma mem_incidentEdges_of_fst (e : Edge) : e ∈ e.fst.incidentEdges := by
  cases e with
  | stem t =>
    simp only [Edge.fst, Vertex.incidentEdges]
    split_ifs with h
    · subst h; simp
    · simp
  | step t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]
  | child t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]

lemma mem_incidentEdges_of_snd (e : Edge) : e ∈ e.snd.incidentEdges := by
  cases e with
  | stem t => simp [Edge.snd, Vertex.incidentEdges]
  | step t k => simp [Edge.snd, Vertex.incidentEdges]
  | child t k =>
    have hne : t ++ [k] ≠ [] := by simp
    simp only [Edge.snd, Vertex.incidentEdges, dite_eq_right hne, Finset.mem_insert,
      Finset.mem_singleton]
    right
    rw [List.dropLast_concat, List.getLast_concat]

/-- The initial segment of length `n` of a branch `x : ℕ → ℕ`. -/
def prefixOf (x : ℕ → ℕ) (n : ℕ) : List ℕ :=
  List.ofFn (fun i : Fin n ↦ x i)

lemma length_prefixOf (x : ℕ → ℕ) (n : ℕ) : (prefixOf x n).length = n := by
  simp [prefixOf]

lemma getElem?_prefixOf (x : ℕ → ℕ) (n k : ℕ) (hk : k < n) :
    (prefixOf x n)[k]? = some (x k) := by
  simp [prefixOf, hk]

lemma prefixOf_isPrefix_of_le (x : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) :
    prefixOf x m <+: prefixOf x n := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp [prefixOf, h]
  · intro i h1 h2
    simp [prefixOf]

lemma prefixOf_eq_of_isPrefix {x : ℕ → ℕ} {s t : List ℕ}
    (hst : s <+: t) (ht : prefixOf x t.length = t) : prefixOf x s.length = s := by
  have htake : t.take s.length = s := (List.prefix_iff_eq_take.1 hst).symm
  rw [← htake, ← ht]
  apply List.ext_getElem
  · simp [prefixOf, hst.length_le]
  · intro i h1 h2
    simp [prefixOf]

end KhalimskyBaireTree

/-- The Khalimsky Baire tree `T_B`: vertices and edges of the degree-3 tree coding `ω^{<ω}`,
together with the branches `ℕ → ℕ`. -/
inductive KhalimskyBaireTree : Type
  | vert (v : KhalimskyBaireTree.Vertex)
  | edge (e : KhalimskyBaireTree.Edge)
  | branch (x : ℕ → ℕ)

namespace KhalimskyBaireTree

/-- Membership in the basic open set `N_s = cone(s) ∪ [s]`. -/
def inCone (s : List ℕ) : KhalimskyBaireTree → Prop
  | .vert v => s <+: v.base
  | .edge e => s <+: e.base
  | .branch x => prefixOf x s.length = s

/-- The basic open neighbourhood `N_s = cone(s) ∪ [s]` determined by `s : List ℕ`. -/
def branchNbhd (s : List ℕ) : Set KhalimskyBaireTree :=
  {p | inCone s p}

lemma branchNbhd_anti {s t : List ℕ} (h : s <+: t) : branchNbhd t ⊆ branchNbhd s := by
  intro p hp
  cases p with
  | vert v => exact h.trans hp
  | edge e => exact h.trans hp
  | branch x => exact prefixOf_eq_of_isPrefix h hp

lemma branch_mem_branchNbhd_prefixOf (x : ℕ → ℕ) (n : ℕ) :
    branch x ∈ branchNbhd (prefixOf x n) := by
  change prefixOf x (prefixOf x n).length = prefixOf x n
  rw [length_prefixOf]

lemma prefix_comparable_of_branchNbhd_inter {s t : List ℕ}
    (h : (branchNbhd s ∩ branchNbhd t).Nonempty) : s <+: t ∨ t <+: s := by
  obtain ⟨p, hps, hpt⟩ := h
  cases p with
  | vert v => exact List.prefix_or_prefix_of_prefix hps hpt
  | edge e => exact List.prefix_or_prefix_of_prefix hps hpt
  | branch x =>
    rcases le_total s.length t.length with hle | hle
    · left
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle
    · right
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle

/-- The topology on `T_B`: open sets are upward-closed from edges to their endpoints and contain
some `branchNbhd (prefixOf x n)` around every branch `x` they contain. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyBaireTree where
  IsOpen U :=
    (∀ e : Edge, edge e ∈ U → vert e.fst ∈ U ∧ vert e.snd ∈ U) ∧
    (∀ x : ℕ → ℕ, branch x ∈ U → ∃ n : ℕ, branchNbhd (prefixOf x n) ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun e he ↦ ⟨⟨(hs.1 e he.1).1, (ht.1 e he.2).1⟩, ⟨(hs.1 e he.1).2, (ht.1 e he.2).2⟩⟩,
     fun x hx ↦ by
      obtain ⟨n₁, hn₁⟩ := hs.2 x hx.1
      obtain ⟨n₂, hn₂⟩ := ht.2 x hx.2
      refine ⟨max n₁ n₂, fun p hp ↦ ⟨hn₁ (branchNbhd_anti ?_ hp), hn₂ (branchNbhd_anti ?_ hp)⟩⟩
      · exact prefixOf_isPrefix_of_le x (le_max_left n₁ n₂)
      · exact prefixOf_isPrefix_of_le x (le_max_right n₁ n₂)⟩
  isOpen_sUnion S hS :=
    ⟨fun e ⟨u, huS, heu⟩ ↦
      ⟨⟨u, huS, ((hS u huS).1 e heu).1⟩, ⟨u, huS, ((hS u huS).1 e heu).2⟩⟩,
     fun x ⟨u, huS, hxu⟩ ↦ by
      obtain ⟨n, hn⟩ := (hS u huS).2 x hxu
      exact ⟨n, hn.trans (subset_sUnion_of_mem huS)⟩⟩

/-- `T_B` is nonempty. -/
instance instNonempty : Nonempty KhalimskyBaireTree := ⟨vert (.node [])⟩

/-- `T_B` has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyBaireTree :=
  ⟨⟨vert (.node []), edge (.stem []), by simp⟩⟩

/-! ### Basic open sets -/

/-- Every vertex is an open singleton. -/
lemma isOpen_singleton_vert (v : Vertex) : IsOpen ({vert v} : Set KhalimskyBaireTree) :=
  ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩

/-- The minimal open neighbourhood `{edge e, vert e.fst, vert e.snd}` of an edge `e`. -/
def edgeNbhd (e : Edge) : Set KhalimskyBaireTree :=
  {edge e, vert e.fst, vert e.snd}

lemma edge_mem_edgeNbhd (e : Edge) : edge e ∈ edgeNbhd e := Or.inl rfl

lemma fst_mem_edgeNbhd (e : Edge) : vert e.fst ∈ edgeNbhd e := Or.inr (Or.inl rfl)

lemma snd_mem_edgeNbhd (e : Edge) : vert e.snd ∈ edgeNbhd e := Or.inr (Or.inr rfl)

lemma isOpen_edgeNbhd (e : Edge) : IsOpen (edgeNbhd e) := by
  refine ⟨fun e' he' ↦ ?_, fun x hx ↦ ?_⟩
  · simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at he'
    obtain ⟨rfl⟩ := edge.inj he'
    exact ⟨fst_mem_edgeNbhd e, snd_mem_edgeNbhd e⟩
  · simp [edgeNbhd] at hx

lemma edgeNbhd_subset_of_isOpen {U : Set KhalimskyBaireTree} (hU : IsOpen U) {e : Edge}
    (he : edge e ∈ U) : edgeNbhd e ⊆ U := by
  intro p hp
  have hnb := hU.1 e he
  rcases hp with rfl | rfl | rfl
  · exact he
  · exact hnb.1
  · exact hnb.2

/-- Every `branchNbhd s` is open. -/
lemma isOpen_branchNbhd (s : List ℕ) : IsOpen (branchNbhd s) := by
  refine ⟨fun e he ↦ ?_, fun x hx ↦ ?_⟩
  · change s <+: e.base at he
    exact ⟨show s <+: e.fst.base from e.fst_base.symm ▸ he, he.trans e.base_isPrefix_snd_base⟩
  · change prefixOf x s.length = s at hx
    exact ⟨s.length, by rw [hx]⟩

/-! ### Separation axioms -/

/-- `T_B` is T₀. -/
instance instT0Space : T0Space KhalimskyBaireTree := by
  rw [t0Space_iff_inseparable]
  intro p q hpq
  cases p with
  | vert v =>
    have hq := (hpq.mem_open_iff (isOpen_singleton_vert v)).1 rfl
    exact hq.symm
  | edge e =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e' =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at hq
      exact hq.symm
    | branch x =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp [edgeNbhd] at hq
  | branch x =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e =>
      have hp := (hpq.mem_open_iff (isOpen_edgeNbhd e)).2 (edge_mem_edgeNbhd e)
      simp [edgeNbhd] at hp
    | branch y =>
      congr 1
      funext k
      have hy : branch y ∈ branchNbhd (prefixOf x (k + 1)) :=
        (hpq.mem_open_iff (isOpen_branchNbhd _)).1 (branch_mem_branchNbhd_prefixOf x (k + 1))
      change prefixOf y (prefixOf x (k + 1)).length = prefixOf x (k + 1) at hy
      rw [length_prefixOf] at hy
      have hget := congrArg (fun l : List ℕ ↦ l[k]?) hy
      rw [getElem?_prefixOf y (k + 1) k (Nat.lt_succ_self k),
          getElem?_prefixOf x (k + 1) k (Nat.lt_succ_self k)] at hget
      exact (Option.some.inj hget).symm

/-- `T_B` is not T₁: `edge (stem [])` lies in the closure of `{vert (node [])}`. -/
theorem not_t1Space : ¬ T1Space KhalimskyBaireTree := by
  intro hT1
  have hopen : IsOpen ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) :=
    (isClosed_singleton (x := vert (.node []))).isOpen_compl
  have he : edge (.stem []) ∈ ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) := by simp
  exact (hopen.1 (.stem []) he).1 rfl

/-! ### Strongly connected -/

/-- `T_B` is strongly connected: every continuous real-valued function is constant. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace KhalimskyBaireTree where
  apply_eq_apply f p q := by
    have hspec : ∀ a b : KhalimskyBaireTree,
        (∀ U, IsOpen U → a ∈ U → b ∈ U) → f a = f b := by
      intro a b hab
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f b}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      exact hab _ hopen hne rfl
    have hedge_fst : ∀ e : Edge, f (edge e) = f (vert e.fst) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).1
    have hedge_snd : ∀ e : Edge, f (edge e) = f (vert e.snd) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).2
    have hcomb : ∀ t k, f (vert (.comb t k)) = f (vert (.node t)) := by
      intro t k
      induction k with
      | zero => exact (hedge_snd (.stem t)).symm.trans (hedge_fst (.stem t))
      | succ k ih =>
        rw [← ih]
        exact (hedge_snd (.step t k)).symm.trans (hedge_fst (.step t k))
    have hnode : ∀ t, f (vert (.node t)) = f (vert (.node [])) := by
      intro t
      induction t using List.reverseRecOn with
      | nil => rfl
      | append_singleton t k ih =>
        rw [← ih, ← hcomb t k]
        exact (hedge_snd (.child t k)).symm.trans (hedge_fst (.child t k))
    have hvert : ∀ v, f (vert v) = f (vert (.node [])) := by
      intro v
      cases v with
      | node t => exact hnode t
      | comb t k => rw [hcomb t k, hnode t]
    have hval : ∀ z, f z = f (vert (.node [])) := by
      intro z
      cases z with
      | vert v => exact hvert v
      | edge e => rw [hedge_fst e, hvert e.fst]
      | branch x =>
        by_contra hne
        have hopen : IsOpen (f ⁻¹' ({f (vert (.node []))}ᶜ : Set ℝ)) :=
          isClosed_singleton.isOpen_compl.preimage f.continuous
        obtain ⟨n, hn⟩ := hopen.2 x hne
        have hmem : vert (.node (prefixOf x n)) ∈ branchNbhd (prefixOf x n) :=
          List.prefix_refl _
        exact hn hmem (hnode (prefixOf x n))
    rw [hval p, hval q]

/-! ### Strongly paracompact -/

/-- `T_B` is strongly paracompact. -/
instance instStronglyParacompactSpace : StronglyParacompactSpace KhalimskyBaireTree where
  refineCover U hU_open hU_cov := by
    classical
    let S : Set (List ℕ) := {s | ∃ u ∈ U, branchNbhd s ⊆ u}
    let C : Set (List ℕ) := {s ∈ S | ∀ s', s' <+: s → s' ∈ S → s' = s}
    have hC_prefix : ∀ s ∈ S, ∃ c ∈ C, c <+: s := by
      intro s hs
      have hex : ∃ n, s.take n ∈ S := ⟨s.length, by simpa using hs⟩
      let n := Nat.find hex
      have hn : s.take n ∈ S := Nat.find_spec hex
      have hmin : ∀ m < n, s.take m ∉ S := fun m hm ↦ Nat.find_min hex hm
      refine ⟨s.take n, ⟨hn, fun s' hs' hs'S ↦ ?_⟩, List.take_prefix n s⟩
      have hlen : s'.length ≤ (s.take n).length := hs'.length_le
      have hlen_le_n : s'.length ≤ n := hlen.trans (List.length_take_le n s)
      have hs'_eq : s' = s.take s'.length := by
        have h1 := List.prefix_iff_eq_take.1 hs'
        rw [List.take_take, Nat.min_eq_left hlen_le_n] at h1
        exact h1
      by_cases hlt : s'.length < n
      · exact (hmin s'.length hlt (hs'_eq ▸ hs'S)).elim
      · have heq : s'.length = n := le_antisymm hlen_le_n (Nat.not_lt.1 hlt)
        rw [hs'_eq, heq]
    let E : Set Edge := {e | ∀ s ∈ C, ¬ (s <+: e.base)}
    let V₀ : Set (Set KhalimskyBaireTree) := (branchNbhd '' C) ∪ (edgeNbhd '' E)
    refine ⟨fun _ ↦ V₀, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro _ (⟨s, _, rfl⟩ | ⟨e, _, rfl⟩)
      · exact isOpen_branchNbhd s
      · exact isOpen_edgeNbhd e
    · refine eq_univ_of_forall fun p ↦ mem_sUnion.2 ?_
      cases p with
      | branch x =>
        obtain ⟨u, huU, hxu⟩ := Refinements.member hU_cov (branch x)
        obtain ⟨n, hn⟩ := (hU_open u huU).2 x hxu
        have hS : prefixOf x n ∈ S := ⟨u, huU, hn⟩
        obtain ⟨c, hcC, hcp⟩ := hC_prefix _ hS
        exact ⟨branchNbhd c, Or.inl ⟨c, hcC, rfl⟩,
          branchNbhd_anti hcp (branch_mem_branchNbhd_prefixOf x n)⟩
      | edge e =>
        by_cases hcone : ∃ s ∈ C, s <+: e.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          exact ⟨edgeNbhd e, Or.inr ⟨e, hcone, rfl⟩, edge_mem_edgeNbhd e⟩
      | vert v =>
        by_cases hcone : ∃ s ∈ C, s <+: v.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          cases v with
          | node t =>
            have heE : Edge.stem t ∈ E := hcone
            exact ⟨edgeNbhd (.stem t), Or.inr ⟨.stem t, heE, rfl⟩, fst_mem_edgeNbhd (.stem t)⟩
          | comb t k =>
            have heE : Edge.step t k ∈ E := hcone
            exact ⟨edgeNbhd (.step t k), Or.inr ⟨.step t k, heE, rfl⟩,
              fst_mem_edgeNbhd (.step t k)⟩
    · rintro _ (⟨s, hsC, rfl⟩ | ⟨e, _, rfl⟩)
      · exact hsC.1
      · obtain ⟨u, huU, heu⟩ := Refinements.member hU_cov (edge e)
        exact ⟨u, huU, edgeNbhd_subset_of_isOpen (hU_open u huU) heu⟩
    · -- Star-finiteness
      have hmeet_edge_cone : ∀ e ∈ E, ∀ s ∈ C,
          (edgeNbhd e ∩ branchNbhd s).Nonempty →
          ∃ (t : List ℕ) (k : ℕ), e = .child t k ∧ s = t ++ [k] := by
        intro e heE s hsC ⟨p, hpe, hps⟩
        rcases hpe with rfl | rfl | rfl
        · exact (heE s hsC hps).elim
        · exact (heE s hsC (e.fst_base ▸ hps)).elim
        · cases e with
          | stem t => exact (heE s hsC hps).elim
          | step t k => exact (heE s hsC hps).elim
          | child t k =>
            change s <+: t ++ [k] at hps
            have hnot : ¬ (s <+: t) := heE s hsC
            refine ⟨t, k, rfl, ?_⟩
            rcases hps with ⟨r, hr⟩
            cases r with
            | nil => simpa using hr
            | cons a l =>
              exfalso
              apply hnot
              have hlen : s.length ≤ t.length := by
                have := congrArg List.length hr
                simp only [List.length_append, List.length_cons, List.length_nil] at this
                omega
              have h1 := congrArg (List.take s.length) hr
              rw [List.take_left, List.take_append_of_le_length hlen] at h1
              exact h1 ▸ List.take_prefix s.length t
      rintro w (⟨s, hsC, rfl⟩ | ⟨e, heE, rfl⟩)
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ branchNbhd s).Nonempty}.Finite := by
          refine (finite_singleton (branchNbhd s)).subset ?_
          rintro _ ⟨⟨s', hs'C, rfl⟩, hne⟩
          rcases prefix_comparable_of_branchNbhd_inter hne with hle | hle
          · rw [hsC.2 s' hle hs'C.1]; rfl
          · rw [hs'C.2 s hle hsC.1]; rfl
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ branchNbhd s).Nonempty}.Finite := by
          by_cases hs0 : s = []
          · refine finite_empty.subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, _, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            simp [hs0] at hseq
          · refine (finite_singleton (edgeNbhd (.child s.dropLast (s.getLast hs0)))).subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, rfl, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            have hd : s.dropLast = t := by rw [hseq, List.dropLast_concat]
            have hg : s.getLast hs0 = k := by simp [hseq]
            rw [hd, hg]; rfl
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          refine Set.Subsingleton.finite ?_
          rintro _ ⟨⟨s₁, hs₁C, rfl⟩, hne₁⟩ _ ⟨⟨s₂, hs₂C, rfl⟩, hne₂⟩
          obtain ⟨t₁, k₁, he1, hs1⟩ :=
            hmeet_edge_cone e heE s₁ hs₁C (inter_comm _ _ ▸ hne₁)
          obtain ⟨t₂, k₂, he2, hs2⟩ :=
            hmeet_edge_cone e heE s₂ hs₂C (inter_comm _ _ ▸ hne₂)
          have htk := he1.symm.trans he2
          obtain ⟨rfl, rfl⟩ := Edge.child.inj htk
          rw [hs1, hs2]
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          let F : Finset Edge := insert e (e.fst.incidentEdges ∪ e.snd.incidentEdges)
          refine (F.finite_toSet.image edgeNbhd).subset ?_
          rintro _ ⟨⟨e', _, rfl⟩, ⟨p, hpe', hpe⟩⟩
          refine ⟨e', ?_, rfl⟩
          change e' ∈ F
          simp only [F, Finset.mem_insert, Finset.mem_union]
          rcases hpe with rfl | rfl | rfl
          · rcases hpe' with h | h | h
            · exact Or.inl (edge.inj h).symm
            · simp at h
            · simp at h
          · rcases hpe' with h | h | h
            · simp at h
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
          · rcases hpe' with h | h | h
            · simp at h
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩

/-! ### Not Menger -/

/-- `T_B` is not Menger. -/
theorem not_menger : ¬ CoverGames.Wins .point .fin .sequence KhalimskyBaireTree := by
  intro hM
  let treePart : Set KhalimskyBaireTree := {p | ∀ x, p ≠ branch x}
  have htree_open : IsOpen treePart :=
    ⟨fun _ _ ↦ ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩,
     fun x hx ↦ (hx x rfl).elim⟩
  let layer (n k : ℕ) : Set KhalimskyBaireTree :=
    ⋃ (s : List ℕ) (_ : s.length = n + 1 ∧ s[n]? = some k), branchNbhd s
  have hlayer_open : ∀ n k, IsOpen (layer n k) := fun n k ↦
    isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ isOpen_branchNbhd s
  have hlayer_branch : ∀ n k (x : ℕ → ℕ), branch x ∈ layer n k ↔ x n = k := by
    intro n k x
    constructor
    · intro h
      simp only [layer, mem_iUnion] at h
      obtain ⟨s, ⟨hlen, hget⟩, hx⟩ := h
      change prefixOf x s.length = s at hx
      rw [hlen] at hx
      have h1 := getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n)
      rw [hx, hget] at h1
      exact (Option.some.inj h1).symm
    · intro h
      simp only [layer, mem_iUnion]
      refine ⟨prefixOf x (n + 1), ⟨length_prefixOf x (n + 1), ?_⟩,
        branch_mem_branchNbhd_prefixOf x (n + 1)⟩
      rw [getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n), h]
  have hlayer_inj : ∀ n, Injective (layer n) := by
    intro n k₁ k₂ h
    have hmem : branch (fun _ ↦ k₁) ∈ layer n k₂ := by
      rw [← h, hlayer_branch]
    exact (hlayer_branch n k₂ _).1 hmem
  let U (n : ℕ) : Set (Set KhalimskyBaireTree) := insert treePart (range (layer n))
  have hU_legal : ∀ n, CoverGames.Legal .point (U n) := by
    intro n
    refine ⟨⟨treePart, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro u (rfl | ⟨k, rfl⟩)
      · exact htree_open
      · exact hlayer_open n k
    · rintro _ ⟨p, rfl⟩
      cases p with
      | vert v =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | edge e =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | branch x =>
        exact ⟨layer n (x n), Or.inr ⟨x n, rfl⟩,
          singleton_subset_iff.2 ((hlayer_branch n (x n) x).2 rfl)⟩
  obtain ⟨F, _, hw⟩ := hM.out
  obtain ⟨hs, hcov⟩ := hw U hU_legal
  have hex : ∀ n, ∃ k, layer n k ∉ F U n := by
    intro n
    have hfin : {k : ℕ | layer n k ∈ F U n}.Finite :=
      (hs n).2.preimage (hlayer_inj n).injOn
    obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset hfin.toFinset
    exact ⟨k, fun h ↦ hk (hfin.mem_toFinset.2 h)⟩
  choose x hx using hex
  obtain ⟨u, hu, hxsub⟩ := hcov {branch x} ⟨branch x, rfl⟩
  obtain ⟨n, hun⟩ := mem_iUnion.1 hu
  have hxmem : branch x ∈ u := hxsub (mem_singleton _)
  rcases (hs n).1 hun with rfl | ⟨k, rfl⟩
  · exact hxmem x rfl
  · have hkx : x n = k := (hlayer_branch n k x).1 hxmem
    exact hx n (hkx ▸ hun)

end KhalimskyBaireTree

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OmegaOneInitialCantor
section _Consolidated_004

/-!
# The countable ordinals in the Cantor set, refined by initial segments

Since `ℵ₁ ≤ 𝔠`, the set `ω₁` of countable ordinals injects into the Cantor set `ℕ → Bool`. Give
`ω₁` the coarsest topology that makes this injection continuous and makes every initial segment
`{β | β ≤ α}` open: the infimum of the topology induced from the Cantor set and the lower set
topology of the well order. A neighbourhood base of `α` consists of the sets `V ∩ {β | β ≤ α}`
with `V` a Cantor neighbourhood of `α`.

The resulting space is submetrizable and totally separated, because it refines a subspace of the
Cantor set. It is hereditarily separable: given a set `S`, choose a countable `E ⊆ S` that is dense
in `S` for the Cantor topology and a countable ordinal `γ` above `E`; then the countable set
`S ∩ {β | β ≤ γ}` is dense in `S`, since a basic neighbourhood `V ∩ {β | β ≤ s}` of a point
`s > γ` of `S` contains a point of `E ∩ V`. It is not Lindelöf, since the countable initial
segments form an open cover of an uncountable set, and so it is not metacompact, a separable
metacompact space being Lindelöf.

## Main definitions

* `TopologyByExample.OmegaOneInitialCantor`: the space, a type synonym of
  `TopologyByExample.OmegaOne`.
* `TopologyByExample.OmegaOneInitialCantor.code`: the chosen injection into `ℕ → Bool`.

## Main statements

The first two are stated for an arbitrary order, with the topology to be refined as a parameter.

* `TopologyByExample.hereditarilySeparableSpace_inf_lowerSet`: refining a hereditarily separable
  topology on a linear order by the lower set topology keeps it hereditarily separable, provided
  initial segments are countable and countable sets are bounded above.
* `TopologyByExample.not_lindelofSpace_of_le_lowerSet`: a topology on an uncountable preorder in
  which the initial segments `Set.Iic a` are open and countable is not Lindelöf.
* Instances `SubmetrizableSpace`, `TotallySeparatedSpace` and `HereditarilySeparableSpace` for
  `OmegaOneInitialCantor`, and `TopologyByExample.OmegaOneInitialCantor.not_lindelofSpace`,
  `TopologyByExample.OmegaOneInitialCantor.not_metacompactSpace`.

## Tags

countable ordinals, Cantor set, lower set topology, hereditarily separable, submetrizable

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

universe u

/-! ### Refining a topology by initial segments -/

section LowerSet

variable {α : Type u}

/-- In the lower set topology the neighbourhood filter of `a` is the principal filter of the
initial segment `Set.Iic a`. -/
theorem nhds_lowerSet [Preorder α] (a : α) : @nhds α (Topology.lowerSet α) a = 𝓟 (Iic a) :=
  letI : TopologicalSpace α := Topology.lowerSet α
  haveI : Topology.IsLowerSet α := ⟨rfl⟩
  Topology.IsLowerSet.nhds_eq_principal_Iic a

/-- Neighbourhoods of `a` in the refinement of a topology `t` by the lower set topology: the sets
that contain `V ∩ Set.Iic a` for some `t`-neighbourhood `V` of `a`. -/
theorem mem_nhds_inf_lowerSet_iff [Preorder α] {t : TopologicalSpace α} {a : α} {N : Set α} :
    N ∈ @nhds α (t ⊓ Topology.lowerSet α) a ↔ {x | x ≤ a → x ∈ N} ∈ @nhds α t a := by
  rw [nhds_inf, nhds_lowerSet]
  exact mem_inf_principal

/-- Refining a hereditarily separable topology on a linear order by the lower set topology keeps
it hereditarily separable, if every initial segment `Set.Iic a` is countable and every countable
set is bounded above. -/
theorem hereditarilySeparableSpace_inf_lowerSet [LinearOrder α] [t : TopologicalSpace α]
    [HereditarilySeparableSpace α] (hbdd : ∀ s : Set α, s.Countable → BddAbove s)
    (hIic : ∀ a : α, (Iic a).Countable) :
    @HereditarilySeparableSpace α (t ⊓ Topology.lowerSet α) := by
  refine @HereditarilySeparableSpace.mk α (t ⊓ Topology.lowerSet α) fun S ↦ ?_
  obtain ⟨E, hES, hEc, hSE⟩ := HereditarilySeparableSpace.exists_countable_subset_closure S
  obtain ⟨γ, hγ⟩ := hbdd E hEc
  refine @separableSpace_coe_of_subset_closure α (t ⊓ Topology.lowerSet α) S (S ∩ Iic γ)
    ((hIic γ).mono inter_subset_right) inter_subset_left fun s hs ↦ ?_
  refine (@mem_closure_iff_nhds α (t ⊓ Topology.lowerSet α) _ _).2 fun N hN ↦ ?_
  rw [mem_nhds_inf_lowerSet_iff] at hN
  rcases le_or_gt s γ with hsγ | hγs
  · exact ⟨s, mem_of_mem_nhds hN le_rfl, hs, hsγ⟩
  · obtain ⟨e, he, heE⟩ := mem_closure_iff_nhds.1 (hSE hs) _ hN
    exact ⟨e, he ((hγ heE).trans hγs.le), hES heE, hγ heE⟩

/-- A topology on an uncountable preorder in which every initial segment `Set.Iic a` is open and
countable is not Lindelöf: the initial segments form an open cover with no countable subcover. -/
theorem not_lindelofSpace_of_le_lowerSet [Preorder α] [Uncountable α] [t : TopologicalSpace α]
    (hle : t ≤ Topology.lowerSet α) (hIic : ∀ a : α, (Iic a).Countable) : ¬LindelofSpace α := by
  intro h
  have hopen : ∀ a : α, IsOpen (Iic a) := fun a ↦ hle _ (IsLowerSet.Iic a)
  obtain ⟨r, hrc, hr⟩ := isLindelof_univ.elim_countable_subcover (fun a : α ↦ Iic a) hopen
    fun a _ ↦ mem_iUnion.2 ⟨a, le_rfl⟩
  exact not_countable (countable_univ_iff.1 ((hrc.biUnion fun a _ ↦ hIic a).mono hr))

end LowerSet

/-! ### The space -/

/-- The countable ordinals, with the topology generated by a copy of the subspace topology of the
Cantor set and the initial segments. A type synonym of `OmegaOne`, which carries the order
topology. -/
def OmegaOneInitialCantor : Type := OmegaOne

namespace OmegaOneInitialCantor

noncomputable instance : LinearOrder OmegaOneInitialCantor := inferInstanceAs (LinearOrder OmegaOne)

instance : Uncountable OmegaOneInitialCantor := inferInstanceAs (Uncountable OmegaOne)

/-- Initial segments are countable. -/
theorem countable_Iic (a : OmegaOneInitialCantor) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- Countable sets are bounded above. -/
theorem bddAbove_of_countable {s : Set OmegaOneInitialCantor} (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable hs

/-- The countable ordinals inject into the Cantor set, since `ℵ₁ ≤ 𝔠`. -/
theorem exists_injective_code : ∃ c : OmegaOneInitialCantor → ℕ → Bool, Injective c := by
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    have h1 : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    have h2 : #(ℕ → Bool) = 𝔠 := by simp [two_power_aleph0]
    rw [h1, h2]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  exact ⟨e, e.injective⟩

/-- A fixed injection of the countable ordinals into the Cantor set. -/
noncomputable def code : OmegaOneInitialCantor → ℕ → Bool := exists_injective_code.choose

/-- The chosen map into the Cantor set is injective. -/
theorem code_injective : Injective code := exists_injective_code.choose_spec

/-- The topology of the Cantor set pulled back along `code`. It is not the topology of
`OmegaOneInitialCantor`, which refines it. -/
noncomputable abbrev cantorTopology : TopologicalSpace OmegaOneInitialCantor :=
  TopologicalSpace.induced code inferInstance

noncomputable instance : TopologicalSpace OmegaOneInitialCantor :=
  cantorTopology ⊓ Topology.lowerSet OmegaOneInitialCantor

/-- The pulled-back Cantor topology is metrizable. -/
theorem metrizableSpace_cantorTopology : @MetrizableSpace OmegaOneInitialCantor cantorTopology :=
  letI : TopologicalSpace OmegaOneInitialCantor := cantorTopology
  (IsEmbedding.mk ⟨rfl⟩ code_injective : IsEmbedding code).metrizableSpace

/-- The pulled-back Cantor topology is hereditarily separable, being second countable. -/
theorem hereditarilySeparableSpace_cantorTopology :
    @HereditarilySeparableSpace OmegaOneInitialCantor cantorTopology :=
  @CompactHausdorff.secondCountable_hereditarilySeparable _ cantorTopology
    (secondCountableTopology_induced _ _ code)

/-- The injection into the Cantor set is continuous. -/
theorem continuous_code : Continuous code := continuous_iff_le_induced.2 inf_le_left

/-- Every initial segment is open. -/
theorem isOpen_Iic (a : OmegaOneInitialCantor) : IsOpen (Iic a) := by
  have h : (inferInstance : TopologicalSpace OmegaOneInitialCantor) ≤ Topology.lowerSet _ :=
    inf_le_right
  exact h _ (IsLowerSet.Iic a)

/-- Neighbourhoods of `a`: the sets containing `V ∩ Set.Iic a` for some neighbourhood `V` of `a`
in the Cantor topology. -/
theorem mem_nhds_iff {a : OmegaOneInitialCantor} {N : Set OmegaOneInitialCantor} :
    N ∈ 𝓝 a ↔ {x | x ≤ a → x ∈ N} ∈ comap code (𝓝 (code a)) := by
  have h := mem_nhds_inf_lowerSet_iff (t := cantorTopology) (a := a) (N := N)
  rwa [nhds_induced] at h

instance : SubmetrizableSpace OmegaOneInitialCantor :=
  ⟨⟨cantorTopology, inf_le_left, metrizableSpace_cantorTopology⟩⟩

instance : TotallySeparatedSpace OmegaOneInitialCantor := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, hn⟩ := Function.ne_iff.1 (code_injective.ne hxy)
  exact ⟨{z | code z n = code x n},
    (isClopen_discrete {code x n}).preimage ((continuous_apply n).comp continuous_code), rfl,
    fun h ↦ hn h.symm⟩

instance : HereditarilySeparableSpace OmegaOneInitialCantor :=
  @hereditarilySeparableSpace_inf_lowerSet _ _ cantorTopology
    hereditarilySeparableSpace_cantorTopology (fun _ ↦ bddAbove_of_countable) countable_Iic

/-- The space is not Lindelöf: the initial segments form an open cover of an uncountable set by
countable sets. -/
theorem not_lindelofSpace : ¬LindelofSpace OmegaOneInitialCantor :=
  not_lindelofSpace_of_le_lowerSet inf_le_right countable_Iic

/-- The space is not metacompact, since a separable metacompact space is Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace OmegaOneInitialCantor := fun _ ↦
  have : SeparableSpace OmegaOneInitialCantor := CompactHausdorff.hereditarilySeparable_separable
  not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

end OmegaOneInitialCantor

end TopologyByExample

end

end _Consolidated_004
