/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Separate cofaces and coherent orientations from gluing and subdivision.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import Mathlib.Order.SuccPred.Fin
public import Mathlib.Order.Sum.Order
public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.Fibres
public import DifferentialGeometry.Topology.PiecewiseLinear.SimplexBoundaryImage
public import DifferentialGeometry.Topology.PiecewiseLinear.ManifoldConnectivity
public import DifferentialGeometry.Topology.SphereSeparation.BarycentricFacePairing
public import DifferentialGeometry.Topology.Homology.SimplicialChain
public import DifferentialGeometry.Topology.Order.LinearOrderAmalgam
import all Mathlib.Algebra.CharZero.Defs
import all Mathlib.Algebra.Group.Action.Pi
import all Mathlib.Algebra.Group.Basic
import all Mathlib.Algebra.Group.Int.Defs
import all Mathlib.Algebra.Group.Nat.Defs
import all Mathlib.Algebra.Group.Nat.Even
import all Mathlib.Algebra.Group.Semigroup
import all Mathlib.Algebra.GroupWithZero.Defs
import all Mathlib.Algebra.GroupWithZero.Nat
import all Mathlib.Algebra.GroupWithZero.Units.Fintype
import all Mathlib.Algebra.Module.Defs
import all Mathlib.Algebra.Module.Pi
import all Mathlib.Algebra.Module.Prod
import all Mathlib.Algebra.Notation.Defs
import all Mathlib.Algebra.Notation.Prod
import all Mathlib.Algebra.Order.Group.Defs
import all Mathlib.Algebra.Order.Group.Int
import all Mathlib.Algebra.Order.Group.Nat
import all Mathlib.Algebra.Order.IsBotOne
import all Mathlib.Algebra.Order.Monoid.Defs
import all Mathlib.Algebra.Order.Ring.Defs
import all Mathlib.Algebra.Order.Ring.Int
import all Mathlib.Algebra.Order.Ring.Nat
import all Mathlib.Algebra.Ring.Commute
import all Mathlib.Algebra.Ring.Defs
import all Mathlib.Algebra.Ring.Int.Defs
import all Mathlib.Algebra.Ring.Nat
import all Mathlib.Algebra.Ring.Units
import all Mathlib.Analysis.Normed.Group.Constructions
import all Mathlib.Analysis.Normed.Group.Defs
import all Mathlib.Analysis.Normed.Group.Real
import all Mathlib.Analysis.Normed.Group.Uniform
import all Mathlib.Analysis.RCLike.Lemmas
import all Mathlib.Data.Finset.BooleanAlgebra
import all Mathlib.Data.Finset.Lattice.Basic
import all Mathlib.Data.Finset.SDiff
import all Mathlib.Basic.FunLike.Basic
import all Mathlib.Basic.FunLike.Embedding
import all Mathlib.Basic.FunLike.Equiv
import all Mathlib.Data.Int.Basic
import all Mathlib.Data.Int.Order.Basic
import all Mathlib.Data.Nat.Basic
import all Mathlib.Order.Prod.Lex.Basic
import all Mathlib.Data.Set.BooleanAlgebra
import all Mathlib.Data.Set.Image
import all Mathlib.Data.ZMod.IntUnitsPower
import all Mathlib.GroupTheory.GroupAction.Ring
import all Mathlib.Order.BooleanAlgebra.Basic
import all Mathlib.Order.BourbakiWitt
import all Mathlib.Order.Interval.Finset.Fin
import all Mathlib.Order.Interval.Finset.Nat
import all Mathlib.Order.Notation
import all Mathlib.RingTheory.Finiteness.Prod
import all Mathlib.Tactic.Linarith.Lemmas
import all Mathlib.Tactic.LinearCombination.Lemmas
import all Mathlib.Tactic.NormNum.Basic
import all Mathlib.Tactic.NormNum.Eq
import all Mathlib.Tactic.NormNum.Result
import all Mathlib.Tactic.Ring.Basic
import all Mathlib.Tactic.Ring.Common
import all Mathlib.Topology.Algebra.Group.Defs

@[expose] public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*}

noncomputable def faceCofaces
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (s : Finset E) (n : ℕ) : Finset (Finset E) := by
  classical
  exact SimplicialComplex.cofaces K.toPreAbstractSimplicialComplex s n

@[simp]
theorem mem_faceCofaces
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {s t : Finset E} {n : ℕ} :
    t ∈ faceCofaces K s n ↔ t ∈ K.faces ∧ t.card = n ∧ s ⊆ t := by
  classical
  exact SimplicialComplex.mem_cofaces K.toPreAbstractSimplicialComplex

