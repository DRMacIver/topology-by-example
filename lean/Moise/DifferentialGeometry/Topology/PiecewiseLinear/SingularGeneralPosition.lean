/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Retain the local, star and crossing lemmas and omit unused half-space constructions.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import Mathlib.Topology.SeparatedMap
public import DifferentialGeometry.Topology.PiecewiseLinear.PLHomeomorphOpen
public import DifferentialGeometry.Analysis.Convex.FiniteGeneralPosition
public import DifferentialGeometry.Topology.Maps.DoublePointSet
public import DifferentialGeometry.Topology.PiecewiseLinear.SingularGeneralPosition.Defs

public section

open Set Topology Metric

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

open Classical in
theorem affineIndependent_of_injOn_simplicialMap [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F)
    (hinj : InjOn (simplicialMap K φ) K.space) {s : Finset E} (hs : s ∈ K.faces) :
    AffineIndependent ℝ (fun v : s => φ (v : E)) := by
  rw [affineIndependent_image_iff]
  refine ⟨injOn_of_injOn_simplicialMap K φ hinj hs, ?_⟩
  obtain ⟨A, hA⟩ := exists_affineMap_eqOn_simplicialMap K φ hs
  have himage : s.image φ = s.image A := Finset.image_congr fun v hv => by
    rw [← hA (subset_convexHull ℝ _ hv)]
    exact (simplicialMap_vertex K φ
      (K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v))).symm
  rw [himage]
  apply affineIndependent_image_of_injOn_convexHull A (K.indep hs)
  intro x hx y hy hxy
  apply hinj (K.convexHull_subset_space hs hx) (K.convexHull_subset_space hs hy)
  rw [hA hx, hA hy]
  exact hxy

open Classical in
theorem simplicialImage_vertices (K : Geometry.SimplicialComplex ℝ E) (φ : E → F)
    (hind : ∀ s ∈ K.faces, AffineIndependent ℝ ((↑) : ↥(s.image φ : Set F) → F))
    (hinj : InjOn (simplicialMap K φ) K.space) :
    (simplicialImage K φ hind hinj).vertices = φ '' K.vertices := by
  ext w
  constructor
  · rintro ⟨s, hs, heq⟩
    obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hs
    have hvw : φ v = w := Finset.mem_singleton.mp (heq ▸ Finset.mem_image_of_mem φ hv)
    exact ⟨v, K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v),
      hvw⟩
  · rintro ⟨v, hv, rfl⟩
    exact ⟨{v}, hv, (Finset.image_singleton φ v).symm⟩

open Classical in
theorem simplicialMap_simplicialImage [FiniteDimensional ℝ F]
    {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F)
    (hind : ∀ s ∈ K.faces, AffineIndependent ℝ ((↑) : ↥(s.image φ : Set F) → F))
    (hinj : InjOn (simplicialMap K φ) K.space) (ψ : F → G) {x : E} (hx : x ∈ K.space) :
    simplicialMap (simplicialImage K φ hind hinj) ψ (simplicialMap K φ x) =
      simplicialMap K (ψ ∘ φ) x := by
  let L := simplicialImage K φ hind hinj
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  have hsL : s.image φ ∈ L.faces := ⟨s, hs, rfl⟩
  obtain ⟨A, hA⟩ := exists_affineMap_eqOn_simplicialMap L ψ hsL
  rw [hA (simplicialMap_mem_convexHull_image K φ hs hxs),
    simplicialMap_eq_of_mem K φ hs hxs, affineMap_apply_sum_smul_comp A φ (sum_weights hxs),
    simplicialMap_eq_of_mem K (ψ ∘ φ) hs hxs]
  apply Finset.sum_congr rfl
  intro v hv
  have hvL := L.down_closed hsL (Finset.singleton_subset_iff.mpr (Finset.mem_image_of_mem φ hv))
    (Finset.singleton_nonempty (φ v))
  rw [← hA (subset_convexHull ℝ _ (Finset.mem_image_of_mem φ hv)), simplicialMap_vertex L ψ hvL]
  rfl

open Classical in
theorem exists_injOn_simplicialMap_of_small_vertex_perturbation
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (φ₀ : E → F)
    (hinj : InjOn (simplicialMap K φ₀) K.space) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ φ : E → F, (∀ v ∈ K.vertices, dist (φ v) (φ₀ v) < δ) →
      InjOn (simplicialMap K φ) K.space := by
  have hind : ∀ s ∈ K.faces, AffineIndependent ℝ ((↑) : ↥(s.image φ₀ : Set F) → F) :=
    fun s hs => ((affineIndependent_image_iff s φ₀).mp
      (affineIndependent_of_injOn_simplicialMap K φ₀ hinj hs)).2
  let L := simplicialImage K φ₀ hind hinj
  have : Finite L.faces := (simplicialImage_faces_finite K φ₀ hind hinj).to_subtype
  have hvinj : InjOn φ₀ K.vertices := by
    intro v hv w hw hvw
    apply hinj (K.convexHull_subset_space hv (by simp)) (K.convexHull_subset_space hw (by simp))
    rw [simplicialMap_vertex K φ₀ hv, simplicialMap_vertex K φ₀ hw, hvw]
  obtain ⟨δ, hδ, hext⟩ := exists_isPLHomeomorphOn_extension_of_small_vertex_perturbation
    L isOpen_univ (subset_univ _) zero_lt_one
  refine ⟨δ, hδ, fun φ hφ => ?_⟩
  let ψ : F → F := φ ∘ Function.invFunOn φ₀ K.vertices
  have hψ : ∀ w ∈ L.vertices, dist (ψ w) w < δ := by
    intro w hw
    rw [simplicialImage_vertices] at hw
    obtain ⟨v, hv, rfl⟩ := hw
    change dist (φ (Function.invFunOn φ₀ K.vertices (φ₀ v))) (φ₀ v) < δ
    rw [hvinj.leftInvOn_invFunOn hv]
    exact hφ v hv
  obtain ⟨h, hh, _, _, hagree⟩ := hext ψ hψ
  have heq : EqOn (simplicialMap K (ψ ∘ φ₀)) (simplicialMap K φ) K.space :=
    simplicialMap_eqOn_of_eqOn_vertices K fun v hv => by
      change φ (Function.invFunOn φ₀ K.vertices (φ₀ v)) = φ v
      rw [hvinj.leftInvOn_invFunOn hv]
  have hcomp : ∀ x ∈ K.space, h (simplicialMap K φ₀ x) = simplicialMap K φ x := by
    intro x hx
    have hxL : simplicialMap K φ₀ x ∈ L.space := by
      rw [simplicialImage_space]
      exact mem_image_of_mem _ hx
    rw [hagree hxL, simplicialMap_simplicialImage K φ₀ hind hinj ψ hx, heq hx]
  intro x hx y hy hxy
  apply hinj hx hy
  apply hh.bijOn.injOn (mem_univ _) (mem_univ _)
  rw [hcomp x hx, hcomp y hy]
  exact hxy

