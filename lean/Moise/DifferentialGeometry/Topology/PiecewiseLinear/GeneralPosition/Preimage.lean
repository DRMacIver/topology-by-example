/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Split general position so vertex perturbation and intersection arguments build independently.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.Fibres
public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.VertexMap

@[expose] public section

open Set Topology Metric

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem injOn_simplicialMap_convexHull {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) {s : Finset E} (hs : s ∈ K.faces)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) :
    InjOn (simplicialMap K φ) (convexHull ℝ (s : Set E)) := by
  intro x hx y hy hxy
  have hsum : ∑ v : s, weights s x v = ∑ v : s, weights s y v := by
    rw [Finset.sum_coe_sort, Finset.sum_coe_sort, sum_weights hx, sum_weights hy]
  have hsumφ : ∑ v : s, weights s x v • φ v = ∑ v : s, weights s y v • φ v := by
    rw [Finset.sum_coe_sort s (fun v => weights s x v • φ v),
      Finset.sum_coe_sort s (fun v => weights s y v • φ v)]
    rwa [simplicialMap_eq_of_mem K φ hs hx, simplicialMap_eq_of_mem K φ hs hy] at hxy
  have hweights := hφ.eq_of_sum_eq_sum hsum hsumφ
  calc x = ∑ v ∈ s, weights s x v • v := (sum_weights_smul hx).symm
    _ = ∑ v ∈ s, weights s y v • v := Finset.sum_congr rfl fun v hv => by
      rw [hweights ⟨v, hv⟩ (Finset.mem_univ _)]
    _ = y := sum_weights_smul hy

