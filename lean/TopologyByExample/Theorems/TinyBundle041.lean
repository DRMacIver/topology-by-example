/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Archimedean
public import Mathlib.Topology.Order.AtTopBotIxx
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle027
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# `TopologyByExample.Theorems.TinyBundle041`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NormalRealProduct
section _Consolidated_001

/-!
# Normal products with the real line

A locally finite closed cover by normal subspaces yields a normal space, by
the closed quotient map from their disjoint sum. Applying this to unit-width
real intervals extends the compact-factor product theorem to the real line.
The ambient carrier may belong to any universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A locally finite closed cover by normal subspaces makes the ambient space normal. -/
theorem normalSpace_of_locallyFinite_closed_cover {X : Type*} {ι : Type*}
    [TopologicalSpace X] (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hlf : LocallyFinite F) (hcover : ⋃ i, F i = univ) [∀ i, NormalSpace (F i)] :
    NormalSpace X := by
  let f : (Σ i, F i) → X := fun p ↦ p.2.val
  have hfc : Continuous f := continuous_sigma fun _ ↦ continuous_subtypeVal
  have hclosed : IsClosedMap f := by
    intro C hC
    let G : ι → Set X := fun i ↦ (Subtype.val : F i → X) ''
      ((fun y : F i ↦ (⟨i, y⟩ : Σ j, F j)) ⁻¹' C)
    have hG : ∀ i, IsClosed (G i) := fun i ↦
      (hF i).isClosedMap_subtypeVal _ (hC.preimage continuous_sigmaMk)
    have hGsub : ∀ i, G i ⊆ F i := by
      rintro i _ ⟨x, _, rfl⟩
      exact x.property
    have he : f '' C = ⋃ i, G i := by
      ext x
      constructor
      · rintro ⟨⟨i, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨i, y, hy, rfl⟩
      · intro hx
        obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.1 hx
        exact ⟨⟨i, y⟩, hy, rfl⟩
    rw [he]
    exact (hlf.subset hGsub).isClosed_iUnion hG
  apply normalSpace_of_closed_continuous_surjective hfc hclosed
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  exact ⟨⟨i, x, hi⟩, rfl⟩

universe u

/-- The product of a normal countably paracompact space with the real line is normal. -/
theorem normalSpace_prod_real_of_countablyParacompactSpace {X : Type u}
    [TopologicalSpace X] [NormalSpace X] [CountablyParacompactSpace X] :
    NormalSpace (X × ℝ) := by
  let J : ℤ → Set ℝ := fun n ↦ Icc (n : ℝ) ((n : ℝ) + 1)
  let F : ℤ → Set (X × ℝ) := fun n ↦ univ ×ˢ J n
  have hJlf : LocallyFinite J := locallyFinite_Icc_of_tendsto
    tendsto_intCast_atTop_atTop
    (tendsto_atBot_add_const_right atBot 1 (tendsto_intCast_atBot_iff.2 tendsto_id))
  have hF : ∀ n, IsClosed (F n) := fun _ ↦ isClosed_univ.prod isClosed_Icc
  have hcover : ⋃ n, F n = univ := by
    apply eq_univ_of_forall
    intro p
    exact mem_iUnion.2 ⟨⌊p.2⌋, mem_univ _, Int.floor_le p.2,
      (Int.lt_floor_add_one p.2).le⟩
  have hnormal : ∀ n, NormalSpace (F n) := by
    intro n
    let : CompactSpace (J n) := isCompact_iff_compactSpace.1 isCompact_Icc
    let : NormalSpace (X × ULift.{u} (J n)) :=
      normalSpace_prod_of_countablyParacompactSpace
    let : NormalSpace (X × J n) :=
      ((Homeomorph.refl X).prodCongr (Homeomorph.ulift : ULift.{u} (J n) ≃ₜ J n)).symm
        |>.isClosedEmbedding.normalSpace
    exact ((Homeomorph.Set.prod univ (J n)).trans
      ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl (J n)))).isClosedEmbedding.normalSpace
  let := hnormal
  exact normalSpace_of_locallyFinite_closed_cover F hF (hJlf.prod_left (fun _ ↦ univ)) hcover

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathlessDegreeZero
section _Consolidated_002

