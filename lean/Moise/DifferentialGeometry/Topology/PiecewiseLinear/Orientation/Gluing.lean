/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Separate the gluing and doubling arguments.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.Orientation.Relative
public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.VertexMap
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

section

variable {E F G : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

open Classical in
theorem isPLHomeomorphOn_gluedMap_of_full
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F] [FiniteDimensional ℝ G]
    (K₁ : Geometry.SimplicialComplex ℝ E) (K₂ : Geometry.SimplicialComplex ℝ F)
    [Finite K₁.faces] [Finite K₂.faces]
    (A₁ : Geometry.SimplicialComplex ℝ E) (A₂ : Geometry.SimplicialComplex ℝ F)
    (ψ : E → F) (ψ' : F → E) (h : IsGlueIso A₁ A₂ ψ ψ')
    (hA₁ : A₁.faces ⊆ K₁.faces) (hA₂ : A₂.faces ⊆ K₂.faces)
    (hfull₁ : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A₁.faces) → s ∈ A₁.faces)
    (g₁ : E → G) (g₂ : F → G) (Y₁ Y₂ : Set G)
    (hg₁ : IsPLHomeomorphOn g₁ K₁.space Y₁)
    (hg₂ : IsPLHomeomorphOn g₂ K₂.space Y₂)
    (hcompat : ∀ x ∈ A₁.space, g₂ (simplicialMap A₁ ψ x) = g₁ x)
    (hoverlap : Y₁ ∩ Y₂ = g₁ '' A₁.space) :
    IsPLHomeomorphOn (gluedMap K₁ A₁ ψ g₁ g₂)
      (gluedComplex K₁ K₂ h hA₂ hfull₁).space (Y₁ ∪ Y₂) := by
  classical
  let ι₁ := simplicialMap K₁ (glueEmbed₁ A₁ ψ)
  let ι₂ := simplicialMap K₂ (glueEmbed₂ A₂ ψ')
  have hemb₁ := isPLHomeomorphOn_embedComplex K₁ (glueEmbed₁ A₁ ψ)
    (glueFst E F) (fun _ _ _ _ => rfl)
  have hemb₂ := isPLHomeomorphOn_embedComplex K₂ (glueEmbed₂ A₂ ψ')
    (glueSnd E F) (fun _ _ _ _ => rfl)
  have hπ₁ : EqOn (glueFst E F) (Function.invFunOn ι₁ K₁.space)
      (glued₁ K₁ A₁ ψ).space := by
    intro z hz
    apply hemb₁.bijOn.injOn
      (glueFst_mem_of_mem_glued₁ K₁ A₁ ψ hz)
      (hemb₁.bijOn.surjOn.mapsTo_invFunOn hz)
    calc
      simplicialMap K₁ (glueEmbed₁ A₁ ψ) (glueFst E F z) = z :=
        simplicialMap_glueFst K₁ A₁ ψ hz
      _ = simplicialMap K₁ (glueEmbed₁ A₁ ψ)
          (Function.invFunOn ι₁ K₁.space z) :=
        (hemb₁.bijOn.invOn_invFunOn.2 hz).symm
  have hπ₂ : EqOn (glueSnd E F) (Function.invFunOn ι₂ K₂.space)
      (glued₂ K₂ A₂ ψ').space := by
    intro z hz
    apply hemb₂.bijOn.injOn
      (glueSnd_mem_of_mem_glued₂ K₂ A₂ ψ' hz)
      (hemb₂.bijOn.surjOn.mapsTo_invFunOn hz)
    calc
      simplicialMap K₂ (glueEmbed₂ A₂ ψ') (glueSnd E F z) = z :=
        simplicialMap_glueSnd K₂ A₂ ψ' hz
      _ = simplicialMap K₂ (glueEmbed₂ A₂ ψ')
          (Function.invFunOn ι₂ K₂.space z) :=
        (hemb₂.bijOn.invOn_invFunOn.2 hz).symm
  have hside₁ : IsPLHomeomorphOn (g₁ ∘ glueFst E F)
      (glued₁ K₁ A₁ ψ).space Y₁ := by
    refine (hemb₁.symm.trans hg₁).congr ?_
    intro z hz
    simp only [Function.comp_apply]
    rw [hπ₁ hz]
  have hside₂ : IsPLHomeomorphOn (g₂ ∘ glueSnd E F)
      (glued₂ K₂ A₂ ψ').space Y₂ := by
    refine (hemb₂.symm.trans hg₂).congr ?_
    intro z hz
    simp only [Function.comp_apply]
    rw [hπ₂ hz]
  have hinter := glued₁_space_inter_glued₂_space K₁ K₂ h hA₁ hA₂ hfull₁
  have hglue₁ : EqOn (gluedMap K₁ A₁ ψ g₁ g₂) (g₁ ∘ glueFst E F)
      (glued₁ K₁ A₁ ψ).space := by
    intro z hz
    rw [gluedMap_of_mem K₁ A₁ ψ g₁ g₂ hz]
    rfl
  have hglue₂ : EqOn (gluedMap K₁ A₁ ψ g₁ g₂) (g₂ ∘ glueSnd E F)
      (glued₂ K₂ A₂ ψ').space := by
    intro z hz
    by_cases hz₁ : z ∈ (glued₁ K₁ A₁ ψ).space
    · rw [gluedMap_of_mem K₁ A₁ ψ g₁ g₂ hz₁]
      have hz' : z ∈ (glued₁ K₁ A₁ ψ).space ∩ (glued₂ K₂ A₂ ψ').space :=
        ⟨hz₁, hz⟩
      rw [hinter] at hz'
      obtain ⟨x, hx, rfl⟩ := hz'
      simp only [Function.comp_apply]
      rw [glueFst_simplicialMap K₁ A₁ ψ (space_mono_of_faces_subset hA₁ hx),
        glueSnd_simplicialMap_of_mem K₁ hA₁ hx, hcompat x hx]
    · rw [gluedMap_of_notMem K₁ A₁ ψ g₁ g₂ hz₁]
      rfl
  have hmeet : (gluedMap K₁ A₁ ψ g₁ g₂) ''
      ((glued₁ K₁ A₁ ψ).space ∩ (glued₂ K₂ A₂ ψ').space) = Y₁ ∩ Y₂ := by
    rw [hinter, hoverlap]
    ext y
    constructor
    · rintro ⟨z, ⟨x, hx, rfl⟩, rfl⟩
      refine ⟨x, hx, ?_⟩
      rw [gluedMap_of_mem K₁ A₁ ψ g₁ g₂
        (simplicialMap_mem_glued₁ K₁ A₁ ψ (space_mono_of_faces_subset hA₁ hx)),
        glueFst_simplicialMap K₁ A₁ ψ (space_mono_of_faces_subset hA₁ hx)]
    · rintro ⟨x, hx, rfl⟩
      refine ⟨ι₁ x, ⟨x, hx, rfl⟩, ?_⟩
      rw [gluedMap_of_mem K₁ A₁ ψ g₁ g₂
        (simplicialMap_mem_glued₁ K₁ A₁ ψ (space_mono_of_faces_subset hA₁ hx)),
        glueFst_simplicialMap K₁ A₁ ψ (space_mono_of_faces_subset hA₁ hx)]
  let hfin₁ : Finite (glued₁ K₁ A₁ ψ).faces := (glued₁_faces_finite K₁ A₁ ψ).to_subtype
  let hfin₂ : Finite (glued₂ K₂ A₂ ψ').faces := (glued₂_faces_finite K₂ A₂ ψ').to_subtype
  have hpoly₁ : IsPolyhedron (glued₁ K₁ A₁ ψ).space := isPolyhedron_space _
  have hpoly₂ : IsPolyhedron (glued₂ K₂ A₂ ψ').space := isPolyhedron_space _
  have hunion := (hside₁.congr hglue₁).union (hside₂.congr hglue₂) hpoly₁ hpoly₂ hmeet
  rw [gluedComplex_space K₁ K₂ h hA₂ hfull₁]
  exact hunion

open Classical in
noncomputable def boundaryRelSubdivision
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) :
    Geometry.SimplicialComplex ℝ E :=
  relDerived (boundaryComplex_faces_subset n K)
    (IsSubdivision.refl (boundaryComplex n K))
    (centroid_mem_openSimplex_of_mem_faces K)

open Classical in
theorem boundaryComplex_faces_subset_boundaryRelSubdivision
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) :
    (boundaryComplex n K).faces ⊆ (boundaryRelSubdivision n K).faces :=
  faces_subset_relDerived (boundaryComplex_faces_subset n K)
    (IsSubdivision.refl (boundaryComplex n K))
    (centroid_mem_openSimplex_of_mem_faces K)

open Classical in
theorem boundaryComplex_full_boundaryRelSubdivision
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) (s : Finset E)
    (hs : s ∈ (boundaryRelSubdivision n K).faces)
    (hv : ∀ v ∈ s, {v} ∈ (boundaryComplex n K).faces) :
    s ∈ (boundaryComplex n K).faces :=
  mem_faces_of_mem_relDerived_of_forall_singleton_mem
    (boundaryComplex_faces_subset n K)
    (IsSubdivision.refl (boundaryComplex n K))
    (centroid_mem_openSimplex_of_mem_faces K) hs hv

open Classical in
noncomputable def double (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) :
    Geometry.SimplicialComplex ℝ (E × E × ℝ) :=
  gluedComplex (boundaryRelSubdivision n K) K
    (isGlueIso_id (boundaryComplex n K))
    (boundaryComplex_faces_subset n K)
    (boundaryComplex_full_boundaryRelSubdivision n K)

open Classical in
theorem boundaryComplex_simplexComplex_std (n : ℕ)
    [DecidableEq (Fin (n + 2) → ℝ)] :
    boundaryComplex (n + 1)
        (simplexComplex (stdVertices n) (stdVertices_affineIndependent n)) =
      simplexBoundary (stdVertices n) (stdVertices_affineIndependent n) := by
  let K := simplexComplex (stdVertices n) (stdVertices_affineIndependent n)
  let B := simplexBoundary (stdVertices n) (stdVertices_affineIndependent n)
  let hKfinite : Finite K.faces :=
    (simplexComplex_faces_finite (stdVertices n) (stdVertices_affineIndependent n)).to_subtype
  have hTne : (stdVertices n).Nonempty := Finset.card_pos.mp (by rw [card_stdVertices]; omega)
  have hKspace : K.space = Convexity.StdSimplex.coordinateSet ℝ (Fin (n + 2)) := by
    rw [show K = simplexComplex (stdVertices n) (stdVertices_affineIndependent n) from rfl,
      simplexComplex_space _ _ hTne, convexHull_stdVertices]
  have hKid : IsPLHomeomorphOn id (Convexity.StdSimplex.coordinateSet ℝ (Fin (n + 2))) K.space := by
    rw [hKspace]
    exact isPLHomeomorphOn_id_of_isHPolytope (isHPolytope_stdSimplex _)
  have hspace : (boundaryComplex (n + 1) K).space = B.space := by
    rw [boundaryComplex_space_of_isPLHomeomorphOn_stdSimplex K hKid]
    exact image_id B.space
  apply Geometry.SimplicialComplex.ext
  ext s
  constructor
  · intro hs
    have hsK : s ∈ K.faces := boundaryComplex_faces_subset (n + 1) K hs
    have hx := centroid_mem_openSimplex_of_mem_faces K s hsK
    by_contra hnot
    exact notMem_space_of_notMem_faces
      (simplexBoundary_faces_subset_simplexComplex (stdVertices n)
        (stdVertices_affineIndependent n)) hsK hnot hx
      (hspace ▸ (boundaryComplex (n + 1) K).convexHull_subset_space hs
        (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx))
  · intro hs
    have hsK : s ∈ K.faces :=
      simplexBoundary_faces_subset_simplexComplex (stdVertices n)
        (stdVertices_affineIndependent n) hs
    have hx := centroid_mem_openSimplex_of_mem_faces K s hsK
    by_contra hnot
    exact notMem_space_of_notMem_faces
      (boundaryComplex_faces_subset (n + 1) K) hsK hnot hx
      (hspace.symm ▸ B.convexHull_subset_space hs
        (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx))

noncomputable def classicalConeComplex {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {p : E}
    {L : Geometry.SimplicialComplex ℝ E} (h : IsConeBase p L) :
    Geometry.SimplicialComplex ℝ E :=
  @coneComplex E _ _ (Classical.decEq E) p L h

open Classical in
theorem simplexBoundary_full_coneComplex
    {T : Finset E} (hT : AffineIndependent ℝ ((↑) : T → E))
    (hcard : 2 ≤ T.card) {p : E} (hp : p ∈ Analysis.Convex.openSimplex T)
    (s : Finset E) (hs : s ∈ (coneComplex
      (isConeBase_simplexBoundary hT hcard hp)).faces)
    (hv : ∀ v ∈ s, {v} ∈ (simplexBoundary T hT).faces) :
    s ∈ (simplexBoundary T hT).faces := by
  rw [mem_coneComplex_faces_iff] at hs
  rcases hs with hs | rfl | ⟨σ, hσ, rfl⟩
  · exact hs
  · exact False.elim ((isConeBase_simplexBoundary hT hcard hp).notMem_face
      (hv p (Finset.mem_singleton_self p)) (Finset.mem_singleton_self p))
  · exact False.elim ((isConeBase_simplexBoundary hT hcard hp).notMem_face
      (hv p (Finset.mem_insert_self p σ)) (Finset.mem_singleton_self p))

open Classical in
theorem isPLSphere_gluedCone_simplex
    [FiniteDimensional ℝ E] {n : ℕ} {T : Finset E}
    (hT : AffineIndependent ℝ ((↑) : T → E)) (hcard : T.card = n + 2)
    {p : E} (hp : p ∈ Analysis.Convex.openSimplex T) :
    IsPLSphere (n + 1) (gluedComplex
      (coneComplex (isConeBase_simplexBoundary hT (by omega) hp))
      (simplexComplex T hT) (isGlueIso_id (simplexBoundary T hT))
      (simplexBoundary_faces_subset_simplexComplex T hT)
      (simplexBoundary_full_coneComplex hT (by omega) hp)).space := by
  classical
  let B := simplexBoundary T hT
  let K := simplexComplex T hT
  let hcone : IsConeBase p B := isConeBase_simplexBoundary hT (by omega) hp
  let C := coneComplex hcone
  let e₁ : E → E × E × ℝ := glueEmbed₁ B id
  let e₂ : E → E × E × ℝ := glueEmbed₂ B id
  let q := e₁ p
  let V := T.image e₂
  let U := insert q V
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hvB (v : E) (hv : v ∈ T) : {v} ∈ B.faces := by
    apply (mem_simplexBoundary_faces_iff).mpr
    refine ⟨Finset.singleton_subset_iff.mpr hv, Finset.singleton_nonempty v, ?_⟩
    intro heq
    have := congrArg Finset.card heq
    simp only [Finset.card_singleton, hcard] at this
    omega
  have hpB : {p} ∉ B.faces := by
    intro hpface
    exact hcone.notMem_face hpface (Finset.mem_singleton_self p)
  have hqheight : glueHeight E E q = 1 := by
    simp [q, e₁, glueEmbed₁, glueHeight, hpB]
  have hVheight (z : E × E × ℝ) (hz : z ∈ V) : glueHeight E E z = 0 := by
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hz
    simp [e₂, glueEmbed₂, glueHeight, hvB v hv]
  have hqV : q ∉ V := by
    intro hq
    have hz := hVheight q hq
    rw [hqheight] at hz
    norm_num at hz
  have hKtop : T ∈ K.faces := (mem_simplexComplex_faces_iff T hT).mpr ⟨hTne, subset_rfl⟩
  have hVface : V ∈ (glued₂ K B id).faces := by
    exact (mem_glued₂_faces_iff K B id).mpr ⟨T, hKtop, rfl⟩
  have hVind : AffineIndependent ℝ ((↑) : V → E × E × ℝ) :=
    (glued₂ K B id).indep hVface
  have hUind : AffineIndependent ℝ ((↑) : U → E × E × ℝ) := by
    apply (affineIndependent_insert_iff hqV hVind).mpr
    rintro ⟨c, -, hcq⟩
    have hmap := congrArg (glueHeight E E) hcq
    have hzero : glueHeight E E (∑ v ∈ V, c v • v) = 0 := by
      rw [map_sum]
      apply Finset.sum_eq_zero
      intro v hv
      rw [map_smul, hVheight v hv, smul_zero]
    rw [hzero, hqheight] at hmap
    norm_num at hmap
  have hVcard : V.card = T.card := by
    exact Finset.card_image_of_injective T (glueEmbed₂_injective B id)
  have hUcard : U.card = n + 3 := by
    change (insert q V).card = n + 3
    rw [Finset.card_insert_of_notMem hqV, hVcard, hcard]
  have hinv (z : E × E × ℝ) (hz : z ∈ V) : e₂ (glueSnd E E z) = z := by
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hz
    rfl
  have hpreimage (t : Finset (E × E × ℝ)) (ht : t ⊆ V) :
      ∃ s : Finset E, s ⊆ T ∧ t = s.image e₂ := by
    let s := t.image (glueSnd E E)
    refine ⟨s, ?_, ?_⟩
    · intro v hv
      obtain ⟨z, hzt, hzv⟩ := Finset.mem_image.mp hv
      obtain ⟨w, hwT, hzw⟩ := Finset.mem_image.mp (ht hzt)
      have hvw : v = w := by
        rw [← hzv, ← hzw]
        rfl
      exact hvw.symm ▸ hwT
    · apply Finset.Subset.antisymm
      · intro z hzt
        apply Finset.mem_image.mpr
        exact ⟨glueSnd E E z, Finset.mem_image.mpr ⟨z, hzt, rfl⟩,
          hinv z (ht hzt)⟩
      · intro z hz
        obtain ⟨v, hvs, rfl⟩ := Finset.mem_image.mp hz
        obtain ⟨w, hwt, hwv⟩ := Finset.mem_image.mp hvs
        rw [← hwv, hinv w (ht hwt)]
        exact hwt
  have hbaseImage (s : Finset E) (hs : s ∈ B.faces) : s.image e₁ = s.image e₂ := by
    simpa [e₁, e₂] using image_glueEmbed₁_eq (isGlueIso_id B) hs
  have hcomplex : gluedComplex C K (isGlueIso_id B)
      (simplexBoundary_faces_subset_simplexComplex T hT)
      (simplexBoundary_full_coneComplex hT (by omega) hp) = simplexBoundary U hUind := by
    apply Geometry.SimplicialComplex.ext
    ext t
    rw [mem_gluedComplex_faces_iff, mem_simplexBoundary_faces_iff]
    constructor
    · intro ht
      rcases ht with ht | ht
      · obtain ⟨s, hsC, rfl⟩ := (mem_glued₁_faces_iff C B id).mp ht
        have hsne := C.nonempty_of_mem_faces hsC
        have himgne : (s.image e₁).Nonempty := hsne.image e₁
        have hsub : s.image e₁ ⊆ U := by
          rw [mem_coneComplex_faces_iff] at hsC
          rcases hsC with hsB | rfl | ⟨σ, hσB, rfl⟩
          · rw [hbaseImage s hsB]
            exact Finset.Subset.trans (Finset.image_subset_image
              ((mem_simplexBoundary_faces_iff.mp hsB).1))
              (Finset.subset_insert q V)
          · rw [Finset.image_singleton]
            exact Finset.singleton_subset_iff.mpr (Finset.mem_insert_self q V)
          · rw [Finset.image_insert, hbaseImage σ hσB]
            exact Finset.insert_subset (Finset.mem_insert_self q V)
              ((Finset.image_subset_image (mem_simplexBoundary_faces_iff.mp hσB).1).trans
                (Finset.subset_insert q V))
        refine ⟨hsub, himgne, ?_⟩
        intro heq
        have hcardle : (s.image e₁).card ≤ T.card := by
          rw [Finset.card_image_of_injective s (glueEmbed₁_injective B id)]
          rw [mem_coneComplex_faces_iff] at hsC
          rcases hsC with hsB | rfl | ⟨σ, hσB, rfl⟩
          · exact Finset.card_le_card (mem_simplexBoundary_faces_iff.mp hsB).1
          · simp only [Finset.card_singleton]
            omega
          · rw [Finset.card_insert_of_notMem (hcone.notMem_face hσB)]
            have hproper := (mem_simplexBoundary_faces_iff.mp hσB).2.2
            exact Nat.succ_le_of_lt (Finset.card_lt_card
              (Finset.ssubset_iff_subset_ne.mpr
                ⟨(mem_simplexBoundary_faces_iff.mp hσB).1, hproper⟩))
        have hcards : (s.image e₁).card = U.card :=
          congrArg Finset.card (by simpa [e₁] using heq)
        rw [hUcard] at hcards
        omega
      · obtain ⟨s, hsK, rfl⟩ := (mem_glued₂_faces_iff K B id).mp ht
        refine ⟨?_, (K.nonempty_of_mem_faces hsK).image e₂, ?_⟩
        · exact (Finset.image_subset_image hsK.2).trans (Finset.subset_insert q V)
        · intro heq
          have hcardle : (s.image e₂).card ≤ T.card := by
            rw [Finset.card_image_of_injective s (glueEmbed₂_injective B id)]
            exact Finset.card_le_card hsK.2
          have hcards : (s.image e₂).card = U.card :=
            congrArg Finset.card (by simpa [e₂] using heq)
          rw [hUcard] at hcards
          omega
    · rintro ⟨htU, htne, htUneq⟩
      by_cases hqt : q ∈ t
      · have ht0V : t.erase q ⊆ V := by
          intro z hz
          rcases Finset.mem_insert.mp (htU (Finset.mem_of_mem_erase hz)) with hzq | hzV
          · exact absurd hzq (Finset.ne_of_mem_erase hz)
          · exact hzV
        obtain ⟨σ, hσT, ht0⟩ := hpreimage (t.erase q) ht0V
        by_cases hσne : σ.Nonempty
        · have hσneq : σ ≠ T := by
            intro hσT'
            apply htUneq
            calc
              t = insert q (t.erase q) := (Finset.insert_erase hqt).symm
              _ = insert q (σ.image e₂) := by rw [ht0]
              _ = insert q V := by rw [hσT']
              _ = U := rfl
          have hσB : σ ∈ B.faces :=
            (mem_simplexBoundary_faces_iff).mpr ⟨hσT, hσne, hσneq⟩
          apply Or.inl
          apply (mem_glued₁_faces_iff C B id).mpr
          refine ⟨insert p σ, Or.inr (Or.inr ⟨σ, hσB, rfl⟩), ?_⟩
          calc
            t = insert q (t.erase q) := (Finset.insert_erase hqt).symm
            _ = insert q (σ.image e₂) := by rw [ht0]
            _ = insert (e₁ p) (σ.image e₁) := by rw [hbaseImage σ hσB]
            _ = (insert p σ).image e₁ := by rw [Finset.image_insert]
            _ = (insert p σ).image (glueEmbed₁ B id) := by rfl
        · rw [Finset.not_nonempty_iff_eq_empty] at hσne
          apply Or.inl
          apply (mem_glued₁_faces_iff C B id).mpr
          refine ⟨{p}, Or.inr (Or.inl rfl), ?_⟩
          rw [Finset.image_singleton]
          rw [← Finset.insert_erase hqt, ht0, hσne, Finset.image_empty, Finset.insert_empty]
      · have htV : t ⊆ V := by
          intro z hz
          rcases Finset.mem_insert.mp (htU hz) with hzq | hzV
          · subst z
            exact False.elim (hqt hz)
          · exact hzV
        obtain ⟨s, hsT, hts⟩ := hpreimage t htV
        have hsne : s.Nonempty := by
          rw [hts] at htne
          exact Finset.Nonempty.of_image htne
        apply Or.inr
        exact (mem_glued₂_faces_iff K B id).mpr
          ⟨s, (mem_simplexComplex_faces_iff T hT).mpr ⟨hsne, hsT⟩, hts⟩
  rw [show gluedComplex
      (coneComplex (isConeBase_simplexBoundary hT (by omega) hp))
      (simplexComplex T hT) (isGlueIso_id (simplexBoundary T hT))
      (simplexBoundary_faces_subset_simplexComplex T hT)
      (simplexBoundary_full_coneComplex hT (by omega) hp) = simplexBoundary U hUind by
        exact hcomplex]
  rw [simplexBoundary_space U hUind (by omega)]
  exact isPLSphere_biUnion_erase U hUind hUcard

open Classical in
theorem boundaryRelSubdivision_isSubdivision
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) :
    IsSubdivision (boundaryRelSubdivision n K) K :=
  relDerived_isSubdivision (boundaryComplex_faces_subset n K)
    (IsSubdivision.refl (boundaryComplex n K))
    (centroid_mem_openSimplex_of_mem_faces K)

open Classical in
theorem boundaryRelSubdivision_faces_finite
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] :
    (boundaryRelSubdivision n K).faces.Finite :=
  relDerived_faces_finite (boundaryComplex_faces_subset n K)
    (IsSubdivision.refl (boundaryComplex n K))
    (centroid_mem_openSimplex_of_mem_faces K)

open Classical in
noncomputable instance finite_boundaryRelSubdivision_faces
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] :
    Finite (boundaryRelSubdivision n K).faces :=
  (boundaryRelSubdivision_faces_finite n K).to_subtype

open Classical in
noncomputable instance finite_double_faces
    (n : ℕ) (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] :
    Finite (double n K).faces := by
  exact (gluedComplex_faces_finite (boundaryRelSubdivision n K) K
    (isGlueIso_id (boundaryComplex n K))
    (boundaryComplex_faces_subset n K)
    (boundaryComplex_full_boundaryRelSubdivision n K)).to_subtype

open Classical in
noncomputable def CoherentOrientation.boundaryRelSubdivision
    [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (o : CoherentOrientation (n + 1) K) :
    CoherentOrientation (n + 1) (PiecewiseLinear.boundaryRelSubdivision (n + 1) K) := by
  exact o.relativeSubdivision hK (boundaryComplex_faces_subset (n + 1) K)
    (fun s hs => ((hK.mem_boundaryComplex_faces_iff K).mp hs).2.1)

theorem simplicialMap_id_eq_of_mem
    (K : Geometry.SimplicialComplex ℝ E) {x : E} (hx : x ∈ K.space) :
    simplicialMap K id x = x := by
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  rw [simplicialMap_eq_of_mem K id hs hxs]
  exact sum_weights_smul hxs

open Classical in
theorem simplicialMap_glueEmbed_id_eq
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hA₁ : A.faces ⊆ K₁.faces) (hA₂ : A.faces ⊆ K₂.faces)
    {x : E} (hx : x ∈ A.space) :
    simplicialMap K₁ (glueEmbed₁ A id) x =
      simplicialMap K₂ (glueEmbed₂ A id) x := by
  obtain ⟨s, hs, hxs⟩ := A.mem_space_iff.mp hx
  rw [simplicialMap_eq_of_mem K₁ _ (hA₁ hs) hxs,
    simplicialMap_eq_of_mem K₂ _ (hA₂ hs) hxs]
  apply Finset.sum_congr rfl
  intro v hv
  have hvA : {v} ∈ A.faces := A.down_closed hs
    (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)
  rw [glueEmbed₁, glueEmbed₂, ite_eq_left hvA, ite_eq_left hvA]
  rfl

open Classical in
theorem boundaryRelSubdivision_simplexComplex_std (n : ℕ) :
    boundaryRelSubdivision (n + 1)
        (simplexComplex (stdVertices n) (stdVertices_affineIndependent n)) =
      classicalConeComplex (isConeBase_simplexBoundary (stdVertices_affineIndependent n)
        (two_le_card_stdVertices n) (centroid_mem_openSimplex (by
          exact Finset.card_pos.mp (by rw [card_stdVertices]; omega)))) := by
  classical
  let _ : DecidableEq (Fin (n + 2) → ℝ) := Classical.decEq _
  unfold boundaryRelSubdivision classicalConeComplex
  have hTne : (stdVertices n).Nonempty :=
    Finset.card_pos.mp (by rw [card_stdVertices]; omega)
  have hmem (u : Finset (Fin (n + 2) → ℝ)) :
      u ∈ (boundaryComplex (n + 1)
          (simplexComplex (stdVertices n) (stdVertices_affineIndependent n))).faces ↔
        u ∈ (simplexBoundary (stdVertices n) (stdVertices_affineIndependent n)).faces := by
    rw [boundaryComplex_simplexComplex_std n]
  ext s
  constructor
  · rintro ⟨τ, d, hrel, rfl⟩
    have hdsub : d ⊆ {stdVertices n} := by
      intro u hu
      rw [Finset.mem_singleton]
      have huK := hrel.flag.mem_faces hu
      by_contra hut
      exact hrel.notMem u hu ((hmem u).mpr
        ((mem_simplexBoundary_faces_iff).mpr ⟨huK.2, huK.1, hut⟩))
    rcases Finset.subset_singleton_iff.mp hdsub with rfl | rfl
    · rw [Finset.image_empty, Finset.union_empty]
      rcases hrel.base with hτ | hτ
      · rcases hrel.nonempty with hne | hne
        · exact absurd hne (hτ ▸ Finset.not_nonempty_empty)
        · exact absurd hne Finset.not_nonempty_empty
      · exact Or.inl ((hmem τ).mp hτ)
    · rw [Finset.image_singleton]
      rcases hrel.base with hτ | hτ
      · rw [hτ, Finset.empty_union]
        exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨τ, (hmem τ).mp hτ,
          by rw [Finset.union_singleton]⟩)
  · intro hs
    rcases hs with hs | rfl | ⟨σ, hσ, rfl⟩
    · refine ⟨s, ∅, ?_, by rw [Finset.image_empty, Finset.union_empty]⟩
      exact ⟨Or.inr ((hmem s).mpr hs),
        ⟨fun u hu => absurd hu (Finset.notMem_empty u),
          fun u hu => absurd hu (Finset.notMem_empty u)⟩,
        fun u hu => absurd hu (Finset.notMem_empty u),
        fun u hu => absurd hu (Finset.notMem_empty u),
        Or.inl ((simplexBoundary (stdVertices n)
          (stdVertices_affineIndependent n)).nonempty_of_mem_faces hs)⟩
    · refine ⟨∅, {stdVertices n}, ?_, by rw [Finset.image_singleton, Finset.empty_union]⟩
      refine ⟨Or.inl rfl, ?_, ?_, ?_,
        Or.inr (Finset.singleton_nonempty (stdVertices n))⟩
      · exact ⟨fun u hu => by
          rw [Finset.mem_singleton] at hu
          subst u
          exact ⟨hTne, Finset.Subset.refl (stdVertices n)⟩,
          fun u hu v hv => by
            rw [Finset.mem_singleton] at hu hv
            subst u
            subst v
            exact Or.inl (Finset.Subset.refl (stdVertices n))⟩
      · intro u hu
        rw [Finset.mem_singleton] at hu
        subst u
        exact fun h =>
          (mem_simplexBoundary_faces_iff.mp ((hmem (stdVertices n)).mp h)).2.2 rfl
      · intro u hu v hv
        exact absurd hv (Finset.notMem_empty v)
    · refine ⟨σ, {stdVertices n}, ?_, by rw [Finset.image_singleton, Finset.union_singleton]⟩
      refine ⟨Or.inr ((hmem σ).mpr hσ), ?_, ?_, ?_, Or.inl
        ((simplexBoundary (stdVertices n)
          (stdVertices_affineIndependent n)).nonempty_of_mem_faces hσ)⟩
      · exact ⟨fun u hu => by
          rw [Finset.mem_singleton] at hu
          subst u
          exact ⟨hTne, Finset.Subset.refl (stdVertices n)⟩,
          fun u hu v hv => by
            rw [Finset.mem_singleton] at hu hv
            subst u
            subst v
            exact Or.inl (Finset.Subset.refl (stdVertices n))⟩
      · intro u hu
        rw [Finset.mem_singleton] at hu
        subst u
        exact fun h =>
          (mem_simplexBoundary_faces_iff.mp ((hmem (stdVertices n)).mp h)).2.2 rfl
      · intro u hu v hv
        rw [Finset.mem_singleton] at hu
        subst u
        exact subset_convexHull ℝ
          (((stdVertices n : Finset (Fin (n + 2) → ℝ))) : Set (Fin (n + 2) → ℝ))
          (Finset.mem_coe.mpr
            ((mem_simplexBoundary_faces_iff.mp hσ).1 (Finset.mem_coe.mp hv)))

open Classical in
theorem isPLSphere_double_simplexComplex_std (n : ℕ) :
    IsPLSphere (n + 1) (double (n + 1)
      (simplexComplex (stdVertices n) (stdVertices_affineIndependent n))).space := by
  classical
  let _ : DecidableEq (Fin (n + 2) → ℝ) := Classical.decEq _
  have hsphere := isPLSphere_gluedCone_simplex (stdVertices_affineIndependent n)
    (card_stdVertices n) (centroid_mem_openSimplex
      (Finset.card_pos.mp (by rw [card_stdVertices]; omega)))
  simpa only [double, boundaryRelSubdivision_simplexComplex_std,
    boundaryComplex_simplexComplex_std, classicalConeComplex] using hsphere

open Classical in
theorem exists_isPLHomeomorphOn_double
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (L : Geometry.SimplicialComplex ℝ F) [Finite L.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    {f : E → F} (hf : IsPLHomeomorphOn f K.space L.space) :
    ∃ g : E × E × ℝ → F × F × ℝ,
      IsPLHomeomorphOn g (double (n + 1) K).space (double (n + 1) L).space := by
  classical
  let A₀ := boundaryComplex (n + 1) K
  let R₀ := boundaryRelSubdivision (n + 1) K
  let B := boundaryComplex (n + 1) L
  let R := boundaryRelSubdivision (n + 1) L
  let hA₀finite : Finite A₀.faces := (boundaryComplex_faces_finite (n + 1) K).to_subtype
  let hR₀finite : Finite R₀.faces :=
    (boundaryRelSubdivision_faces_finite (n + 1) K).to_subtype
  let hBfinite : Finite B.faces := (boundaryComplex_faces_finite (n + 1) L).to_subtype
  let hRfinite : Finite R.faces :=
    (boundaryRelSubdivision_faces_finite (n + 1) L).to_subtype
  have hR₀sub : IsSubdivision R₀ K := boundaryRelSubdivision_isSubdivision (n + 1) K
  have hRsub : IsSubdivision R L := boundaryRelSubdivision_isSubdivision (n + 1) L
  have hA₀R₀ : A₀.faces ⊆ R₀.faces :=
    boundaryComplex_faces_subset_boundaryRelSubdivision (n + 1) K
  have hA₀K : A₀.faces ⊆ K.faces := boundaryComplex_faces_subset (n + 1) K
  have hBR : B.faces ⊆ R.faces :=
    boundaryComplex_faces_subset_boundaryRelSubdivision (n + 1) L
  have hBL : B.faces ⊆ L.faces := boundaryComplex_faces_subset (n + 1) L
  let ι₁ := simplicialMap R (glueEmbed₁ B id)
  let ι₂ := simplicialMap L (glueEmbed₂ B id)
  let g₁ := ι₁ ∘ f
  let g₂ := ι₂ ∘ f
  let Y₁ := (glued₁ R B id).space
  let Y₂ := (glued₂ L B id).space
  have hemb₁ := isPLHomeomorphOn_embedComplex R (glueEmbed₁ B id)
    (glueFst F F) (fun _ _ _ _ => rfl)
  have hemb₂ := isPLHomeomorphOn_embedComplex L (glueEmbed₂ B id)
    (glueSnd F F) (fun _ _ _ _ => rfl)
  have hfR : IsPLHomeomorphOn f K.space R.space := by
    rw [hRsub.space_eq]
    exact hf
  have hg₁ : IsPLHomeomorphOn g₁ R₀.space Y₁ := by
    rw [hR₀sub.space_eq]
    exact hfR.trans hemb₁
  have hg₂ : IsPLHomeomorphOn g₂ K.space Y₂ := hf.trans hemb₂
  have hBimage : B.space = f '' A₀.space := by
    exact boundaryComplex_space_of_isPLHomeomorphOn K L hK hf
  have hcompat : ∀ x ∈ A₀.space, g₂ (simplicialMap A₀ id x) = g₁ x := by
    intro x hx
    rw [simplicialMap_id_eq_of_mem A₀ hx]
    have hfx : f x ∈ B.space := by
      rw [hBimage]
      exact ⟨x, hx, rfl⟩
    exact (simplicialMap_glueEmbed_id_eq R L B hBR hBL hfx).symm
  have hoverlap : Y₁ ∩ Y₂ = g₁ '' A₀.space := by
    calc
      Y₁ ∩ Y₂ = ι₁ '' B.space :=
        glued₁_space_inter_glued₂_space R L (isGlueIso_id B) hBR hBL
          (boundaryComplex_full_boundaryRelSubdivision (n + 1) L)
      _ = ι₁ '' (f '' A₀.space) := by rw [← hBimage]
      _ = g₁ '' A₀.space := by rw [Set.image_image]; rfl
  have hmap := isPLHomeomorphOn_gluedMap_of_full R₀ K A₀ A₀ id id
    (isGlueIso_id A₀) hA₀R₀ hA₀K
    (boundaryComplex_full_boundaryRelSubdivision (n + 1) K)
    g₁ g₂ Y₁ Y₂ hg₁ hg₂ hcompat hoverlap
  rw [← gluedComplex_space R L (isGlueIso_id B) hBL
    (boundaryComplex_full_boundaryRelSubdivision (n + 1) L)] at hmap
  have hdouble : IsPLHomeomorphOn
      (gluedMap R₀ A₀ id g₁ g₂) (double (n + 1) K).space
        (double (n + 1) L).space := by
    simpa only [double, A₀, R₀, B, R] using hmap
  exact ⟨_, hdouble⟩

open Classical in
theorem isPLSphere_double_of_isPLBall
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsPLBall (n + 1) K.space) :
    IsPLSphere (n + 1) (double (n + 1) K).space := by
  classical
  obtain ⟨f, hf⟩ := hK
  let S := simplexComplex (stdVertices n) (stdVertices_affineIndependent n)
  let hSfinite : Finite S.faces :=
    (simplexComplex_faces_finite (stdVertices n) (stdVertices_affineIndependent n)).to_subtype
  have hTne : (stdVertices n).Nonempty := Finset.card_pos.mp (by rw [card_stdVertices]; omega)
  have hSspace : S.space = Convexity.StdSimplex.coordinateSet ℝ (Fin (n + 2)) := by
    rw [simplexComplex_space _ _ hTne, convexHull_stdVertices]
  have hSball : IsPLBall (n + 1) S.space := by
    rw [hSspace]
    exact ⟨id, isPLHomeomorphOn_id_of_isHPolytope (isHPolytope_stdSimplex _)⟩
  have hfS : IsPLHomeomorphOn f S.space K.space := by
    rw [hSspace]
    exact hf
  obtain ⟨g, hg⟩ := exists_isPLHomeomorphOn_double S K
    hSball.isCombinatorialManifoldWithBoundary hfS
  exact (isPLSphere_double_simplexComplex_std n).of_isPLHomeomorphOn hg

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

open Classical in
theorem isPLSphere_gluedComplex_of_isPLBall
    [FiniteDimensional ℝ E]
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    [Finite K₁.faces] [Finite K₂.faces] [Finite A.faces]
    {n : ℕ} (hK₁ : IsPLBall (n + 1) K₁.space)
    (hK₂ : IsPLBall (n + 1) K₂.space)
    (hA₁ : A = boundaryComplex (n + 1) K₁)
    (hA₂ : A = boundaryComplex (n + 1) K₂)
    (hfull : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A.faces) → s ∈ A.faces) :
    IsPLSphere (n + 1) (gluedComplex K₁ K₂ (isGlueIso_id A)
      (by rw [hA₂]; exact boundaryComplex_faces_subset (n + 1) K₂) hfull).space := by
  classical
  have hAK₁ : A.faces ⊆ K₁.faces := by
    rw [hA₁]
    exact boundaryComplex_faces_subset (n + 1) K₁
  have hAK₂ : A.faces ⊆ K₂.faces := by
    rw [hA₂]
    exact boundaryComplex_faces_subset (n + 1) K₂
  have hidA : IsPLHomeomorphOn id A.space A.space :=
    (isGlueIso_id A).isPLHomeomorphOn.congr
      (fun x hx => (simplicialMap_id_eq_of_mem A hx).symm)
  have hboundary : IsPLHomeomorphOn id
      (boundaryComplex (n + 1) K₁).space
      (boundaryComplex (n + 1) K₂).space := by
    rw [← hA₁, ← hA₂]
    exact hidA
  obtain ⟨G, hG, hGA⟩ :=
    exists_isPLHomeomorphOn_of_boundaryComplex K₁ K₂ hK₁ hK₂ hboundary
  let R₂ := boundaryRelSubdivision (n + 1) K₂
  let hR₂finite : Finite R₂.faces :=
    (boundaryRelSubdivision_faces_finite (n + 1) K₂).to_subtype
  have hR₂sub : IsSubdivision R₂ K₂ := boundaryRelSubdivision_isSubdivision (n + 1) K₂
  let ι₁ := simplicialMap R₂ (glueEmbed₁ A id)
  let ι₂ := simplicialMap K₂ (glueEmbed₂ A id)
  let g₁ := ι₁ ∘ G
  let g₂ := ι₂
  let Y₁ := (glued₁ R₂ A id).space
  let Y₂ := (glued₂ K₂ A id).space
  have hemb₁ := isPLHomeomorphOn_embedComplex R₂ (glueEmbed₁ A id)
    (glueFst E E) (fun _ _ _ _ => rfl)
  have hemb₂ := isPLHomeomorphOn_embedComplex K₂ (glueEmbed₂ A id)
    (glueSnd E E) (fun _ _ _ _ => rfl)
  have hGR₂ : IsPLHomeomorphOn G K₁.space R₂.space := by
    rw [hR₂sub.space_eq]
    exact hG
  have hg₁ : IsPLHomeomorphOn g₁ K₁.space Y₁ := hGR₂.trans hemb₁
  have hg₂ : IsPLHomeomorphOn g₂ K₂.space Y₂ := hemb₂
  have hcompat : ∀ x ∈ A.space, g₂ (simplicialMap A id x) = g₁ x := by
    intro x hx
    rw [simplicialMap_id_eq_of_mem A hx]
    have hGx : G x = x := hGA (hA₁ ▸ hx)
    change ι₂ x = ι₁ (G x)
    rw [hGx]
    exact (simplicialMap_glueEmbed_id_eq R₂ K₂ A
      (by rw [hA₂]; exact boundaryComplex_faces_subset_boundaryRelSubdivision (n + 1) K₂)
      hAK₂ hx).symm
  have hoverlap : Y₁ ∩ Y₂ = g₁ '' A.space := by
    have hAR₂ : A.faces ⊆ R₂.faces := by
      rw [hA₂]
      exact boundaryComplex_faces_subset_boundaryRelSubdivision (n + 1) K₂
    calc
      Y₁ ∩ Y₂ = ι₁ '' A.space :=
        glued₁_space_inter_glued₂_space R₂ K₂ (isGlueIso_id A) hAR₂ hAK₂
          (by
            rw [hA₂]
            exact boundaryComplex_full_boundaryRelSubdivision (n + 1) K₂)
      _ = ι₁ '' (G '' A.space) := by
        congr 1
        ext y
        constructor
        · intro hy
          exact ⟨y, hy, by simpa using hGA (hA₁ ▸ hy)⟩
        · rintro ⟨x, hx, rfl⟩
          rwa [hGA (hA₁ ▸ hx)]
      _ = g₁ '' A.space := by rw [Set.image_image]; rfl
  have hmap := isPLHomeomorphOn_gluedMap_of_full K₁ K₂ A A id id
    (isGlueIso_id A) hAK₁ hAK₂ hfull g₁ g₂ Y₁ Y₂ hg₁ hg₂ hcompat hoverlap
  rw [← gluedComplex_space R₂ K₂ (isGlueIso_id A) hAK₂ (by
    rw [hA₂]
    exact boundaryComplex_full_boundaryRelSubdivision (n + 1) K₂)] at hmap
  have hdouble : IsPLHomeomorphOn (gluedMap K₁ A id g₁ g₂)
      (gluedComplex K₁ K₂ (isGlueIso_id A) hAK₂ hfull).space
      (double (n + 1) K₂).space := by
    simpa only [double, R₂, hA₂] using hmap
  exact (isPLSphere_double_of_isPLBall K₂ hK₂).of_isPLHomeomorphOn hdouble.symm

theorem eq_of_faces_subset_of_space_eq
    (K L R : Geometry.SimplicialComplex ℝ E)
    (hKR : K.faces ⊆ R.faces) (hLR : L.faces ⊆ R.faces)
    (hspace : K.space = L.space) : K = L := by
  apply Geometry.SimplicialComplex.ext
  ext s
  constructor
  · intro hsK
    have hsR := hKR hsK
    have hx := centroid_mem_openSimplex_of_mem_faces R s hsR
    have hxL : s.centroid ℝ id ∈ L.space := by
      rw [← hspace]
      exact K.convexHull_subset_space hsK (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
    obtain ⟨t, htL, hxt⟩ := L.mem_space_iff.mp hxL
    have hst := face_subset_of_mem_openSimplex_of_mem_convexHull R hsR (hLR htL) hx hxt
    exact L.down_closed htL hst (K.nonempty_of_mem_faces hsK)
  · intro hsL
    have hsR := hLR hsL
    have hx := centroid_mem_openSimplex_of_mem_faces R s hsR
    have hxK : s.centroid ℝ id ∈ K.space := by
      rw [hspace]
      exact L.convexHull_subset_space hsL (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
    obtain ⟨t, htK, hxt⟩ := K.mem_space_iff.mp hxK
    have hst := face_subset_of_mem_openSimplex_of_mem_convexHull R hsR (hKR htK) hx hxt
    exact K.down_closed htK hst (L.nonempty_of_mem_faces hsL)

open Classical in
theorem boundaryComplex_boundaryRelSubdivision
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) :
    boundaryComplex (n + 1) (boundaryRelSubdivision (n + 1) K) =
      boundaryComplex (n + 1) K := by
  classical
  let R := boundaryRelSubdivision (n + 1) K
  let hRfinite : Finite R.faces :=
    (boundaryRelSubdivision_faces_finite (n + 1) K).to_subtype
  have hR : IsSubdivision R K := boundaryRelSubdivision_isSubdivision (n + 1) K
  apply eq_of_faces_subset_of_space_eq
    (boundaryComplex (n + 1) R) (boundaryComplex (n + 1) K) R
  · exact boundaryComplex_faces_subset (n + 1) R
  · exact boundaryComplex_faces_subset_boundaryRelSubdivision (n + 1) K
  · exact boundaryComplex_space_of_isSubdivision K R hK hR

open Classical in
theorem CoherentOrientation.orientedBoundary_boundaryRelSubdivision_eq
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K)
    (o : CoherentOrientation (n + 2) K) {t : Finset E}
    (htB : t ∈ (boundaryComplex (n + 2) K).faces) (htcard : t.card = n + 2) :
    orientedBoundary (o.boundaryRelSubdivision K hK).vertexOrder
        (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
        (n + 2)
        (o.boundaryRelSubdivision K hK).sign t =
      orientedBoundary o.vertexOrder K (n + 2) o.sign t := by
  let B := boundaryComplex (n + 2) K
  let R := DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K
  have hBK : B.faces ⊆ K.faces := boundaryComplex_faces_subset (n + 2) K
  have htR : t ∈ R.faces := boundaryComplex_faces_subset_boundaryRelSubdivision
    (n + 2) K htB
  have hR : IsCombinatorialManifoldWithBoundary (n + 2) R :=
    hK.of_isSubdivision (boundaryRelSubdivision_isSubdivision (n + 2) K)
  have htBR : t ∈ (boundaryComplex (n + 2) R).faces := by
    rw [boundaryComplex_boundaryRelSubdivision K hK]
    exact htB
  have hRone : (faceCofaces R t (n + 3)).card = 1 :=
    (hR.mem_boundaryComplex_iff_card_cofaces_eq_one R htR htcard).mp htBR
  have hKone : (faceCofaces K t (n + 3)).card = 1 :=
    (hK.mem_boundaryComplex_iff_card_cofaces_eq_one K (hBK htB) htcard).mp htB
  obtain ⟨g, hgcofaces⟩ := Finset.card_eq_one.mp hRone
  obtain ⟨q, hqcofaces⟩ := Finset.card_eq_one.mp hKone
  have hgco : g ∈ faceCofaces R t (n + 3) := by
    rw [hgcofaces]
    exact Finset.mem_singleton_self g
  have hqco : q ∈ faceCofaces K t (n + 3) := by
    rw [hqcofaces]
    exact Finset.mem_singleton_self q
  obtain ⟨hgR, hgcard, htg⟩ := (mem_faceCofaces R).mp hgco
  have htRel : IsRelFace K B B t ∅ := by
    refine ⟨Or.inr htB, ⟨?_, ?_⟩, ?_, ?_, Or.inl ?_⟩
    · intro s hs
      exact False.elim (Finset.notMem_empty s hs)
    · intro s hs
      exact False.elim (Finset.notMem_empty s hs)
    · intro s hs
      exact False.elim (Finset.notMem_empty s hs)
    · intro s hs
      exact False.elim (Finset.notMem_empty s hs)
    · exact (boundaryComplex (n + 2) K).nonempty_of_mem_faces htB
  have htEq : t = t ∪ (∅ : Finset (Finset E)).image (fun s => s.centroid ℝ id) := by
    simp
  have hbase : relativeFaceBase K B hBK t = t :=
    relativeFaceBase_eq_of_isRelFace K B hBK htRel htEq
  have hflag : relativeFaceFlag K B hBK t = ∅ :=
    relativeFaceFlag_eq_of_isRelFace K B hBK htRel htEq
  have hj : n + 3 ∈ Finset.Icc (relativeFaceBase K B hBK t).card (n + 3) ∧
      n + 3 ∉ (insert (relativeFaceBase K B hBK t)
        (relativeFaceFlag K B hBK t)).image Finset.card := by
    constructor
    · rw [Finset.mem_Icc, hbase, htcard]
      omega
    · rw [hbase, hflag]
      simp [htcard]
  have hjunique : ∀ k, k ∈ Finset.Icc (relativeFaceBase K B hBK t).card (n + 3) ∧
      k ∉ (insert (relativeFaceBase K B hBK t)
        (relativeFaceFlag K B hBK t)).image Finset.card → k = n + 3 := by
    intro k hk
    rw [hbase, hflag] at hk
    simp only [Finset.insert_empty, Finset.image_singleton, Finset.mem_Icc,
      Finset.mem_singleton] at hk
    omega
  have hKcard : ∀ s ∈ K.faces, s.card ≤ (n + 2) + 1 :=
    fun s hs => hK.card_le K hs
  have hBcard : ∀ s ∈ B.faces, s.card ≤ n + 2 :=
    fun s hs => ((hK.mem_boundaryComplex_faces_iff K).mp hs).2.1
  have hterm := relativeOrientationCofaceTerm o hBK hKcard hBcard
    htR hgR htg htcard hgcard hj hjunique
  let m := relativeCofaceCarrier K B hBK t g
  have hmData := relativeCofaceCarrier_mem_faces_and_missing hBK hKcard
    htR hgR htg htcard hgcard
  have hmK : m ∈ K.faces := by simpa only [m] using hmData.1
  have hmcard : m.card = n + 3 := by
    apply hjunique m.card
    simpa only [m] using hmData.2
  have htm : t ⊆ m := by
    rcases relativeCofaceCarrier_comparable hBK htR hgR htg htcard hgcard
        (show t ∈ insert (relativeFaceBase K B hBK t)
          (relativeFaceFlag K B hBK t) by rw [hbase, hflag]; simp) with htm | hmt
    · simpa only [m] using htm
    · have hle : m.card ≤ t.card := by
        simpa only [m] using Finset.card_le_card hmt
      exact False.elim (by omega)
  have hmco : m ∈ faceCofaces K t (n + 3) :=
    (mem_faceCofaces K).mpr ⟨hmK, hmcard, htm⟩
  have hmq : m = q := by
    rw [hqcofaces, Finset.mem_singleton] at hmco
    exact hmco
  have hmNotEmpty : m ∉ (∅ : Finset (Finset E)) := Finset.notMem_empty m
  have hmNeT : m ≠ t := by
    intro hmt
    rw [hmt, htcard] at hmcard
    omega
  have hdec : @Finset.decidableEq E o.vertexOrder.toDecidableEq =
      @Finset.decidableEq E (Classical.decEq E) := Subsingleton.elim _ _
  have htOrder : t ∈ @insert (Finset E) (Finset (Finset E))
      (@Finset.instInsert (Finset E) (@Finset.decidableEq E o.vertexOrder.toDecidableEq))
      t ∅ := by
    rw [hdec]
    exact Finset.mem_insert_self t ∅
  have htUniqueOrder : ∀ u ∈ @insert (Finset E) (Finset (Finset E))
      (@Finset.instInsert (Finset E) (@Finset.decidableEq E o.vertexOrder.toDecidableEq))
      t ∅, u.card = n + 2 → u = t := by
    intro u hu _
    rw [hdec] at hu
    simpa using hu
  have htop := relativeTopCoefficient_insert_top o.vertexOrder (n + 2) o.sign t ∅
    hmNotEmpty hmNeT hmcard (fun s hs => False.elim (Finset.notMem_empty s hs))
    htOrder htcard htUniqueOrder
  rw [hdec] at htop
  have hempty : relativeTopCoefficient o.vertexOrder (n + 2) o.sign t ∅ = 1 := by
    simp [relativeTopCoefficient, relativeFlagBoundaryProduct]
  rw [hempty, one_mul] at htop
  have hterm' :
      (o.boundaryRelSubdivision K hK).sign g *
          Homology.simplexBoundaryCoefficient (o.boundaryRelSubdivision K hK).vertexOrder g t =
        o.sign m * Homology.simplexBoundaryCoefficient o.vertexOrder m t := by
    change relativeOrientationSign o B hBK g *
        Homology.simplexBoundaryCoefficient (o.relativeVertexOrder B) g t = _
    calc
      _ = (-1 : ℤ) ^ ((n + 2) + 1 - (n + 3)) *
          relativeTopCoefficient o.vertexOrder (n + 2) o.sign
            (relativeFaceBase K B hBK t)
            (insert (relativeCofaceCarrier K B hBK t g)
              (relativeFaceFlag K B hBK t)) := hterm
      _ = relativeTopCoefficient o.vertexOrder (n + 2) o.sign t (insert m ∅) := by
        simp only [hbase, hflag, m]
        norm_num
      _ = o.sign m * Homology.simplexBoundaryCoefficient o.vertexOrder m t := htop
  rw [orientedBoundary_eq_of_cofaces_eq_singleton
      (o.boundaryRelSubdivision K hK).vertexOrder R
      (o.boundaryRelSubdivision K hK).sign hgcofaces,
    orientedBoundary_eq_of_cofaces_eq_singleton o.vertexOrder K o.sign hqcofaces,
    ← hmq]
  exact hterm'

open Classical in
theorem isGlueIso_glued₁_id
    (K A : Geometry.SimplicialComplex ℝ E) :
    IsGlueIso K (glued₁ K A id) (glueEmbed₁ A id) (glueFst E E) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro s hs
    exact (mem_glued₁_faces_iff K A id).mpr ⟨s, hs, rfl⟩
  · intro t ht
    obtain ⟨s, hs, rfl⟩ := (mem_glued₁_faces_iff K A id).mp ht
    rw [Finset.image_image]
    have hcomp : (fun v : E => glueFst E E (glueEmbed₁ A id v)) = id := by
      funext v
      rfl
    rw [show (⇑(glueFst E E) ∘ glueEmbed₁ A id) = id from hcomp,
      Finset.image_id]
    exact hs
  · intro s hs v hv
    rfl
  · intro t ht z hz
    obtain ⟨s, hs, hst⟩ := (mem_glued₁_faces_iff K A id).mp ht
    obtain ⟨v, hv, hvz⟩ := Finset.mem_image.mp (hst ▸ hz)
    rw [← hvz]
    rfl

open Classical in
theorem isGlueIso_glued₂_id
    (K A : Geometry.SimplicialComplex ℝ E) :
    IsGlueIso K (glued₂ K A id) (glueEmbed₂ A id) (glueSnd E E) := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro s hs
    exact (mem_glued₂_faces_iff K A id).mpr ⟨s, hs, rfl⟩
  · intro t ht
    obtain ⟨s, hs, rfl⟩ := (mem_glued₂_faces_iff K A id).mp ht
    rw [Finset.image_image]
    have hcomp : (fun v : E => glueSnd E E (glueEmbed₂ A id v)) = id := by
      funext v
      rfl
    rw [show (⇑(glueSnd E E) ∘ glueEmbed₂ A id) = id from hcomp,
      Finset.image_id]
    exact hs
  · intro s hs v hv
    rfl
  · intro t ht z hz
    obtain ⟨s, hs, hst⟩ := (mem_glued₂_faces_iff K A id).mp ht
    obtain ⟨v, hv, hvz⟩ := Finset.mem_image.mp (hst ▸ hz)
    rw [← hvz]
    rfl

open Classical in
theorem geometricLink_gluedComplex_space
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hA₂ : A.faces ⊆ K₂.faces)
    (hfull : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A.faces) → s ∈ A.faces)
    (z : E × E × ℝ) :
    (SimplicialComplex.geometricLink
      (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z}).space =
      (SimplicialComplex.geometricLink (glued₁ K₁ A id) {z}).space ∪
        (SimplicialComplex.geometricLink (glued₂ K₂ A id) {z}).space := by
  ext x
  constructor
  · intro hx
    obtain ⟨t, ht, hxt⟩ := (SimplicialComplex.geometricLink
      (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z}).mem_space_iff.mp hx
    rw [SimplicialComplex.mem_geometricLink_singleton,
      mem_gluedComplex_faces_iff] at ht
    rcases ht.2.2 with ht₁ | ht₂
    · apply Or.inl
      apply (SimplicialComplex.geometricLink
        (glued₁ K₁ A id) {z}).mem_space_iff.mpr
      refine ⟨t, ?_, hxt⟩
      rw [SimplicialComplex.mem_geometricLink_singleton]
      exact ⟨ht.1, ht.2.1, ht₁⟩
    · apply Or.inr
      apply (SimplicialComplex.geometricLink
        (glued₂ K₂ A id) {z}).mem_space_iff.mpr
      refine ⟨t, ?_, hxt⟩
      rw [SimplicialComplex.mem_geometricLink_singleton]
      exact ⟨ht.1, ht.2.1, ht₂⟩
  · rintro (hx | hx)
    · obtain ⟨t, ht, hxt⟩ := (SimplicialComplex.geometricLink
        (glued₁ K₁ A id) {z}).mem_space_iff.mp hx
      apply (SimplicialComplex.geometricLink
        (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z}).mem_space_iff.mpr
      rw [SimplicialComplex.mem_geometricLink_singleton] at ht
      refine ⟨t, ?_, hxt⟩
      rw [SimplicialComplex.mem_geometricLink_singleton,
        mem_gluedComplex_faces_iff]
      exact ⟨ht.1, ht.2.1, Or.inl ht.2.2⟩
    · obtain ⟨t, ht, hxt⟩ := (SimplicialComplex.geometricLink
        (glued₂ K₂ A id) {z}).mem_space_iff.mp hx
      apply (SimplicialComplex.geometricLink
        (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z}).mem_space_iff.mpr
      rw [SimplicialComplex.mem_geometricLink_singleton] at ht
      refine ⟨t, ?_, hxt⟩
      rw [SimplicialComplex.mem_geometricLink_singleton,
        mem_gluedComplex_faces_iff]
      exact ⟨ht.1, ht.2.1, Or.inr ht.2.2⟩

open Classical in
theorem geometricLink_gluedComplex_eq_left_of_not_mem
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hA₂ : A.faces ⊆ K₂.faces)
    (hfull : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A.faces) → s ∈ A.faces)
    {z : E × E × ℝ} (hz : {z} ∉ (glued₂ K₂ A id).faces) :
    SimplicialComplex.geometricLink
      (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z} =
      SimplicialComplex.geometricLink (glued₁ K₁ A id) {z} := by
  apply Geometry.SimplicialComplex.ext
  ext t
  simp only [SimplicialComplex.mem_geometricLink_singleton]
  constructor
  · rintro ⟨htne, hzt, ht⟩
    rcases ht with ht | ht
    · exact ⟨htne, hzt, ht⟩
    · exact False.elim (hz ((glued₂ K₂ A id).down_closed ht
        (Finset.singleton_subset_iff.mpr (Finset.mem_insert_self z t))
        (Finset.singleton_nonempty z)))
  · rintro ⟨htne, hzt, ht⟩
    exact ⟨htne, hzt, Or.inl ht⟩

open Classical in
theorem geometricLink_gluedComplex_eq_right_of_not_mem
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hA₂ : A.faces ⊆ K₂.faces)
    (hfull : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A.faces) → s ∈ A.faces)
    {z : E × E × ℝ} (hz : {z} ∉ (glued₁ K₁ A id).faces) :
    SimplicialComplex.geometricLink
      (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z} =
      SimplicialComplex.geometricLink (glued₂ K₂ A id) {z} := by
  apply Geometry.SimplicialComplex.ext
  ext t
  simp only [SimplicialComplex.mem_geometricLink_singleton]
  constructor
  · rintro ⟨htne, hzt, ht⟩
    rcases ht with ht | ht
    · exact False.elim (hz ((glued₁ K₁ A id).down_closed ht
        (Finset.singleton_subset_iff.mpr (Finset.mem_insert_self z t))
        (Finset.singleton_nonempty z)))
    · exact ⟨htne, hzt, ht⟩
  · rintro ⟨htne, hzt, ht⟩
    exact ⟨htne, hzt, Or.inr ht⟩