theorem sum_simplexBoundaryCoefficient_comp_eq_zero
    [AddCommGroup E] [Module ℝ E] (r : LinearOrder E)
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} {s u : Finset E} (hs : s ∈ K.faces) (hscard : s.card = n + 2) :
    ∑ t ∈ SimplicialComplex.facesOfCard K.toPreAbstractSimplicialComplex (n + 1),
        Homology.simplexBoundaryCoefficient r s t * Homology.simplexBoundaryCoefficient r t u = 0 := by
  classical
  let c : Finset E → ℤ := fun t => if t = s then 1 else 0
  have hgen := congrFun
    (Homology.orderedBoundary_boundary K.toPreAbstractSimplicialComplex n c) u
  have hsF : s ∈ SimplicialComplex.facesOfCard
      K.toPreAbstractSimplicialComplex (n + 2) := by
    rw [SimplicialComplex.mem_facesOfCard]
    exact ⟨hs, hscard⟩
  have hleft :
      Homology.orderedBoundary K.toPreAbstractSimplicialComplex n
        (Homology.orderedBoundary K.toPreAbstractSimplicialComplex (n + 1) c) u =
      ∑ t ∈ SimplicialComplex.facesOfCard K.toPreAbstractSimplicialComplex (n + 1),
        Homology.simplexBoundaryCoefficient r s t * Homology.simplexBoundaryCoefficient r t u := by
    simp [Homology.orderedBoundary, c, hsF, mul_comm]
  rw [hleft] at hgen
  simpa using hgen

theorem sum_simplexBoundaryCoefficient_comp_eq_zero._proof_1_3 {E : Type*}
    {n : ℕ} {s : Finset E} (h : n + 2 - 1 ≠ n + 1) : False := by
  let _ := s
  omega

theorem sum_simplexBoundaryCoefficient_comp_eq_zero._proof_1_2 {E : Type*}
    (r : LinearOrder E) {n : ℕ} {s : Finset E}
    (hscard : s.card = n + 2) :
    ∀ v : E,
      @Finset.card E (@Finset.erase E r.toDecidableEq s v) = s.card - 1 →
      ¬ 0 < @Finset.card E (@Finset.erase E r.toDecidableEq s v) →
      False := by
  intro v hv hp
  rw [hv] at hp
  omega

noncomputable def orientedBoundary
    [AddCommGroup E] [Module ℝ E] (r : LinearOrder E)
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (n : ℕ) (c : Finset E → ℤ) (t : Finset E) : ℤ :=
  ∑ s ∈ SimplicialComplex.facesOfCard K.toPreAbstractSimplicialComplex (n + 1),
    c s * Homology.simplexBoundaryCoefficient r s t

private theorem orientedBoundary_eq_orderedBoundary
    [AddCommGroup E] [Module ℝ E] (r : LinearOrder E)
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (n : ℕ) (c : Finset E → ℤ) :
    orientedBoundary r K n c =
      Homology.orderedBoundary K.toPreAbstractSimplicialComplex n c := by
  funext t
  simp [orientedBoundary, Homology.orderedBoundary, mul_comm]

theorem orientedBoundary_boundary
    [AddCommGroup E] [Module ℝ E] (r : LinearOrder E)
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (n : ℕ) (c : Finset E → ℤ) (u : Finset E) :
    orientedBoundary r K n (orientedBoundary r K (n + 1) c) u = 0 := by
  have h := congrFun
    (Homology.orderedBoundary_boundary K.toPreAbstractSimplicialComplex n c) u
  simpa only [Pi.zero_apply, ← orientedBoundary_eq_orderedBoundary] using h

open Classical in
theorem cofaces_eq_singleton_of_cofaceVertices_eq_singleton
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {s : Finset E} {a : E}
    (hvertices : {w | w ∉ s ∧ insert w s ∈ K.faces} = {a}) :
    faceCofaces K s (s.card + 1) = {insert a s} := by
  ext t
  rw [mem_faceCofaces, Finset.mem_singleton]
  constructor
  · rintro ⟨ht, htcard, hst⟩
    obtain ⟨w, hws, hwt⟩ := Finset.exists_eq_insert_iff.mpr ⟨hst, htcard.symm⟩
    have hw : w ∈ {x | x ∉ s ∧ insert x s ∈ K.faces} := ⟨hws, hwt ▸ ht⟩
    rw [hvertices] at hw
    exact hwt.symm.trans (congrArg (fun x => insert x s) (Set.mem_singleton_iff.mp hw))
  · rintro rfl
    have ha : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
      rw [hvertices]
      exact Set.mem_singleton a
    exact ⟨ha.2, Finset.card_insert_of_notMem ha.1, Finset.subset_insert a s⟩