/-!
# Degree-zero homology of totally path disconnected spaces

The free module on the path components becomes the free module on the points.
In particular, finite generation of degree-zero homology over a nontrivial
coefficient ring is equivalent to finiteness of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory

universe u

namespace TopologyByExample

/-- Zeroth singular homology is the free module on the path components. -/
def singularHomologyZeroEquivFinsupp (R : Type) [CommRing R] (X : Type u)
    [TopologicalSpace X] :
    SingularHomology R X 0 ≃ₗ[R] (ZerothHomotopy X →₀ R) :=
  ((TopCat.of X).singularHomology₀Iso (ModuleCat.of R (ULift.{u} R)) ≪≫
    sigmaULiftIsoFinsupp R (ZerothHomotopy X)).toLinearEquiv

namespace TotallyPathDisconnectedSpace

variable {X : Type u} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- When each path component is a singleton, the points themselves index a basis of
degree-zero singular homology. -/
def singularHomologyZeroEquiv (R : Type) [CommRing R] :
    SingularHomology R X 0 ≃ₗ[R] (X →₀ R) := by
  let e : X ≃ ZerothHomotopy X := Equiv.ofBijective ZerothHomotopy.mk
    ⟨fun x y h ↦ eq_of_joined x y (Quotient.exact h), ZerothHomotopy.mk_surjective⟩
  exact (singularHomologyZeroEquivFinsupp R X).trans (Finsupp.domLCongr e.symm)

/-- Over a nontrivial ring, finite generation in degree zero detects finite spaces
among totally path disconnected spaces. -/
theorem finite_zero_iff (R : Type) [CommRing R] [Nontrivial R] :
    Module.Finite R (SingularHomology R X 0) ↔ Finite X := by
  let e := singularHomologyZeroEquiv (X := X) R
  constructor
  · intro _
    exact (Module.finite_finsupp_self_iff.mp (Module.Finite.equiv e)).resolve_left
      (not_subsingleton R)
  · intro _
    exact Module.Finite.equiv e.symm

/-- A totally path disconnected space with finitely generated total homology is finite. -/
theorem finite_of_finitelyGeneratedHomology [h : FinitelyGeneratedHomologySpace X] :
    Finite X :=
  (finite_zero_iff ℤ).mp (h.fg 0)

/-- The zeroth rational Betti number of a finite totally path disconnected space is
its number of points. -/
theorem betti_zero [Finite X] : Module.finrank ℚ (SingularHomology ℚ X 0) = Nat.card X := by
  let := Fintype.ofFinite X
  rw [(singularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_finsupp_self,
    Nat.card_eq_fintype_card]

/-- Integral singular homology of a totally path disconnected space is torsion-free. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquiv (X := X) ℤ
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : X →₀ ℤ ↦ v i) h
  | succ n =>
    have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    exact Subsingleton.elim x 0

/-- A finite totally path disconnected space has finitely generated total homology. -/
theorem finitelyGeneratedHomologySpace [Finite X] : FinitelyGeneratedHomologySpace X := by
  refine ⟨⟨1, fun _ hn ↦ singularHomology_subsingleton ℤ (Nat.ne_of_gt hn)⟩, ?_⟩
  rintro (_ | n)
  · exact (finite_zero_iff ℤ).mpr inferInstance
  · have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    infer_instance

/-- For totally path disconnected spaces, finite generation of total homology is
equivalent to finiteness of the space. -/
theorem finitelyGeneratedHomologySpace_iff_finite : FinitelyGeneratedHomologySpace X ↔ Finite X :=
  ⟨fun _ ↦ finite_of_finitelyGeneratedHomology, fun _ ↦ finitelyGeneratedHomologySpace⟩

/-- A nonempty totally path disconnected space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite X := (finite_zero_iff ℚ).mp (hf 0)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    rw [betti_zero]
    exact Nat.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := singularHomology_subsingleton (X := X) ℚ hn
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TotallyPathDisconnectedSpace

end TopologyByExample
end

end _Consolidated_002