open Classical in
theorem fullSubcomplex_space_inter_geometricLink
    (K A : Geometry.SimplicialComplex ℝ E)
    (hAK : A.faces ⊆ K.faces)
    (hfull : ∀ s ∈ K.faces, (∀ w ∈ s, {w} ∈ A.faces) → s ∈ A.faces)
    {v : E} (hvA : {v} ∈ A.faces) :
    A.space ∩ (SimplicialComplex.geometricLink K {v}).space =
      (SimplicialComplex.geometricLink A {v}).space := by
  ext x
  constructor
  · rintro ⟨hxA, hxL⟩
    obtain ⟨s, hsA, hxs⟩ := A.mem_space_iff.mp hxA
    obtain ⟨t, htL, hxt⟩ :=
      (SimplicialComplex.geometricLink K {v}).mem_space_iff.mp hxL
    have htK : t ∈ K.faces := SimplicialComplex.geometricLink_le K {v} htL
    have hxst : x ∈ convexHull ℝ (((s ∩ t : Finset E) : Set E)) := by
      rw [Finset.coe_inter]
      exact K.inter_subset_convexHull (hAK hsA) htK ⟨hxs, hxt⟩
    have hune : (s ∩ t).Nonempty := nonempty_of_mem_convexHull hxst
    have huA : s ∩ t ∈ A.faces :=
      A.down_closed hsA Finset.inter_subset_left hune
    have huL : s ∩ t ∈ (SimplicialComplex.geometricLink K {v}).faces :=
      (SimplicialComplex.geometricLink K {v}).down_closed htL
        Finset.inter_subset_right hune
    rw [SimplicialComplex.mem_geometricLink_singleton] at huL
    have hinsA : insert v (s ∩ t) ∈ A.faces := by
      apply hfull (insert v (s ∩ t)) huL.2.2
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | hw
      · exact hvA
      · exact A.down_closed hsA (Finset.singleton_subset_iff.mpr
          (Finset.mem_inter.mp hw).1) (Finset.singleton_nonempty w)
    apply (SimplicialComplex.geometricLink A {v}).mem_space_iff.mpr
    refine ⟨s ∩ t, ?_, hxst⟩
    rw [SimplicialComplex.mem_geometricLink_singleton]
    exact ⟨hune, huL.2.1, hinsA⟩
  · intro hx
    obtain ⟨t, ht, hxt⟩ :=
      (SimplicialComplex.geometricLink A {v}).mem_space_iff.mp hx
    rw [SimplicialComplex.mem_geometricLink_singleton] at ht
    refine ⟨A.convexHull_subset_space
      (SimplicialComplex.geometricLink_le A {v} (by
        rw [SimplicialComplex.mem_geometricLink_singleton]
        exact ht)) hxt, ?_⟩
    apply (SimplicialComplex.geometricLink K {v}).mem_space_iff.mpr
    refine ⟨t, ?_, hxt⟩
    rw [SimplicialComplex.mem_geometricLink_singleton]
    exact ⟨ht.1, ht.2.1, hAK ht.2.2⟩