open Classical in
omit [NormedAddCommGroup F] [NormedSpace ℝ F] in
theorem exists_isSubdivision_injOn_starComplex [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (f : E → F)
    (hf : IsLocallyInjective (K.space.domRestrict f)) :
    ∃ R : Geometry.SimplicialComplex ℝ E, IsSubdivision R K ∧ R.faces.Finite ∧
      ∀ v ∈ R.vertices, InjOn f (starComplex R v).space := by
  have : CompactSpace K.space := isCompact_iff_compactSpace.mp (isPolyhedron_space K).isCompact
  choose W hW hxW hWinj using hf
  have hcover : (univ : Set K.space) ⊆ ⋃ x : K.space, W x := by
    intro x _
    exact mem_iUnion.mpr ⟨x, hxW x⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hW hcover
  obtain ⟨R, hR, hfinite, _, hdiam⟩ := exists_isSubdivision_diam_lt K
    (fun s hs => card_le_finrank_succ_of_mem_faces K hs) hδ
  refine ⟨R, hR, hfinite, fun v hv => ?_⟩
  have hvK : v ∈ K.space := hR.space_eq ▸ R.convexHull_subset_space hv (by simp)
  obtain ⟨z, hz⟩ := hleb ⟨v, hvK⟩ (mem_univ _)
  have hsub : ∀ x ∈ (starComplex R v).space, ∃ hx : x ∈ K.space, (⟨x, hx⟩ : K.space) ∈ W z := by
    intro x hx
    rw [starComplex_space R v hv] at hx
    have hxK : x ∈ K.space := hR.space_eq ▸ closedStar_subset_space R v hx
    refine ⟨hxK, hz ?_⟩
    obtain ⟨s, ⟨hs, hvs⟩, hxs⟩ := mem_iUnion₂.mp hx
    change dist x v < δ
    exact (dist_le_diam_of_mem (s.finite_toSet.isCompact_convexHull ℝ).isBounded hxs hvs).trans_lt
      (hdiam s hs)
  intro x hx y hy hxy
  obtain ⟨hxK, hxW⟩ := hsub x hx
  obtain ⟨hyK, hyW⟩ := hsub y hy
  exact congrArg Subtype.val (hWinj z hxW hyW hxy)

open Classical in
omit [NormedAddCommGroup F] [NormedSpace ℝ F] in
theorem isLocallyInjective_of_injOn_starComplex (K : Geometry.SimplicialComplex ℝ E)
    [Finite K.faces] (f : E → F) (hf : ∀ v ∈ K.vertices, InjOn f (starComplex K v).space) :
    IsLocallyInjective (K.space.domRestrict f) := by
  intro x
  obtain ⟨v, hv, hxv⟩ := exists_vertex_mem_openStar K x.property
  refine ⟨Subtype.val ⁻¹' openStar K v, isOpen_preimage_openStar K v, hxv, ?_⟩
  intro y hy z hz hyz
  apply Subtype.ext
  apply hf v hv
  · rw [starComplex_space K v hv]
    exact openStar_subset_closedStar K hv hy
  · rw [starComplex_space K v hv]
    exact openStar_subset_closedStar K hv hz
  · exact hyz

open Classical in
theorem exists_injOn_starComplex_of_small_vertex_perturbation
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (φ₀ : E → F)
    (hinj : ∀ v ∈ K.vertices, InjOn (simplicialMap K φ₀) (starComplex K v).space) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ φ : E → F, (∀ v ∈ K.vertices, dist (φ v) (φ₀ v) < δ) →
      ∀ v ∈ K.vertices, InjOn (simplicialMap K φ) (starComplex K v).space := by
  have hvertices : K.vertices.Finite :=
    Set.Finite.preimage Finset.singleton_injective.injOn (Set.toFinite K.faces)
  have hlocal : ∀ v : K.vertices, ∃ δ : ℝ, 0 < δ ∧ ∀ φ : E → F,
      (∀ w ∈ K.vertices, dist (φ w) (φ₀ w) < δ) →
        InjOn (simplicialMap K φ) (starComplex K v).space := by
    intro v
    let S := starComplex K v
    have : Finite S.faces := (starComplex_faces_finite K v).to_subtype
    have heq₀ := simplicialMap_eqOn_of_faces_subset K S (starComplex_faces_subset K v) φ₀
    have hinjS : InjOn (simplicialMap S φ₀) S.space := by
      intro x hx y hy hxy
      apply hinj v v.property hx hy
      rw [heq₀ hx, heq₀ hy]
      exact hxy
    obtain ⟨δ, hδ, hδinj⟩ := exists_injOn_simplicialMap_of_small_vertex_perturbation S φ₀ hinjS
    refine ⟨δ, hδ, fun φ hφ => ?_⟩
    have heq := simplicialMap_eqOn_of_faces_subset K S (starComplex_faces_subset K v) φ
    intro x hx y hy hxy
    apply hδinj φ (fun w hw => hφ w hw.1) hx hy
    rw [← heq hx, ← heq hy]
    exact hxy
  choose δ hδ hδinj using hlocal
  have hmin : ∀ t : Finset K.vertices, ∃ ε : ℝ, 0 < ε ∧ ∀ v ∈ t, ε ≤ δ v := by
    intro t
    induction t using Finset.induction_on with
    | empty => exact ⟨1, zero_lt_one, fun _ hv => False.elim (Finset.notMem_empty _ hv)⟩
    | @insert v t hv ih =>
      obtain ⟨ε, hε, hbound⟩ := ih
      refine ⟨min (δ v) ε, lt_min (hδ v) hε, ?_⟩
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | hw
      · exact min_le_left _ _
      · exact (min_le_right _ _).trans (hbound w hw)
  have : Fintype K.vertices := hvertices.fintype
  obtain ⟨ε, hε, hbound⟩ := hmin Finset.univ
  refine ⟨ε, hε, fun φ hφ v hv => hδinj ⟨v, hv⟩ φ ?_⟩
  intro w hw
  exact (hφ w hw).trans_le (hbound ⟨v, hv⟩ (Finset.mem_univ _))

open Classical in
theorem exists_isSubdivision_stable_locallyInjective [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (f : E → F)
    (hf : IsPiecewiseAffineOn f K.space) (hloc : IsLocallyInjective (K.space.domRestrict f)) :
    ∃ (R : Geometry.SimplicialComplex ℝ E) (δ : ℝ), IsSubdivision R K ∧ R.faces.Finite ∧
      EqOn (simplicialMap R f) f K.space ∧ 0 < δ ∧
        ∀ φ : E → F, (∀ v ∈ R.vertices, dist (φ v) (f v) < δ) →
          (∀ v ∈ R.vertices, InjOn (simplicialMap R φ) (starComplex R v).space) ∧
            IsLocallyInjective (R.space.domRestrict (simplicialMap R φ)) := by
  obtain ⟨K₀, hK₀, hfinite₀, haff⟩ := hf.exists_isSubdivision_affineOn_faces K
  have : Finite K₀.faces := hfinite₀.to_subtype
  have hloc₀ : IsLocallyInjective (K₀.space.domRestrict f) := by rwa [hK₀.space_eq]
  obtain ⟨R, hR₀, hfinite, hstar⟩ := exists_isSubdivision_injOn_starComplex K₀ f hloc₀
  have : Finite R.faces := hfinite.to_subtype
  have hR : IsSubdivision R K := hR₀.trans hK₀
  have heq : EqOn (simplicialMap R f) f R.space := by
    apply simplicialMap_eq_of_forall_affineOn
    intro s hs
    obtain ⟨t, ht, hst⟩ := hR₀.exists_face_subset hs
    obtain ⟨A, hA⟩ := haff t ht
    exact ⟨A, hA.mono hst⟩
  have hstar' : ∀ v ∈ R.vertices, InjOn (simplicialMap R f) (starComplex R v).space := by
    intro v hv x hx y hy hxy
    apply hstar v hv hx hy
    have hsub := space_mono_of_faces_subset (starComplex_faces_subset R v)
    rw [← heq (hsub hx), ← heq (hsub hy)]
    exact hxy
  obtain ⟨δ, hδ, hinj⟩ := exists_injOn_starComplex_of_small_vertex_perturbation R f hstar'
  refine ⟨R, δ, hR, hfinite, ?_, hδ, fun φ hφ => ?_⟩
  · rwa [hR.space_eq] at heq
  · exact ⟨hinj φ hφ, isLocallyInjective_of_injOn_starComplex R _ (hinj φ hφ)⟩

open Classical in
omit [NormedAddCommGroup F] [NormedSpace ℝ F] in
theorem exists_pos_eq_of_dist_lt_of_injOn_starComplex
    [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] :
    ∃ η : ℝ, 0 < η ∧ ∀ g : E → F, (∀ v ∈ K.vertices, InjOn g (starComplex K v).space) →
      ∀ x ∈ K.space, ∀ y ∈ K.space, dist x y < η → g x = g y → x = y := by
  have : CompactSpace K.space := isCompact_iff_compactSpace.mp (isPolyhedron_space K).isCompact
  let W : K.vertices → Set K.space := fun v => Subtype.val ⁻¹' openStar K v
  have hW : ∀ v, IsOpen (W v) := fun v => isOpen_preimage_openStar K v
  have hcover : (univ : Set K.space) ⊆ ⋃ v, W v := by
    intro x _
    obtain ⟨v, hv, hxv⟩ := exists_vertex_mem_openStar K x.property
    exact mem_iUnion.mpr ⟨⟨v, hv⟩, hxv⟩
  obtain ⟨η, hη, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hW hcover
  refine ⟨η, hη, fun g hg x hx y hy hdist hxy => ?_⟩
  obtain ⟨v, hv⟩ := hleb ⟨x, hx⟩ (mem_univ _)
  have hxv : x ∈ openStar K v := hv (mem_ball_self hη)
  have hyball : (⟨y, hy⟩ : K.space) ∈ ball ⟨x, hx⟩ η := by
    change dist y x < η
    rwa [dist_comm]
  have hyv : y ∈ openStar K v := hv hyball
  apply hg v v.property
  · rw [starComplex_space K v v.property]
    exact openStar_subset_closedStar K v.property hxv
  · rw [starComplex_space K v v.property]
    exact openStar_subset_closedStar K v.property hyv
  · exact hxy

theorem isCompact_doublePointSet_of_isLocallyInjective
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {P : Set X} (hP : IsCompact P) {f : X → Y} (hf : ContinuousOn f P)
    (hloc : IsLocallyInjective (P.domRestrict f)) : IsCompact (doublePointSet f P) := by
  simpa only [doublePointSet, DoublePointSet.doublePointSet] using
    DoublePointSet.isCompact hP hf hloc

open Classical in
omit [NormedAddCommGroup F] [NormedSpace ℝ F] in
theorem disjoint_faces_of_eq_of_injOn_starComplex (K : Geometry.SimplicialComplex ℝ E)
    (f : E → F) (hinj : ∀ v ∈ K.vertices, InjOn f (starComplex K v).space)
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ K.faces) {x y : E}
    (hxs : x ∈ convexHull ℝ (s : Set E)) (hyt : y ∈ convexHull ℝ (t : Set E))
    (hxy : x ≠ y) (hfxy : f x = f y) : Disjoint s t := by
  rw [Finset.disjoint_left]
  intro v hvs hvt
  have hv := K.down_closed hs (Finset.singleton_subset_iff.mpr hvs) (Finset.singleton_nonempty v)
  apply hxy
  apply hinj v hv
  · apply (starComplex K v).convexHull_subset_space _ hxs
    exact ⟨hs, by rwa [Finset.insert_eq_of_mem hvs]⟩
  · apply (starComplex K v).convexHull_subset_space _ hyt
    exact ⟨ht, by rwa [Finset.insert_eq_of_mem hvt]⟩
  · exact hfxy

open Classical in
theorem faceStarComplex_space (K : Geometry.SimplicialComplex ℝ E) {s : Finset E} (hs : s ∈ K.faces)
    {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) : (faceStarComplex K s).space = closedStar K x := by
  ext y
  constructor
  · intro hy
    obtain ⟨t, ⟨ht, hts⟩, hyt⟩ := (faceStarComplex K s).mem_space_iff.mp hy
    refine mem_iUnion₂.mpr ⟨t ∪ s, ⟨hts, ?_⟩, ?_⟩
    · exact convexHull_mono (Finset.coe_subset.mpr Finset.subset_union_right)
        (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
    · exact convexHull_mono (Finset.coe_subset.mpr Finset.subset_union_left) hyt
  · intro hy
    obtain ⟨t, ⟨ht, hxt⟩, hyt⟩ := mem_iUnion₂.mp hy
    have hst := face_subset_of_mem_openSimplex_of_mem_convexHull K hs ht hx hxt
    exact (faceStarComplex K s).convexHull_subset_space
      ⟨ht, by rwa [Finset.union_eq_left.mpr hst]⟩ hyt

open Classical in
theorem coneComplex_starAvoiding_space (K : Geometry.SimplicialComplex ℝ E)
    {s : Finset E} (hs : s ∈ K.faces) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    (coneComplex (isConeBase_starAvoiding K hs hx)).space = closedStar K x := by
  let hcone := isConeBase_starAvoiding K hs hx
  have hxx : x ∈ closedStar K x := mem_iUnion₂.mpr
    ⟨s, ⟨hs, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx⟩, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx⟩
  ext y
  constructor
  · intro hy
    rcases (mem_coneComplex_space_iff hcone).mp hy with rfl | ⟨z, hz, r, hr, hr1, rfl⟩
    · exact hxx
    · obtain ⟨t, ⟨ht, hts, _⟩, hzt⟩ := (starAvoiding K s).mem_space_iff.mp hz
      have hxu : x ∈ convexHull ℝ ((t ∪ s : Finset E) : Set E) :=
        convexHull_mono (Finset.coe_subset.mpr Finset.subset_union_right)
          (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
      have hzu : z ∈ convexHull ℝ ((t ∪ s : Finset E) : Set E) :=
        convexHull_mono (Finset.coe_subset.mpr Finset.subset_union_left) hzt
      refine mem_iUnion₂.mpr ⟨t ∪ s, ⟨hts, hxu⟩, ?_⟩
      rw [add_smul_sub_eq_combo]
      exact (convex_convexHull ℝ _) hxu hzu (by linarith) hr.le (by ring)
  · intro hy
    by_cases hyx : y = x
    · rw [hyx]
      exact apex_mem_coneComplex_space hcone
    obtain ⟨t, ⟨ht, hxt⟩, hyt⟩ := mem_iUnion₂.mp hy
    have hst := face_subset_of_mem_openSimplex_of_mem_convexHull K hs ht hx hxt
    obtain ⟨w, hws, hyw⟩ := exists_mem_convexHull_insert_erase_of_mem_openSimplex (K.indep ht) hst
      hx hyt
    have hne : (t.erase w).Nonempty := by
      by_contra h
      rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.insert_empty, Finset.coe_singleton,
        convexHull_singleton] at hyw
      exact hyx hyw
    have hunion : t.erase w ∪ s = t := by
      apply Finset.Subset.antisymm (Finset.union_subset (Finset.erase_subset _ _) hst)
      intro z hz
      by_cases hzw : z = w
      · exact Finset.mem_union_right _ (hzw ▸ hws)
      · exact Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨hzw, hz⟩)
    have hbase : t.erase w ∈ (starAvoiding K s).faces :=
      ⟨K.down_closed ht (Finset.erase_subset _ _) hne, by rwa [hunion],
        fun h => Finset.notMem_erase w t (h hws)⟩
    exact (coneComplex hcone).convexHull_subset_space (Or.inr (Or.inr ⟨t.erase w, hbase, rfl⟩)) hyw

open Classical in
theorem IsCombinatorialManifoldWithBoundary.isPLBall_faceStarComplex [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces) :
    IsPLBall (n + 1) (faceStarComplex K s).space := by
  let x := s.centroid ℝ id
  have hx : x ∈ Analysis.Convex.openSimplex s := centroid_mem_openSimplex (K.nonempty_of_mem_faces hs)
  have hxK : x ∈ K.space := K.convexHull_subset_space hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
  obtain ⟨R, hR, hfinite, hxR⟩ := exists_isSubdivision_singleton_mem K hxK
  have : Finite R.faces := hfinite.to_subtype
  have : Finite (starAvoiding K s).faces := (starAvoiding_faces_finite K s).to_subtype
  obtain ⟨f, hf⟩ := exists_isPLHomeomorphOn_geometricLink_starAvoiding K hs hx hR hxR
  rw [faceStarComplex_space K hs hx, ← coneComplex_starAvoiding_space K hs hx]
  rcases (hK.of_isSubdivision hR) x hxR with hsphere | hball
  · exact (isConeBase_starAvoiding K hs hx).isPLBall_of_isPLSphere (hsphere.of_isPLHomeomorphOn hf)
  · exact (isConeBase_starAvoiding K hs hx).isPLBall_of_isPLBall (hball.of_isPLHomeomorphOn hf)

open Classical in
theorem geometricLink_faceStarComplex (K : Geometry.SimplicialComplex ℝ E) (s : Finset E) :
    SimplicialComplex.geometricLink (faceStarComplex K s) s = SimplicialComplex.geometricLink K s
      := by
  ext t
  rw [mem_geometricLink_faces_iff, mem_geometricLink_faces_iff]
  constructor
  · rintro ⟨hne, hdis, hface⟩
    exact ⟨hne, hdis, hface.1⟩
  · rintro ⟨hne, hdis, hface⟩
    refine ⟨hne, hdis, hface, ?_⟩
    simpa only [Finset.union_right_comm, Finset.union_self] using hface

open Classical in
theorem mem_boundaryComplex_faceStarComplex_faces_iff [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces) :
    s ∈ (boundaryComplex (n + 1) (faceStarComplex K s)).faces ↔
      s ∈ (boundaryComplex (n + 1) K).faces := by
  have : Finite (faceStarComplex K s).faces := (faceStarComplex_faces_finite K s).to_subtype
  have hS := (hK.isPLBall_faceStarComplex K hs).isCombinatorialManifoldWithBoundary
  have hsS : s ∈ (faceStarComplex K s).faces := ⟨hs, by rwa [Finset.union_self]⟩
  rw [hS.mem_boundaryComplex_faces_iff (faceStarComplex K s), hK.mem_boundaryComplex_faces_iff K,
    geometricLink_faceStarComplex]
  simp only [hsS, hs, true_and]

open Classical in
theorem mem_boundaryComplex_faceStarComplex_space_iff [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces)
    {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    x ∈ (boundaryComplex (n + 1) (faceStarComplex K s)).space ↔
      x ∈ (boundaryComplex (n + 1) K).space := by
  have hsS : s ∈ (faceStarComplex K s).faces := ⟨hs, by rwa [Finset.union_self]⟩
  have hface := mem_boundaryComplex_faceStarComplex_faces_iff K hK hs
  constructor
  · intro hxS
    have hsB : s ∈ (boundaryComplex (n + 1) (faceStarComplex K s)).faces := by
      by_contra hnot
      exact notMem_space_of_notMem_faces (boundaryComplex_faces_subset (n + 1) (faceStarComplex K
        s)) hsS hnot hx hxS
    exact (boundaryComplex (n + 1) K).convexHull_subset_space (hface.mp hsB)
      (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
  · intro hxK
    have hsB : s ∈ (boundaryComplex (n + 1) K).faces := by
      by_contra hnot
      exact notMem_space_of_notMem_faces (boundaryComplex_faces_subset (n + 1) K) hs hnot hx hxK
    exact (boundaryComplex (n + 1) (faceStarComplex K s)).convexHull_subset_space (hface.mpr hsB)
      (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)

theorem fiber_eq_pair_of_encard_le_two {X Y : Type*} (f : X → Y) (P : Set X)
    {a b : X} {y : Y} (ha : a ∈ P) (hb : b ∈ P) (hab : a ≠ b) (hfa : f a = y) (hfb : f b = y)
    (hcard : (P ∩ f ⁻¹' {y}).encard ≤ 2) : P ∩ f ⁻¹' {y} = {a, b} := by
  classical
  apply Subset.antisymm
  · intro x hx
    by_cases hxa : x = a
    · exact Or.inl hxa
    by_cases hxb : x = b
    · exact Or.inr hxb
    have hsub : ({x, a, b} : Set X) ⊆ P ∩ f ⁻¹' {y} := by
      intro z hz
      rcases hz with rfl | rfl | rfl
      · exact hx
      · exact ⟨ha, hfa⟩
      · exact ⟨hb, hfb⟩
    have h := (encard_mono hsub).trans hcard
    rw [encard_insert_of_notMem (by simp [hxa, hxb]), encard_pair hab] at h
    norm_num at h
  · rintro x (rfl | rfl)
    · exact ⟨ha, hfa⟩
    · exact ⟨hb, hfb⟩

theorem eventually_preimage_subset_of_isOpen_of_fiber_subset
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) {P U : Set X} (hP : IsCompact P) (hf : ContinuousOn f P)
    (hU : IsOpen U) {y : Y} (hsub : P ∩ f ⁻¹' {y} ⊆ U) :
    ∀ᶠ z in 𝓝 y, P ∩ f ⁻¹' {z} ⊆ U := by
  have hC : IsCompact (P ∩ Uᶜ) := hP.inter_right hU.isClosed_compl
  have hclosed : IsClosed (f '' (P ∩ Uᶜ)) := (hC.image_of_continuousOn (hf.mono
    inter_subset_left)).isClosed
  have hy : y ∉ f '' (P ∩ Uᶜ) := by
    rintro ⟨x, hx, hxy⟩
    exact hx.2 (hsub ⟨hx.1, hxy⟩)
  filter_upwards [hclosed.isOpen_compl.mem_nhds hy] with z hz
  intro x hx
  by_contra hxU
  exact hz ⟨x, ⟨hx.1, hxU⟩, hx.2⟩

theorem eventually_preimage_subset_union_of_fiber_eq_pair
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) {P A B : Set X} (hP : IsCompact P) (hf : ContinuousOn f P)
    {a b : X} {y : Y} (hfiber : P ∩ f ⁻¹' {y} = {a, b})
    (hA : A ∈ 𝓝[P] a) (hB : B ∈ 𝓝[P] b) :
    ∀ᶠ z in 𝓝 y, P ∩ f ⁻¹' {z} ⊆ A ∪ B := by
  obtain ⟨U, hU, haU, hUA⟩ := mem_nhdsWithin.mp hA
  obtain ⟨V, hV, hbV, hVB⟩ := mem_nhdsWithin.mp hB
  have hsub : P ∩ f ⁻¹' {y} ⊆ U ∪ V := by
    rw [hfiber]
    rintro x (rfl | rfl)
    · exact Or.inl haU
    · exact Or.inr hbV
  filter_upwards [eventually_preimage_subset_of_isOpen_of_fiber_subset f hP hf (hU.union hV) hsub]
    with z hz
  intro x hx
  rcases hz hx with hxU | hxV
  · exact Or.inl (hUA ⟨hxU, hx.1⟩)
  · exact Or.inr (hVB ⟨hxV, hx.1⟩)

theorem mem_doublePointSet_iff_mem_image_inter_of_injOn
    {X Y : Type*} (f : X → Y) {P A B : Set X} (hAP : A ⊆ P) (hBP : B ⊆ P)
    (hAB : Disjoint A B) (hA : InjOn f A) (hB : InjOn f B) {y : Y}
    (hcover : P ∩ f ⁻¹' {y} ⊆ A ∪ B) :
    y ∈ doublePointSet f P ↔ y ∈ f '' A ∩ f '' B := by
  constructor
  · rintro ⟨a, ha, b, hb, hab, hfa, hfb⟩
    rcases hcover ⟨ha, hfa⟩ with haA | haB
    · rcases hcover ⟨hb, hfb⟩ with hbA | hbB
      · exact False.elim (hab (hA haA hbA (hfa.trans hfb.symm)))
      · exact ⟨⟨a, haA, hfa⟩, ⟨b, hbB, hfb⟩⟩
    · rcases hcover ⟨hb, hfb⟩ with hbA | hbB
      · exact ⟨⟨b, hbA, hfb⟩, ⟨a, haB, hfa⟩⟩
      · exact False.elim (hab (hB haB hbB (hfa.trans hfb.symm)))
  · rintro ⟨⟨a, ha, hfa⟩, ⟨b, hb, hfb⟩⟩
    exact ⟨a, hAP ha, b, hBP hb, fun heq => Set.disjoint_left.mp hAB ha (heq ▸ hb), hfa, hfb⟩

open Classical in
theorem exists_isPLHomeomorphOn_geometricLink_of_eventually_eq_of_card_le_two
    [FiniteDimensional ℝ E] (G H : Geometry.SimplicialComplex ℝ E) [Finite G.faces] [Finite H.faces]
    (hcard : ∀ s ∈ G.faces, s.card ≤ 2) {x : E} (hxG : {x} ∈ G.faces) (hxH : {x} ∈ H.faces)
    (heq : ∀ᶠ y in 𝓝 x, y ∈ G.space ↔ y ∈ H.space) :
    ∃ f : E → E, IsPLHomeomorphOn f (SimplicialComplex.geometricLink G {x}).space
      (SimplicialComplex.geometricLink H {x}).space := by
  have hray : ∀ q : E, Filter.Tendsto (fun r : ℝ => x + r • (q - x)) (𝓝 0) (𝓝 x) := by
    intro q
    have hcont : Continuous (fun r : ℝ => x + r • (q - x)) := by fun_prop
    simpa only [zero_smul, add_zero] using hcont.tendsto 0
  refine exists_isPLHomeomorphOn_of_radial x (SimplicialComplex.geometricLink H {x})
    (SimplicialComplex.geometricLink G {x}) (isRadiallyInjective_geometricLink H)
    (isConeBase_geometricLink G) ?_ ?_
  · intro σ hσ
    obtain ⟨hσne, hxσ, hins⟩ := (SimplicialComplex.mem_geometricLink_singleton G x σ).mp hσ
    have hbound := hcard (insert x σ) hins
    rw [Finset.card_insert_of_notMem hxσ] at hbound
    have hpos := hσne.card_pos
    obtain ⟨q, rfl⟩ := Finset.card_eq_one.mp (show σ.card = 1 by omega)
    have hq : q ∈ (SimplicialComplex.geometricLink G {x}).space :=
      (SimplicialComplex.geometricLink G {x}).convexHull_subset_space hσ (by simp)
    have hqx : q ≠ x := ne_of_mem_of_not_mem hq (notMem_geometricLink_space G)
    have hHray : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • (q - x) ∈ H.space := by
      filter_upwards [(hray q).eventually heq, eventually_lt_nhds (show (0 : ℝ) < 1 by norm_num)]
        with r hr hr1
      exact fun hr0 => hr.mp (mem_convexHull_insert_of_mem_geometricLink_space G hq hr0.le hr1.le)
    obtain ⟨c, hc, hclink⟩ := exists_ray_mem_geometricLink_space_of_eventually H hxH
      (sub_ne_zero.mpr hqx) hHray
    obtain ⟨τ, hτ, hcτ⟩ := (SimplicialComplex.geometricLink H {x}).mem_space_iff.mp hclink
    refine ⟨τ, hτ, ?_⟩
    intro w hw
    rw [Finset.mem_singleton] at hw
    subst w
    exact ⟨c, hc, hcτ⟩
  · intro q hq
    have hqx : q ≠ x := ne_of_mem_of_not_mem hq (notMem_geometricLink_space H)
    apply exists_ray_mem_geometricLink_space_of_eventually G hxG (sub_ne_zero.mpr hqx)
    filter_upwards [(hray q).eventually heq, eventually_lt_nhds (show (0 : ℝ) < 1 by norm_num)]
      with r hr hr1
    exact fun hr0 => hr.mpr (mem_convexHull_insert_of_mem_geometricLink_space H hq hr0.le hr1.le)

open Classical in
theorem isCombinatorialManifoldWithBoundary_one_of_locally_eq [FiniteDimensional ℝ E]
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (hcard : ∀ s ∈ G.faces, s.card ≤ 2)
    (hlocal : ∀ x ∈ G.space, ∃ H : Geometry.SimplicialComplex ℝ E, H.faces.Finite ∧
      IsCombinatorialManifoldWithBoundary 1 H ∧ x ∈ H.space ∧
        ∀ᶠ y in 𝓝 x, y ∈ G.space ↔ y ∈ H.space) :
    IsCombinatorialManifoldWithBoundary 1 G := by
  intro x hx
  have hxG : x ∈ G.space := G.convexHull_subset_space hx (by simp)
  obtain ⟨H, hfinite, hHman, hxH, heq⟩ := hlocal x hxG
  have : Finite H.faces := hfinite.to_subtype
  obtain ⟨R, hR, hRfinite, hxR⟩ := exists_isSubdivision_singleton_mem H hxH
  have : Finite R.faces := hRfinite.to_subtype
  have heqR : ∀ᶠ y in 𝓝 x, y ∈ G.space ↔ y ∈ R.space := by
    simpa only [hR.space_eq] using heq
  obtain ⟨f, hf⟩ := exists_isPLHomeomorphOn_geometricLink_of_eventually_eq_of_card_le_two G R hcard
    hx hxR heqR
  rcases (hHman.of_isSubdivision hR) x hxR with hsphere | hball
  · exact Or.inl (hsphere.of_isPLHomeomorphOn hf.symm)
  · exact Or.inr (hball.of_isPLHomeomorphOn hf.symm)

theorem linearMap_simplicialMap {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) (A : F →ₗ[ℝ] G) (x : E) :
    A (simplicialMap K φ x) = simplicialMap K (A ∘ φ) x := by
  simp only [simplicialMap, map_sum, map_smul, Function.comp_apply]

theorem simplicialMap_nonneg_of_nonneg_vertices (K : Geometry.SimplicialComplex ℝ E) (φ : E → ℝ)
    (hφ : ∀ v ∈ K.vertices, 0 ≤ φ v) {x : E} (hx : x ∈ K.space) : 0 ≤ simplicialMap K φ x := by
  classical
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  rw [simplicialMap_eq_of_mem K φ hs hxs]
  apply Finset.sum_nonneg
  intro v hv
  exact mul_nonneg (weights_nonneg hxs hv)
    (hφ v (K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)))

open Classical in
theorem simplicialMap_eq_zero_iff_of_mem_openSimplex (K : Geometry.SimplicialComplex ℝ E)
    (φ : E → ℝ) {s : Finset E} (hs : s ∈ K.faces) (hφ : ∀ v ∈ s, 0 ≤ φ v)
    {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) : simplicialMap K φ x = 0 ↔ ∀ v ∈ s, φ v = 0 := by
  have hxs := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx
  have hpos := (mem_openSimplex_self_iff (K.indep hs) hxs).mp hx
  rw [simplicialMap_eq_of_mem K φ hs hxs]
  simp only [smul_eq_mul]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun v hv => mul_nonneg (hpos v hv).le (hφ v hv))]
  constructor
  · intro h v hv
    exact (mul_eq_zero.mp (h v hv)).resolve_left (hpos v hv).ne'
  · intro h v hv
    rw [h v hv, mul_zero]

theorem simplicialMap_eq_zero_iff_of_eq_zero_on_vertices (K : Geometry.SimplicialComplex ℝ E)
    (φ ψ : E → ℝ) (hφ : ∀ v ∈ K.vertices, 0 ≤ φ v) (hψ : ∀ v ∈ K.vertices, 0 ≤ ψ v)
    (heq : ∀ v ∈ K.vertices, φ v = 0 ↔ ψ v = 0) {x : E} (hx : x ∈ K.space) :
    simplicialMap K φ x = 0 ↔ simplicialMap K ψ x = 0 := by
  classical
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hx
  have hvert : ∀ v ∈ s, v ∈ K.vertices := fun v hv =>
    K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)
  rw [simplicialMap_eq_zero_iff_of_mem_openSimplex K φ hs (fun v hv => hφ v (hvert v hv)) hxs,
    simplicialMap_eq_zero_iff_of_mem_openSimplex K ψ hs (fun v hv => hψ v (hvert v hv)) hxs]
  exact forall₂_congr fun v hv => heq v (hvert v hv)

open Classical in
theorem neighbors_eq_pair_of_eventually_eq [FiniteDimensional ℝ E]
    (G H : Geometry.SimplicialComplex ℝ E) [Finite G.faces] [Finite H.faces]
    (hGcard : ∀ s ∈ G.faces, s.card ≤ 2) (hHcard : ∀ s ∈ H.faces, s.card ≤ 2)
    {x : E} (hxG : {x} ∈ G.faces) (hxH : {x} ∈ H.faces)
    (heq : ∀ᶠ y in 𝓝 x, y ∈ G.space ↔ y ∈ H.space)
    (hpair : ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ H.faces} = {a, b}) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  obtain ⟨f, hf⟩ := exists_isPLHomeomorphOn_geometricLink_of_eventually_eq_of_card_le_two G H
    hGcard hxG hxH heq
  have hH : IsPLSphere 0 (SimplicialComplex.geometricLink H {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le H hHcard x]
    exact isPLSphere_zero_iff.mpr hpair
  have hG := hH.of_isPLHomeomorphOn hf.symm
  rw [geometricLink_space_eq_neighbors_of_card_le G hGcard x] at hG
  exact isPLSphere_zero_iff.mp hG

open Classical in
theorem mem_boundaryComplex_one_space_iff [FiniteDimensional ℝ E]
    (G : Geometry.SimplicialComplex ℝ E) (hcard : ∀ s ∈ G.faces, s.card ≤ 2) {x : E} :
    x ∈ (boundaryComplex 1 G).space ↔
      {x} ∈ G.faces ∧ ∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a} := by
  constructor
  · intro hx
    obtain ⟨s, hs, hxs⟩ := (boundaryComplex 1 G).mem_space_iff.mp hx
    obtain ⟨hsG, t, ht, hst, htc, hball⟩ := hs
    have hsc : s.card = 1 := by
      have hpos := Finset.card_pos.mpr (G.nonempty_of_mem_faces hsG)
      have hle := Finset.card_le_card hst
      omega
    obtain ⟨v, rfl⟩ := Finset.card_eq_one.mp hsc
    have hxv : x = v := by
      simpa only [Finset.coe_singleton, convexHull_singleton, Set.mem_singleton_iff] using hxs
    subst x
    have hts : t = {v} := (Finset.eq_of_subset_of_card_le hst (by simpa only
      [Finset.card_singleton] using htc)).symm
    rw [hts, Finset.card_singleton, Nat.sub_self,
      geometricLink_space_eq_neighbors_of_card_le G hcard v] at hball
    exact ⟨hsG, isPLBall_zero_iff.mp hball⟩
  · rintro ⟨hxG, hsingle⟩
    have hball : IsPLBall (1 - ({x} : Finset E).card) (SimplicialComplex.geometricLink G {x}).space
      := by
      rw [Finset.card_singleton, Nat.sub_self, geometricLink_space_eq_neighbors_of_card_le G hcard
        x]
      exact isPLBall_zero_iff.mpr hsingle
    exact (boundaryComplex 1 G).subset_space
      (mem_boundaryComplex_faces_of_isPLBall 1 G hxG (by simp only [Finset.card_singleton,
        le_refl]) hball)
      (Finset.mem_singleton_self x)

open Classical in
theorem doublePointSet_comp_of_injOn {X Y Z : Type*} (f : X → Y) (g : Y → Z) (P : Set X)
    (hg : InjOn g (f '' P)) : doublePointSet (g ∘ f) P = g '' doublePointSet f P := by
  ext z
  constructor
  · rintro ⟨a, ha, b, hb, hab, haz, hbz⟩
    refine ⟨f a, ⟨a, ha, b, hb, hab, rfl, ?_⟩, haz⟩
    exact hg ⟨b, hb, rfl⟩ ⟨a, ha, rfl⟩ (hbz.trans haz.symm)
  · rintro ⟨y, ⟨a, ha, b, hb, hab, hay, hby⟩, rfl⟩
    exact ⟨a, ha, b, hb, hab, congrArg g hay, congrArg g hby⟩

open Classical in
theorem exists_triangulation_doublePointSet_comp_of_isPLHomeomorphOn {X V : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ F] [FiniteDimensional ℝ V]
    (K : Geometry.SimplicialComplex ℝ F) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary 1 K) (f : X → F) (P : Set X)
    (hspace : K.space = doublePointSet f P) {A : Set F} {B : Set V} {g : F → V}
    (hg : IsPLHomeomorphOn g A B) (hf : MapsTo f P A) :
    ∃ L : Geometry.SimplicialComplex ℝ V, L.faces.Finite ∧
      L.space = doublePointSet (g ∘ f) P ∧ IsCombinatorialManifoldWithBoundary 1 L ∧
        (boundaryComplex 1 L).space = g '' (boundaryComplex 1 K).space ∧
          IsPLHomeomorphOn g K.space L.space := by
  have hKA : K.space ⊆ A := by
    intro y hy
    obtain ⟨x, hx, z, _, _, hxy, _⟩ := hspace ▸ hy
    exact hxy ▸ hf hx
  have hrestrict := hg.restrict (isPolyhedron_space K) hKA
  obtain ⟨L, hLfinite, hLspace, hLPL⟩ :=
    exists_isPLHomeomorphOn_image K hrestrict.isPiecewiseAffineOn hrestrict.bijOn.injOn
  have : Finite L.faces := hLfinite.to_subtype
  refine ⟨L, hLfinite, ?_, hK.of_isPLHomeomorphOn hLPL,
    boundaryComplex_space_of_isPLHomeomorphOn K L hK hLPL, hLPL⟩
  rw [doublePointSet_comp_of_injOn f g P (hg.bijOn.injOn.mono (image_subset_iff.mpr hf)), ← hspace]
  exact hLspace