open Classical in
theorem cofaces_eq_pair_of_cofaceVertices_eq_pair
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {s : Finset E} {a b : E}
    (hvertices : {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b}) :
    faceCofaces K s (s.card + 1) = {insert a s, insert b s} := by
  ext t
  rw [mem_faceCofaces]
  constructor
  · rintro ⟨ht, htcard, hst⟩
    obtain ⟨w, hws, hwt⟩ := Finset.exists_eq_insert_iff.mpr ⟨hst, htcard.symm⟩
    have hw : w ∈ {x | x ∉ s ∧ insert x s ∈ K.faces} := ⟨hws, hwt ▸ ht⟩
    rw [hvertices] at hw
    have hw' : w = a ∨ w = b := by simpa using hw
    rcases hw' with hwa | hwb
    · rw [Finset.mem_insert]
      exact Or.inl (hwt.symm.trans (congrArg (fun x => insert x s) hwa))
    · rw [Finset.mem_insert]
      exact Or.inr (Finset.mem_singleton.mpr
        (hwt.symm.trans (congrArg (fun x => insert x s) hwb)))
  · intro ht
    rcases Finset.mem_insert.mp ht with rfl | ht
    · have ha : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
        rw [hvertices]
        simp
      exact ⟨ha.2, Finset.card_insert_of_notMem ha.1, Finset.subset_insert a s⟩
    · rw [Finset.mem_singleton] at ht
      subst t
      have hb : b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
        rw [hvertices]
        simp
      exact ⟨hb.2, Finset.card_insert_of_notMem hb.1, Finset.subset_insert b s⟩

open Classical in
theorem IsCombinatorialManifoldWithBoundary.mem_boundaryComplex_iff_card_cofaces_eq_one
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    {s : Finset E} (hs : s ∈ K.faces) (hscard : s.card = n + 1) :
    s ∈ (boundaryComplex (n + 1) K).faces ↔
      (faceCofaces K s (n + 2)).card = 1 := by
  have hbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  constructor
  · intro hsB
    have hball := ((hK.mem_boundaryComplex_faces_iff K).mp hsB).2.2
    have hball₀ : IsPLBall 0 (SimplicialComplex.geometricLink K s).space := by
      simpa only [hscard, Nat.sub_self] using hball
    rw [geometricLink_space_eq_coface_vertices_of_card_le K s hbound] at hball₀
    obtain ⟨a, ha⟩ := isPLBall_zero_iff.mp hball₀
    have hcofaces := cofaces_eq_singleton_of_cofaceVertices_eq_singleton K ha
    rw [show n + 2 = s.card + 1 by omega, hcofaces, Finset.card_singleton]
  · intro hcard
    rcases hK.codimension_one_cofaces K hs hscard with ⟨a, ha⟩ | ⟨a, b, hab, habset⟩
    · apply (hK.mem_boundaryComplex_faces_iff K).mpr
      refine ⟨hs, hscard.le, ?_⟩
      have hball₀ : IsPLBall 0 (SimplicialComplex.geometricLink K s).space := by
        rw [geometricLink_space_eq_coface_vertices_of_card_le K s hbound]
        exact isPLBall_zero_iff.mpr ⟨a, ha⟩
      simpa only [hscard, Nat.sub_self] using hball₀
    · have haV : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
        rw [habset]
        simp
      have hbV : b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
        rw [habset]
        simp
      have hinsert : insert a s ≠ insert b s := by
        intro heq
        apply hab
        have hamem : a ∈ insert b s := heq ▸ Finset.mem_insert_self a s
        exact (Finset.mem_insert.mp hamem).resolve_right haV.1
      have hcofaces := cofaces_eq_pair_of_cofaceVertices_eq_pair K habset
      rw [show n + 2 = s.card + 1 by omega, hcofaces] at hcard
      simp [hinsert] at hcard

open Classical in
theorem IsCombinatorialManifoldWithBoundary.card_faceCofaces_eq_one_or_two
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    {s : Finset E} (hs : s ∈ K.faces) (hscard : s.card = n + 1) :
    (faceCofaces K s (n + 2)).card = 1 ∨ (faceCofaces K s (n + 2)).card = 2 := by
  rcases hK.codimension_one_cofaces K hs hscard with ⟨a, ha⟩ | ⟨a, b, hab, habset⟩
  · left
    have hcofaces := cofaces_eq_singleton_of_cofaceVertices_eq_singleton K ha
    rw [show n + 2 = s.card + 1 by omega, hcofaces, Finset.card_singleton]
  · right
    have haV : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
      rw [habset]
      simp
    have hinsert : insert a s ≠ insert b s := by
      intro heq
      apply hab
      have hamem : a ∈ insert b s := heq ▸ Finset.mem_insert_self a s
      exact (Finset.mem_insert.mp hamem).resolve_right haV.1
    have hcofaces := cofaces_eq_pair_of_cofaceVertices_eq_pair K habset
    rw [show n + 2 = s.card + 1 by omega, hcofaces]
    simp [hinsert]

open Classical in
theorem IsCombinatorialManifold.card_faceCofaces_eq_two
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifold (n + 1) K)
    {s : Finset E} (hs : s ∈ K.faces) (hscard : s.card = n + 1) :
    (faceCofaces K s (n + 2)).card = 2 := by
  obtain ⟨a, b, hab, habset⟩ := hK.codimension_one_cofaces K hs hscard
  have haV : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
    rw [habset]
    simp
  have hinsert : insert a s ≠ insert b s := by
    intro heq
    apply hab
    have hamem : a ∈ insert b s := heq ▸ Finset.mem_insert_self a s
    exact (Finset.mem_insert.mp hamem).resolve_right haV.1
  have hcofaces := cofaces_eq_pair_of_cofaceVertices_eq_pair K habset
  rw [show n + 2 = s.card + 1 by omega, hcofaces]
  simp [hinsert]