open Classical in
theorem geometricLink_glued₁_space_inter_glued₂_space
    [FiniteDimensional ℝ E]
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    [Finite K₁.faces] [Finite K₂.faces]
    (hA₁ : A.faces ⊆ K₁.faces) (hA₂ : A.faces ⊆ K₂.faces)
    (hfull : ∀ s ∈ K₁.faces, (∀ w ∈ s, {w} ∈ A.faces) → s ∈ A.faces)
    {v : E} (hvA : {v} ∈ A.faces) :
    (SimplicialComplex.geometricLink (glued₁ K₁ A id)
        {glueEmbed₁ A id v}).space ∩
      (SimplicialComplex.geometricLink (glued₂ K₂ A id)
        {glueEmbed₁ A id v}).space =
      simplicialMap (SimplicialComplex.geometricLink K₁ {v})
          (glueEmbed₁ A id) ''
        (SimplicialComplex.geometricLink A {v}).space := by
  classical
  let L₁ := SimplicialComplex.geometricLink K₁ {v}
  let L₂ := SimplicialComplex.geometricLink K₂ {v}
  let LA := SimplicialComplex.geometricLink A {v}
  let G₁ := glued₁ K₁ A id
  let G₂ := glued₂ K₂ A id
  let ι₁ := glueEmbed₁ A id
  let ι₂ := glueEmbed₂ A id
  have hvK₁ : {v} ∈ K₁.faces := hA₁ hvA
  have hvK₂ : {v} ∈ K₂.faces := hA₂ hvA
  have hz : ι₂ v = ι₁ v := by
    simp only [ι₁, ι₂, glueEmbed₁, glueEmbed₂, ite_eq_left hvA, id_eq]
  have hLA₁ : LA.faces ⊆ L₁.faces := by
    intro s hs
    change s ∈ (SimplicialComplex.geometricLink A {v}).faces at hs
    change s ∈ (SimplicialComplex.geometricLink K₁ {v}).faces
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₁ hs.2.2⟩
  have hLA₂ : LA.faces ⊆ L₂.faces := by
    intro s hs
    change s ∈ (SimplicialComplex.geometricLink A {v}).faces at hs
    change s ∈ (SimplicialComplex.geometricLink K₂ {v}).faces
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₂ hs.2.2⟩
  let hAfinite : Finite A.faces := ((Set.toFinite K₁.faces).subset hA₁).to_subtype
  let hG₁finite : Finite G₁.faces := (glued₁_faces_finite K₁ A id).to_subtype
  let hG₂finite : Finite G₂.faces := (glued₂_faces_finite K₂ A id).to_subtype
  let hL₁finite : Finite L₁.faces :=
    ((Set.toFinite K₁.faces).subset (SimplicialComplex.geometricLink_le K₁ {v})).to_subtype
  let hL₂finite : Finite L₂.faces :=
    ((Set.toFinite K₂.faces).subset (SimplicialComplex.geometricLink_le K₂ {v})).to_subtype
  let hGL₁finite : Finite
      (SimplicialComplex.geometricLink G₁ {ι₁ v}).faces :=
    ((Set.toFinite G₁.faces).subset
      (SimplicialComplex.geometricLink_le G₁ {ι₁ v})).to_subtype
  let hGL₂finite : Finite
      (SimplicialComplex.geometricLink G₂ {ι₂ v}).faces :=
    ((Set.toFinite G₂.faces).subset
      (SimplicialComplex.geometricLink_le G₂ {ι₂ v})).to_subtype
  have hlink₁ := (isGlueIso_glued₁_id K₁ A).geometricLink hvK₁
  have hlink₂ := (isGlueIso_glued₂_id K₂ A).geometricLink hvK₂
  ext x
  constructor
  · rintro hx
    have hxG₁ : x ∈ G₁.space :=
      space_mono_of_faces_subset
        (SimplicialComplex.geometricLink_le G₁ {ι₁ v}) hx.1
    have hxG₂ : x ∈ G₂.space := by
      apply space_mono_of_faces_subset
        (SimplicialComplex.geometricLink_le G₂ {ι₂ v})
      simpa only [hz] using hx.2
    have hxinter : x ∈ G₁.space ∩ G₂.space := ⟨hxG₁, hxG₂⟩
    change x ∈ (glued₁ K₁ A id).space ∩ (glued₂ K₂ A id).space at hxinter
    rw [
      glued₁_space_inter_glued₂_space K₁ K₂ (isGlueIso_id A) hA₁ hA₂ hfull]
      at hxinter
    obtain ⟨y, hyA, hyx⟩ := hxinter
    have hyK₁ : y ∈ K₁.space := space_mono_of_faces_subset hA₁ hyA
    obtain ⟨y', hy'L₁, hy'x⟩ := hlink₁.isPLHomeomorphOn.bijOn.surjOn hx.1
    have hy'K₁ : y' ∈ K₁.space :=
      space_mono_of_faces_subset (SimplicialComplex.geometricLink_le K₁ {v}) hy'L₁
    have hyy' : y = y' := by
      apply (isPLHomeomorphOn_embedComplex K₁ ι₁ (glueFst E E)
        (fun _ _ _ _ => rfl)).bijOn.injOn hyK₁ hy'K₁
      rw [hyx, simplicialMap_eqOn_of_faces_subset K₁ L₁
        (SimplicialComplex.geometricLink_le K₁ {v}) ι₁ hy'L₁, hy'x]
    have hyL₁ : y ∈ L₁.space := hyy' ▸ hy'L₁
    have hyLA : y ∈ LA.space := by
      rw [← fullSubcomplex_space_inter_geometricLink K₁ A hA₁ hfull hvA]
      exact ⟨hyA, hyL₁⟩
    refine ⟨y, hyLA, ?_⟩
    rw [← hyx]
    exact (simplicialMap_eqOn_of_faces_subset K₁ L₁
      (SimplicialComplex.geometricLink_le K₁ {v}) ι₁ hyL₁).symm
  · rintro ⟨y, hyLA, rfl⟩
    have hyA : y ∈ A.space :=
      space_mono_of_faces_subset (SimplicialComplex.geometricLink_le A {v}) hyLA
    have hyL₁ : y ∈ L₁.space := space_mono_of_faces_subset hLA₁ hyLA
    have hyL₂ : y ∈ L₂.space := space_mono_of_faces_subset hLA₂ hyLA
    constructor
    · exact hlink₁.isPLHomeomorphOn.bijOn.mapsTo hyL₁
    · rw [← simplicialMap_eqOn_of_faces_subset K₁ L₁
          (SimplicialComplex.geometricLink_le K₁ {v}) ι₁ hyL₁,
        simplicialMap_glueEmbed_id_eq K₁ K₂ A hA₁ hA₂ hyA,
        simplicialMap_eqOn_of_faces_subset K₂ L₂
          (SimplicialComplex.geometricLink_le K₂ {v}) ι₂ hyL₂]
      change simplicialMap L₂ ι₂ y ∈
        (SimplicialComplex.geometricLink G₂ {ι₁ v}).space
      rw [← hz]
      exact hlink₂.isPLHomeomorphOn.bijOn.mapsTo hyL₂

