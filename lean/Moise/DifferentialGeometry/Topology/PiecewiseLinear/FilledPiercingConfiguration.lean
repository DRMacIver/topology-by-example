/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep the cylindrical model construction and the definition of SolidBandFilling.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.CylindricalCutTrace
public import DifferentialGeometry.Topology.PiecewiseLinear.SupportedSurfaceTransport
public import DifferentialGeometry.Topology.PiecewiseLinear.ExistsGeneralPositionSolidTorusRelative
public import DifferentialGeometry.Topology.PiecewiseLinear.SurfaceDecomposition
public import DifferentialGeometry.Topology.PiecewiseLinear.SurfaceTraceReduction
public import Mathlib.Algebra.Category.ModuleCat.Products
public import Mathlib.Algebra.Homology.EulerCharacteristic
public import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.Algebra.Homology.HomologySequenceLemmas
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.AlgebraicTopology.SimplicialSet.Boundary
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Nondegenerate
public import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
public import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero
public import Mathlib.AlgebraicTopology.SingularHomology.HomotopyInvariance
public import Mathlib.Analysis.Normed.Affine.AddTorsorBases
public import Mathlib.CategoryTheory.Adhesive.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Kernels
public import Mathlib.CategoryTheory.Limits.Types.Pushouts
public import Mathlib.Tactic.Positivity
public import DifferentialGeometry.Topology.PiecewiseLinear.PLImage
public import DifferentialGeometry.Topology.PiecewiseLinear.PLDiskTopology
public import DifferentialGeometry.Topology.PiecewiseLinear.TorusInessentialDisk
public import DifferentialGeometry.Topology.PiecewiseLinear.CompressedFillingCylinder
public import DifferentialGeometry.Topology.PiecewiseLinear.PLCellOnBoundary
public import DifferentialGeometry.Topology.PiecewiseLinear.PLModelCharts
public import DifferentialGeometry.Topology.PiecewiseLinear.CombinatorialSolidTorusOfCylindricalDiagram
public import DifferentialGeometry.Topology.PiecewiseLinear.AnnularFillingInTubeModel
public import DifferentialGeometry.Topology.PiecewiseLinear.AnnularBandNeighborhood
public import DifferentialGeometry.Topology.PiecewiseLinear.ContactSupport

@[expose] public section

section
open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