open Classical in
theorem exists_small_simplicialMap_transverse_relative [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces]
    (hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1)
    (φ₀ : E → F) (A : Set E)
    (hfixed : ∀ s ∈ K.faces, (s : Set E) ⊆ A →
      AffineIndependent ℝ (fun v : s => φ₀ v) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
          vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ φ : E → F, EqOn φ φ₀ A ∧ IsPiecewiseAffineOn (simplicialMap K φ) K.space ∧
      (∀ x ∈ K.space, dist (simplicialMap K φ x) (simplicialMap K φ₀ x) < ε) ∧
      (∀ B : Geometry.SimplicialComplex ℝ E, B.faces ⊆ K.faces → B.vertices ⊆ A →
        EqOn (simplicialMap K φ) (simplicialMap K φ₀) B.space) ∧
      ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
        InjOn (simplicialMap K φ) (convexHull ℝ (s : Set E)) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
          vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ := by
  obtain ⟨φ, hfix, hclose, hgood⟩ :=
    exists_small_vertexMap_transverse_relative K L hcard φ₀ A hfixed hε
  refine ⟨φ, hfix, isPiecewiseAffineOn_simplicialMap K φ,
    fun _ hx => dist_simplicialMap_lt_of_dist_vertices_lt K (fun v _ => hclose v) hx, ?_, ?_⟩
  · intro B hBK hBA
    exact simplicialMap_eqOn_subcomplex_of_eqOn_vertices K B hBK (hfix.mono hBA)
  · intro s hs
    exact ⟨(hgood s hs).1, injOn_simplicialMap_convexHull K φ hs (hgood s hs).1, (hgood s hs).2⟩

open Classical in
theorem exists_small_simplicialMap_transverse_on_subcomplex [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K B : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] (hBK : B.faces ⊆ K.faces)
    (hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1)
    (φ₀ : E → F)
    (hB : ∀ s ∈ B.faces, AffineIndependent ℝ (fun v : s => φ₀ v) ∧
      ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (K' : Geometry.SimplicialComplex ℝ E) (φ : E → F),
      IsSubdivision K' K ∧ K'.faces.Finite ∧ B.faces ⊆ K'.faces ∧
        IsPiecewiseAffineOn (simplicialMap K' φ) K.space ∧
        (∀ x ∈ K.space, dist (simplicialMap K' φ x) (simplicialMap K φ₀ x) < ε) ∧
        EqOn (simplicialMap K' φ) (simplicialMap K φ₀) B.space ∧
        ∀ s ∈ K'.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
          InjOn (simplicialMap K' φ) (convexHull ℝ (s : Set E)) ∧
          ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
            vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ := by
  have : Finite B.faces := ((Set.toFinite K.faces).subset hBK).to_subtype
  let hc := centroid_mem_openSimplex_of_mem_faces K
  let K' := relDerived hBK (IsSubdivision.refl B) hc
  have hK' : IsSubdivision K' K := relDerived_isSubdivision hBK (IsSubdivision.refl B) hc
  have hfinite : K'.faces.Finite := relDerived_faces_finite hBK (IsSubdivision.refl B) hc
  have : Finite K'.faces := hfinite.to_subtype
  have hB' : B.faces ⊆ K'.faces := faces_subset_relDerived hBK (IsSubdivision.refl B) hc
  have hcard' : ∀ s ∈ K'.faces, s.card ≤ Module.finrank ℝ F + 1 := by
    intro s hs
    obtain ⟨t, ht, hst⟩ := hK'.exists_face_subset hs
    exact ((K'.indep hs).card_le_card_of_subset_affineSpan
      ((subset_convexHull ℝ _).trans (hst.trans (convexHull_subset_affineSpan _)))).trans (hcard t
        ht)
  let f := simplicialMap K φ₀
  have hvertex : EqOn f φ₀ B.vertices := fun v hv => simplicialMap_vertex K φ₀ (hBK hv)
  have hfixed : ∀ s ∈ K'.faces, (s : Set E) ⊆ B.vertices →
      AffineIndependent ℝ (fun v : s => f v) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image f : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
          vectorSpan ℝ (s.image f : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ := by
    intro s hs hsub
    have hsB := mem_faces_of_mem_relDerived_of_forall_singleton_mem hBK (IsSubdivision.refl B)
      hc hs (fun v hv => hsub hv)
    have heq : (fun v : s => f v) = (fun v : s => φ₀ v) := funext fun v => hvertex (hsub v.property)
    have himage : s.image f = s.image φ₀ := Finset.image_congr (hvertex.mono hsub)
    rw [heq, himage]
    exact hB s hsB
  obtain ⟨φ, _, hpl, hclose, hfix, hgood⟩ :=
    exists_small_simplicialMap_transverse_relative K' L hcard' f B.vertices hfixed hε
  have hreinterp : EqOn (simplicialMap K' f) f K'.space := by
    apply simplicialMap_eq_of_forall_affineOn
    intro s hs
    obtain ⟨t, ht, hst⟩ := hK'.exists_face_subset hs
    obtain ⟨A, hA⟩ := exists_affineMap_eqOn_simplicialMap K φ₀ ht
    exact ⟨A, hA.mono hst⟩
  refine ⟨K', φ, hK', hfinite, hB', ?_, ?_, ?_, hgood⟩
  · rwa [hK'.space_eq] at hpl
  · intro x hx
    have hx' : x ∈ K'.space := hK'.space_eq.symm ▸ hx
    have h := hclose x hx'
    rwa [hreinterp hx'] at h
  · refine (hfix B hB' Subset.rfl).trans (hreinterp.mono ?_)
    intro x hx
    obtain ⟨s, hs, hxs⟩ := B.mem_space_iff.mp hx
    exact K'.convexHull_subset_space (hB' hs) hxs

open Classical in
theorem exists_triangulation_preimage_simplicialMap [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] (φ : E → F) :
    ∃ G : Geometry.SimplicialComplex ℝ E,
      G.faces.Finite ∧ G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space ∧
        ∀ u ∈ G.faces, ∃ s ∈ K.faces, ∃ t ∈ L.faces,
          convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩
            simplicialMap K φ ⁻¹' convexHull ℝ (t : Set F) := by
  choose A hA using fun s : K.faces => exists_affineMap_eqOn_simplicialMap K φ s.property
  let C (q : K.faces × L.faces) :=
    convexHull ℝ (q.1.val : Set E) ∩ A q.1 ⁻¹' convexHull ℝ (q.2.val : Set F)
  have hC : ∀ q, IsHPolytope (C q) := fun q =>
    (isHPolytope_convexHull_of_affineIndependent q.1.val (K.indep q.1.property)).inter_preimage
      (isHPolytope_convexHull_of_affineIndependent q.2.val (L.indep q.2.property)) (A q.1)
  obtain ⟨G, hfinite, hspace, hcover⟩ := exists_simplicialComplex_of_forall_isHPolytope C hC
  have hCeq : ∀ q, C q = convexHull ℝ (q.1.val : Set E) ∩
      simplicialMap K φ ⁻¹' convexHull ℝ (q.2.val : Set F) := by
    intro q
    ext x
    constructor <;> rintro ⟨hx, hy⟩
    · exact ⟨hx, by rwa [mem_preimage, hA q.1 hx]⟩
    · exact ⟨hx, by rwa [mem_preimage, hA q.1 hx] at hy⟩
  have hspace' : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space := by
    rw [hspace]
    ext x
    constructor
    · intro hx
      obtain ⟨q, hq⟩ := mem_iUnion.mp hx
      rw [hCeq q] at hq
      exact ⟨K.convexHull_subset_space q.1.property hq.1,
        L.convexHull_subset_space q.2.property hq.2⟩
    · rintro ⟨hx, hy⟩
      obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
      obtain ⟨t, ht, hyt⟩ := L.mem_space_iff.mp hy
      apply mem_iUnion.mpr
      refine ⟨(⟨s, hs⟩, ⟨t, ht⟩), ?_⟩
      rw [hCeq]
      exact ⟨hxs, hyt⟩
  refine ⟨G, hfinite, hspace', fun u hu => ?_⟩
  have huc := centroid_mem_openSimplex (G.nonempty_of_mem_faces hu)
  have hucG : u.centroid ℝ id ∈ G.space :=
    G.convexHull_subset_space hu (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull u huc)
  obtain ⟨q, hq⟩ := mem_iUnion.mp (hspace ▸ hucG)
  rw [hcover q] at hq
  obtain ⟨w, ⟨hw, hwC⟩, hcw⟩ := mem_iUnion₂.mp hq
  have huw := face_subset_of_mem_openSimplex_of_mem_convexHull G hu hw huc hcw
  refine ⟨q.1.val, q.1.property, q.2.val, q.2.property, ?_⟩
  rw [← hCeq q]
  exact (convexHull_mono (Finset.coe_subset.mpr huw)).trans hwC

open Classical in
theorem card_add_finrank_le_of_preimage_transverse_faces [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (φ : E → F) {s u : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hu : AffineIndependent ℝ ((↑) : u → E)) (hune : u.Nonempty)
    (hφ : AffineIndependent ℝ (fun v : s => φ v))
    (hsub : (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩
      simplicialMap K φ ⁻¹' convexHull ℝ (t : Set F))
    (htrans : vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) :
    u.card + Module.finrank ℝ F + 1 ≤ s.card + t.card := by
  obtain ⟨A, hA⟩ := exists_affineMap_eqOn_simplicialMap K φ hs
  have his : InjOn A (convexHull ℝ (s : Set E)) := by
    intro x hx y hy hxy
    apply injOn_simplicialMap_convexHull K φ hs hφ hx hy
    rw [hA hx, hA hy]
    exact hxy
  have hus : convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) :=
    convexHull_min (fun x hx => (hsub hx).1) (convex_convexHull ℝ _)
  have huA := affineIndependent_image_of_injOn_convexHull A hu (his.mono hus)
  have hiu : InjOn A (u : Set E) := his.mono (fun x hx => (hsub hx).1)
  have hφdata := (affineIndependent_image_iff s φ).mp hφ
  let P := simplexComplex (s.image φ) hφdata.2
  have hP : s.image φ ∈ P.faces := ⟨(K.nonempty_of_mem_faces hs).image φ, Finset.Subset.refl _⟩
  have hsubA : (u.image A : Set F) ⊆ (fun x : F => x + 0) ''
      convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F) := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
    have hxA : A x ∈ convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F) := by
      rw [← hA (hsub hx).1]
      exact ⟨simplicialMap_mem_convexHull_image K φ hs (hsub hx).1, (hsub hx).2⟩
    simpa only [add_zero, Set.image_id'] using hxA
  have hbound := card_add_finrank_le_of_subset_transverse_faces P L hP ht huA
    (hune.image A) 0 hsubA htrans
  rwa [Finset.card_image_of_injOn hiu, Finset.card_image_of_injOn hφdata.1] at hbound

open Classical in
theorem exists_triangulation_preimage_of_transverse_faces [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] (φ : E → F)
    (hind : ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v))
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) :
    ∃ G : Geometry.SimplicialComplex ℝ E,
      G.faces.Finite ∧ G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space ∧
        ∀ u ∈ G.faces, ∃ s ∈ K.faces, ∃ t ∈ L.faces,
          convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩
            simplicialMap K φ ⁻¹' convexHull ℝ (t : Set F) ∧
          u.card + Module.finrank ℝ F + 1 ≤ s.card + t.card := by
  obtain ⟨G, hfinite, hspace, hcarrier⟩ := exists_triangulation_preimage_simplicialMap K L φ
  refine ⟨G, hfinite, hspace, fun u hu => ?_⟩
  obtain ⟨s, hs, t, ht, hsub⟩ := hcarrier u hu
  have hune := G.nonempty_of_mem_faces hu
  obtain ⟨x, hx⟩ := hune
  have hxs := hsub (subset_convexHull ℝ _ hx)
  have hinter : (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty :=
    ⟨simplicialMap K φ x, simplicialMap_mem_convexHull_image K φ hs hxs.1, hxs.2⟩
  exact ⟨s, hs, t, ht, hsub, card_add_finrank_le_of_preimage_transverse_faces K L φ hs ht
    (G.indep hu) (G.nonempty_of_mem_faces hu) (hind s hs)
    ((subset_convexHull ℝ _).trans hsub) (htrans s hs t ht hinter)⟩

open Classical in
theorem exists_small_simplicialMap_preimage_graph_relative [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K B : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] (hBK : B.faces ⊆ K.faces)
    (hKcard : ∀ s ∈ K.faces, s.card ≤ 3) (hLcard : ∀ t ∈ L.faces, t.card ≤ 3)
    (hdim : Module.finrank ℝ F = 3) (φ₀ : E → F)
    (hB : ∀ s ∈ B.faces, AffineIndependent ℝ (fun v : s => φ₀ v) ∧
      ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (K' : Geometry.SimplicialComplex ℝ E) (φ : E → F) (G : Geometry.SimplicialComplex ℝ E),
      IsSubdivision K' K ∧ K'.faces.Finite ∧ B.faces ⊆ K'.faces ∧
        IsPiecewiseAffineOn (simplicialMap K' φ) K.space ∧
        (∀ x ∈ K.space, dist (simplicialMap K' φ x) (simplicialMap K φ₀ x) < ε) ∧
        EqOn (simplicialMap K' φ) (simplicialMap K φ₀) B.space ∧
        (∀ s ∈ K'.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
          InjOn (simplicialMap K' φ) (convexHull ℝ (s : Set E)) ∧
          ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
            vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) ∧
        G.faces.Finite ∧ G.space = K.space ∩ simplicialMap K' φ ⁻¹' L.space ∧
        (∀ u ∈ G.faces, u.card ≤ 2) ∧
        ∀ u ∈ G.faces, ∃ s ∈ K'.faces, ∃ t ∈ L.faces,
          convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩
            simplicialMap K' φ ⁻¹' convexHull ℝ (t : Set F) := by
  have hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1 := by
    intro s hs
    rw [hdim]
    exact (hKcard s hs).trans (by norm_num)
  obtain ⟨K', φ, hK', hfinite, hB', hpl, hclose, hfix, hgood⟩ :=
    exists_small_simplicialMap_transverse_on_subcomplex K B L hBK hcard φ₀ hB hε
  have : Finite K'.faces := hfinite.to_subtype
  obtain ⟨G, hGfinite, hGspace, hcarrier⟩ := exists_triangulation_preimage_of_transverse_faces
    K' L φ (fun s hs => (hgood s hs).1) (fun s hs => (hgood s hs).2.2)
  rw [hK'.space_eq] at hGspace
  refine ⟨K', φ, G, hK', hfinite, hB', hpl, hclose, hfix, hgood, hGfinite, hGspace, ?_, ?_⟩
  · intro u hu
    obtain ⟨s, hs, t, ht, _, hbound⟩ := hcarrier u hu
    obtain ⟨v, hv, hsv⟩ := hK'.exists_face_subset hs
    have hsbound := ((K'.indep hs).card_le_card_of_subset_affineSpan
      ((subset_convexHull ℝ _).trans (hsv.trans (convexHull_subset_affineSpan _)))).trans (hKcard v
        hv)
    have htbound := hLcard t ht
    omega
  · intro u hu
    obtain ⟨s, hs, t, ht, hsub, _⟩ := hcarrier u hu
    exact ⟨s, hs, t, ht, hsub⟩

open Classical in
theorem image_openSimplex_simplicialMap {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) {s : Finset E} (hs : s ∈ K.faces)
    (hφ : InjOn φ (s : Set E)) :
    simplicialMap K φ '' Analysis.Convex.openSimplex s = Analysis.Convex.openSimplex (s.image φ) := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    have hxs := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx
    apply (mem_openSimplex_image_iff hφ).mpr
    exact ⟨weights s x, (mem_openSimplex_self_iff (K.indep hs) hxs).mp hx,
      sum_weights hxs, (simplicialMap_eq_of_mem K φ hs hxs).symm⟩
  · intro y hy
    obtain ⟨w, hwpos, hwsum, hwy⟩ := (mem_openSimplex_image_iff hφ).mp hy
    let x := ∑ v ∈ s, w v • v
    have hx : x ∈ Analysis.Convex.openSimplex s := ⟨w, hwpos, hwsum, rfl⟩
    have hxs := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx
    refine ⟨x, hx, ?_⟩
    rw [simplicialMap_eq_of_mem K φ hs hxs, ← hwy]
    exact Finset.sum_congr rfl fun v hv => by
      rw [weights_eq (K.indep hs) hxs hwsum rfl v hv]

open Classical in
theorem exists_affineMap_leftInverse_simplicialMap {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) {s : Finset E} (hs : s ∈ K.faces)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) :
    ∃ B : F →ᵃ[ℝ] E, ∀ x ∈ convexHull ℝ (s : Set E), B (simplicialMap K φ x) = x := by
  have hφdata := (affineIndependent_image_iff s φ).mp hφ
  obtain ⟨B, hB⟩ := exists_affineMap_eqOn hφdata.2 (Function.invFunOn φ (s : Set E))
  have hBφ : ∀ v ∈ s, B (φ v) = v := by
    intro v hv
    rw [hB (φ v) (Finset.mem_image_of_mem φ hv)]
    exact hφdata.1.leftInvOn_invFunOn hv
  refine ⟨B, fun x hx => ?_⟩
  rw [simplicialMap_eq_of_mem K φ hs hx, affineMap_apply_sum_smul_comp B φ (sum_weights hx)]
  calc ∑ v ∈ s, weights s x v • B (φ v) = ∑ v ∈ s, weights s x v • v :=
      Finset.sum_congr rfl fun v hv => by rw [hBφ v hv]
    _ = x := sum_weights_smul hx

open Classical in
theorem exists_ray_preimage_openSimplex {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) {s : Finset E} (hs : s ∈ K.faces)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x : E}
    (hx : x ∈ convexHull ℝ (s : Set E)) {d : F} (hd : d ≠ 0)
    (hray : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → simplicialMap K φ x + r • d ∈ Analysis.Convex.openSimplex (s.image φ)) :
    ∃ e : E, e ≠ 0 ∧ ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • e ∈ Analysis.Convex.openSimplex s ∧ simplicialMap K φ (x + r • e) = simplicialMap K φ x + r • d := by
  obtain ⟨B, hB⟩ := exists_affineMap_leftInverse_simplicialMap K φ hs hφ
  have hBmap : ∀ r : ℝ, B (simplicialMap K φ x + r • d) = x + r • B.linear d := by
    intro r
    rw [add_comm (simplicialMap K φ x)]
    change B ((r • d) +ᵥ simplicialMap K φ x) = x + r • B.linear d
    rw [B.map_vadd, B.linear.map_smul, hB x hx]
    exact add_comm _ _
  have hresult : ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • B.linear d ∈ Analysis.Convex.openSimplex s ∧
        simplicialMap K φ (x + r • B.linear d) = simplicialMap K φ x + r • d := by
    filter_upwards [hray] with r hr hpos
    have hy := hr hpos
    rw [← image_openSimplex_simplicialMap K φ hs ((affineIndependent_image_iff s φ).mp hφ).1] at hy
    obtain ⟨z, hz, hfz⟩ := hy
    have hz' : z = x + r • B.linear d := by
      rw [← hB z (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hz), hfz, hBmap]
    rw [← hz']
    exact ⟨hz, hfz⟩
  refine ⟨B.linear d, ?_, hresult⟩
  intro he
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hresult
  have hr : ε / 2 ∈ ball (0 : ℝ) ε := by
    rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
    linarith
  have h := (hball hr (half_pos hε)).2
  rw [he, smul_zero, add_zero] at h
  have hzero := congrArg (fun z => z - simplicialMap K φ x) h
  simp only [sub_self, add_sub_cancel_left] at hzero
  exact (smul_ne_zero (half_pos hε).ne' hd) hzero.symm

open Classical in
theorem existsUnique_neighbor_mem_preimage_transverse_coface {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (φ : E → F)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x w : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hw : w ∉ s) (hws : insert w s ∈ K.faces)
    (hφ : AffineIndependent ℝ (fun v : (insert w s : Finset E) => φ v))
    (htrans : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    ∃! y, y ≠ x ∧ {x, y} ∈ G.faces ∧ y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
  have hφdata := (affineIndependent_image_iff (insert w s) φ).mp hφ
  have hφs : InjOn φ (s : Set E) := hφdata.1.mono (fun _ hv => Finset.mem_insert_of_mem hv)
  have hφw : φ w ∉ s.image φ := by
    rintro h
    obtain ⟨v, hv, heq⟩ := Finset.mem_image.mp h
    have hvw := hφdata.1 (Finset.mem_insert_of_mem hv) (Finset.mem_insert_self w s) heq
    exact hw (hvw ▸ hv)
  have hφind : AffineIndependent ℝ ((↑) : ↥(insert (φ w) (s.image φ) : Finset F) → F) := by
    rw [← Finset.image_insert]
    exact hφdata.2
  have hwspan := notMem_affineSpan_of_affineIndependent_insert hφw hφind
  have hxφ : simplicialMap K φ x ∈ Analysis.Convex.openSimplex (s.image φ) := by
    rw [← image_openSimplex_simplicialMap K φ hs hφs]
    exact ⟨x, hx, rfl⟩
  have hxt0 : simplicialMap K φ x + 0 ∈ Analysis.Convex.openSimplex t := by simpa only [add_zero] using hxt
  obtain ⟨d, hd, hray⟩ := exists_ray_into_transverse_face hxφ hxt0 hwspan htrans.sup_eq_top
  have hxws : x ∈ convexHull ℝ ((insert w s : Finset E) : Set E) :=
    convexHull_mono (fun _ hv => Finset.mem_insert_of_mem hv) (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
  obtain ⟨e, he, hraye⟩ := exists_ray_preimage_openSimplex K φ hws hφ hxws hd (by
    filter_upwards [hray] with r hr hpos
    simpa only [Finset.image_insert] using (hr hpos).1)
  have hcoface : ∀ u ∈ K.faces, insert w s ⊆ u → u.card ≤ (insert w s).card := by
    intro u hu hsub
    rw [Finset.card_insert_of_notMem hw]
    exact hsbound u hu ((Finset.subset_insert w s).trans hsub)
  have hrayG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • e ∈ G.space ∧ x + r • e ∈ Analysis.Convex.openSimplex (insert w s) := by
    filter_upwards [hray, hraye] with r hr hre hpos
    refine ⟨?_, (hre hpos).1⟩
    rw [hspace]
    refine ⟨K.convexHull_subset_space hws (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ (hre hpos).1), ?_⟩
    change simplicialMap K φ (x + r • e) ∈ L.space
    rw [(hre hpos).2]
    apply L.convexHull_subset_space ht
    apply DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t
    simpa only [add_zero] using (hr hpos).2
  have hcarrierK : ∀ u ∈ G.faces, ∃ v ∈ K.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) := by
    intro u hu
    obtain ⟨v, hv, z, _, hsub⟩ := hcarrier u hu
    exact ⟨v, hv, fun q hq => (hsub hq).1⟩
  obtain ⟨y, hyx, hyface, hyws⟩ := exists_neighbor_mem_convexHull_of_eventually K G hcard
    hcarrierK hws hcoface hxG he hrayG
  have hdir : ∀ q, {x, q} ∈ G.faces →
      simplicialMap K φ q - simplicialMap K φ x ∈ vectorSpan ℝ (t : Set F) := by
    intro q hq
    obtain ⟨u, _, v, hv, hsub⟩ := hcarrier _ hq
    have hxv : simplicialMap K φ x ∈ convexHull ℝ (v : Set F) :=
      (hsub (subset_convexHull ℝ _ (by simp))).2
    have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxv
    have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
    have hqv : simplicialMap K φ q ∈ convexHull ℝ (v : Set F) :=
      (hsub (subset_convexHull ℝ _ (by simp))).2
    rw [hvt] at hqv
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hqv)
      (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
  obtain ⟨B, hB⟩ := exists_affineMap_leftInverse_simplicialMap K φ hws hφ
  have hBdir : ∀ q ∈ convexHull ℝ ((insert w s : Finset E) : Set E),
      B.linear (simplicialMap K φ q - simplicialMap K φ x) = q - x := by
    intro q hq
    change B.linear (simplicialMap K φ q -ᵥ simplicialMap K φ x) = q - x
    rw [B.linear_apply_vsub, hB q hq, hB x hxws, vsub_eq_sub]
  have hinj := injOn_simplicialMap_convexHull K φ hws hφ
  have hmem : ∀ q ∈ convexHull ℝ ((insert w s : Finset E) : Set E),
      simplicialMap K φ q ∈ convexHull ℝ ((insert (φ w) (s.image φ) : Finset F) : Set F) := by
    intro q hq
    rw [← Finset.image_insert]
    exact simplicialMap_mem_convexHull_image K φ hws hq
  refine ⟨y, ⟨hyx, hyface, hyws⟩, ?_⟩
  rintro z ⟨hzx, hzface, hzws⟩
  obtain ⟨c, hc, hcy⟩ := exists_pos_smul_sub_eq_of_mem_transverse_cone
    (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxφ) (hmem z hzws) (hmem y hyws)
    (fun h => hzx (hinj hzws hxws h)) (fun h => hyx (hinj hyws hxws h))
    (vectorSpan ℝ (t : Set F)) (hdir z hzface) (hdir y hyface) htrans.disjoint
  have heq := congrArg B.linear hcy
  rw [map_smul, hBdir z hzws, hBdir y hyws] at heq
  have hylink : y ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hyx, hyface⟩
  have hzlink : z ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hzx, hzface⟩
  apply isRadiallyInjective_geometricLink G y hylink z hzlink c hc
  calc z = x + (z - x) := by abel
    _ = x + c • (y - x) := by rw [heq]

open Classical in
theorem existsUnique_preimage_transverse_coface_of_neighbor {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) (φ : E → F)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x y : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t)
    (hyx : y ≠ x) (hyface : {x, y} ∈ G.faces)
    (htrans : Disjoint (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    ∃! w, w ∉ s ∧ insert w s ∈ K.faces ∧
      y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
  obtain ⟨u, hu, v, hv, hsub⟩ := hcarrier _ hyface
  have hxuv := hsub (subset_convexHull ℝ _ (show x ∈ (({x, y} : Finset E) : Set E) by simp))
  have hyuv := hsub (subset_convexHull ℝ _ (show y ∈ (({x, y} : Finset E) : Set E) by simp))
  have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxuv.2
  have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
  have hyt : simplicialMap K φ y ∈ convexHull ℝ (t : Set F) := hvt ▸ hyuv.2
  have hyV : simplicialMap K φ y - simplicialMap K φ x ∈ vectorSpan ℝ (t : Set F) := by
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hyt)
      (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
  have hynot : y ∉ convexHull ℝ (s : Set E) := by
    intro hys
    have hxs := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx
    have hyS : simplicialMap K φ y - simplicialMap K φ x ∈ vectorSpan ℝ (s.image φ : Set F) := by
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ (simplicialMap_mem_convexHull_image K φ hs hys))
        (convexHull_subset_affineSpan _ (simplicialMap_mem_convexHull_image K φ hs hxs))
    exact hyx (injOn_simplicialMap_convexHull K φ hs hφ hys hxs
      (sub_eq_zero.mp (Submodule.disjoint_def.mp htrans _ hyS hyV)))
  have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxuv.1
  have hlt : s.card < u.card := Finset.card_lt_card
    (Finset.ssubset_iff_subset_ne.mpr ⟨hsu, fun h => hynot (h.symm ▸ hyuv.1)⟩)
  have hbound := hsbound u hu hsu
  have hcard : s.card + 1 = u.card := by omega
  obtain ⟨w, hw, hwu⟩ := Finset.exists_eq_insert_iff.mpr ⟨hsu, hcard⟩
  have hws : insert w s ∈ K.faces := hwu.symm ▸ hu
  have hyw : y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := hwu.symm ▸ hyuv.1
  refine ⟨w, ⟨hw, hws, hyw⟩, ?_⟩
  rintro z ⟨_, hzs, hyz⟩
  by_contra hzw
  have hinter : (insert z s ∩ insert w s : Finset E) = s := by
    ext q
    simp only [Finset.mem_inter, Finset.mem_insert]
    constructor
    · rintro ⟨rfl | hqs, hqw | hqs⟩
      · exact (hzw hqw).elim
      · exact hqs
      · exact hqs
      · exact hqs
    · exact fun hqs => ⟨Or.inr hqs, Or.inr hqs⟩
  have hys := K.inter_subset_convexHull hzs hws ⟨hyz, hyw⟩
  rw [← Finset.coe_inter, hinter] at hys
  exact hynot hys

open Classical in
theorem exists_bijOn_cofaces_preimage_neighbors {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (φ : E → F)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hind : ∀ u ∈ K.faces, s ⊆ u → AffineIndependent ℝ (fun v : u => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    ∃ f : E → E, BijOn f {w | w ∉ s ∧ insert w s ∈ K.faces} {y | y ≠ x ∧ {x, y} ∈ G.faces} ∧
      ∀ w, w ∉ s → insert w s ∈ K.faces → f w ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
  have hforward := fun w hw hws => existsUnique_neighbor_mem_preimage_transverse_coface K L G φ
    hcard hspace hcarrier hs ht hsbound htmax hx hxt hxG hw hws
    (hind _ hws (Finset.subset_insert w s)) htrans
  have hreverse := fun y hyx hyface => existsUnique_preimage_transverse_coface_of_neighbor K L G φ
    hcarrier hs ht hsbound htmax (hind s hs (Finset.Subset.refl s)) hx hxt
    (y := y) hyx hyface htrans.disjoint
  let W := {w | w ∉ s ∧ insert w s ∈ K.faces}
  choose q hq huniq using fun w : W => hforward w.val w.property.1 w.property.2
  let f : E → E := fun w => if hw : w ∈ W then q ⟨w, hw⟩ else x
  have hf : ∀ w ∈ W, f w ≠ x ∧ {x, f w} ∈ G.faces ∧
      f w ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
    intro w hw
    simpa only [f, dite_eq_left hw] using hq ⟨w, hw⟩
  refine ⟨f, ⟨?_, ?_, ?_⟩, fun w hw hws => (hf w ⟨hw, hws⟩).2.2⟩
  · intro w hw
    exact ⟨(hf w hw).1, (hf w hw).2.1⟩
  · intro a ha b hb hab
    obtain ⟨w, _, hwuniq⟩ := hreverse (f a) (hf a ha).1 (hf a ha).2.1
    have haw := hwuniq a ⟨ha.1, ha.2, (hf a ha).2.2⟩
    have hbw := hwuniq b ⟨hb.1, hb.2, hab.symm ▸ (hf b hb).2.2⟩
    exact haw.trans hbw.symm
  · intro y hy
    obtain ⟨w, hw, _⟩ := hreverse y hy.1 hy.2
    have hwW : w ∈ W := ⟨hw.1, hw.2.1⟩
    refine ⟨w, hwW, ?_⟩
    rw [show f w = q ⟨w, hwW⟩ by simp only [f, dite_eq_left hwW]]
    exact (huniq ⟨w, hwW⟩ y ⟨hy.1, hy.2, hw.2.2⟩).symm

open Classical in
theorem neighbors_singleton_or_pair_of_preimage_transverse_codimension_one [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] (φ : E → F) {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (hscard : s.card = n + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hind : ∀ u ∈ K.faces, s ⊆ u → AffineIndependent ℝ (fun v : u => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    (∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
      ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  obtain ⟨f, hf, _⟩ := exists_bijOn_cofaces_preimage_neighbors K L G φ hcard hspace hcarrier
    hs ht hsbound htmax hind hx hxt hxG htrans
  have himage := hf.image_eq
  rcases hK.codimension_one_cofaces K hs hscard with ⟨a, ha⟩ | ⟨a, b, hab, habset⟩
  · rw [ha, Set.image_singleton] at himage
    exact Or.inl ⟨f a, himage.symm⟩
  · have hac : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by rw [habset]; exact Set.mem_insert a _
    have hbc : b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by
      rw [habset]
      exact Or.inr rfl
    have hneq : f a ≠ f b := fun h => hab (hf.injOn hac hbc h)
    rw [habset, Set.image_pair] at himage
    exact Or.inr ⟨f a, f b, hneq, himage.symm⟩

open Classical in
theorem neighbors_eq_pair_of_preimage_transverse_codimension_one [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] (φ : E → F) {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (hscard : s.card = n + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hind : ∀ u ∈ K.faces, s ⊆ u → AffineIndependent ℝ (fun v : u => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hxint : x ∉ (boundaryComplex (n + 1) K).space)
    (htrans : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  have hlink := hK.isPLSphere_or_isPLBall_geometricLink K hs hscard le_rfl
  rw [Nat.sub_self] at hlink
  have hlinkSphere : IsPLSphere 0 (SimplicialComplex.geometricLink K s).space := by
    rcases hlink with hS | hB
    · exact hS
    · apply False.elim
      apply hxint
      have hsB : s ∈ (boundaryComplex (n + 1) K).faces :=
        mem_boundaryComplex_faces_of_isPLBall (n + 1) K hs (by omega)
          (by simpa only [hscard, Nat.sub_self] using hB)
      exact (boundaryComplex (n + 1) K).convexHull_subset_space hsB (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull
        s hx)
  rw [geometricLink_space_eq_coface_vertices_of_card_le K s hsbound] at hlinkSphere
  obtain ⟨a, b, hab, habset⟩ := isPLSphere_zero_iff.mp hlinkSphere
  obtain ⟨f, hf, _⟩ := exists_bijOn_cofaces_preimage_neighbors K L G φ hcard hspace hcarrier
    hs ht hsbound htmax hind hx hxt hxG htrans
  have hac : a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by rw [habset]; exact Set.mem_insert a _
  have hbc : b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces} := by rw [habset]; exact Or.inr rfl
  have hneq : f a ≠ f b := fun h => hab (hf.injOn hac hbc h)
  have himage := hf.image_eq
  rw [habset, Set.image_pair] at himage
  exact ⟨f a, f b, hneq, himage.symm⟩

open Classical in
theorem neighbors_singleton_of_preimage_transverse_boundary_face [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] (φ : E → F) {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (hscard : s.card = n + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hind : ∀ u ∈ K.faces, s ⊆ u → AffineIndependent ℝ (fun v : u => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hxB : x ∈ (boundaryComplex (n + 1) K).space)
    (htrans : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))) :
    ∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a} := by
  have hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  have hsB : s ∈ (boundaryComplex (n + 1) K).faces := by
    by_contra hnot
    exact notMem_space_of_notMem_faces (boundaryComplex_faces_subset (n + 1) K) hs hnot hx hxB
  have hlink := ((hK.mem_boundaryComplex_faces_iff K).mp hsB).2.2
  rw [hscard, Nat.sub_self, geometricLink_space_eq_coface_vertices_of_card_le K s hsbound] at hlink
  obtain ⟨a, ha⟩ := isPLBall_zero_iff.mp hlink
  obtain ⟨f, hf, _⟩ := exists_bijOn_cofaces_preimage_neighbors K L G φ hcard hspace hcarrier
    hs ht hsbound htmax hind hx hxt hxG htrans
  have himage := hf.image_eq
  rw [ha, Set.image_singleton] at himage
  exact ⟨f a, himage.symm⟩

open Classical in
theorem preimage_openSimplex_of_affine_leftInverse {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (φ : E → F) {s : Finset E} (hs : s ∈ K.faces)
    (hφ : InjOn φ (s : Set E)) (B : F →ᵃ[ℝ] E)
    (hB : ∀ x ∈ convexHull ℝ (s : Set E), B (simplicialMap K φ x) = x)
    {y : F} (hy : y ∈ Analysis.Convex.openSimplex (s.image φ)) :
    B y ∈ Analysis.Convex.openSimplex s ∧ simplicialMap K φ (B y) = y := by
  rw [← image_openSimplex_simplicialMap K φ hs hφ] at hy
  obtain ⟨x, hx, rfl⟩ := hy
  rw [hB x (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)]
  exact ⟨hx, rfl⟩

open Classical in
theorem neighbors_eq_pair_of_preimage_finrank_inter_eq_one {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (φ : E → F)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hdim : Module.finrank ℝ
      (vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F) : Submodule ℝ F) = 1) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  let V : Submodule ℝ F := vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F)
  obtain ⟨b⟩ := (finrank_eq_one_iff (K := ℝ) (V := V) (Fin 1)).mp hdim
  let d : F := b 0
  have hdV : d ∈ V := (b 0).property
  have hd : d ≠ 0 := fun h => b.ne_zero 0 (Subtype.ext h)
  obtain ⟨B, hB⟩ := exists_affineMap_leftInverse_simplicialMap K φ hs hφ
  let e := B.linear d
  have hxφ : simplicialMap K φ x ∈ Analysis.Convex.openSimplex (s.image φ) := by
    rw [← image_openSimplex_simplicialMap K φ hs ((affineIndependent_image_iff s φ).mp hφ).1]
    exact ⟨x, hx, rfl⟩
  have hBmap : ∀ r : ℝ, B (simplicialMap K φ x + r • d) = x + r • e := by
    intro r
    rw [add_comm (simplicialMap K φ x)]
    change B ((r • d) +ᵥ simplicialMap K φ x) = x + r • e
    rw [B.map_vadd, B.linear.map_smul, hB x (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)]
    exact add_comm _ _
  have hmodel : ∀ᶠ r : ℝ in 𝓝 0, x + r • e ∈ G.space ∧
      simplicialMap K φ (x + r • e) = simplicialMap K φ x + r • d := by
    filter_upwards [eventually_mem_openSimplex_of_mem_vectorSpan hxφ hdV.1,
      eventually_mem_openSimplex_of_mem_vectorSpan hxt hdV.2] with r hrs hrt
    have hp := preimage_openSimplex_of_affine_leftInverse K φ hs
      ((affineIndependent_image_iff s φ).mp hφ).1 B hB hrs
    rw [hBmap] at hp
    refine ⟨?_, hp.2⟩
    rw [hspace]
    refine ⟨K.convexHull_subset_space hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hp.1), ?_⟩
    change simplicialMap K φ (x + r • e) ∈ L.space
    rw [hp.2]
    exact L.convexHull_subset_space ht (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t hrt)
  have he : e ≠ 0 := by
    intro he0
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hmodel
    have hr : ε / 2 ∈ ball (0 : ℝ) ε := by
      rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
      linarith
    have h := (hball hr).2
    rw [he0, smul_zero, add_zero] at h
    have hzero := congrArg (fun z => z - simplicialMap K φ x) h
    simp only [sub_self, add_sub_cancel_left] at hzero
    exact (smul_ne_zero (half_pos hε).ne' hd) hzero.symm
  apply neighbors_eq_pair_of_direction G hcard hxG he
  · filter_upwards [hmodel] with r hr _
    exact hr.1
  · have hn : Filter.Tendsto (fun r : ℝ => -r) (𝓝 0) (𝓝 0) := by
      simpa only [neg_zero] using continuous_neg.tendsto (0 : ℝ)
    filter_upwards [hn.eventually hmodel] with r hr _
    simpa only [neg_smul, smul_neg] using hr.1
  · intro q hq
    obtain ⟨u, hu, v, hv, hsub⟩ := hcarrier _ hq
    have hxuv := hsub (subset_convexHull ℝ _ (show x ∈ (({x, q} : Finset E) : Set E) by simp))
    have hquv := hsub (subset_convexHull ℝ _ (show q ∈ (({x, q} : Finset E) : Set E) by simp))
    have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxuv.1
    have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxuv.2
    have hus : u = s := (Finset.eq_of_subset_of_card_le hsu (hsmax u hu hsu)).symm
    have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
    rw [hus, hvt] at hquv
    have hdir : simplicialMap K φ q - simplicialMap K φ x ∈ V := by
      constructor
      · change simplicialMap K φ q - simplicialMap K φ x ∈ vectorSpan ℝ (s.image φ : Set F)
        simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
          (convexHull_subset_affineSpan _ (simplicialMap_mem_convexHull_image K φ hs hquv.1))
          (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxφ))
      · change simplicialMap K φ q - simplicialMap K φ x ∈ vectorSpan ℝ (t : Set F)
        simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
          (convexHull_subset_affineSpan _ hquv.2)
          (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' (b 0) (b.ne_zero 0)).mp hdim
      ⟨simplicialMap K φ q - simplicialMap K φ x, hdir⟩
    have hc' : c • d = simplicialMap K φ q - simplicialMap K φ x := congrArg Subtype.val hc
    have h := congrArg B.linear hc'
    rw [map_smul] at h
    change c • e = B.linear (simplicialMap K φ q -ᵥ simplicialMap K φ x) at h
    rw [B.linear_apply_vsub, hB q hquv.1, hB x (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx), vsub_eq_sub] at h
    exact ⟨c, h⟩

open Classical in
theorem exists_neighbor_mem_preimage_convexHull_of_eventually {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : Geometry.SimplicialComplex ℝ F) (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces]
    (f : E → F) (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hcarrier : ∀ u ∈ G.faces, ∃ t ∈ L.faces,
      MapsTo f (convexHull ℝ (u : Set E)) (convexHull ℝ (t : Set F)))
    {s : Finset F} (hs : s ∈ L.faces)
    (hmax : ∀ u ∈ L.faces, s ⊆ u → u.card ≤ s.card) {x d : E}
    (hx : {x} ∈ G.faces) (hd : d ≠ 0)
    (hray : ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • d ∈ G.space ∧ f (x + r • d) ∈ Analysis.Convex.openSimplex s) :
    ∃ y, y ≠ x ∧ {x, y} ∈ G.faces ∧ f y ∈ convexHull ℝ (s : Set F) := by
  have hrayG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • d ∈ G.space := by
    filter_upwards [hray] with r hr
    exact fun hpos => (hr hpos).1
  obtain ⟨c, hc, hyx, hyface⟩ := exists_neighbor_on_ray_of_eventually G hcard hx hd hrayG
  obtain ⟨u, hu, hsub⟩ := hcarrier _ hyface
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hray
  let r : ℝ := min (ε / 2) (c / 2)
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrε : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hrc : r ≤ c := le_trans (min_le_right _ _) (by linarith)
  have hmem : r ∈ ball (0 : ℝ) ε := by
    simpa only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hr] using hrε
  have hqs : f (x + r • d) ∈ Analysis.Convex.openSimplex s := (hball hmem hr).2
  have hqedge : x + r • d ∈ convexHull ℝ (({x, x + c • d} : Finset E) : Set E) := by
    rw [Finset.coe_pair, convexHull_pair, segment_eq_image]
    refine ⟨r / c, ⟨div_nonneg hr.le hc.le, (div_le_one hc).mpr hrc⟩, ?_⟩
    change (1 - r / c) • x + (r / c) • (x + c • d) = x + r • d
    rw [← add_smul_sub_eq_combo, add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ hc.ne']
  have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull L hs hu hqs (hsub hqedge)
  have hueq : u = s := (Finset.eq_of_subset_of_card_le hsu (hmax u hu hsu)).symm
  refine ⟨x + c • d, hyx, hyface, ?_⟩
  rw [← hueq]
  exact hsub (subset_convexHull ℝ _ (by simp))

open Classical in
theorem existsUnique_neighbor_mem_preimage_target_coface {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (φ : E → F)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (htbound : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card + 1)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x : E} {w : F}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hw : w ∉ t) (hwt : insert w t ∈ L.faces)
    (htrans : IsCompl (vectorSpan ℝ (t : Set F)) (vectorSpan ℝ (s.image φ : Set F))) :
    ∃! y, y ≠ x ∧ {x, y} ∈ G.faces ∧
      simplicialMap K φ y ∈ convexHull ℝ ((insert w t : Finset F) : Set F) := by
  have hxφ : simplicialMap K φ x ∈ Analysis.Convex.openSimplex (s.image φ) := by
    rw [← image_openSimplex_simplicialMap K φ hs ((affineIndependent_image_iff s φ).mp hφ).1]
    exact ⟨x, hx, rfl⟩
  have hxφ0 : simplicialMap K φ x + 0 ∈ Analysis.Convex.openSimplex (s.image φ) := by
    simpa only [add_zero] using hxφ
  have hwspan := notMem_affineSpan_of_affineIndependent_insert hw (L.indep hwt)
  obtain ⟨d, hd, hray⟩ := exists_ray_into_transverse_face hxt hxφ0 hwspan htrans.sup_eq_top
  obtain ⟨e, he, hraye⟩ := exists_ray_preimage_openSimplex K φ hs hφ
    (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx) hd (by
      filter_upwards [hray] with r hr hpos
      simpa only [add_zero] using (hr hpos).2)
  have hcoface : ∀ u ∈ L.faces, insert w t ⊆ u → u.card ≤ (insert w t).card := by
    intro u hu hsub
    rw [Finset.card_insert_of_notMem hw]
    exact htbound u hu ((Finset.subset_insert w t).trans hsub)
  have hrayG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • e ∈ G.space ∧
      simplicialMap K φ (x + r • e) ∈ Analysis.Convex.openSimplex (insert w t) := by
    filter_upwards [hray, hraye] with r hr hre hpos
    have htarget : simplicialMap K φ (x + r • e) ∈ Analysis.Convex.openSimplex (insert w t) := by
      rw [(hre hpos).2]
      exact (hr hpos).1
    refine ⟨?_, htarget⟩
    rw [hspace]
    exact ⟨K.convexHull_subset_space hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s (hre hpos).1),
      L.convexHull_subset_space hwt (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ htarget)⟩
  have hcarrierL : ∀ u ∈ G.faces, ∃ v ∈ L.faces,
      MapsTo (simplicialMap K φ) (convexHull ℝ (u : Set E)) (convexHull ℝ (v : Set F)) := by
    intro u hu
    obtain ⟨v, _, z, hz, hsub⟩ := hcarrier u hu
    exact ⟨z, hz, fun q hq => (hsub hq).2⟩
  obtain ⟨y, hyx, hyface, hywt⟩ := exists_neighbor_mem_preimage_convexHull_of_eventually L G
    (simplicialMap K φ) hcard hcarrierL hwt hcoface hxG he hrayG
  have hmem : ∀ q, {x, q} ∈ G.faces → q ∈ convexHull ℝ (s : Set E) := by
    intro q hq
    obtain ⟨u, hu, v, _, hsub⟩ := hcarrier _ hq
    have hxu := (hsub (subset_convexHull ℝ _ (show x ∈ (({x, q} : Finset E) : Set E) by simp))).1
    have hqu := (hsub (subset_convexHull ℝ _ (show q ∈ (({x, q} : Finset E) : Set E) by simp))).1
    have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxu
    have hus : u = s := (Finset.eq_of_subset_of_card_le hsu (hsmax u hu hsu)).symm
    exact hus ▸ hqu
  have hdir : ∀ q, {x, q} ∈ G.faces →
      simplicialMap K φ q - simplicialMap K φ x ∈ vectorSpan ℝ (s.image φ : Set F) := by
    intro q hq
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ (simplicialMap_mem_convexHull_image K φ hs (hmem q hq)))
      (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxφ))
  obtain ⟨B, hB⟩ := exists_affineMap_leftInverse_simplicialMap K φ hs hφ
  have hBdir : ∀ q, {x, q} ∈ G.faces →
      B.linear (simplicialMap K φ q - simplicialMap K φ x) = q - x := by
    intro q hq
    change B.linear (simplicialMap K φ q -ᵥ simplicialMap K φ x) = q - x
    rw [B.linear_apply_vsub, hB q (hmem q hq), hB x (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx), vsub_eq_sub]
  have hinj := injOn_simplicialMap_convexHull K φ hs hφ
  refine ⟨y, ⟨hyx, hyface, hywt⟩, ?_⟩
  rintro z ⟨hzx, hzface, hzwt⟩
  obtain ⟨c, hc, hcy⟩ := exists_pos_smul_sub_eq_of_mem_transverse_cone
    (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t hxt) hzwt hywt
    (fun h => hzx (hinj (hmem z hzface) (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx) h))
    (fun h => hyx (hinj (hmem y hyface) (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx) h))
    (vectorSpan ℝ (s.image φ : Set F)) (hdir z hzface) (hdir y hyface) htrans.disjoint
  have heq := congrArg B.linear hcy
  rw [map_smul, hBdir z hzface, hBdir y hyface] at heq
  have hylink : y ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hyx, hyface⟩
  have hzlink : z ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hzx, hzface⟩
  apply isRadiallyInjective_geometricLink G y hylink z hzlink c hc
  calc z = x + (z - x) := by abel
    _ = x + c • (y - x) := by rw [heq]

open Classical in
theorem existsUnique_preimage_target_coface_of_neighbor {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) (φ : E → F)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (htbound : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card + 1)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x y : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t)
    (hyx : y ≠ x) (hyface : {x, y} ∈ G.faces)
    (htrans : Disjoint (vectorSpan ℝ (t : Set F)) (vectorSpan ℝ (s.image φ : Set F))) :
    ∃! w, w ∉ t ∧ insert w t ∈ L.faces ∧
      simplicialMap K φ y ∈ convexHull ℝ ((insert w t : Finset F) : Set F) := by
  obtain ⟨u, hu, v, hv, hsub⟩ := hcarrier _ hyface
  have hxuv := hsub (subset_convexHull ℝ _ (show x ∈ (({x, y} : Finset E) : Set E) by simp))
  have hyuv := hsub (subset_convexHull ℝ _ (show y ∈ (({x, y} : Finset E) : Set E) by simp))
  have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxuv.1
  have hus : u = s := (Finset.eq_of_subset_of_card_le hsu (hsmax u hu hsu)).symm
  have hys : y ∈ convexHull ℝ (s : Set E) := hus ▸ hyuv.1
  have hyV : simplicialMap K φ y - simplicialMap K φ x ∈ vectorSpan ℝ (s.image φ : Set F) := by
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ (simplicialMap_mem_convexHull_image K φ hs hys))
      (convexHull_subset_affineSpan _
        (simplicialMap_mem_convexHull_image K φ hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)))
  have hynot : simplicialMap K φ y ∉ convexHull ℝ (t : Set F) := by
    intro hyt
    have hyT : simplicialMap K φ y - simplicialMap K φ x ∈ vectorSpan ℝ (t : Set F) := by
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ hyt)
        (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t hxt))
    apply hyx
    apply injOn_simplicialMap_convexHull K φ hs hφ hys (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
    exact sub_eq_zero.mp (Submodule.disjoint_def.mp htrans _ hyT hyV)
  have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxuv.2
  have hlt : t.card < v.card := Finset.card_lt_card
    (Finset.ssubset_iff_subset_ne.mpr ⟨htv, fun h => hynot (h.symm ▸ hyuv.2)⟩)
  have hbound := htbound v hv htv
  have hcard : t.card + 1 = v.card := by omega
  obtain ⟨w, hw, hwv⟩ := Finset.exists_eq_insert_iff.mpr ⟨htv, hcard⟩
  have hwt : insert w t ∈ L.faces := hwv.symm ▸ hv
  have hyw : simplicialMap K φ y ∈ convexHull ℝ ((insert w t : Finset F) : Set F) := hwv.symm ▸
    hyuv.2
  refine ⟨w, ⟨hw, hwt, hyw⟩, ?_⟩
  rintro z ⟨_, hzt, hyz⟩
  by_contra hzw
  have hinter : (insert z t ∩ insert w t : Finset F) = t := by
    ext q
    simp only [Finset.mem_inter, Finset.mem_insert]
    constructor
    · rintro ⟨rfl | hqt, hqw | hqt⟩
      · exact (hzw hqw).elim
      · exact hqt
      · exact hqt
      · exact hqt
    · exact fun hqt => ⟨Or.inr hqt, Or.inr hqt⟩
  have hyt := L.inter_subset_convexHull hzt hwt ⟨hyz, hyw⟩
  rw [← Finset.coe_inter, hinter] at hyt
  exact hynot hyt

open Classical in
theorem exists_bijOn_target_cofaces_preimage_neighbors {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] (φ : E → F)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (htbound : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card + 1)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (t : Set F)) (vectorSpan ℝ (s.image φ : Set F))) :
    ∃ f : F → E, BijOn f {w | w ∉ t ∧ insert w t ∈ L.faces} {y | y ≠ x ∧ {x, y} ∈ G.faces} ∧
      ∀ w, w ∉ t → insert w t ∈ L.faces →
        simplicialMap K φ (f w) ∈ convexHull ℝ ((insert w t : Finset F) : Set F) := by
  have hforward := fun w hw hwt => existsUnique_neighbor_mem_preimage_target_coface K L G φ
    hcard hspace hcarrier hs hsmax htbound hφ hx hxt hxG (w := w) hw hwt htrans
  have hreverse := fun y hyx hyface => existsUnique_preimage_target_coface_of_neighbor K L G φ
    hcarrier hs ht hsmax htbound hφ hx hxt (y := y) hyx hyface htrans.disjoint
  let W := {w | w ∉ t ∧ insert w t ∈ L.faces}
  choose q hq huniq using fun w : W => hforward w.val w.property.1 w.property.2
  let f : F → E := fun w => if hw : w ∈ W then q ⟨w, hw⟩ else x
  have hf : ∀ w ∈ W, f w ≠ x ∧ {x, f w} ∈ G.faces ∧
      simplicialMap K φ (f w) ∈ convexHull ℝ ((insert w t : Finset F) : Set F) := by
    intro w hw
    simpa only [f, dite_eq_left hw] using hq ⟨w, hw⟩
  refine ⟨f, ⟨?_, ?_, ?_⟩, fun w hw hwt => (hf w ⟨hw, hwt⟩).2.2⟩
  · intro w hw
    exact ⟨(hf w hw).1, (hf w hw).2.1⟩
  · intro a ha b hb hab
    obtain ⟨w, _, hwuniq⟩ := hreverse (f a) (hf a ha).1 (hf a ha).2.1
    have haw := hwuniq a ⟨ha.1, ha.2, (hf a ha).2.2⟩
    have hbw := hwuniq b ⟨hb.1, hb.2, hab.symm ▸ (hf b hb).2.2⟩
    exact haw.trans hbw.symm
  · intro y hy
    obtain ⟨w, hw, _⟩ := hreverse y hy.1 hy.2
    have hwW : w ∈ W := ⟨hw.1, hw.2.1⟩
    refine ⟨w, hwW, ?_⟩
    rw [show f w = q ⟨w, hwW⟩ by simp only [f, dite_eq_left hwW]]
    exact (huniq ⟨w, hwW⟩ y ⟨hy.1, hy.2, hw.2.2⟩).symm

open Classical in
theorem neighbors_eq_pair_of_preimage_target_codimension_one {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite L.faces] [Finite G.faces] (φ : E → F) {n : ℕ}
    (hL : IsCombinatorialManifold (n + 1) L)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    {s : Finset E} {t : Finset F} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (htcard : t.card = n + 1)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (hφ : AffineIndependent ℝ (fun v : s => φ v)) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : simplicialMap K φ x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (t : Set F)) (vectorSpan ℝ (s.image φ : Set F))) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have htbound : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card + 1 := by
    intro u hu _
    rw [htcard]
    exact hL.card_le L hu
  obtain ⟨a, b, hab, habset⟩ := hL.codimension_one_cofaces L ht htcard
  obtain ⟨f, hf, _⟩ := exists_bijOn_target_cofaces_preimage_neighbors K L G φ hcard hspace hcarrier
    hs ht hsmax htbound hφ hx hxt hxG htrans
  have hac : a ∈ {w | w ∉ t ∧ insert w t ∈ L.faces} := by rw [habset]; exact Set.mem_insert a _
  have hbc : b ∈ {w | w ∉ t ∧ insert w t ∈ L.faces} := by rw [habset]; exact Or.inr rfl
  have hneq : f a ≠ f b := fun h => hab (hf.injOn hac hbc h)
  have himage := hf.image_eq
  rw [habset, Set.image_pair] at himage
  exact ⟨f a, f b, hneq, himage.symm⟩

open Classical in
theorem neighbors_singleton_or_pair_of_preimage_transverse_faces [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] [Finite G.faces]
    (φ : E → F) {m n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifold (n + 1) L) (hdimF : Module.finrank ℝ F = m + n + 1)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    (hind : ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v))
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {x : E} (hxG : {x} ∈ G.faces) :
    (x ∈ (boundaryComplex (m + 1) K).space ∧
      ∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
    (x ∉ (boundaryComplex (m + 1) K).space ∧
      ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b}) := by
  have hxspace : x ∈ G.space := G.subset_space hxG (Finset.mem_singleton_self _)
  rw [hspace] at hxspace
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hxspace.1
  obtain ⟨t, ht, hxt⟩ := exists_face_mem_openSimplex L hxspace.2
  have hst := htrans s hs t ht ⟨simplicialMap K φ x,
    simplicialMap_mem_convexHull_image K φ hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hxs),
    DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t hxt⟩
  have hsRank : Module.finrank ℝ (vectorSpan ℝ (s.image φ : Set F)) + 1 = s.card := by
    obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hs
    have : Nonempty s := ⟨⟨v, hv⟩⟩
    have hrange : Set.range (fun v : s => φ v) = (s.image φ : Set F) := by ext q; simp
    have h := (hind s hs).finrank_vectorSpan_add_one
    change Module.finrank ℝ (vectorSpan ℝ (Set.range (fun v : s => φ v))) + 1 = Fintype.card s at h
    rw [hrange] at h
    simpa only [Fintype.card_coe] using h
  have htRank : Module.finrank ℝ (vectorSpan ℝ (t : Set F)) + 1 = t.card := by
    obtain ⟨v, hv⟩ := L.nonempty_of_mem_faces ht
    have : Nonempty t := ⟨⟨v, hv⟩⟩
    have hrange : Set.range ((↑) : t → F) = (t : Set F) := by ext q; simp
    have h := (L.indep ht).finrank_vectorSpan_add_one
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : t → F))) + 1 = Fintype.card t at h
    rw [hrange] at h
    simpa only [Fintype.card_coe] using h
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq
    (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F))
  rw [hst] at hdim
  have hdim' : Module.finrank ℝ F +
      Module.finrank ℝ (vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F) : Submodule ℝ
        F) =
        Module.finrank ℝ (vectorSpan ℝ (s.image φ : Set F)) +
          Module.finrank ℝ (vectorSpan ℝ (t : Set F)) := by simpa using hdim
  have hsbound := hK.card_le K hs
  have htbound := hL.card_le L ht
  have hmaxint : s.card = m + 2 → x ∉ (boundaryComplex (m + 1) K).space := by
    intro hsc
    apply notMem_space_of_notMem_faces (boundaryComplex_faces_subset (m + 1) K) hs _ hxs
    intro hsB
    have hbound := ((hK.mem_boundaryComplex_faces_iff K).mp hsB).2.1
    omega
  have hcases : (s.card = m + 1 ∧ t.card = n + 2) ∨
      (s.card = m + 2 ∧ t.card = n + 1) ∨ (s.card = m + 2 ∧ t.card = n + 2) := by omega
  rcases hcases with ⟨hsc, htc⟩ | ⟨hsc, htc⟩ | ⟨hsc, htc⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F) : Submodule ℝ F) = 0 := by
          omega
    have hcompl : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    by_cases hxB : x ∈ (boundaryComplex (m + 1) K).space
    · exact Or.inl ⟨hxB, neighbors_singleton_of_preimage_transverse_boundary_face K L G φ hK
        hcard hspace hcarrier hs ht hsc htmax (fun u hu _ => hind u hu) hxs hxt hxG hxB hcompl⟩
    · exact Or.inr ⟨hxB, neighbors_eq_pair_of_preimage_transverse_codimension_one K L G φ hK
        hcard hspace hcarrier hs ht hsc htmax (fun u hu _ => hind u hu) hxs hxt hxG hxB hcompl⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F) : Submodule ℝ F) = 0 := by
          omega
    have hcompl : IsCompl (vectorSpan ℝ (s.image φ : Set F)) (vectorSpan ℝ (t : Set F)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    exact Or.inr ⟨hmaxint hsc, neighbors_eq_pair_of_preimage_target_codimension_one K L G φ hL
      hcard hspace hcarrier hs ht htc hsmax (hind s hs) hxs hxt hxG hcompl.symm⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s.image φ : Set F) ⊓ vectorSpan ℝ (t : Set F) : Submodule ℝ F) = 1 := by
          omega
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    exact Or.inr ⟨hmaxint hsc, neighbors_eq_pair_of_preimage_finrank_inter_eq_one K L G φ hcard
      hspace hcarrier hs ht hsmax htmax (hind s hs) hxs hxt hxG hinf⟩

open Classical in
theorem isCombinatorialManifoldWithBoundary_preimage_of_transverse_faces [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    (G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] [Finite G.faces]
    (φ : E → F) {m n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifold (n + 1) L) (hdimF : Module.finrank ℝ F = m + n + 1)
    (hspace : G.space = K.space ∩ simplicialMap K φ ⁻¹' L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩
        simplicialMap K φ ⁻¹' convexHull ℝ (z : Set F))
    (hind : ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v))
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) :
    IsCombinatorialManifoldWithBoundary 1 G := by
  have hcard : ∀ u ∈ G.faces, u.card ≤ 2 := by
    intro u hu
    obtain ⟨s, hs, t, ht, hsub⟩ := hcarrier u hu
    obtain ⟨p, hp⟩ := G.nonempty_of_mem_faces hu
    have hpst := hsub (subset_convexHull ℝ _ hp)
    have hst := htrans s hs t ht ⟨simplicialMap K φ p,
      simplicialMap_mem_convexHull_image K φ hs hpst.1, hpst.2⟩
    have hbound := card_add_finrank_le_of_preimage_transverse_faces K L φ hs ht (G.indep hu)
      (G.nonempty_of_mem_faces hu) (hind s hs) ((subset_convexHull ℝ _).trans hsub) hst
    have hsbound := hK.card_le K hs
    have htbound := hL.card_le L ht
    omega
  apply (isCombinatorialManifoldWithBoundary_one_iff G).mpr
  refine ⟨hcard, fun x hx => ?_⟩
  rcases neighbors_singleton_or_pair_of_preimage_transverse_faces K L G φ hK hL hdimF hcard
    hspace hcarrier hind htrans hx with ⟨_, hsingle⟩ | ⟨_, hpair⟩
  · exact Or.inl hsingle
  · exact Or.inr hpair

open Classical in
theorem exists_small_simplicialMap_preimage_manifold_relative [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K B : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] (hBK : B.faces ⊆ K.faces) {m n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifold (n + 1) L) (hdimF : Module.finrank ℝ F = m + n + 1)
    (φ₀ : E → F)
    (hB : ∀ s ∈ B.faces, AffineIndependent ℝ (fun v : s => φ₀ v) ∧
      ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (K' : Geometry.SimplicialComplex ℝ E) (φ : E → F) (G : Geometry.SimplicialComplex ℝ E),
      IsSubdivision K' K ∧ K'.faces.Finite ∧ B.faces ⊆ K'.faces ∧
        IsPiecewiseAffineOn (simplicialMap K' φ) K.space ∧
        (∀ x ∈ K.space, dist (simplicialMap K' φ x) (simplicialMap K φ₀ x) < ε) ∧
        EqOn (simplicialMap K' φ) (simplicialMap K φ₀) B.space ∧
        (∀ s ∈ K'.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
          InjOn (simplicialMap K' φ) (convexHull ℝ (s : Set E)) ∧
          ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
            vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) ∧
        G.faces.Finite ∧ G.space = K.space ∩ simplicialMap K' φ ⁻¹' L.space ∧
        IsCombinatorialManifoldWithBoundary 1 G ∧
        ∀ x, {x} ∈ G.faces →
          (x ∈ (boundaryComplex (m + 1) K').space ∧
            ∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
          (x ∉ (boundaryComplex (m + 1) K').space ∧
            ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b}) := by
  have hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1 := by
    intro s hs
    have h := hK.card_le K hs
    omega
  obtain ⟨K', φ, hK', hfinite, hB', hpl, hclose, hfix, hgood⟩ :=
    exists_small_simplicialMap_transverse_on_subcomplex K B L hBK hcard φ₀ hB hε
  have : Finite K'.faces := hfinite.to_subtype
  have hKman := hK.of_isSubdivision hK'
  obtain ⟨G, hGfinite, hGspace, hcarrier⟩ := exists_triangulation_preimage_of_transverse_faces
    K' L φ (fun s hs => (hgood s hs).1) (fun s hs => (hgood s hs).2.2)
  have : Finite G.faces := hGfinite.to_subtype
  have hcar : ∀ u ∈ G.faces, ∃ s ∈ K'.faces, ∃ t ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩
        simplicialMap K' φ ⁻¹' convexHull ℝ (t : Set F) := by
    intro u hu
    obtain ⟨s, hs, t, ht, hsub, _⟩ := hcarrier u hu
    exact ⟨s, hs, t, ht, hsub⟩
  have hGman := isCombinatorialManifoldWithBoundary_preimage_of_transverse_faces K' L G φ
    hKman hL hdimF hGspace hcar (fun s hs => (hgood s hs).1) (fun s hs => (hgood s hs).2.2)
  have hGspace' : G.space = K.space ∩ simplicialMap K' φ ⁻¹' L.space := by
    rwa [hK'.space_eq] at hGspace
  refine ⟨K', φ, G, hK', hfinite, hB', hpl, hclose, hfix, hgood, hGfinite, hGspace', hGman, ?_⟩
  intro x hx
  exact neighbors_singleton_or_pair_of_preimage_transverse_faces K' L G φ hKman hL hdimF
    (fun u hu => hGman.card_le G hu) hGspace hcar
    (fun s hs => (hgood s hs).1) (fun s hs => (hgood s hs).2.2) hx

open Classical in
theorem exists_small_simplicialMap_preimage_manifold_of_isPLBall [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces] {m n : ℕ} (hK : IsPLBall (m + 1) K.space)
    (hL : IsCombinatorialManifold (n + 1) L) (hdimF : Module.finrank ℝ F = m + n + 1)
    (φ₀ : E → F)
    (hB : ∀ s ∈ (boundaryComplex (m + 1) K).faces, AffineIndependent ℝ (fun v : s => φ₀ v) ∧
      ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
        vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (K' : Geometry.SimplicialComplex ℝ E) (φ : E → F) (G : Geometry.SimplicialComplex ℝ E),
      IsSubdivision K' K ∧ K'.faces.Finite ∧ (boundaryComplex (m + 1) K).faces ⊆ K'.faces ∧
        IsPiecewiseAffineOn (simplicialMap K' φ) K.space ∧
        (∀ x ∈ K.space, dist (simplicialMap K' φ x) (simplicialMap K φ₀ x) < ε) ∧
        EqOn (simplicialMap K' φ) (simplicialMap K φ₀) (boundaryComplex (m + 1) K).space ∧
        (∀ s ∈ K'.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
          InjOn (simplicialMap K' φ) (convexHull ℝ (s : Set E)) ∧
          ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
            vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤) ∧
        G.faces.Finite ∧ G.space = K.space ∩ simplicialMap K' φ ⁻¹' L.space ∧
        IsCombinatorialManifoldWithBoundary 1 G ∧
        ∀ x, {x} ∈ G.faces →
          (x ∈ (boundaryComplex (m + 1) K).space ∧
            ∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
          (x ∉ (boundaryComplex (m + 1) K).space ∧
            ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b}) := by
  obtain ⟨K', φ, G, hK', hfinite, hB', hpl, hclose, hfix, hgood, hGfinite, hGspace, hGman, hdeg⟩ :=
    exists_small_simplicialMap_preimage_manifold_relative K (boundaryComplex (m + 1) K) L
      (boundaryComplex_faces_subset (m + 1) K) hK.isCombinatorialManifoldWithBoundary hL hdimF φ₀
        hB hε
  have : Finite K'.faces := hfinite.to_subtype
  obtain ⟨f, hf⟩ := hK
  have hf' : IsPLHomeomorphOn f (Convexity.StdSimplex.coordinateSet ℝ (Fin (m + 2))) K'.space := by rwa [hK'.space_eq]
  have hboundary : (boundaryComplex (m + 1) K').space = (boundaryComplex (m + 1) K).space := by
    rw [boundaryComplex_space_of_isPLHomeomorphOn_stdSimplex K' hf',
      boundaryComplex_space_of_isPLHomeomorphOn_stdSimplex K hf]
  rw [hboundary] at hdeg
  exact ⟨K', φ, G, hK', hfinite, hB', hpl, hclose, hfix, hgood, hGfinite, hGspace, hGman, hdeg⟩

end DifferentialGeometry.Topology.PiecewiseLinear