open Classical in
theorem geometricLink_full_of_full
    (K A : Geometry.SimplicialComplex ℝ E)
    (hfull : ∀ s ∈ K.faces, (∀ w ∈ s, {w} ∈ A.faces) → s ∈ A.faces)
    {v : E} (hvA : {v} ∈ A.faces) :
    ∀ s ∈ (SimplicialComplex.geometricLink K {v}).faces,
      (∀ w ∈ s, {w} ∈ (SimplicialComplex.geometricLink A {v}).faces) →
        s ∈ (SimplicialComplex.geometricLink A {v}).faces := by
  classical
  intro s hs hvertices
  rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
  refine ⟨hs.1, hs.2.1, hfull (insert v s) hs.2.2 ?_⟩
  intro w hw
  rcases Finset.mem_insert.mp hw with rfl | hw
  · exact hvA
  · exact SimplicialComplex.geometricLink_le A {v} (hvertices w hw)

open Classical in
theorem simplicialMap_geometricLink_glueEmbed_id_eq
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hA₁ : A.faces ⊆ K₁.faces) (hA₂ : A.faces ⊆ K₂.faces)
    {v : E} {x : E} (hx : x ∈ (SimplicialComplex.geometricLink A {v}).space) :
    simplicialMap (SimplicialComplex.geometricLink K₁ {v}) (glueEmbed₁ A id) x =
      simplicialMap (SimplicialComplex.geometricLink K₂ {v}) (glueEmbed₂ A id) x := by
  classical
  have hxA : x ∈ A.space :=
    space_mono_of_faces_subset (SimplicialComplex.geometricLink_le A {v}) hx
  have hLA₁ : (SimplicialComplex.geometricLink A {v}).faces ⊆
      (SimplicialComplex.geometricLink K₁ {v}).faces := by
    intro s hs
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₁ hs.2.2⟩
  have hLA₂ : (SimplicialComplex.geometricLink A {v}).faces ⊆
      (SimplicialComplex.geometricLink K₂ {v}).faces := by
    intro s hs
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₂ hs.2.2⟩
  have hxL₁ : x ∈ (SimplicialComplex.geometricLink K₁ {v}).space :=
    space_mono_of_faces_subset hLA₁ hx
  have hxL₂ : x ∈ (SimplicialComplex.geometricLink K₂ {v}).space :=
    space_mono_of_faces_subset hLA₂ hx
  rw [← simplicialMap_eqOn_of_faces_subset K₁
      (SimplicialComplex.geometricLink K₁ {v})
      (SimplicialComplex.geometricLink_le K₁ {v}) (glueEmbed₁ A id) hxL₁,
    simplicialMap_glueEmbed_id_eq K₁ K₂ A hA₁ hA₂ hxA,
    simplicialMap_eqOn_of_faces_subset K₂
      (SimplicialComplex.geometricLink K₂ {v})
      (SimplicialComplex.geometricLink_le K₂ {v}) (glueEmbed₂ A id) hxL₂]