theorem IsCylindricalDiagram.exists_supported_surface_nonbounding_disk
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (D : Geometry.SimplicialComplex ℝ E)
    (S K L : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin 3)))
    [Finite D.faces] [Finite S.faces] [Finite K.faces] [Finite L.faces]
    (hD : IsPLBall 2 D.space) (hS : IsCombinatorialManifoldWithBoundary 3 S)
    (hK : IsCombinatorialManifold 2 K) (hL : IsCombinatorialManifold 2 L)
    (hconn : IsConnected K.space) (hKS : K.space ⊆ interior S.space)
    (hgen : DifferentialGeometry.Topology.FundamentalGroup.CarriesFundamentalGroupOnto K.space S.space)
    {f : E × ℝ → EuclideanSpace ℝ (Fin 3)} (hf : IsCylindricalDiagram f D.space S.space)
    (hends : ∀ x ∈ D.space, f (x, 0) = f (x, 1))
    (hLspace : L.space = frontier (f '' (D.space ×ˢ Icc (0 : ℝ) (1 / 2)))) :
    ∃ (Φ : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3))
      (Q : Set (EuclideanSpace ℝ (Fin 3))) (q : (Fin 3 → ℝ) → EuclideanSpace ℝ (Fin 3)),
      IsPLHomeomorphOn Φ univ univ ∧ EqOn Φ id (interior S.space)ᶜ ∧
      IsPLHomeomorphOn q (Convexity.StdSimplex.coordinateSet ℝ (Fin 3)) Q ∧ Q ⊆ interior S.space ∧
      Q ∩ Φ '' K.space = q '' stdSimplexBoundary 2 ∧
      ¬ ∃ (B : Set (EuclideanSpace ℝ (Fin 3)))
        (b : (Fin 3 → ℝ) → EuclideanSpace ℝ (Fin 3)),
        IsPLHomeomorphOn b (Convexity.StdSimplex.coordinateSet ℝ (Fin 3)) B ∧ B ⊆ Φ '' K.space ∧
          b '' stdSimplexBoundary 2 = q '' stdSimplexBoundary 2 := by
  classical
  let P (m : ℕ) : Prop :=
    ∃ (Φ : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3))
      (N : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin 3)))
      (J : Fin m → Set (EuclideanSpace ℝ (Fin 3))),
      N.faces.Finite ∧ IsPLHomeomorphOn Φ univ univ ∧
      EqOn Φ id (interior S.space)ᶜ ∧ N.space = Φ '' K.space ∧
      (∀ i, IsPLSphere 1 (J i)) ∧ (Pairwise fun i j => Disjoint (J i) (J j)) ∧
      N.space ∩ L.space = ⋃ i, J i
  have hex : ∃ m, P m := by
    obtain ⟨H, N, m, J, hH, hfix, -, hNfin, -, hNspace, -, -, hJ, hdis, htrace⟩ :=
      hK.exists_relative_general_position_circles K L hL isOpen_interior hKS
        (ε := 1) zero_lt_one
    exact ⟨m, H, N, J, hNfin, hH, hfix, hNspace, hJ, hdis, htrace⟩
  obtain ⟨Φ, N, J, hNfin, hΦ, hfix, hNspace, hJ, hdis, htrace⟩ := Nat.find_spec hex
  let _ : Finite N.faces := hNfin.to_subtype
  obtain ⟨hN, hNconn, hNcpt, hNS, hNgen, -, -⟩ :=
    hK.supported_image_preserving_carrier S K N hconn hKS hgen hΦ hfix hNspace
  have htrace' : N.space ∩ frontier (f '' (D.space ×ˢ Icc (0 : ℝ) (1 / 2))) = ⋃ i, J i :=
    hLspace ▸ htrace
  obtain ⟨i, Q, q, hq, hQS, hqJ, hQN, -⟩ := hf.exists_innermost_cut_disk_of_carrier
    D S hD hS hends hNcpt hNconn.nonempty hNS hNgen hJ hdis htrace'
  have hQL : Q ⊆ L.space ∩ interior S.space := hLspace.symm ▸ hQS
  have hnot : ¬ ∃ (B : Set (EuclideanSpace ℝ (Fin 3)))
      (b : (Fin 3 → ℝ) → EuclideanSpace ℝ (Fin 3)),
      IsPLHomeomorphOn b (Convexity.StdSimplex.coordinateSet ℝ (Fin 3)) B ∧ B ⊆ N.space ∧
        b '' stdSimplexBoundary 2 = q '' stdSimplexBoundary 2 := by
    rintro ⟨B, b, hb, hBN, hbq⟩
    obtain ⟨Ψ, I, hΨ, hΨfix, hcard, hnew⟩ :=
      exists_strict_surface_trace_reduction_of_inessential_disk S N L hS
        (hf.isTopologicalSolidTorus_of_eq_ends hD hends) hN hL hNconn hNS hNgen
        hJ hdis htrace i hq hb hqJ (hbq.trans hqJ) hQL hBN hQN
    obtain ⟨N', hN'fin, hN'space, -⟩ :=
      hN.exists_supported_image_preserving_carrier S N hNconn hNS hNgen hΨ hΨfix
    obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin I
    have hm : m < Nat.find hex := by
      have heq := Nat.card_congr e
      simpa only [Nat.card_fin, heq] using hcard
    apply Nat.find_min hex hm
    refine ⟨Ψ ∘ Φ, N', fun j => J (e.symm j).1, hN'fin, hΦ.trans hΨ, ?_, ?_,
      fun j => hJ (e.symm j).1, ?_, ?_⟩
    · intro x hx
      change Ψ (Φ x) = x
      rw [hfix hx]
      exact hΨfix hx
    · rw [image_comp, ← hNspace]
      exact hN'space
    · intro j k hjk
      exact hdis (fun heq => hjk (e.symm.injective (Subtype.ext heq)))
    · rw [hN'space, hnew]
      exact (e.symm.surjective.iUnion_comp (fun j : I => J j.1)).symm
  refine ⟨Φ, Q, q, hΦ, hfix, hq, hQS.trans inter_subset_right, ?_, ?_⟩
  · rw [← hNspace, hQN, hqJ]
  · rwa [← hNspace]

end DifferentialGeometry.Topology.PiecewiseLinear
end

section
open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

theorem IsCylindricalDiagram.exists_essential_disk_of_interior_torus_carrier
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (D : Geometry.SimplicialComplex ℝ E)
    (S : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin 3)))
    [Finite D.faces] [Finite S.faces] (hD : IsPLBall 2 D.space)
    (hS : IsCombinatorialManifoldWithBoundary 3 S)
    {f : E × ℝ → EuclideanSpace ℝ (Fin 3)} (hf : IsCylindricalDiagram f D.space S.space)
    (hends : ∀ x ∈ D.space, f (x, 0) = f (x, 1))
    {T : Set (EuclideanSpace ℝ (Fin 3))} (hT : IsPLTorus T)
    (hTS : T ⊆ interior S.space) (hgen : DifferentialGeometry.Topology.FundamentalGroup.CarriesFundamentalGroupOnto T S.space) :
    ∃ (Q : Set (EuclideanSpace ℝ (Fin 3))) (q : (Fin 3 → ℝ) → EuclideanSpace ℝ (Fin 3)),
      IsPLHomeomorphOn q (Convexity.StdSimplex.coordinateSet ℝ (Fin 3)) Q ∧ Q ⊆ interior S.space ∧
      Q ∩ T = q '' stdSimplexBoundary 2 ∧
      ∃ hb : q '' stdSimplexBoundary 2 ⊆ T,
        ¬ (⟨inclusion hb, continuous_inclusion hb⟩ :
          C(q '' stdSimplexBoundary 2, T)).Nullhomotopic := by
  classical
  obtain ⟨K, hKfin, hK, hconn, hKT⟩ := hT.exists_combinatorial_triangulation
  let _ : Finite K.faces := hKfin.to_subtype
  have hKS : K.space ⊆ interior S.space := hKT ▸ hTS
  have hKgen : DifferentialGeometry.Topology.FundamentalGroup.CarriesFundamentalGroupOnto K.space S.space := hKT ▸ hgen
  obtain ⟨A, B, hAfin, -, hA, -, hAsp, -⟩ :=
    hf.exists_ball_pair_with_boundary hD (a := 1 / 2) (by norm_num)
  let _ : Finite A.faces := hAfin.to_subtype
  let L := boundaryComplex 3 A
  let _ : Finite L.faces := (boundaryComplex_faces_finite 3 A).to_subtype
  have hLspace : L.space = frontier A.space :=
    (frontier_space_eq_boundaryComplex_space_of_finrank (by simp) A
      hA.isCombinatorialManifoldWithBoundary).symm
  have hL : IsCombinatorialManifold 2 L :=
    (show IsPLSphere 2 L.space from hLspace.symm ▸ hA.isPLSphere_frontier).isCombinatorialManifold
  obtain ⟨Φ, Q, q, hΦ, hfix, hq, hQS, hmeet, hnot⟩ :=
    hf.exists_supported_surface_nonbounding_disk D S K L hD hS hK hL hconn hKS hKgen
      hends (hLspace.trans (congrArg frontier hAsp))
  obtain ⟨N, -, -, -, -, -, -, -, -, hΦint⟩ :=
    hK.exists_supported_image_preserving_carrier S K hconn hKS hKgen hΦ hfix
  obtain ⟨Q', q', hq', hQ'S, hmeet', hnot', -, -⟩ :=
    hΦ.exists_pullback_disk_of_not_bounding hq (hΦint.symm ▸ hQS) hmeet hnot
  rw [hKT] at hmeet' hnot'
  have hb : q' '' stdSimplexBoundary 2 ⊆ T := hmeet'.symm.subset.trans inter_subset_right
  refine ⟨Q', q', hq', hQ'S, hmeet', hb, ?_⟩
  intro hnull
  obtain ⟨C, c, hc, hCT, hend⟩ := hT.exists_isPLHomeomorphOn_disk_of_nullhomotopic_inclusion
    hq'.isPLSphere_image_stdSimplexBoundary hb hnull
  exact hnot' ⟨C, c, hc, hCT, hend.symm⟩