open Classical in
theorem HasPLCrossingAt.image_openPartialHomeomorph [FiniteDimensional ℝ E]
    {A B : Set E} {x : E} (hAB : HasPLCrossingAt A B x) (e : OpenPartialHomeomorph E E)
    (he : IsPiecewiseAffineOn e e.source) (hx : x ∈ e.source) :
    HasPLCrossingAt (e '' (e.source ∩ A)) (e '' (e.source ∩ B)) (e x) := by
  obtain ⟨U, V, h, P, Q, α, β, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hα, hβ, hzero, hlocal⟩ := hAB
  let c := hh.toOpenPartialHomeomorph hU hV
  let d := e.symm.trans c
  have hdPL : IsPiecewiseAffineOn d d.source := hh.isPiecewiseAffineOn.comp he.symm
  have hxd : e x ∈ d.source := ⟨e.map_source hx, by change e.symm (e x) ∈ U; rwa [e.left_inv hx]⟩
  have hdx : d (e x) = 0 := by
    change h (e.symm (e x)) = 0
    rwa [e.left_inv hx]
  have htend : Filter.Tendsto e.symm (𝓝 (e x)) (𝓝 x) := by
    simpa only [ContinuousAt, e.left_inv hx] using he.symm.continuousAt e.open_target (e.map_source
      hx)
  refine ⟨d.source, d.target, d, P, Q, α, β, d.open_source, d.open_target, hxd,
    isPLHomeomorphOn_openPartialHomeomorph d hdPL, hdx, hP, hQ, hI, hsup, hα, hβ, hzero, ?_⟩
  filter_upwards [htend.eventually hlocal, e.open_target.mem_nhds (e.map_source hx)] with y hy
    hyTarget
  simp only [e.image_source_inter_eq', mem_inter_iff, mem_preimage, hyTarget, true_and]
  exact hy

open Classical in
theorem HasPLBoundaryCrossingAt.image_openPartialHomeomorph [FiniteDimensional ℝ E]
    {M A B : Set E} {x : E} (hAB : HasPLBoundaryCrossingAt M A B x) (e : OpenPartialHomeomorph E E)
    (he : IsPiecewiseAffineOn e e.source) (hx : x ∈ e.source) :
    HasPLBoundaryCrossingAt (e '' (e.source ∩ M)) (e '' (e.source ∩ A)) (e '' (e.source ∩ B)) (e x)
      := by
  obtain ⟨U, V, h, P, Q, ℓ, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hinward, hlocal⟩ := hAB
  let c := hh.toOpenPartialHomeomorph hU hV
  let d := e.symm.trans c
  have hdPL : IsPiecewiseAffineOn d d.source := hh.isPiecewiseAffineOn.comp he.symm
  have hxd : e x ∈ d.source := ⟨e.map_source hx, by change e.symm (e x) ∈ U; rwa [e.left_inv hx]⟩
  have hdx : d (e x) = 0 := by
    change h (e.symm (e x)) = 0
    rwa [e.left_inv hx]
  have htend : Filter.Tendsto e.symm (𝓝 (e x)) (𝓝 x) := by
    simpa only [ContinuousAt, e.left_inv hx] using he.symm.continuousAt e.open_target (e.map_source
      hx)
  refine ⟨d.source, d.target, d, P, Q, ℓ, d.open_source, d.open_target, hxd,
    isPLHomeomorphOn_openPartialHomeomorph d hdPL, hdx, hP, hQ, hI, hsup, hinward, ?_⟩
  filter_upwards [htend.eventually hlocal, e.open_target.mem_nhds (e.map_source hx)] with y hy
    hyTarget
  simp only [e.image_source_inter_eq', mem_inter_iff, mem_preimage, hyTarget, true_and]
  exact hy

open Classical in
theorem HasPLDoubleCrossingAt.postcomp_openPartialHomeomorph [FiniteDimensional ℝ E]
    [FiniteDimensional ℝ F] {f : E → F} {P : Set E} {y : F} (hD : HasPLDoubleCrossingAt f P y)
    (e : OpenPartialHomeomorph F F) (he : IsPiecewiseAffineOn e e.source) (hf : MapsTo f P
      e.source) :
    HasPLDoubleCrossingAt (e ∘ f) P (e y) := by
  obtain ⟨a, b, A, B, ha, hb, hfa, hfb, hAP, hBP, hdis, hA, hB, hfA, hfB, hcross, hcover⟩ := hD
  have himageA : f '' A ⊆ e.source := by
    rintro z ⟨x, hx, rfl⟩
    exact hf (hAP hx)
  have himageB : f '' B ⊆ e.source := by
    rintro z ⟨x, hx, rfl⟩
    exact hf (hBP hx)
  have hye : y ∈ e.source := hfa ▸ hf (hAP ha)
  have hcross' := hcross.image_openPartialHomeomorph e he hye
  rw [inter_eq_right.mpr himageA, inter_eq_right.mpr himageB] at hcross'
  have htend : Filter.Tendsto e.symm (𝓝 (e y)) (𝓝 y) := by
    simpa only [ContinuousAt, e.left_inv hye] using he.symm.continuousAt e.open_target
      (e.map_source hye)
  refine ⟨a, b, A, B, ha, hb, congrArg e hfa, congrArg e hfb, hAP, hBP, hdis, hA, hB, ?_, ?_, ?_,
    ?_⟩
  · simpa only [image_image, Function.comp_def] using hfA.postcomp_openPartialHomeomorph e he
      himageA
  · simpa only [image_image, Function.comp_def] using hfB.postcomp_openPartialHomeomorph e he
      himageB
  · simpa only [image_image, Function.comp_def] using hcross'
  · filter_upwards [htend.eventually hcover, e.open_target.mem_nhds (e.map_source hye)] with z hz
      hzT
    rintro x ⟨hxP, hxz⟩
    apply hz
    refine ⟨hxP, ?_⟩
    change f x = e.symm z
    have heq : e (f x) = z := hxz
    exact e.injOn (hf hxP) (e.map_target hzT) (heq.trans (e.right_inv hzT).symm)

open Classical in
theorem HasPLBoundaryDoubleCrossingAt.postcomp_openPartialHomeomorph [FiniteDimensional ℝ E]
    [FiniteDimensional ℝ F] {f : E → F} {P : Set E} {M : Set F} {y : F}
    (hD : HasPLBoundaryDoubleCrossingAt f P M y) (e : OpenPartialHomeomorph F F)
    (he : IsPiecewiseAffineOn e e.source) (hf : MapsTo f P e.source) :
    HasPLBoundaryDoubleCrossingAt (e ∘ f) P (e '' (e.source ∩ M)) (e y) := by
  obtain ⟨a, b, A, B, ha, hb, hfa, hfb, hAP, hBP, hdis, hA, hB, hfA, hfB, hcross, hcover⟩ := hD
  have himageA : f '' A ⊆ e.source := by
    rintro z ⟨x, hx, rfl⟩
    exact hf (hAP hx)
  have himageB : f '' B ⊆ e.source := by
    rintro z ⟨x, hx, rfl⟩
    exact hf (hBP hx)
  have hye : y ∈ e.source := hfa ▸ hf (hAP ha)
  have hcross' := hcross.image_openPartialHomeomorph e he hye
  rw [inter_eq_right.mpr himageA, inter_eq_right.mpr himageB] at hcross'
  have htend : Filter.Tendsto e.symm (𝓝 (e y)) (𝓝 y) := by
    simpa only [ContinuousAt, e.left_inv hye] using he.symm.continuousAt e.open_target
      (e.map_source hye)
  refine ⟨a, b, A, B, ha, hb, congrArg e hfa, congrArg e hfb, hAP, hBP, hdis, hA, hB, ?_, ?_, ?_,
    ?_⟩
  · simpa only [image_image, Function.comp_def] using hfA.postcomp_openPartialHomeomorph e he
      himageA
  · simpa only [image_image, Function.comp_def] using hfB.postcomp_openPartialHomeomorph e he
      himageB
  · simpa only [image_image, Function.comp_def] using hcross'
  · filter_upwards [htend.eventually hcover, e.open_target.mem_nhds (e.map_source hye)] with z hz
      hzT
    rintro x ⟨hxP, hxz⟩
    apply hz
    refine ⟨hxP, ?_⟩
    change f x = e.symm z
    have heq : e (f x) = z := hxz
    exact e.injOn (hf hxP) (e.map_target hzT) (heq.trans (e.right_inv hzT).symm)

protected theorem HasPLBoundaryCrossingAt.congr {M A B M' A' B' : Set E} {x : E}
    (hAB : HasPLBoundaryCrossingAt M A B x) (hM : ∀ᶠ y in 𝓝 x, y ∈ M ↔ y ∈ M')
    (hA : ∀ᶠ y in 𝓝 x, y ∈ A ↔ y ∈ A') (hB : ∀ᶠ y in 𝓝 x, y ∈ B ↔ y ∈ B') :
    HasPLBoundaryCrossingAt M' A' B' x := by
  obtain ⟨U, V, h, P, Q, ℓ, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hinward, hlocal⟩ := hAB
  refine ⟨U, V, h, P, Q, ℓ, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hinward, ?_⟩
  filter_upwards [hlocal, hM, hA, hB] with y hy hyM hyA hyB
  exact ⟨hyM.symm.trans hy.1, hyA.symm.trans hy.2.1, hyB.symm.trans hy.2.2⟩

theorem HasPLBoundaryDoubleCrossingAt.congr_target {f : E → F} {P : Set E} {M M' : Set F} {y : F}
    (hD : HasPLBoundaryDoubleCrossingAt f P M y) (hM : ∀ᶠ z in 𝓝 y, z ∈ M ↔ z ∈ M') :
    HasPLBoundaryDoubleCrossingAt f P M' y := by
  obtain ⟨a, b, A, B, ha, hb, hfa, hfb, hAP, hBP, hdis, hA, hB, hfA, hfB, hcross, hcover⟩ := hD
  refine ⟨a, b, A, B, ha, hb, hfa, hfb, hAP, hBP, hdis, hA, hB, hfA, hfB, ?_, hcover⟩
  exact hcross.congr hM (Filter.Eventually.of_forall fun _ => Iff.rfl)
    (Filter.Eventually.of_forall fun _ => Iff.rfl)

end DifferentialGeometry.Topology.PiecewiseLinear