structure CoherentOrientation
    [AddCommGroup E] [Module ℝ E]
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] where
  vertexOrder : LinearOrder E
  sign : Finset E → ℤ
  sign_top : ∀ s ∈ K.faces, s.card = n + 1 → sign s = 1 ∨ sign s = -1
  coherent : ∀ t ∈ K.faces, t.card = n →
    (faceCofaces K t (n + 1)).card ≠ 1 →
      orientedBoundary vertexOrder K n sign t = 0

def IsOrientable
    [AddCommGroup E] [Module ℝ E]
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] : Prop :=
  Nonempty (CoherentOrientation n K)

open Classical in
theorem isOrientable_zero
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] : IsOrientable 0 K := by
  refine ⟨{
    vertexOrder := linearOrderOfSTO WellOrderingRel
    sign := fun _ => 1
    sign_top := fun _ _ _ => Or.inl rfl
    coherent := ?_
  }⟩
  intro t ht hcard _
  exact ((K.nonempty_of_mem_faces ht).ne_empty (Finset.card_eq_zero.mp hcard)).elim

open Classical in
noncomputable def complexVertexFinset
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] : Finset E :=
  ((Set.toFinite K.faces).preimage Finset.singleton_injective.injOn).toFinset

open Classical in
theorem mem_complexVertexFinset
    [AddCommGroup E] [Module ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (x : E) :
    x ∈ complexVertexFinset K ↔ {x} ∈ K.faces := by
  exact ((Set.toFinite K.faces).preimage Finset.singleton_injective.injOn).mem_toFinset

open Classical in
noncomputable def orientationVertexKey
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : Geometry.SimplicialComplex ℝ F) (ψ : F → E) (y : F) : E ⊕ₗ F :=
  if {y} ∈ L.faces then toLex (Sum.inl (ψ y)) else toLex (Sum.inr y)

open Classical in
theorem orientationVertexKey_injective
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : Geometry.SimplicialComplex ℝ E} {L : Geometry.SimplicialComplex ℝ F}
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ) :
    Function.Injective (orientationVertexKey L ψ) := by
  intro y z hyz
  by_cases hy : {y} ∈ L.faces <;> by_cases hz : {z} ∈ L.faces
  · have hψ : ψ y = ψ z := by
      simpa [orientationVertexKey, hy, hz] using hyz
    calc
      y = φ (ψ y) := (h.right {y} hy y (Finset.mem_singleton_self y)).symm
      _ = φ (ψ z) := by rw [hψ]
      _ = z := h.right {z} hz z (Finset.mem_singleton_self z)
  · simp [orientationVertexKey, hy, hz] at hyz
  · simp [orientationVertexKey, hy, hz] at hyz
  · simpa [orientationVertexKey, hy, hz] using hyz

open Classical in
@[instance_reducible]
noncomputable def CoherentOrientation.mapVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ) : LinearOrder F := by
  let _ : LinearOrder E := o.vertexOrder
  let _ : LinearOrder F := linearOrderOfSTO WellOrderingRel
  exact LinearOrder.lift' (orientationVertexKey L ψ) (orientationVertexKey_injective h)

open Classical in
theorem CoherentOrientation.mapVertexOrder_lt_iff
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ)
    {y z : F} (hy : {y} ∈ L.faces) (hz : {z} ∈ L.faces) :
    let _ := o.mapVertexOrder h
    y < z ↔ let _ := o.vertexOrder; ψ y < ψ z := by
  let _ : LinearOrder E := o.vertexOrder
  let _ : LinearOrder F := linearOrderOfSTO WellOrderingRel
  change orientationVertexKey L ψ y < orientationVertexKey L ψ z ↔ ψ y < ψ z
  simp [orientationVertexKey, hy, hz]