open Classical in
theorem isPLSphere_geometricLink_gluedComplex_of_isPLBall
    [FiniteDimensional ℝ E]
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    [Finite K₁.faces] [Finite K₂.faces]
    (hA₁ : A.faces ⊆ K₁.faces) (hA₂ : A.faces ⊆ K₂.faces)
    (hfull : ∀ s ∈ K₁.faces, (∀ w ∈ s, {w} ∈ A.faces) → s ∈ A.faces)
    {v : E} (hvA : {v} ∈ A.faces) {n : ℕ}
    (hK₁ : IsPLBall (n + 1) (SimplicialComplex.geometricLink K₁ {v}).space)
    (hK₂ : IsPLBall (n + 1) (SimplicialComplex.geometricLink K₂ {v}).space)
    (hboundary₁ : SimplicialComplex.geometricLink A {v} =
      boundaryComplex (n + 1) (SimplicialComplex.geometricLink K₁ {v}))
    (hboundary₂ : SimplicialComplex.geometricLink A {v} =
      boundaryComplex (n + 1) (SimplicialComplex.geometricLink K₂ {v})) :
    IsPLSphere (n + 1)
      (SimplicialComplex.geometricLink
        (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull)
        {glueEmbed₁ A id v}).space := by
  classical
  let L₁ := SimplicialComplex.geometricLink K₁ {v}
  let L₂ := SimplicialComplex.geometricLink K₂ {v}
  let LA := SimplicialComplex.geometricLink A {v}
  let G₁ := glued₁ K₁ A id
  let G₂ := glued₂ K₂ A id
  let z := glueEmbed₁ A id v
  let g₁ := simplicialMap L₁ (glueEmbed₁ A id)
  let g₂ := simplicialMap L₂ (glueEmbed₂ A id)
  let Y₁ := (SimplicialComplex.geometricLink G₁ {z}).space
  let Y₂ := (SimplicialComplex.geometricLink G₂ {z}).space
  have hvK₁ : {v} ∈ K₁.faces := hA₁ hvA
  have hvK₂ : {v} ∈ K₂.faces := hA₂ hvA
  have hz : glueEmbed₂ A id v = z := by
    simp only [z, glueEmbed₁, glueEmbed₂, ite_eq_left hvA, id_eq]
  have hLA₁ : LA.faces ⊆ L₁.faces := by
    intro s hs
    change s ∈ (SimplicialComplex.geometricLink A {v}).faces at hs
    change s ∈ (SimplicialComplex.geometricLink K₁ {v}).faces
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₁ hs.2.2⟩
  have hLA₂ : LA.faces ⊆ L₂.faces := by
    intro s hs
    change s ∈ (SimplicialComplex.geometricLink A {v}).faces at hs
    change s ∈ (SimplicialComplex.geometricLink K₂ {v}).faces
    rw [SimplicialComplex.mem_geometricLink_singleton] at hs ⊢
    exact ⟨hs.1, hs.2.1, hA₂ hs.2.2⟩
  have hfullL₁ : ∀ s ∈ L₁.faces, (∀ w ∈ s, {w} ∈ LA.faces) → s ∈ LA.faces :=
    geometricLink_full_of_full K₁ A hfull hvA
  let hAfinite : Finite A.faces := ((Set.toFinite K₁.faces).subset hA₁).to_subtype
  let hL₁finite : Finite L₁.faces :=
    ((Set.toFinite K₁.faces).subset (SimplicialComplex.geometricLink_le K₁ {v})).to_subtype
  let hL₂finite : Finite L₂.faces :=
    ((Set.toFinite K₂.faces).subset (SimplicialComplex.geometricLink_le K₂ {v})).to_subtype
  let hLAfinite : Finite LA.faces :=
    ((Set.toFinite A.faces).subset (SimplicialComplex.geometricLink_le A {v})).to_subtype
  let hG₁finite : Finite G₁.faces := (glued₁_faces_finite K₁ A id).to_subtype
  let hG₂finite : Finite G₂.faces := (glued₂_faces_finite K₂ A id).to_subtype
  let hY₁finite : Finite (SimplicialComplex.geometricLink G₁ {z}).faces :=
    ((Set.toFinite G₁.faces).subset
      (SimplicialComplex.geometricLink_le G₁ {z})).to_subtype
  let hY₂finite : Finite
      (SimplicialComplex.geometricLink G₂ {glueEmbed₂ A id v}).faces :=
    ((Set.toFinite G₂.faces).subset
      (SimplicialComplex.geometricLink_le G₂ {glueEmbed₂ A id v})).to_subtype
  have hsphere : IsPLSphere (n + 1)
      (gluedComplex L₁ L₂ (isGlueIso_id LA) hLA₂ hfullL₁).space :=
    isPLSphere_gluedComplex_of_isPLBall L₁ L₂ LA hK₁ hK₂ hboundary₁ hboundary₂ hfullL₁
  have hlink₁ := (isGlueIso_glued₁_id K₁ A).geometricLink hvK₁
  have hlink₂ := (isGlueIso_glued₂_id K₂ A).geometricLink hvK₂
  have hg₁ : IsPLHomeomorphOn g₁ L₁.space Y₁ := hlink₁.isPLHomeomorphOn
  have hg₂ : IsPLHomeomorphOn g₂ L₂.space Y₂ := by
    simpa only [g₂, L₂, G₂, Y₂, hz] using hlink₂.isPLHomeomorphOn
  have hcompat : ∀ x ∈ LA.space, g₂ (simplicialMap LA id x) = g₁ x := by
    intro x hx
    rw [simplicialMap_id_eq_of_mem LA hx]
    exact (simplicialMap_geometricLink_glueEmbed_id_eq K₁ K₂ A hA₁ hA₂ hx).symm
  have hoverlap : Y₁ ∩ Y₂ = g₁ '' LA.space := by
    exact geometricLink_glued₁_space_inter_glued₂_space K₁ K₂ A hA₁ hA₂ hfull hvA
  have hmap := isPLHomeomorphOn_gluedMap_of_full L₁ L₂ LA LA id id
    (isGlueIso_id LA) hLA₁ hLA₂ hfullL₁ g₁ g₂ Y₁ Y₂ hg₁ hg₂ hcompat hoverlap
  have hmap' : IsPLHomeomorphOn (gluedMap L₁ LA id g₁ g₂)
      (gluedComplex L₁ L₂ (isGlueIso_id LA) hLA₂ hfullL₁).space
      (SimplicialComplex.geometricLink
        (gluedComplex K₁ K₂ (isGlueIso_id A) hA₂ hfull) {z}).space := by
    rw [geometricLink_gluedComplex_space K₁ K₂ A hA₂ hfull z]
    exact hmap
  exact hsphere.of_isPLHomeomorphOn hmap'

