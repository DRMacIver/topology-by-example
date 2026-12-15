/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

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