open Classical in
theorem CoherentOrientation.incidenceIndex_mapVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ)
    {s : Finset F} (hs : s ∈ L.faces) {y : F} (hy : y ∈ s) :
    Homology.incidenceIndex (o.mapVertexOrder h) s y =
      Homology.incidenceIndex o.vertexOrder (s.image ψ) (ψ y) := by
  have hvertex (w : F) (hw : w ∈ s) : {w} ∈ L.faces :=
    L.down_closed hs (Finset.singleton_subset_iff.mpr hw) (Finset.singleton_nonempty w)
  have hinj : Set.InjOn ψ (s : Set F) := by
    intro u hu v hv huv
    calc
      u = φ (ψ u) := (h.right s hs u (Finset.mem_coe.mp hu)).symm
      _ = φ (ψ v) := by rw [huv]
      _ = v := h.right s hs v (Finset.mem_coe.mp hv)
  have hfilter :
      (s.filter fun w => @LT.lt F (o.mapVertexOrder h).toLT w y).image ψ =
        (s.image ψ).filter fun z => @LT.lt E o.vertexOrder.toLT z (ψ y) := by
    ext z
    constructor
    · intro hz
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
      have hw' := Finset.mem_filter.mp hw
      apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_image_of_mem ψ hw'.1, ?_⟩
      exact (o.mapVertexOrder_lt_iff h (hvertex w hw'.1) (hvertex y hy)).mp hw'.2
    · intro hz
      have hz' := Finset.mem_filter.mp hz
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz'.1
      apply Finset.mem_image.mpr
      refine ⟨w, Finset.mem_filter.mpr ⟨hw, ?_⟩, rfl⟩
      exact (o.mapVertexOrder_lt_iff h (hvertex w hw) (hvertex y hy)).mpr hz'.2
  change (s.filter fun w => @LT.lt F (o.mapVertexOrder h).toLT w y).card =
    ((s.image ψ).filter fun z => @LT.lt E o.vertexOrder.toLT z (ψ y)).card
  calc
    _ = ((s.filter fun w => @LT.lt F (o.mapVertexOrder h).toLT w y).image ψ).card :=
      (Finset.card_image_of_injOn (hinj.mono fun w hw =>
        Finset.mem_coe.mpr (Finset.mem_filter.mp (Finset.mem_coe.mp hw)).1)).symm
    _ = _ := congrArg Finset.card hfilter

open Classical in
theorem CoherentOrientation.incidenceSign_mapVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ)
    {s : Finset F} (hs : s ∈ L.faces) {y : F} (hy : y ∈ s) :
    Homology.incidenceSign (o.mapVertexOrder h) s y =
      Homology.incidenceSign o.vertexOrder (s.image ψ) (ψ y) := by
  rw [Homology.incidenceSign, Homology.incidenceSign, o.incidenceIndex_mapVertexOrder h hs hy]

open Classical in
theorem IsGlueIso.injOn_right_face
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : Geometry.SimplicialComplex ℝ E} {L : Geometry.SimplicialComplex ℝ F}
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ)
    {s : Finset F} (hs : s ∈ L.faces) : Set.InjOn ψ (s : Set F) := by
  intro u hu v hv huv
  calc
    u = φ (ψ u) := (h.right s hs u (Finset.mem_coe.mp hu)).symm
    _ = φ (ψ v) := by rw [huv]
    _ = v := h.right s hs v (Finset.mem_coe.mp hv)

open Classical in
theorem IsGlueIso.image_faceCofaces_right
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ)
    {t : Finset F} (ht : t ∈ L.faces) (k : ℕ) :
    (faceCofaces L t k).image (fun s => s.image ψ) =
      faceCofaces K (t.image ψ) k := by
  ext q
  constructor
  · intro hq
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨hsL, hscard, hts⟩ := (mem_faceCofaces L).mp hs
    apply (mem_faceCofaces K).mpr
    refine ⟨h.image₂ s hsL, ?_, Finset.image_mono ψ hts⟩
    rw [Finset.card_image_of_injOn (h.injOn_right_face hsL), hscard]
  · intro hq
    obtain ⟨hqK, hqcard, htq⟩ := (mem_faceCofaces K).mp hq
    let s := q.image φ
    have hsL : s ∈ L.faces := h.image₁ q hqK
    have hst : t ⊆ s := by
      intro y hy
      apply Finset.mem_image.mpr
      refine ⟨ψ y, htq (Finset.mem_image_of_mem ψ hy), ?_⟩
      exact h.right t ht y hy
    have hscard : s.card = k := by
      rw [Finset.card_image_of_injOn (h.symm.injOn_right_face hqK), hqcard]
    apply Finset.mem_image.mpr
    refine ⟨s, (mem_faceCofaces L).mpr ⟨hsL, hscard, hst⟩, ?_⟩
    exact h.image_image_left hqK

open Classical in
theorem IsGlueIso.card_faceCofaces_right
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ)
    {t : Finset F} (ht : t ∈ L.faces) (k : ℕ) :
    (faceCofaces L t k).card = (faceCofaces K (t.image ψ) k).card := by
  have hinj : Set.InjOn (fun s : Finset F => s.image ψ) (faceCofaces L t k : Set (Finset F)) := by
    intro s hs u hu hsu
    have hsL := ((mem_faceCofaces L).mp (Finset.mem_coe.mp hs)).1
    have huL := ((mem_faceCofaces L).mp (Finset.mem_coe.mp hu)).1
    calc
      s = (s.image ψ).image φ := (h.image_image_right hsL).symm
      _ = (u.image ψ).image φ := congrArg (fun q => q.image φ) hsu
      _ = u := h.image_image_right huL
  calc
    (faceCofaces L t k).card =
        ((faceCofaces L t k).image fun s => s.image ψ).card :=
      (Finset.card_image_of_injOn hinj).symm
    _ = (faceCofaces K (t.image ψ) k).card := by
      rw [h.image_faceCofaces_right ht k]