open Classical in
theorem exists_eq_glueEmbed₁_of_singleton_mem
    (K A : Geometry.SimplicialComplex ℝ E) {z : E × E × ℝ}
    (hz : {z} ∈ (glued₁ K A id).faces) :
    ∃ v, {v} ∈ K.faces ∧ z = glueEmbed₁ A id v := by
  classical
  obtain ⟨s, hs, hzs⟩ := (mem_glued₁_faces_iff K A id).mp hz
  have hzimage : z ∈ s.image (glueEmbed₁ A id) := by
    rw [← hzs]
    exact Finset.mem_singleton_self z
  obtain ⟨v, hvs, hvz⟩ := Finset.mem_image.mp hzimage
  exact ⟨v, K.down_closed hs (Finset.singleton_subset_iff.mpr hvs)
    (Finset.singleton_nonempty v), hvz.symm⟩

open Classical in
theorem exists_eq_glueEmbed₂_of_singleton_mem
    (K A : Geometry.SimplicialComplex ℝ E) {z : E × E × ℝ}
    (hz : {z} ∈ (glued₂ K A id).faces) :
    ∃ v, {v} ∈ K.faces ∧ z = glueEmbed₂ A id v := by
  classical
  obtain ⟨s, hs, hzs⟩ := (mem_glued₂_faces_iff K A id).mp hz
  have hzimage : z ∈ s.image (glueEmbed₂ A id) := by
    rw [← hzs]
    exact Finset.mem_singleton_self z
  obtain ⟨v, hvs, hvz⟩ := Finset.mem_image.mp hzimage
  exact ⟨v, K.down_closed hs (Finset.singleton_subset_iff.mpr hvs)
    (Finset.singleton_nonempty v), hvz.symm⟩

open Classical in
theorem glueEmbed₁_not_mem_glued₂_of_not_mem
    (K₂ A : Geometry.SimplicialComplex ℝ E) {v : E}
    (hvA : {v} ∉ A.faces) : {glueEmbed₁ A id v} ∉ (glued₂ K₂ A id).faces := by
  classical
  intro hv
  have hle := glueHeight_nonpos_of_mem_glued₂_face K₂ A id hv
    (glueEmbed₁ A id v) (Finset.mem_singleton_self _)
  have hge := glueHeight_glueEmbed₁_nonneg (F := E) A id v
  have hzero : glueHeight E E (glueEmbed₁ A id v) = 0 := le_antisymm hle hge
  exact hvA ((glueHeight_glueEmbed₁_eq_zero_iff (F := E) A id v).mp hzero)

open Classical in
theorem glueEmbed₂_not_mem_glued₁_of_not_mem
    (K₁ A : Geometry.SimplicialComplex ℝ E) {v : E}
    (hvA : {v} ∉ A.faces) : {glueEmbed₂ A id v} ∉ (glued₁ K₁ A id).faces := by
  classical
  intro hv
  have hge := glueHeight_nonneg_of_mem_glued₁_face K₁ A id hv
    (glueEmbed₂ A id v) (Finset.mem_singleton_self _)
  have hle := glueHeight_glueEmbed₂_nonpos (E := E) A id v
  have hzero : glueHeight E E (glueEmbed₂ A id v) = 0 := le_antisymm hle hge
  exact hvA ((glueHeight_glueEmbed₂_eq_zero_iff (E := E) A id v).mp hzero)