end DifferentialGeometry.Topology.PiecewiseLinear
end

section
open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

theorem IsCylindricalDiagram.exists_cylindrical_model_of_interior_torus_carrier
    {E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (D : Geometry.SimplicialComplex ℝ E)
    (S R : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin 3)))
    [Finite D.faces] [Finite S.faces] [Finite R.faces] (hD : IsPLBall 2 D.space)
    (hS : IsCombinatorialManifoldWithBoundary 3 S)
    {f : E × ℝ → EuclideanSpace ℝ (Fin 3)} (hf : IsCylindricalDiagram f D.space S.space)
    (hends : ∀ x ∈ D.space, f (x, 0) = f (x, 1))
    (hR : IsCombinatorialManifoldWithBoundary 3 R) (hRS : R.space ⊆ interior S.space)
    (hT : IsPLTorus (frontier R.space))
    (hgen : DifferentialGeometry.Topology.FundamentalGroup.CarriesFundamentalGroupOnto (frontier R.space) S.space)
    {P : Set F} (hP : IsPLBall 2 P) (hdim : Module.finrank ℝ F = 2) :
    IsTopologicalSolidTorus R.space ∧
      ∃ g : F × ℝ → EuclideanSpace ℝ (Fin 3), IsCylindricalDiagram g P R.space ∧
        (∀ x ∈ P, g (x, 0) = g (x, 1)) ∧
        frontier R.space = g '' (frontier P ×ˢ Icc (0 : ℝ) 1) := by
  have hfront : frontier R.space ⊆ R.space := (isPolyhedron_space R).isClosed.frontier_subset
  obtain ⟨Q, q, hq, hQS, hmeet, hb, hess⟩ :=
    hf.exists_essential_disk_of_interior_torus_carrier D S hD hS hends hT
      (hfront.trans hRS) hgen
  have hne : (frontier R.space).Nonempty :=
    hq.isPLSphere_image_stdSimplexBoundary.nonempty.mono hb
  have hu : IsPLHomeomorphInto 3
      (id : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3)) (interior S.space) :=
    (isPLHomeomorphInto_id_of_isPolyhedron (isPolyhedron_space S)).mono_of_isOpen
      isOpen_interior interior_subset
  obtain ⟨-, hsolid, -, g, hg, hgend, hgfront⟩ :=
    exists_cylindrical_model_of_essential_disk_and_carrier hP hdim
      (hf.isTopologicalSolidTorus_of_eq_ends hD hends) hgen hne R hR hT isOpen_interior
      hu hRS (by simpa only [image_id] using interior_subset (s := S.space))
      (by simpa only [image_id] using hfront) hq hQS hmeet ⟨hb, hess⟩
  exact ⟨hsolid, g, hg, hgend, hgfront⟩