open Classical in
theorem image_erase_of_injOn
    {A B : Type*} {f : A → B} {s : Finset A} {a : A}
    (hf : Set.InjOn f (s : Set A)) (ha : a ∈ s) :
    (s.erase a).image f = (s.image f).erase (f a) := by
  apply Finset.Subset.antisymm
  · intro z hz
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
    have hw' := Finset.mem_erase.mp hw
    exact Finset.mem_erase.mpr
      ⟨fun heq => hw'.1 (hf (Finset.mem_coe.mpr hw'.2) (Finset.mem_coe.mpr ha) heq),
        Finset.mem_image_of_mem f hw'.2⟩
  · exact Finset.erase_image_subset_image_erase f s a

open Classical in
theorem CoherentOrientation.simplexBoundaryCoefficient_mapVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ)
    {s t : Finset F} (hs : s ∈ L.faces) (hts : t ⊆ s)
    (hcard : t.card + 1 = s.card) :
    Homology.simplexBoundaryCoefficient (o.mapVertexOrder h) s t =
      Homology.simplexBoundaryCoefficient o.vertexOrder (s.image ψ) (t.image ψ) := by
  obtain ⟨y, hyt, hys⟩ := Finset.exists_eq_insert_iff.mpr ⟨hts, hcard⟩
  have hysmem : y ∈ s := hys ▸ Finset.mem_insert_self y t
  have herase : s.erase y = t := by
    rw [← hys, Finset.erase_insert hyt]
  let tF := @Finset.erase F (o.mapVertexOrder h).toDecidableEq s y
  let tE := @Finset.erase E o.vertexOrder.toDecidableEq (s.image ψ) (ψ y)
  have htF : tF = t := by
    calc
      tF = s.erase y := by ext z; simp [tF]
      _ = t := herase
  have htE : tE = t.image ψ := by
    calc
      tE = (s.image ψ).erase (ψ y) := by ext z; simp [tE]
      _ = (s.erase y).image ψ :=
        (image_erase_of_injOn (h.injOn_right_face hs) hysmem).symm
      _ = t.image ψ := by rw [herase]
  calc
    Homology.simplexBoundaryCoefficient (o.mapVertexOrder h) s t =
        Homology.simplexBoundaryCoefficient (o.mapVertexOrder h) s tF := by rw [htF]
    _ =
        Homology.incidenceSign (o.mapVertexOrder h) s y :=
      Homology.simplexBoundaryCoefficient_erase (o.mapVertexOrder h) hysmem
    _ = Homology.incidenceSign o.vertexOrder (s.image ψ) (ψ y) :=
      o.incidenceSign_mapVertexOrder h hs hysmem
    _ = Homology.simplexBoundaryCoefficient o.vertexOrder (s.image ψ)
        tE :=
      (Homology.simplexBoundaryCoefficient_erase o.vertexOrder
        (Finset.mem_image_of_mem ψ hysmem)).symm
    _ = Homology.simplexBoundaryCoefficient o.vertexOrder (s.image ψ) (t.image ψ) := by rw [htE]

open Classical in
noncomputable instance finite_boundaryComplex_faces
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] :
    Finite (boundaryComplex n K).faces := by
  classical
  exact Set.Finite.to_subtype (boundaryComplex_faces_finite n K)