theorem isGlueIso_redecide
    {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    {K : Geometry.SimplicialComplex ℝ X} {L : Geometry.SimplicialComplex ℝ Y}
    {φ : X → Y} {ψ : Y → X} {dX : DecidableEq X} {dY : DecidableEq Y}
    (h : @IsGlueIso X Y _ _ _ _ K L φ ψ dX dY)
    (dX' : DecidableEq X) (dY' : DecidableEq Y) :
    @IsGlueIso X Y _ _ _ _ K L φ ψ dX' dY' := by
  have hX : dX = dX' := Subsingleton.elim _ _
  have hY : dY = dY' := Subsingleton.elim _ _
  subst dX'
  subst dY'
  exact h

open Classical in
noncomputable def CoherentOrientation.mapGlued₁
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) :
    CoherentOrientation n
      (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id) := by
  let h := isGlueIso_redecide (isGlueIso_glued₁_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  exact o.map h

open Classical in
noncomputable def CoherentOrientation.mapGlued₂
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) :
    CoherentOrientation n
      (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id) := by
  let h := isGlueIso_redecide (isGlueIso_glued₂_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  exact o.map h

open Classical in
theorem CoherentOrientation.mapGlued₁_vertexOrder_lt_iff
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) {z w : E × E × ℝ}
    (hz : {z} ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces)
    (hw : {w} ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces) :
    @LT.lt (E × E × ℝ) (o.mapGlued₁ K A).vertexOrder.toLT z w ↔
      @LT.lt E o.vertexOrder.toLT (glueFst E E z) (glueFst E E w) := by
  let h := isGlueIso_redecide (isGlueIso_glued₁_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  change @LT.lt (E × E × ℝ)
      (o.mapVertexOrder h).toLT z w ↔ _
  exact o.mapVertexOrder_lt_iff h hz hw

open Classical in
theorem CoherentOrientation.mapGlued₂_vertexOrder_lt_iff
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) {z w : E × E × ℝ}
    (hz : {z} ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces)
    (hw : {w} ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces) :
    @LT.lt (E × E × ℝ) (o.mapGlued₂ K A).vertexOrder.toLT z w ↔
      @LT.lt E o.vertexOrder.toLT (glueSnd E E z) (glueSnd E E w) := by
  let h := isGlueIso_redecide (isGlueIso_glued₂_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  change @LT.lt (E × E × ℝ)
      (o.mapVertexOrder h).toLT z w ↔ _
  exact o.mapVertexOrder_lt_iff h hz hw

open Classical in
theorem CoherentOrientation.orientedBoundary_mapGlued₁
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) {t : Finset (E × E × ℝ)}
    (ht : t ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id).faces)
    (htcard : t.card = n) :
    orientedBoundary (o.mapGlued₁ K A).vertexOrder
        (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id) n
        (o.mapGlued₁ K A).sign t =
      orientedBoundary o.vertexOrder K n o.sign (t.image (glueFst E E)) := by
  let h := isGlueIso_redecide (isGlueIso_glued₁_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  change orientedBoundary (o.mapVertexOrder h)
      (DifferentialGeometry.Topology.PiecewiseLinear.glued₁ K A id) n
      (fun s => o.sign (s.image (glueFst E E))) t = _
  exact o.orientedBoundary_mapVertexOrder h ht htcard

open Classical in
theorem CoherentOrientation.orientedBoundary_mapGlued₂
    (K A : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    [Finite (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces]
    {n : ℕ} (o : CoherentOrientation n K) {t : Finset (E × E × ℝ)}
    (ht : t ∈ (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id).faces)
    (htcard : t.card = n) :
    orientedBoundary (o.mapGlued₂ K A).vertexOrder
        (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id) n
        (o.mapGlued₂ K A).sign t =
      orientedBoundary o.vertexOrder K n o.sign (t.image (glueSnd E E)) := by
  let h := isGlueIso_redecide (isGlueIso_glued₂_id K A)
    (Classical.decEq E) (Classical.decEq (E × E × ℝ))
  change orientedBoundary (o.mapVertexOrder h)
      (DifferentialGeometry.Topology.PiecewiseLinear.glued₂ K A id) n
      (fun s => o.sign (s.image (glueSnd E E))) t = _
  exact o.orientedBoundary_mapVertexOrder h ht htcard

open Classical in
private theorem exists_common_glued_face
    (K₁ K₂ A : Geometry.SimplicialComplex ℝ E)
    (hfull : ∀ s ∈ K₁.faces, (∀ v ∈ s, {v} ∈ A.faces) → s ∈ A.faces)
    {t : Finset (E × E × ℝ)}
    (ht₁ : t ∈ (glued₁ K₁ A id).faces) (ht₂ : t ∈ (glued₂ K₂ A id).faces)
    (htne : t.Nonempty) :
    ∃ q ∈ A.faces,
      t = q.image (glueEmbed₁ A id) ∧ t = q.image (glueEmbed₂ A id) := by
  have hzero : ∀ z ∈ t, glueHeight E E z = 0 := by
    intro z hz
    exact le_antisymm
      (glueHeight_nonpos_of_mem_glued₂_face K₂ A id ht₂ z hz)
      (glueHeight_nonneg_of_mem_glued₁_face K₁ A id ht₁ z hz)
  have hfilter : t.filter (fun z => glueHeight E E z = 0) = t :=
    Finset.filter_eq_self.mpr hzero
  obtain ⟨q, hqA, hq⟩ := exists_face_filter_glued₁ K₁ hfull ht₁ (by
    rw [hfilter]
    exact htne)
  have htq₁ : t = q.image (glueEmbed₁ A id) := hfilter.symm.trans hq
  have htq₂ : t = q.image (glueEmbed₂ A id) := by
    rw [htq₁]
    simpa only [Finset.image_id] using
      image_glueEmbed₁_eq (isGlueIso_id A) hqA
  exact ⟨q, hqA, htq₁, htq₂⟩

private theorem faceCofaces_eq_empty_of_not_mem
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {t : Finset E} (ht : t ∉ K.faces) (htne : t.Nonempty) (n : ℕ) :
    faceCofaces K t n = ∅ := by
  classical
  ext s
  constructor
  · intro hs
    obtain ⟨hsK, _, hts⟩ := (mem_faceCofaces K).mp hs
    exact False.elim (ht (K.down_closed hsK hts htne))
  · intro hs
    exact False.elim (Finset.notMem_empty s hs)

private theorem faceCofaces_eq_left_of_faces_eq_union_of_not_mem
    (D K L : Geometry.SimplicialComplex ℝ E)
    [Finite D.faces] [Finite K.faces]
    (hfaces : D.faces = K.faces ∪ L.faces) {t : Finset E}
    (htL : t ∉ L.faces) (htne : t.Nonempty) (n : ℕ) :
    faceCofaces D t n = faceCofaces K t n := by
  classical
  ext s
  rw [mem_faceCofaces, mem_faceCofaces]
  constructor
  · rintro ⟨hsD, hscard, hts⟩
    rw [hfaces] at hsD
    rcases hsD with hsK | hsL
    · exact ⟨hsK, hscard, hts⟩
    · exact False.elim (htL (L.down_closed hsL hts htne))
  · rintro ⟨hsK, hscard, hts⟩
    refine ⟨?_, hscard, hts⟩
    rw [hfaces]
    exact Or.inl hsK

private theorem faceCofaces_eq_right_of_faces_eq_union_of_not_mem
    (D K L : Geometry.SimplicialComplex ℝ E)
    [Finite D.faces] [Finite L.faces]
    (hfaces : D.faces = K.faces ∪ L.faces) {t : Finset E}
    (htK : t ∉ K.faces) (htne : t.Nonempty) (n : ℕ) :
    faceCofaces D t n = faceCofaces L t n := by
  classical
  ext s
  rw [mem_faceCofaces, mem_faceCofaces]
  constructor
  · rintro ⟨hsD, hscard, hts⟩
    rw [hfaces] at hsD
    rcases hsD with hsK | hsL
    · exact False.elim (htK (K.down_closed hsK hts htne))
    · exact ⟨hsL, hscard, hts⟩
  · rintro ⟨hsL, hscard, hts⟩
    refine ⟨?_, hscard, hts⟩
    rw [hfaces]
    exact Or.inr hsL

open Classical in
private noncomputable def orientationUnionSign
    (K : Geometry.SimplicialComplex ℝ E) (c₁ c₂ : Finset E → ℤ)
    (s : Finset E) : ℤ :=
  if s ∈ K.faces then c₁ s else -c₂ s

open Classical in
private theorem orientedBoundary_orientationUnionSign
    (D K L : Geometry.SimplicialComplex ℝ E)
    [Finite D.faces] [Finite K.faces] [Finite L.faces]
    (hfaces : D.faces = K.faces ∪ L.faces) (r : LinearOrder E)
    {n : ℕ} (c₁ c₂ : Finset E → ℤ)
    (htop : ∀ s ∈ K.faces, s ∈ L.faces → s.card = n + 1 → False)
    (t : Finset E) :
    orientedBoundary r D n (orientationUnionSign K c₁ c₂) t =
      orientedBoundary r K n c₁ t - orientedBoundary r L n c₂ t := by
  let _ : DecidableEq (Finset E) := Classical.decEq (Finset E)
  let F₁ := SimplicialComplex.facesOfCard K.toPreAbstractSimplicialComplex (n + 1)
  let F₂ := SimplicialComplex.facesOfCard L.toPreAbstractSimplicialComplex (n + 1)
  let U := F₁ ∪ F₂
  have hfacesCard :
      SimplicialComplex.facesOfCard D.toPreAbstractSimplicialComplex (n + 1) = U := by
    ext s
    simp only [SimplicialComplex.mem_facesOfCard]
    change (s ∈ D.faces ∧ s.card = n + 1) ↔ s ∈ U
    rw [hfaces]
    simp only [U, Finset.mem_union, SimplicialComplex.mem_facesOfCard, F₁, F₂]
    change (s ∈ K.faces ∪ L.faces ∧ s.card = n + 1) ↔
      (s ∈ K.faces ∧ s.card = n + 1) ∨ (s ∈ L.faces ∧ s.card = n + 1)
    rw [Set.mem_union]
    tauto
  have hdisjoint : Disjoint F₁ F₂ := by
    apply Finset.disjoint_left.mpr
    intro s hs₁ hs₂
    obtain ⟨hsK, hscard⟩ :=
      (SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs₁
    have hsL :=
      (SimplicialComplex.mem_facesOfCard L.toPreAbstractSimplicialComplex).mp hs₂
    exact htop s hsK hsL.1 hscard
  unfold orientedBoundary
  rw [hfacesCard]
  have hsum :
      (∑ s ∈ U, orientationUnionSign K c₁ c₂ s *
        Homology.simplexBoundaryCoefficient r s t) =
      (∑ s ∈ F₁, orientationUnionSign K c₁ c₂ s *
        Homology.simplexBoundaryCoefficient r s t) +
      ∑ s ∈ F₂, orientationUnionSign K c₁ c₂ s *
        Homology.simplexBoundaryCoefficient r s t :=
    show (∑ s ∈ F₁ ∪ F₂, orientationUnionSign K c₁ c₂ s *
      Homology.simplexBoundaryCoefficient r s t) = _ from Finset.sum_union hdisjoint
  rw [hsum]
  have hleft :
      (∑ s ∈ F₁, orientationUnionSign K c₁ c₂ s *
        Homology.simplexBoundaryCoefficient r s t) =
      ∑ s ∈ F₁, c₁ s * Homology.simplexBoundaryCoefficient r s t := by
    apply Finset.sum_congr rfl
    intro s hs
    have hsK :=
      (SimplicialComplex.mem_facesOfCard K.toPreAbstractSimplicialComplex).mp hs
    have hsK' : s ∈ K.faces := hsK.1
    rw [orientationUnionSign, ite_eq_left hsK']
  have hright :
      (∑ s ∈ F₂, orientationUnionSign K c₁ c₂ s *
        Homology.simplexBoundaryCoefficient r s t) =
      -(∑ s ∈ F₂, c₂ s * Homology.simplexBoundaryCoefficient r s t) := by
    calc
      _ = ∑ s ∈ F₂, -(c₂ s * Homology.simplexBoundaryCoefficient r s t) := by
        apply Finset.sum_congr rfl
        intro s hs
        have hsL :=
          (SimplicialComplex.mem_facesOfCard L.toPreAbstractSimplicialComplex).mp hs
        have hsK : s ∉ K.faces := by
          intro hsK
          exact htop s hsK hsL.1 hsL.2
        rw [orientationUnionSign, ite_eq_right hsK, neg_mul]
      _ = _ := by rw [Finset.sum_neg_distrib]
  rw [hleft, hright]
  rfl

open Classical in
private theorem orientedBoundary_eq_of_orders_agree_on_vertices
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (r₁ r₂ : LinearOrder E) {n : ℕ} (c : Finset E → ℤ)
    {t : Finset E} (htcard : t.card = n)
    (horder : ∀ v w, {v} ∈ K.faces → {w} ∈ K.faces →
      (@LT.lt E r₁.toLT v w ↔ @LT.lt E r₂.toLT v w)) :
    orientedBoundary r₁ K n c t = orientedBoundary r₂ K n c t := by
  rw [orientedBoundary_eq_sum_faceCofaces, orientedBoundary_eq_sum_faceCofaces]
  apply Finset.sum_congr rfl
  intro s hs
  obtain ⟨hsK, hscard, hts⟩ := (mem_faceCofaces K).mp hs
  congr 1
  apply simplexBoundaryCoefficient_eq_of_lt_iff r₁ r₂ hts (by omega)
  intro v hv w hw
  apply horder v w
  · exact K.down_closed hsK (Finset.singleton_subset_iff.mpr hv)
      (Finset.singleton_nonempty v)
  · exact K.down_closed hsK (Finset.singleton_subset_iff.mpr hw)
      (Finset.singleton_nonempty w)

open Classical in
private theorem not_common_top_face_double_sides
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K)
    {s : Finset (E × E × ℝ)}
    (hs₁ : s ∈ (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces)
    (hs₂ : s ∈ (glued₂ K (boundaryComplex (n + 2) K) id).faces)
    (hscard : s.card = n + 3) : False := by
  let R := DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K
  let B := boundaryComplex (n + 2) K
  have hsne : s.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨q, hqB, hsq, _⟩ := exists_common_glued_face R K B
    (boundaryComplex_full_boundaryRelSubdivision (n + 2) K) hs₁ hs₂ hsne
  have hqcard : q.card ≤ n + 2 :=
    ((hK.mem_boundaryComplex_faces_iff K).mp hqB).2.1
  rw [hsq, Finset.card_image_of_injective q (glueEmbed₁_injective B id)] at hscard
  omega

open Classical in
private theorem mapped_orientedBoundaries_eq_on_double_overlap
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K)
    (o : CoherentOrientation (n + 2) K) {t : Finset (E × E × ℝ)}
    [Finite (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces]
    [Finite (glued₂ K (boundaryComplex (n + 2) K) id).faces]
    (ht₁ : t ∈ (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces)
    (ht₂ : t ∈ (glued₂ K (boundaryComplex (n + 2) K) id).faces)
    (htcard : t.card = n + 2) :
    orientedBoundary
        ((o.boundaryRelSubdivision K hK).mapGlued₁
          (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
          (boundaryComplex (n + 2) K)).vertexOrder
        (glued₁
          (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
          (boundaryComplex (n + 2) K) id)
        (n + 2)
        ((o.boundaryRelSubdivision K hK).mapGlued₁
          (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
          (boundaryComplex (n + 2) K)).sign t =
      orientedBoundary (o.mapGlued₂ K (boundaryComplex (n + 2) K)).vertexOrder
        (glued₂ K (boundaryComplex (n + 2) K) id) (n + 2)
        (o.mapGlued₂ K (boundaryComplex (n + 2) K)).sign t := by
  let R := DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K
  let B := boundaryComplex (n + 2) K
  let oR := o.boundaryRelSubdivision K hK
  have htne : t.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨q, hqB, htq₁, htq₂⟩ := exists_common_glued_face R K B
    (boundaryComplex_full_boundaryRelSubdivision (n + 2) K) ht₁ ht₂ htne
  have hqcard : q.card = n + 2 := by
    rw [htq₁, Finset.card_image_of_injective q (glueEmbed₁_injective B id)] at htcard
    exact htcard
  have hproj₁ : t.image (glueFst E E) = q := by
    rw [htq₁, Finset.image_image]
    have hcomp : (fun v : E => glueFst E E (glueEmbed₁ B id v)) = id := by
      funext v
      rfl
    rw [show (⇑(glueFst E E) ∘ glueEmbed₁ B id) = id from hcomp,
      Finset.image_id]
  have hproj₂ : t.image (glueSnd E E) = q := by
    rw [htq₂, Finset.image_image]
    have hcomp : (fun v : E => glueSnd E E (glueEmbed₂ B id v)) = id := by
      funext v
      rfl
    rw [show (⇑(glueSnd E E) ∘ glueEmbed₂ B id) = id from hcomp,
      Finset.image_id]
  rw [oR.orientedBoundary_mapGlued₁ R B ht₁ htcard,
    o.orientedBoundary_mapGlued₂ K B ht₂ htcard, hproj₁, hproj₂]
  exact o.orientedBoundary_boundaryRelSubdivision_eq K hK hqB hqcard

open Classical in
theorem CoherentOrientation.map_orders_agree_on_double_overlap
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K)
    (o : CoherentOrientation (n + 2) K) {z w : E × E × ℝ}
    [Finite (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces]
    [Finite (glued₂ K (boundaryComplex (n + 2) K) id).faces]
    (hz₁ : {z} ∈ (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces)
    (hz₂ : {z} ∈ (glued₂ K (boundaryComplex (n + 2) K) id).faces)
    (hw₁ : {w} ∈ (glued₁
      (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
      (boundaryComplex (n + 2) K) id).faces)
    (hw₂ : {w} ∈ (glued₂ K (boundaryComplex (n + 2) K) id).faces) :
    @LT.lt (E × E × ℝ)
        ((o.boundaryRelSubdivision K hK).mapGlued₁
            (DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K)
            (boundaryComplex (n + 2) K)).vertexOrder.toLT z w ↔
      @LT.lt (E × E × ℝ)
        (o.mapGlued₂ K (boundaryComplex (n + 2) K)).vertexOrder.toLT z w := by
  let B := boundaryComplex (n + 2) K
  let R := DifferentialGeometry.Topology.PiecewiseLinear.boundaryRelSubdivision (n + 2) K
  let oR := o.boundaryRelSubdivision K hK
  obtain ⟨v, hvR, hz⟩ := exists_eq_glueEmbed₁_of_singleton_mem R B hz₁
  obtain ⟨u, huR, hw⟩ := exists_eq_glueEmbed₁_of_singleton_mem R B hw₁
  subst z
  subst w
  have hvB : {v} ∈ B.faces := by
    by_contra hvB
    exact glueEmbed₁_not_mem_glued₂_of_not_mem K B hvB hz₂
  have huB : {u} ∈ B.faces := by
    by_contra huB
    exact glueEmbed₁_not_mem_glued₂_of_not_mem K B huB hw₂
  have hvEq : glueEmbed₁ B id v = glueEmbed₂ B id v := by
    simp only [glueEmbed₁, glueEmbed₂, ite_eq_left hvB, id_eq]
  have huEq : glueEmbed₁ B id u = glueEmbed₂ B id u := by
    simp only [glueEmbed₁, glueEmbed₂, ite_eq_left huB, id_eq]
  have hleft :
      @LT.lt (E × E × ℝ)
          (oR.mapGlued₁ R B).vertexOrder.toLT
          (glueEmbed₁ B id v) (glueEmbed₁ B id u) ↔
        @LT.lt E oR.vertexOrder.toLT v u := by
    simpa only [glueFst_glueEmbed₁] using
      oR.mapGlued₁_vertexOrder_lt_iff R B hz₁ hw₁
  have hrelative : @LT.lt E oR.vertexOrder.toLT v u ↔
      @LT.lt E o.vertexOrder.toLT v u := by
    change (let _ := o.relativeVertexOrder B; v < u) ↔
      @LT.lt E o.vertexOrder.toLT v u
    exact o.relativeVertexOrder_boundary_lt_iff
      (boundaryComplex_faces_subset (n + 2) K) hvB huB
  have hright :
      @LT.lt (E × E × ℝ)
          (o.mapGlued₂ K B).vertexOrder.toLT
          (glueEmbed₂ B id v) (glueEmbed₂ B id u) ↔
        @LT.lt E o.vertexOrder.toLT v u := by
    have h := o.mapGlued₂_vertexOrder_lt_iff K B
      (hvEq ▸ hz₂) (huEq ▸ hw₂)
    rw [glueSnd_glueEmbed₂ (E := E) B id v,
      glueSnd_glueEmbed₂ (E := E) B id u] at h
    exact h
  have hright' :
      @LT.lt (E × E × ℝ)
          (o.mapGlued₂ K B).vertexOrder.toLT
          (glueEmbed₁ B id v) (glueEmbed₁ B id u) ↔
        @LT.lt E o.vertexOrder.toLT v u := by
    rw [hvEq, huEq]
    exact hright
  change @LT.lt (E × E × ℝ)
      (oR.mapGlued₁ R B).vertexOrder.toLT
      (glueEmbed₁ B id v) (glueEmbed₁ B id u) ↔
    @LT.lt (E × E × ℝ)
      (o.mapGlued₂ K B).vertexOrder.toLT
      (glueEmbed₁ B id v) (glueEmbed₁ B id u)
  exact hleft.trans (hrelative.trans hright'.symm)

open Classical in
theorem IsCombinatorialManifoldWithBoundary.isPLSphere_geometricLink_of_not_mem_boundary
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    {v : E} (hvK : {v} ∈ K.faces) (hvB : {v} ∉ (boundaryComplex (n + 1) K).faces) :
    IsPLSphere n (SimplicialComplex.geometricLink K {v}).space := by
  classical
  rcases hK v hvK with hsphere | hball
  · exact hsphere
  · exfalso
    apply hvB
    apply (hK.mem_boundaryComplex_faces_iff K).mpr
    refine ⟨hvK, by simp, ?_⟩
    simpa using hball

open Classical in
theorem isCombinatorialManifold_double_succ_succ
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K) :
    IsCombinatorialManifold (n + 2) (double (n + 2) K) := by
  classical
  let _ : DecidableEq E := Classical.decEq E
  let _ : DecidableEq ℝ := Classical.decEq ℝ
  let _ : DecidableEq (E × E × ℝ) := inferInstance
  have hdec : Classical.decEq (E × E × ℝ) =
      (inferInstance : DecidableEq (E × E × ℝ)) := Subsingleton.elim _ _
  let R := boundaryRelSubdivision (n + 2) K
  let B := boundaryComplex (n + 2) K
  let G₁ := glued₁ R B id
  let G₂ := glued₂ K B id
  let D := gluedComplex R K (isGlueIso_id B)
    (boundaryComplex_faces_subset (n + 2) K)
    (boundaryComplex_full_boundaryRelSubdivision (n + 2) K)
  let hRfinite : Finite R.faces :=
    (boundaryRelSubdivision_faces_finite (n + 2) K).to_subtype
  let hBfinite : Finite B.faces := (boundaryComplex_faces_finite (n + 2) K).to_subtype
  let hG₁finite : Finite G₁.faces := (glued₁_faces_finite R B id).to_subtype
  let hG₂finite : Finite G₂.faces := (glued₂_faces_finite K B id).to_subtype
  have hRsub : IsSubdivision R K := boundaryRelSubdivision_isSubdivision (n + 2) K
  have hR : IsCombinatorialManifoldWithBoundary (n + 2) R := hK.of_isSubdivision hRsub
  have hBR : boundaryComplex (n + 2) R = B :=
    boundaryComplex_boundaryRelSubdivision K hK
  have hBRfaces : B.faces ⊆ R.faces :=
    boundaryComplex_faces_subset_boundaryRelSubdivision (n + 2) K
  have hBKfaces : B.faces ⊆ K.faces := boundaryComplex_faces_subset (n + 2) K
  have hfull : ∀ s ∈ R.faces, (∀ w ∈ s, {w} ∈ B.faces) → s ∈ B.faces :=
    boundaryComplex_full_boundaryRelSubdivision (n + 2) K
  change IsCombinatorialManifold (Nat.succ (n + 1)) D
  simp only [IsCombinatorialManifold]
  change ∀ z, {z} ∈ D.faces → IsPLSphere (n + 1)
    ((@SimplicialComplex.geometricLink ℝ (E × E × ℝ) _ _ _ _
      (Classical.decEq (E × E × ℝ)) D {z}).space)
  rw [hdec]
  intro z hzD
  change {z} ∈ (gluedComplex R K (isGlueIso_id B) hBKfaces hfull).faces at hzD
  rw [mem_gluedComplex_faces_iff] at hzD
  rcases hzD with hz₁ | hz₂
  · obtain ⟨v, hvR, rfl⟩ := exists_eq_glueEmbed₁_of_singleton_mem R B hz₁
    by_cases hvB : {v} ∈ B.faces
    · have hvBR : {v} ∈ (boundaryComplex (n + 2) R).faces := by
        rw [hBR]
        exact hvB
      have hballR : IsPLBall (n + 1)
          (SimplicialComplex.geometricLink R {v}).space := by
        have hball := ((hR.mem_boundaryComplex_faces_iff R).mp hvBR).2.2
        simpa using hball
      have hballK : IsPLBall (n + 1)
          (SimplicialComplex.geometricLink K {v}).space := by
        have hball := ((hK.mem_boundaryComplex_faces_iff K).mp hvB).2.2
        simpa using hball
      have hboundaryR : SimplicialComplex.geometricLink B {v} =
          boundaryComplex (n + 1) (SimplicialComplex.geometricLink R {v}) := by
        rw [← hBR]
        simpa only [Nat.add_assoc, Nat.reduceAdd] using
          geometricLink_boundaryComplex (n + 1) R v
      have hboundaryK : SimplicialComplex.geometricLink B {v} =
          boundaryComplex (n + 1) (SimplicialComplex.geometricLink K {v}) := by
        simpa only [B, Nat.add_assoc, Nat.reduceAdd] using
          geometricLink_boundaryComplex (n + 1) K v
      have hsphere := isPLSphere_geometricLink_gluedComplex_of_isPLBall R K B
        hBRfaces hBKfaces hfull hvB hballR hballK hboundaryR hboundaryK
      simpa only [D] using hsphere
    · have hvnotBR : {v} ∉ (boundaryComplex (n + 2) R).faces := by
        rwa [hBR]
      have hsphereR := hR.isPLSphere_geometricLink_of_not_mem_boundary R hvR hvnotBR
      let hLRfinite : Finite (SimplicialComplex.geometricLink R {v}).faces :=
        ((Set.toFinite R.faces).subset
          (SimplicialComplex.geometricLink_le R {v})).to_subtype
      let hLG₁finite : Finite
          (SimplicialComplex.geometricLink G₁ {glueEmbed₁ B id v}).faces :=
        ((Set.toFinite G₁.faces).subset
          (SimplicialComplex.geometricLink_le G₁ {glueEmbed₁ B id v})).to_subtype
      have hsphereG₁ : IsPLSphere (n + 1)
          (SimplicialComplex.geometricLink G₁ {glueEmbed₁ B id v}).space :=
        hsphereR.of_isPLHomeomorphOn
          ((isGlueIso_glued₁_id R B).geometricLink hvR).isPLHomeomorphOn
      have hvnotG₂ : {glueEmbed₁ B id v} ∉ G₂.faces :=
        glueEmbed₁_not_mem_glued₂_of_not_mem K B hvB
      have hlinkeq : SimplicialComplex.geometricLink D {glueEmbed₁ B id v} =
          SimplicialComplex.geometricLink G₁ {glueEmbed₁ B id v} := by
        simpa only [D, G₁] using
          geometricLink_gluedComplex_eq_left_of_not_mem R K B hBKfaces hfull hvnotG₂
      rw [hlinkeq]
      exact hsphereG₁
  · obtain ⟨v, hvK, rfl⟩ := exists_eq_glueEmbed₂_of_singleton_mem K B hz₂
    by_cases hvB : {v} ∈ B.faces
    · have hvBR : {v} ∈ (boundaryComplex (n + 2) R).faces := by
        rw [hBR]
        exact hvB
      have hballR : IsPLBall (n + 1)
          (SimplicialComplex.geometricLink R {v}).space := by
        have hball := ((hR.mem_boundaryComplex_faces_iff R).mp hvBR).2.2
        simpa using hball
      have hballK : IsPLBall (n + 1)
          (SimplicialComplex.geometricLink K {v}).space := by
        have hball := ((hK.mem_boundaryComplex_faces_iff K).mp hvB).2.2
        simpa using hball
      have hboundaryR : SimplicialComplex.geometricLink B {v} =
          boundaryComplex (n + 1) (SimplicialComplex.geometricLink R {v}) := by
        rw [← hBR]
        simpa only [Nat.add_assoc, Nat.reduceAdd] using
          geometricLink_boundaryComplex (n + 1) R v
      have hboundaryK : SimplicialComplex.geometricLink B {v} =
          boundaryComplex (n + 1) (SimplicialComplex.geometricLink K {v}) := by
        simpa only [B, Nat.add_assoc, Nat.reduceAdd] using
          geometricLink_boundaryComplex (n + 1) K v
      have hsphere := isPLSphere_geometricLink_gluedComplex_of_isPLBall R K B
        hBRfaces hBKfaces hfull hvB hballR hballK hboundaryR hboundaryK
      have hz : glueEmbed₂ B id v = glueEmbed₁ B id v := by
        simp only [glueEmbed₁, glueEmbed₂, ite_eq_left hvB, id_eq]
      simpa only [D, hz] using hsphere
    · have hsphereK := hK.isPLSphere_geometricLink_of_not_mem_boundary K hvK hvB
      let hLKfinite : Finite (SimplicialComplex.geometricLink K {v}).faces :=
        ((Set.toFinite K.faces).subset
          (SimplicialComplex.geometricLink_le K {v})).to_subtype
      let hLG₂finite : Finite
          (SimplicialComplex.geometricLink G₂ {glueEmbed₂ B id v}).faces :=
        ((Set.toFinite G₂.faces).subset
          (SimplicialComplex.geometricLink_le G₂ {glueEmbed₂ B id v})).to_subtype
      have hsphereG₂ : IsPLSphere (n + 1)
          (SimplicialComplex.geometricLink G₂ {glueEmbed₂ B id v}).space :=
        hsphereK.of_isPLHomeomorphOn
          ((isGlueIso_glued₂_id K B).geometricLink hvK).isPLHomeomorphOn
      have hvnotG₁ : {glueEmbed₂ B id v} ∉ G₁.faces :=
        glueEmbed₂_not_mem_glued₁_of_not_mem R B hvB
      have hlinkeq : SimplicialComplex.geometricLink D {glueEmbed₂ B id v} =
          SimplicialComplex.geometricLink G₂ {glueEmbed₂ B id v} := by
        simpa only [D, G₂] using
          geometricLink_gluedComplex_eq_right_of_not_mem R K B hBKfaces hfull hvnotG₁
      rw [hlinkeq]
      exact hsphereG₂

open Classical in
theorem IsOrientable.double
    [FiniteDimensional ℝ E] (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (n + 2) K)
    (h : IsOrientable (n + 2) K) : IsOrientable (n + 2) (PiecewiseLinear.double (n + 2) K) := by
  classical
  obtain ⟨o⟩ := h
  let R := boundaryRelSubdivision (n + 2) K
  let B := boundaryComplex (n + 2) K
  let G₁ := glued₁ R B id
  let G₂ := glued₂ K B id
  let D := DifferentialGeometry.Topology.PiecewiseLinear.double (n + 2) K
  let hRfinite : Finite R.faces := (boundaryRelSubdivision_faces_finite (n + 2) K).to_subtype
  let hG₁finite : Finite G₁.faces := (glued₁_faces_finite R B id).to_subtype
  let hG₂finite : Finite G₂.faces := (glued₂_faces_finite K B id).to_subtype
  let hDfinite : Finite D.faces := inferInstance
  let oR := o.boundaryRelSubdivision K hK
  let oG₁ := oR.mapGlued₁ R B
  let oG₂ := o.mapGlued₂ K B
  let V₁ := complexVertexFinset G₁
  let V₂ := complexVertexFinset G₂
  let A := @Min.min (Finset (E × E × ℝ))
    (@Finset.instMin (E × E × ℝ)
      (fun z w => oG₂.vertexOrder.toDecidableEq z w)) V₁ V₂
  have hagree : ∀ z ∈ A, ∀ w ∈ A,
      (@LT.lt (E × E × ℝ) oG₁.vertexOrder.toLT z w ↔
        @LT.lt (E × E × ℝ) oG₂.vertexOrder.toLT z w) := by
    intro z hz w hw
    have hzV : z ∈ V₁ ∧ z ∈ V₂ := by
      change z ∈ @Min.min (Finset (E × E × ℝ))
        (@Finset.instMin (E × E × ℝ)
          (fun a b => oG₂.vertexOrder.toDecidableEq a b)) V₁ V₂ at hz
      exact (@Finset.mem_inter (E × E × ℝ)
        (fun a b => oG₂.vertexOrder.toDecidableEq a b)
        z V₁ V₂).mp hz
    have hwV : w ∈ V₁ ∧ w ∈ V₂ := by
      change w ∈ @Min.min (Finset (E × E × ℝ))
        (@Finset.instMin (E × E × ℝ)
          (fun a b => oG₂.vertexOrder.toDecidableEq a b)) V₁ V₂ at hw
      exact (@Finset.mem_inter (E × E × ℝ)
        (fun a b => oG₂.vertexOrder.toDecidableEq a b)
        w V₁ V₂).mp hw
    have hz₁ : {z} ∈ G₁.faces := (mem_complexVertexFinset G₁ z).mp hzV.1
    have hz₂ : {z} ∈ G₂.faces := (mem_complexVertexFinset G₂ z).mp hzV.2
    have hw₁ : {w} ∈ G₁.faces := (mem_complexVertexFinset G₁ w).mp hwV.1
    have hw₂ : {w} ∈ G₂.faces := (mem_complexVertexFinset G₂ w).mp hwV.2
    exact o.map_orders_agree_on_double_overlap K hK hz₁ hz₂ hw₁ hw₂
  let r := DifferentialGeometry.Topology.Order.orderAmalgam oG₁.vertexOrder oG₂.vertexOrder V₁ V₂ A
  have horder₁ : ∀ z w, {z} ∈ G₁.faces → {w} ∈ G₁.faces →
      (@LT.lt (E × E × ℝ) r.toLT z w ↔
        @LT.lt (E × E × ℝ) oG₁.vertexOrder.toLT z w) := by
    intro z w hz hw
    have hzV : z ∈ V₁ := (mem_complexVertexFinset G₁ z).mpr hz
    have hwV : w ∈ V₁ := (mem_complexVertexFinset G₁ w).mpr hw
    change @LT.lt (E × E × ℝ)
        (DifferentialGeometry.Topology.Order.orderAmalgam oG₁.vertexOrder oG₂.vertexOrder V₁ V₂ A).toLT z w ↔ _
    exact DifferentialGeometry.Topology.Order.orderAmalgam_lt_iff_left (V₁ := V₁) (V₂ := V₂) (A := A)
      oG₁.vertexOrder oG₂.vertexOrder hzV hwV
  have horder₂ : ∀ z w, {z} ∈ G₂.faces → {w} ∈ G₂.faces →
      (@LT.lt (E × E × ℝ) r.toLT z w ↔
        @LT.lt (E × E × ℝ) oG₂.vertexOrder.toLT z w) := by
    intro z w hz hw
    have hzV : z ∈ V₂ := (mem_complexVertexFinset G₂ z).mpr hz
    have hwV : w ∈ V₂ := (mem_complexVertexFinset G₂ w).mpr hw
    change @LT.lt (E × E × ℝ)
        (DifferentialGeometry.Topology.Order.orderAmalgam oG₁.vertexOrder oG₂.vertexOrder V₁ V₂ A).toLT z w ↔ _
    exact DifferentialGeometry.Topology.Order.orderAmalgam_lt_iff_right (V₁ := V₁) (V₂ := V₂) (A := A)
      oG₁.vertexOrder oG₂.vertexOrder (by
        intro x hx
        change x ∈ @Min.min (Finset (E × E × ℝ))
          (@Finset.instMin (E × E × ℝ)
            (fun a b => oG₂.vertexOrder.toDecidableEq a b)) V₁ V₂
        exact hx) hagree hzV hwV
  let o₁ := oG₁.withVertexOrder r horder₁
  let o₂ := oG₂.withVertexOrder r horder₂
  have hDfaces : D.faces = G₁.faces ∪ G₂.faces := rfl
  have htop : ∀ s ∈ G₁.faces, s ∈ G₂.faces → s.card = (n + 2) + 1 → False := by
    intro s hs₁ hs₂ hscard
    exact not_common_top_face_double_sides K hK hs₁ hs₂ (by omega)
  have hD : IsCombinatorialManifold (n + 2) D := by
    simpa only [D] using isCombinatorialManifold_double_succ_succ K hK
  change Nonempty (CoherentOrientation (n + 2) D)
  refine ⟨{
    vertexOrder := r
    sign := orientationUnionSign G₁ o₁.sign o₂.sign
    sign_top := ?_
    coherent := ?_ }⟩
  · intro s hsD hscard
    have hsSides : s ∈ G₁.faces ∨ s ∈ G₂.faces := by
      rw [hDfaces] at hsD
      exact hsD
    by_cases hs₁ : s ∈ G₁.faces
    · rw [orientationUnionSign, ite_eq_left hs₁]
      exact o₁.sign_top s hs₁ hscard
    · have hs₂ : s ∈ G₂.faces := hsSides.resolve_left hs₁
      rw [orientationUnionSign, ite_eq_right hs₁]
      rcases o₂.sign_top s hs₂ hscard with hsone | hsneg
      · right
        rw [hsone]
      · left
        rw [hsneg]
        norm_num
  · intro t htD htcard _
    have htne : t.Nonempty := Finset.card_pos.mp (by omega)
    have htSides : t ∈ G₁.faces ∨ t ∈ G₂.faces := by
      rw [hDfaces] at htD
      exact htD
    have hDtwo : (faceCofaces D t (n + 3)).card = 2 := by
      have htwo := hD.card_faceCofaces_eq_two D htD htcard
      simpa only [Nat.add_assoc, Nat.reduceAdd] using htwo
    rw [orientedBoundary_orientationUnionSign D G₁ G₂ hDfaces r o₁.sign o₂.sign
      htop t]
    by_cases ht₁ : t ∈ G₁.faces
    · by_cases ht₂ : t ∈ G₂.faces
      · have hleft : orientedBoundary r G₁ (n + 2) o₁.sign t =
            orientedBoundary oG₁.vertexOrder G₁ (n + 2) oG₁.sign t := by
          change orientedBoundary r G₁ (n + 2) oG₁.sign t = _
          exact orientedBoundary_eq_of_orders_agree_on_vertices G₁ r oG₁.vertexOrder
            oG₁.sign htcard horder₁
        have hright : orientedBoundary r G₂ (n + 2) o₂.sign t =
            orientedBoundary oG₂.vertexOrder G₂ (n + 2) oG₂.sign t := by
          change orientedBoundary r G₂ (n + 2) oG₂.sign t = _
          exact orientedBoundary_eq_of_orders_agree_on_vertices G₂ r oG₂.vertexOrder
            oG₂.sign htcard horder₂
        have hseam := mapped_orientedBoundaries_eq_on_double_overlap K hK o
          ht₁ ht₂ htcard
        rw [hleft, hright, hseam, sub_self]
      · have hco : faceCofaces D t (n + 3) = faceCofaces G₁ t (n + 3) :=
          faceCofaces_eq_left_of_faces_eq_union_of_not_mem D G₁ G₂ hDfaces
            ht₂ htne (n + 3)
        have hG₁two : (faceCofaces G₁ t (n + 3)).card = 2 := by
          rw [← hco]
          exact hDtwo
        have hG₁notone :
            (faceCofaces G₁ t ((n + 2) + 1)).card ≠ 1 := by
          have htwo : (faceCofaces G₁ t ((n + 2) + 1)).card = 2 := by
            simpa only [Nat.add_assoc, Nat.reduceAdd] using hG₁two
          omega
        have hco₂ : faceCofaces G₂ t ((n + 2) + 1) = ∅ :=
          faceCofaces_eq_empty_of_not_mem G₂ ht₂ htne ((n + 2) + 1)
        have hleft : orientedBoundary r G₁ (n + 2) o₁.sign t = 0 :=
          o₁.coherent t ht₁ htcard hG₁notone
        have hright : orientedBoundary r G₂ (n + 2) o₂.sign t = 0 := by
          rw [orientedBoundary_eq_sum_faceCofaces, hco₂]
          simp
        rw [hleft, hright, sub_zero]
    · have ht₂ : t ∈ G₂.faces := htSides.resolve_left ht₁
      have hco : faceCofaces D t (n + 3) = faceCofaces G₂ t (n + 3) :=
        faceCofaces_eq_right_of_faces_eq_union_of_not_mem D G₁ G₂ hDfaces
          ht₁ htne (n + 3)
      have hG₂two : (faceCofaces G₂ t (n + 3)).card = 2 := by
        rw [← hco]
        exact hDtwo
      have hG₂notone :
          (faceCofaces G₂ t ((n + 2) + 1)).card ≠ 1 := by
        have htwo : (faceCofaces G₂ t ((n + 2) + 1)).card = 2 := by
          simpa only [Nat.add_assoc, Nat.reduceAdd] using hG₂two
        omega
      have hco₁ : faceCofaces G₁ t ((n + 2) + 1) = ∅ :=
        faceCofaces_eq_empty_of_not_mem G₁ ht₁ htne ((n + 2) + 1)
      have hleft : orientedBoundary r G₁ (n + 2) o₁.sign t = 0 := by
        rw [orientedBoundary_eq_sum_faceCofaces, hco₁]
        simp
      have hright : orientedBoundary r G₂ (n + 2) o₂.sign t = 0 :=
        o₂.coherent t ht₂ htcard hG₂notone
      rw [hleft, hright, sub_self]

end

end DifferentialGeometry.Topology.PiecewiseLinear