end DifferentialGeometry.Topology.PiecewiseLinear
end
section
open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

def SolidBandFilling {M : Type*}
    [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    (Cc Cp As Bs T D F : Set M) : Prop :=
    ∃ (P : Set (EuclideanSpace ℝ (Fin 3))) (u : EuclideanSpace ℝ (Fin 3) → M)
      (R : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin 3)))
      (g : (ℝ × ℝ) × ℝ → EuclideanSpace ℝ (Fin 3)),
      IsPLBall 3 P ∧ IsPLHomeomorphInto 3 u P ∧ u '' P = Cc ∧
      R.faces.Finite ∧ IsCombinatorialManifoldWithBoundary 3 R ∧ R.space ⊆ P ∧
      IsCombinatorialSolidTorus R.space ∧
      IsCylindricalDiagram g (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) R.space ∧
      (∀ x ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, g (x, 0) = g (x, 1)) ∧
      frontier R.space = g '' (frontier (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ×ˢ Icc (0 : ℝ) 1) ∧
      u '' frontier R.space = D ∪ F ∧ u '' R.space ⊆ T ∧
      As ∩ u '' R.space = F ∧ Bs ∩ u '' R.space = D ∧
      u '' R.space ∩ frontier T = F ∩ frontier T ∧
      (u '' R.space ⊆ Cp ∨ u '' R.space ∩ Cp = F)

end DifferentialGeometry.Topology.PiecewiseLinear
end