theorem orientedBoundary_eq_of_cofaces_eq_singleton
    [AddCommGroup E] [Module ℝ E]
    (r : LinearOrder E) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (c : Finset E → ℤ) {t q : Finset E}
    (hcofaces : faceCofaces K t (n + 1) = {q}) :
    orientedBoundary r K n c t = c q * Homology.simplexBoundaryCoefficient r q t := by
  classical
  rw [orientedBoundary, Finset.sum_eq_single q]
  · intro s hs hsq
    have hscard :=
      ((SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs).2
    suffices Homology.simplexBoundaryCoefficient r s t = 0 by rw [this, mul_zero]
    rw [Homology.simplexBoundaryCoefficient]
    apply Finset.sum_eq_zero
    intro v hv
    rw [ite_eq_right]
    intro herase
    have hts : t ⊆ s := by
      rw [← herase]
      exact Finset.erase_subset v s
    have hsco : s ∈ faceCofaces K t (n + 1) :=
      (mem_faceCofaces K).mpr
        ⟨((SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs).1,
          hscard, hts⟩
    rw [hcofaces, Finset.mem_singleton] at hsco
    exact hsq hsco
  · intro hq
    have hqco : q ∈ faceCofaces K t (n + 1) := by
      rw [hcofaces]
      exact Finset.mem_singleton_self q
    exact False.elim (hq ((SimplicialComplex.mem_facesOfCard
      K.toPreAbstractSimplicialComplex).mpr
        ⟨((mem_faceCofaces K).mp hqco).1,
          ((mem_faceCofaces K).mp hqco).2.1⟩))

theorem orientedBoundary_eq_sum_faceCofaces
    [AddCommGroup E] [Module ℝ E]
    (r : LinearOrder E) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (c : Finset E → ℤ) (t : Finset E) :
    orientedBoundary r K n c t =
      ∑ s ∈ faceCofaces K t (n + 1), c s * Homology.simplexBoundaryCoefficient r s t := by
  classical
  rw [orientedBoundary]
  symm
  apply Finset.sum_subset
  · intro s hs
    exact (SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mpr
      ⟨((mem_faceCofaces K).mp hs).1, ((mem_faceCofaces K).mp hs).2.1⟩
  · intro s hs hst
    suffices Homology.simplexBoundaryCoefficient r s t = 0 by rw [this, mul_zero]
    rw [Homology.simplexBoundaryCoefficient]
    apply Finset.sum_eq_zero
    intro v hv
    rw [ite_eq_right]
    intro herase
    apply hst
    apply (mem_faceCofaces K).mpr
    refine ⟨((SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs).1,
      ((SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs).2, ?_⟩
    rw [← herase]
    exact Finset.erase_subset v s

theorem incidenceIndex_eq_of_lt_iff
    (r₁ r₂ : LinearOrder E) (s : Finset E) (v : E)
    (h : ∀ w ∈ s, @LT.lt E r₁.toLT w v ↔ @LT.lt E r₂.toLT w v) :
    Homology.incidenceIndex r₁ s v = Homology.incidenceIndex r₂ s v := by
  unfold Homology.incidenceIndex
  apply congrArg Finset.card
  ext w
  simp only [Finset.mem_filter]
  exact and_congr_right fun hw => h w hw

open Classical in
theorem simplexBoundaryCoefficient_eq_of_lt_iff
    (r₁ r₂ : LinearOrder E) {s t : Finset E}
    (hts : t ⊆ s) (hcard : t.card + 1 = s.card)
    (h : ∀ v ∈ s, ∀ w ∈ s,
      (@LT.lt E r₁.toLT v w ↔ @LT.lt E r₂.toLT v w)) :
    Homology.simplexBoundaryCoefficient r₁ s t = Homology.simplexBoundaryCoefficient r₂ s t := by
  obtain ⟨v, hvt, hsv⟩ := Finset.exists_eq_insert_iff.mpr ⟨hts, hcard⟩
  have hv : v ∈ s := hsv ▸ Finset.mem_insert_self v t
  have erase_eq (d : DecidableEq E) : @Finset.erase E d s v = t := by
    rw [← hsv]
    ext w
    simp only [Finset.mem_erase, Finset.mem_insert]
    constructor
    · rintro ⟨hwv, hwv' | hwt⟩
      · exact False.elim (hwv hwv')
      · exact hwt
    · intro hwt
      exact ⟨fun hwv => hvt (hwv ▸ hwt), Or.inr hwt⟩
  have herase₁ : @Finset.erase E r₁.toDecidableEq s v = t := erase_eq _
  have herase₂ : @Finset.erase E r₂.toDecidableEq s v = t := erase_eq _
  have hindex : Homology.incidenceIndex r₁ s v = Homology.incidenceIndex r₂ s v :=
    incidenceIndex_eq_of_lt_iff r₁ r₂ s v (fun w hw => h w hw v hv)
  calc
    Homology.simplexBoundaryCoefficient r₁ s t =
        Homology.simplexBoundaryCoefficient r₁ s (@Finset.erase E r₁.toDecidableEq s v) := by
      rw [herase₁]
    _ = Homology.incidenceSign r₁ s v := Homology.simplexBoundaryCoefficient_erase r₁ hv
    _ = Homology.incidenceSign r₂ s v := by rw [Homology.incidenceSign, Homology.incidenceSign, hindex]
    _ = Homology.simplexBoundaryCoefficient r₂ s (@Finset.erase E r₂.toDecidableEq s v) :=
      (Homology.simplexBoundaryCoefficient_erase r₂ hv).symm
    _ = Homology.simplexBoundaryCoefficient r₂ s t := by rw [herase₂]

open Classical in
noncomputable def CoherentOrientation.withVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    (o : CoherentOrientation n K) (r : LinearOrder E)
    (h : ∀ v w, {v} ∈ K.faces → {w} ∈ K.faces →
      (@LT.lt E r.toLT v w ↔ @LT.lt E o.vertexOrder.toLT v w)) :
    CoherentOrientation n K where
  vertexOrder := r
  sign := o.sign
  sign_top := o.sign_top
  coherent := by
    intro t ht htcard hnotone
    rw [orientedBoundary_eq_sum_faceCofaces]
    have hold := o.coherent t ht htcard hnotone
    rw [orientedBoundary_eq_sum_faceCofaces] at hold
    calc
      (∑ s ∈ faceCofaces K t (n + 1),
          o.sign s * Homology.simplexBoundaryCoefficient r s t) =
          ∑ s ∈ faceCofaces K t (n + 1),
            o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t := by
        apply Finset.sum_congr rfl
        intro s hs
        obtain ⟨hsK, hscard, hts⟩ := (mem_faceCofaces K).mp hs
        congr 1
        apply simplexBoundaryCoefficient_eq_of_lt_iff r o.vertexOrder hts
          (by omega)
        intro v hv w hw
        apply h v w
        · exact K.down_closed hsK (Finset.singleton_subset_iff.mpr hv)
            (Finset.singleton_nonempty v)
        · exact K.down_closed hsK (Finset.singleton_subset_iff.mpr hw)
            (Finset.singleton_nonempty w)
      _ = 0 := hold

open Classical in
noncomputable def CoherentOrientation.neg
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    (o : CoherentOrientation n K) : CoherentOrientation n K where
  vertexOrder := o.vertexOrder
  sign := fun s => -o.sign s
  sign_top := by
    intro s hs hscard
    rcases o.sign_top s hs hscard with hsone | hsneg
    · right
      rw [hsone]
    · left
      rw [hsneg]
      norm_num
  coherent := by
    intro t ht htcard hnotone
    rw [orientedBoundary_eq_sum_faceCofaces]
    calc
      (∑ s ∈ faceCofaces K t (n + 1),
          -o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t) =
          -(∑ s ∈ faceCofaces K t (n + 1),
            o.sign s * Homology.simplexBoundaryCoefficient o.vertexOrder s t) := by
        simp_rw [neg_mul]
        rw [Finset.sum_neg_distrib]
      _ = 0 := by
        rw [← orientedBoundary_eq_sum_faceCofaces,
          o.coherent t ht htcard hnotone, neg_zero]

open Classical in
theorem CoherentOrientation.orientedBoundary_mapVertexOrder
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ)
    {t : Finset F} (ht : t ∈ L.faces) (htcard : t.card = n) :
    orientedBoundary (o.mapVertexOrder h) L n (fun s => o.sign (s.image ψ)) t =
      orientedBoundary o.vertexOrder K n o.sign (t.image ψ) := by
  rw [orientedBoundary_eq_sum_faceCofaces, orientedBoundary_eq_sum_faceCofaces,
    ← h.image_faceCofaces_right ht (n + 1)]
  have hinj : Set.InjOn (fun s : Finset F => s.image ψ)
      (faceCofaces L t (n + 1) : Set (Finset F)) := by
    intro s hs u hu hsu
    have hsL := ((mem_faceCofaces L).mp (Finset.mem_coe.mp hs)).1
    have huL := ((mem_faceCofaces L).mp (Finset.mem_coe.mp hu)).1
    calc
      s = (s.image ψ).image φ := (h.image_image_right hsL).symm
      _ = (u.image ψ).image φ := congrArg (fun q => q.image φ) hsu
      _ = u := h.image_image_right huL
  rw [Finset.sum_image hinj]
  apply Finset.sum_congr rfl
  intro s hs
  obtain ⟨hsL, hscard, hts⟩ := (mem_faceCofaces L).mp hs
  rw [o.simplexBoundaryCoefficient_mapVertexOrder h hsL hts (by omega)]

open Classical in
noncomputable def CoherentOrientation.map
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E}
    (o : CoherentOrientation n K) (h : IsGlueIso K L φ ψ) :
    CoherentOrientation n L where
  vertexOrder := o.mapVertexOrder h
  sign := fun s => o.sign (s.image ψ)
  sign_top := by
    intro s hs hscard
    apply o.sign_top (s.image ψ) (h.image₂ s hs)
    rw [Finset.card_image_of_injOn (h.injOn_right_face hs), hscard]
  coherent := by
    intro t ht htcard hne
    rw [o.orientedBoundary_mapVertexOrder h ht htcard]
    apply o.coherent (t.image ψ) (h.image₂ t ht)
    · rw [Finset.card_image_of_injOn (h.injOn_right_face ht), htcard]
    · intro hone
      apply hne
      rw [h.card_faceCofaces_right ht (n + 1), hone]

open Classical in
theorem IsOrientable.of_isGlueIso
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ)
    (ho : IsOrientable n K) : IsOrientable n L := by
  obtain ⟨o⟩ := ho
  exact ⟨o.map h⟩

open Classical in
theorem isOrientable_iff_of_isGlueIso
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {n : ℕ} {K : Geometry.SimplicialComplex ℝ E} [Finite K.faces]
    {L : Geometry.SimplicialComplex ℝ F} [Finite L.faces]
    {φ : E → F} {ψ : F → E} (h : IsGlueIso K L φ ψ) :
    IsOrientable n K ↔ IsOrientable n L :=
  ⟨IsOrientable.of_isGlueIso h, IsOrientable.of_isGlueIso h.symm⟩

end DifferentialGeometry.Topology.PiecewiseLinear
