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

theorem IsPiecewiseAffineOn.exists_lipschitzWith_of_eq_zero_off [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F}
    (hf : IsPiecewiseAffineOn f univ) {C : Set E} (hC : IsCompact C)
    (hzero : EqOn f (fun _ => 0) Cᶜ) : ∃ k : NNReal, LipschitzWith k f := by
  classical
  choose ι hι D A hD hnhds using fun x => hf x (mem_univ x)
  have hneigh : ∀ x ∈ C, (⋃ i, D x i) ∈ 𝓝 x := by
    intro x _
    simpa only [nhdsWithin_univ] using hnhds x
  obtain ⟨t, _, hcover⟩ := hC.elim_nhds_subcover (fun x => ⋃ i, D x i) hneigh
  have : ∀ x : t, Finite (ι x) := fun x => hι x
  let models : Unit ⊕ (Σ x : t, ι x) → E →ᵃ[ℝ] F :=
    Sum.elim (fun _ => AffineMap.const ℝ E 0) (fun p => A p.1 p.2)
  apply DifferentialGeometry.Analysis.exists_lipschitzWith_of_continuous_finite_affine_selection
    models (continuousOn_univ.mp hf.continuousOn)
  intro x
  by_cases hx : x ∈ C
  · obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (hcover hx)
    obtain ⟨i, hxi⟩ := mem_iUnion.mp hxy
    exact ⟨Sum.inr ⟨⟨y, hyt⟩, i⟩, (hD y i).2.2 hxi⟩
  · exact ⟨Sum.inl (), hzero hx⟩

theorem exists_isPolyhedron_neighborhood [FiniteDimensional ℝ E] {C U : Set E}
    (hC : IsCompact C) (hU : IsOpen U) (hCU : C ⊆ U) :
    ∃ P : Set E, IsPolyhedron P ∧ C ⊆ interior P ∧ P ⊆ U := by
  classical
  choose P hP hPU hPx using fun x : C => exists_isHPolytope_subset_mem_nhds (hU.mem_nhds (hCU
    x.property))
  have hcover : C ⊆ ⋃ x : C, interior (P x) := by
    intro x hx
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr (hPx ⟨x, hx⟩)⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover (fun x : C => interior (P x))
    (fun _ => isOpen_interior) hcover
  let Q : Set E := ⋃ x : t, P x
  refine ⟨Q, IsPolyhedron.iUnion (fun x : t => (hP x).isPolyhedron), ?_, ?_⟩
  · intro x hx
    obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (ht hx)
    exact interior_mono (subset_iUnion (fun y : t => P y) ⟨y, hyt⟩) hxy
  · exact iUnion_subset fun x => hPU x

theorem convexHull_subset_of_mem_interior_subcomplex (K B : Geometry.SimplicialComplex ℝ E)
    (hBK : B.faces ⊆ K.faces) {s : Finset E} (hs : s ∈ K.faces) {x : E}
    (hx : x ∈ convexHull ℝ (s : Set E)) (hxB : x ∈ interior B.space) :
    convexHull ℝ (s : Set E) ⊆ B.space := by
  have hxcl : x ∈ closure (Analysis.Convex.openSimplex s) :=
    convexHull_subset_closure_openSimplex (K.nonempty_of_mem_faces hs) hx
  obtain ⟨y, hyB, hys⟩ := mem_closure_iff.mp hxcl (interior B.space) isOpen_interior hxB
  obtain ⟨t, ht, hyt⟩ := B.mem_space_iff.mp (interior_subset hyB)
  have hst := face_subset_of_mem_openSimplex_of_mem_convexHull K hs (hBK ht) hys hyt
  exact (convexHull_mono (Finset.coe_subset.mpr hst)).trans (B.convexHull_subset_space ht)

open Classical in
theorem exists_piecewiseAffine_lipschitz_extension_of_affineOn_faces [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (f : E → F)
    (hf : ∀ s ∈ K.faces, ∃ A : E →ᵃ[ℝ] F, EqOn f A (convexHull ℝ (s : Set E)))
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) :
    ∃ (g : E → F) (k : NNReal), IsPiecewiseAffineOn g univ ∧ LipschitzWith k g ∧
      EqOn g f K.space ∧ EqOn g (fun _ => 0) Uᶜ ∧
      ∀ x, g x ∈ convexHull ℝ (insert 0 (f '' K.space)) := by
  obtain ⟨C, hC, hKC, hCU⟩ := exists_isPolyhedron_neighborhood (isPolyhedron_space K).isCompact hU
    hKU
  obtain ⟨r, hr⟩ := hC.isCompact.isBounded.subset_ball (0 : E)
  obtain ⟨T, hT, hTcard, hTP⟩ := exists_affineIndependent_openSimplex_superset
    (Module.finrank ℝ E) rfl (isBounded_ball (x := (0 : E)) (r := r))
  let P := simplexComplex T hT
  have : Finite P.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hPspace : P.space = convexHull ℝ (T : Set E) :=
    simplexComplex_space T hT (Finset.card_pos.mp (by omega))
  have hCP : C ⊆ interior P.space := by
    apply hr.trans
    apply interior_maximal _ isOpen_ball
    rw [hPspace]
    exact hTP.trans (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull T)
  have hKP : K.space ⊆ P.space := (hKC.trans interior_subset).trans (hCP.trans interior_subset)
  let Q : K.faces ⊕ Unit → Set E := Sum.elim
    (fun s => convexHull ℝ ((s : Finset E) : Set E)) (fun _ => C)
  have hQ : ∀ i, IsPolyhedron (Q i) := by
    rintro (s | _)
    · exact isPolyhedron_convexHull_of_affineIndependent _ (K.indep s.property)
    · exact hC
  have hQP : ∀ i, Q i ⊆ P.space := by
    rintro (s | _)
    · exact (K.convexHull_subset_space s.property).trans hKP
    · exact hCP.trans interior_subset
  obtain ⟨R, hR, hRfinite, hcover⟩ := exists_isSubdivision_subcomplexes P Q hQ hQP
  have : Finite R.faces := hRfinite.to_subtype
  have hRC : (restrict R C).space = C := restrict_space_of_eq_biUnion R C (hcover (Sum.inr ()))
  let ψ : E → F := fun v => if v ∈ K.space then f v else 0
  let g := simplicialMap R ψ
  have hfix : EqOn g f K.space := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
    have hscover := hcover (Sum.inl ⟨s, hs⟩)
    change convexHull ℝ (s : Set E) = _ at hscover
    rw [hscover] at hxs
    obtain ⟨t, ⟨ht, hts⟩, hxt⟩ := mem_iUnion₂.mp hxs
    obtain ⟨A, hA⟩ := hf s hs
    rw [show g x = ∑ v ∈ t, weights t x v • ψ v from simplicialMap_eq_of_mem R ψ ht hxt]
    calc ∑ v ∈ t, weights t x v • ψ v = ∑ v ∈ t, weights t x v • A v := by
          apply Finset.sum_congr rfl
          intro v hv
          have hvs := hts (subset_convexHull ℝ _ hv)
          rw [show ψ v = f v from ite_eq_left (K.convexHull_subset_space hs hvs), hA hvs]
      _ = A (∑ v ∈ t, weights t x v • v) := (affineMap_apply_sum_smul A (sum_weights hxt)).symm
      _ = f x := by rw [sum_weights_smul hxt, ← hA (hts hxt)]
  have hzeroC : EqOn g (fun _ => 0) Cᶜ := by
    intro x hxC
    by_cases hxR : x ∈ R.space
    · obtain ⟨s, hs, hxs⟩ := R.mem_space_iff.mp hxR
      have hvs : ∀ v ∈ s, v ∉ K.space := by
        intro v hv hvK
        have hvC : v ∈ interior (restrict R C).space := by rw [hRC]; exact hKC hvK
        have hsub := convexHull_subset_of_mem_interior_subcomplex R (restrict R C)
          (restrict_faces_subset R C) hs (subset_convexHull ℝ _ hv) hvC
        apply hxC
        rw [← hRC]
        exact hsub hxs
      rw [show g x = ∑ v ∈ s, weights s x v • ψ v from simplicialMap_eq_of_mem R ψ hs hxs]
      exact Finset.sum_eq_zero fun v hv => by rw [show ψ v = 0 from ite_eq_right (hvs v hv), smul_zero]
    · simp only [g, simplicialMap, carrierFace, dite_eq_right hxR, Finset.sum_empty]
  have hgP : IsPiecewiseAffineOn g (interior P.space) :=
    (isPiecewiseAffineOn_simplicialMap R ψ).mono isOpen_interior
      (by rw [hR.space_eq]; exact interior_subset)
  have hgC : IsPiecewiseAffineOn g Cᶜ :=
    (isPiecewiseAffineOn_of_affine (AffineMap.const ℝ E (0 : F))
      hC.isCompact.isClosed.isOpen_compl).congr hzeroC
  have hg : IsPiecewiseAffineOn g univ := by
    intro x _
    by_cases hxP : x ∈ interior P.space
    · have h : IsPiecewiseAffineWithinAt g (univ ∩ interior P.space) x := by
        simpa only [univ_inter] using hgP x hxP
      exact h.of_inter_of_mem_nhds (isOpen_interior.mem_nhds hxP)
    · have hxC : x ∈ Cᶜ := fun hx => hxP (hCP hx)
      have h : IsPiecewiseAffineWithinAt g (univ ∩ Cᶜ) x := by
        simpa only [univ_inter] using hgC x hxC
      exact h.of_inter_of_mem_nhds (hC.isCompact.isClosed.isOpen_compl.mem_nhds hxC)
  obtain ⟨k, hk⟩ := hg.exists_lipschitzWith_of_eq_zero_off hC.isCompact hzeroC
  refine ⟨g, k, hg, hk, hfix, hzeroC.mono (compl_subset_compl.mpr hCU), fun x => ?_⟩
  have hmem : ∀ v, ψ v ∈ convexHull ℝ (insert 0 (f '' K.space)) := by
    intro v
    apply subset_convexHull ℝ _
    by_cases hv : v ∈ K.space
    · rw [show ψ v = f v from ite_eq_left hv]
      exact Or.inr ⟨v, hv, rfl⟩
    · rw [show ψ v = 0 from ite_eq_right hv]
      exact mem_insert 0 _
  by_cases hxR : x ∈ R.space
  · obtain ⟨s, hs, hxs⟩ := R.mem_space_iff.mp hxR
    rw [show g x = ∑ v ∈ s, weights s x v • ψ v from simplicialMap_eq_of_mem R ψ hs hxs]
    exact (convex_convexHull ℝ _).sum_mem (fun v hv => weights_nonneg hxs hv) (sum_weights hxs)
      (fun v _ => hmem v)
  · simp only [g, simplicialMap, carrierFace, dite_eq_right hxR, Finset.sum_empty]
    exact subset_convexHull ℝ _ (mem_insert 0 _)

theorem IsPiecewiseAffineOn.exists_lipschitz_extension [FiniteDimensional ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F} {P U : Set E}
    (hf : IsPiecewiseAffineOn f P) (hP : IsPolyhedron P) (hU : IsOpen U) (hPU : P ⊆ U) :
    ∃ (g : E → F) (k : NNReal), IsPiecewiseAffineOn g univ ∧ LipschitzWith k g ∧
      EqOn g f P ∧ EqOn g (fun _ => 0) Uᶜ ∧ ∀ x, g x ∈ convexHull ℝ (insert 0 (f '' P)) := by
  obtain ⟨K, hfinite, hspace⟩ := hP.exists_simplicialComplex
  have : Finite K.faces := hfinite.to_subtype
  have hfK : IsPiecewiseAffineOn f K.space := by rwa [hspace]
  obtain ⟨K', hK', hfinite', hfaces⟩ := hfK.exists_isSubdivision_affineOn_faces K
  have : Finite K'.faces := hfinite'.to_subtype
  have hspace' : K'.space = P := hK'.space_eq.trans hspace
  have hKU : K'.space ⊆ U := hspace' ▸ hPU
  simpa only [hspace'] using
    exists_piecewiseAffine_lipschitz_extension_of_affineOn_faces K' f hfaces hU hKU

theorem IsPiecewiseAffineOn.sum [FiniteDimensional ℝ E]
    {F ι : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (t : Finset ι) {U : Set E}
    (hU : IsOpen U) {f : ι → E → F} (hf : ∀ i ∈ t, IsPiecewiseAffineOn (f i) U) :
    IsPiecewiseAffineOn (fun x => ∑ i ∈ t, f i x) U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simpa only [Finset.sum_empty] using
      (isPiecewiseAffineOn_of_affine (AffineMap.const ℝ E (0 : F)) hU).congr
        (g := fun _ => (0 : F)) (fun _ _ => rfl)
  | @insert i t hi ih =>
    have ht := ih (fun j hj => hf j (Finset.mem_insert_of_mem hj))
    simpa only [Finset.sum_insert hi] using (hf i (Finset.mem_insert_self i t)).add ht

open Classical in
theorem sum_vertex_functions_smul_eq_simplicialMap {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (K : Geometry.SimplicialComplex ℝ E)
    (V : Finset E) (hV : K.vertices ⊆ (V : Set E)) (b : E → E → ℝ)
    (hb : ∀ v ∈ V, EqOn (b v) (simplicialMap K (fun w => if w = v then 1 else 0)) K.space)
    (φ : E → F) {x : E} (hx : x ∈ K.space) :
    ∑ v ∈ V, b v x • φ v = simplicialMap K φ x := by
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  have hsV : s ⊆ V := by
    intro v hv
    exact hV (K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v))
  rw [simplicialMap_eq_of_mem K φ hs hxs]
  calc ∑ v ∈ V, b v x • φ v =
        ∑ v ∈ V, (∑ w ∈ s, weights s x w • (if w = v then (1 : ℝ) else 0)) • φ v := by
          apply Finset.sum_congr rfl
          intro v hv
          rw [hb v hv hx, simplicialMap_eq_of_mem K _ hs hxs]
    _ = ∑ w ∈ s, weights s x w • φ w := by
      simp_rw [Finset.sum_smul, smul_eq_mul, mul_ite, mul_one, mul_zero, ite_smul, zero_smul]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro w hw
      simp [hsV hw]

open Classical in
theorem exists_piecewiseAffine_lipschitz_vertex_function [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (v : E)
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) :
    ∃ (b : E → ℝ) (k : NNReal), IsPiecewiseAffineOn b univ ∧ LipschitzWith k b ∧
      EqOn b (simplicialMap K (fun w => if w = v then 1 else 0)) K.space ∧
      EqOn b (fun _ => 0) Uᶜ ∧ ∀ x, 0 ≤ b x ∧ b x ≤ 1 := by
  let f := simplicialMap K (fun w => if w = v then (1 : ℝ) else 0)
  obtain ⟨b, k, hb, hk, hfix, hzero, hrange⟩ :=
    (isPiecewiseAffineOn_simplicialMap K (fun w => if w = v then (1 : ℝ) else
      0)).exists_lipschitz_extension
      (isPolyhedron_space K) hU hKU
  have hf : ∀ x ∈ K.space, f x ∈ Icc (0 : ℝ) 1 := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
    rw [show f x = ∑ w ∈ s, weights s x w • (if w = v then (1 : ℝ) else 0) from
      simplicialMap_eq_of_mem K _ hs hxs]
    apply (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).sum_mem (fun w hw => weights_nonneg hxs hw) (sum_weights
      hxs)
    intro w _
    split_ifs <;> norm_num
  refine ⟨b, k, hb, hk, hfix, hzero, fun x => ?_⟩
  change b x ∈ Icc (0 : ℝ) 1
  apply convexHull_min _ (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1) (hrange x)
  rintro y (rfl | ⟨z, hz, rfl⟩)
  · exact ⟨le_rfl, zero_le_one⟩
  · exact hf z hz

theorem IsPiecewiseAffineOn.exists_lipschitz_extension_eq_zero
    [FiniteDimensional ℝ E] {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F} {P Q U : Set E}
    (hf : IsPiecewiseAffineOn f P) (hP : IsPolyhedron P) (hQ : IsPolyhedron Q)
    (hzero : EqOn f (fun _ => 0) (P ∩ Q)) (hU : IsOpen U) (hPU : P ⊆ U) (hQU : Q ⊆ U) :
    ∃ (g : E → F) (k : NNReal), IsPiecewiseAffineOn g univ ∧ LipschitzWith k g ∧
      EqOn g f P ∧ EqOn g (fun _ => 0) Q ∧ EqOn g (fun _ => 0) Uᶜ ∧
      ∀ x, g x ∈ convexHull ℝ (insert 0 (f '' P)) := by
  classical
  let f' : E → F := P.piecewise f (fun _ => 0)
  have h0 : IsPiecewiseAffineOn (fun _ : E => (0 : F)) Q :=
    (isPiecewiseAffineOn_of_affine (AffineMap.const ℝ E (0 : F)) isOpen_univ).mono_of_isPolyhedron
      hQ (subset_univ _)
  have hf' : IsPiecewiseAffineOn f' (P ∪ Q) :=
    hf.piecewise_of_isClosed h0 hP.isClosed hQ.isClosed hzero
  obtain ⟨g, k, hg, hk, hfix, hfixU, hrange⟩ := hf'.exists_lipschitz_extension
    (hP.union hQ) hU (union_subset hPU hQU)
  refine ⟨g, k, hg, hk, ?_, ?_, hfixU, ?_⟩
  · intro x hx
    exact (hfix (Or.inl hx)).trans (piecewise_eq_of_mem P f (fun _ => 0) hx)
  · intro x hx
    rw [hfix (Or.inr hx)]
    by_cases hxP : x ∈ P
    · exact (piecewise_eq_of_mem P f (fun _ => 0) hxP).trans (hzero ⟨hxP, hx⟩)
    · exact piecewise_eq_of_notMem P f (fun _ => 0) hxP
  · intro x
    apply convexHull_mono ?_ (hrange x)
    rintro y (rfl | ⟨z, hz, rfl⟩)
    · exact mem_insert 0 _
    · by_cases hzP : z ∈ P
      · exact Or.inr ⟨z, hzP, (piecewise_eq_of_mem P f (fun _ => 0) hzP).symm⟩
      · exact Or.inl (piecewise_eq_of_notMem P f (fun _ => 0) hzP)

open Classical in
theorem exists_piecewiseAffine_lipschitz_vertex_function_vanishing_on_polyhedron
    [FiniteDimensional ℝ E] (K B : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hBK : B.faces ⊆ K.faces) {Q : Set E} (hQ : IsPolyhedron Q)
    (hBspace : B.space = K.space ∩ Q) (v : E) (hv : v ∉ B.vertices)
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) (hQU : Q ⊆ U) :
    ∃ (b : E → ℝ) (k : NNReal), IsPiecewiseAffineOn b univ ∧ LipschitzWith k b ∧
      EqOn b (simplicialMap K (fun w => if w = v then 1 else 0)) K.space ∧
      EqOn b (fun _ => 0) Uᶜ ∧ (∀ x, 0 ≤ b x ∧ b x ≤ 1) ∧ EqOn b (fun _ => 0) Q := by
  let f := simplicialMap K (fun w => if w = v then (1 : ℝ) else 0)
  have hfzero : EqOn f (fun _ => 0) (K.space ∩ Q) := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := B.mem_space_iff.mp (hBspace.symm ▸ hx)
    rw [show f x = ∑ w ∈ s, weights s x w • (if w = v then (1 : ℝ) else 0) from
      simplicialMap_eq_of_mem K _ (hBK hs) hxs]
    apply Finset.sum_eq_zero
    intro w hw
    have hwv : w ≠ v := fun heq => hv (heq ▸ B.down_closed hs
      (Finset.singleton_subset_iff.mpr hw) (Finset.singleton_nonempty w))
    rw [ite_eq_right hwv, smul_zero]
  obtain ⟨b, k, hb, hk, hfix, hzeroQ, hzero, hrange⟩ :=
    IsPiecewiseAffineOn.exists_lipschitz_extension_eq_zero
      (isPiecewiseAffineOn_simplicialMap K (fun w => if w = v then (1 : ℝ) else 0))
        (isPolyhedron_space K) hQ hfzero hU hKU hQU
  have hf : ∀ x ∈ K.space, f x ∈ Icc (0 : ℝ) 1 := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
    rw [show f x = ∑ w ∈ s, weights s x w • (if w = v then (1 : ℝ) else 0) from
      simplicialMap_eq_of_mem K _ hs hxs]
    apply (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).sum_mem
      (fun w hw => weights_nonneg hxs hw) (sum_weights hxs)
    intro w _
    split_ifs <;> norm_num
  refine ⟨b, k, hb, hk, hfix, hzero, ?_, hzeroQ⟩
  intro x
  apply convexHull_min (t := Icc (0 : ℝ) 1) ?_ (convex_Icc _ _) (hrange x)
  rintro y (rfl | ⟨z, hz, rfl⟩)
  · exact ⟨le_rfl, zero_le_one⟩
  · exact hf z hz

open Classical in
theorem exists_lipschitz_displacement_extending_vertex_perturbation_fixing_polyhedron
  [FiniteDimensional ℝ E]
    (K B : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (hBK : B.faces ⊆ K.faces)
    {Q : Set E} (hQ : IsPolyhedron Q) (hBspace : B.space = K.space ∩ Q) {U : Set E}
    (hU : IsOpen U) (hKU : K.space ⊆ U) (hQU : Q ⊆ U) {ε η : ℝ}
    (hε : 0 < ε) (hη : 0 < η) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ φ : E → E, (∀ v ∈ K.vertices, dist (φ v) v < δ) →
      EqOn φ id B.vertices → ∃ (h : E → E) (k : NNReal),
        LipschitzWith k (fun x => h x - x) ∧ (k : ℝ) < η ∧ k < 1 ∧
        IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧
        EqOn h id Uᶜ ∧ EqOn h (simplicialMap K φ) K.space ∧ EqOn h id Q := by
  have hfunctions : ∀ v : E, ∃ (b : E → ℝ) (k : NNReal),
      IsPiecewiseAffineOn b univ ∧ LipschitzWith k b ∧
      EqOn b (simplicialMap K (fun w => if w = v then 1 else 0)) K.space ∧
      EqOn b (fun _ => 0) Uᶜ ∧ (∀ x, 0 ≤ b x ∧ b x ≤ 1) ∧
      (v ∉ B.vertices → EqOn b (fun _ => 0) Q) := by
    intro v
    by_cases hv : v ∈ B.vertices
    · obtain ⟨b, k, hb, hk, hfix, hzero, hbound⟩ :=
        exists_piecewiseAffine_lipschitz_vertex_function K v hU hKU
      exact ⟨b, k, hb, hk, hfix, hzero, hbound, fun hn => (hn hv).elim⟩
    · obtain ⟨b, k, hb, hk, hfix, hzero, hbound, hzeroQ⟩ :=
        exists_piecewiseAffine_lipschitz_vertex_function_vanishing_on_polyhedron
          K B hBK hQ hBspace v hv hU hKU hQU
      exact ⟨b, k, hb, hk, hfix, hzero, hbound, fun _ => hzeroQ⟩
  choose b k hb hk hfix hzero hbound hzeroQ using hfunctions
  have hvertices : K.vertices.Finite :=
    Set.Finite.preimage Finset.singleton_injective.injOn (Set.toFinite K.faces)
  let V := hvertices.toFinset
  have hV : K.vertices ⊆ (V : Set E) := fun _ hv => hvertices.mem_toFinset.mpr hv
  have hV' : ∀ v ∈ V, v ∈ K.vertices := fun _ hv => hvertices.mem_toFinset.mp hv
  let C : ℝ := ∑ v ∈ V, (k v : ℝ)
  have hC : 0 ≤ C := Finset.sum_nonneg fun v _ => (k v).property
  let δ : ℝ := min (ε / ((V.card : ℝ) + 1)) (min η 1 / (2 * (C + 1)))
  have hδ : 0 < δ := lt_min (div_pos hε (by positivity))
    (div_pos (lt_min hη zero_lt_one) (by positivity))
  have hδN : (V.card : ℝ) * δ < ε := by
    have h := (le_div_iff₀ (show 0 < (V.card : ℝ) + 1 by positivity)).mp (min_le_left
      (ε / ((V.card : ℝ) + 1)) (min η 1 / (2 * (C + 1))))
    change δ * ((V.card : ℝ) + 1) ≤ ε at h
    nlinarith
  have hδC : C * δ < min η 1 := by
    have h := (le_div_iff₀ (show 0 < 2 * (C + 1) by positivity)).mp (min_le_right
      (ε / ((V.card : ℝ) + 1)) (min η 1 / (2 * (C + 1))))
    change δ * (2 * (C + 1)) ≤ min η 1 at h
    nlinarith
  refine ⟨δ, hδ, fun φ hφ hφfix => ?_⟩
  let d : E → E := fun x => ∑ v ∈ V, b v x • (φ v - v)
  let kd : NNReal := ⟨C * δ, mul_nonneg hC hδ.le⟩
  have hnorm : ∀ v ∈ V, ‖φ v - v‖ ≤ δ := by
    intro v hv
    simpa only [dist_eq_norm] using (hφ v (hV' v hv)).le
  have hd : IsPiecewiseAffineOn d univ := by
    apply IsPiecewiseAffineOn.sum V isOpen_univ
    intro v _
    exact ((hb v).affine_comp (LinearMap.toSpanSingleton ℝ E (φ v - v)).toAffineMap).congr
      (fun _ _ => rfl)
  have hdlip : LipschitzWith kd d := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    change dist (∑ v ∈ V, b v x • (φ v - v)) (∑ v ∈ V, b v y • (φ v - v)) ≤ _
    rw [dist_eq_norm, ← Finset.sum_sub_distrib]
    calc ‖∑ v ∈ V, (b v x • (φ v - v) - b v y • (φ v - v))‖ ≤
          ∑ v ∈ V, ‖b v x • (φ v - v) - b v y • (φ v - v)‖ := norm_sum_le _ _
      _ ≤ ∑ v ∈ V, (k v : ℝ) * δ * dist x y := by
        apply Finset.sum_le_sum
        intro v hv
        rw [← sub_smul, norm_smul, Real.norm_eq_abs, ← Real.dist_eq]
        calc dist (b v x) (b v y) * ‖φ v - v‖ ≤ ((k v : ℝ) * dist x y) * δ :=
            mul_le_mul ((hk v).dist_le_mul x y) (hnorm v hv) (norm_nonneg _)
              (mul_nonneg (k v).property dist_nonneg)
          _ = (k v : ℝ) * δ * dist x y := by ring
      _ = kd * dist x y := by rw [← Finset.sum_mul, ← Finset.sum_mul]; rfl
  have hdnorm : ∀ x, ‖d x‖ < ε := by
    intro x
    apply lt_of_le_of_lt _ hδN
    calc ‖d x‖ ≤ ∑ v ∈ V, ‖b v x • (φ v - v)‖ := norm_sum_le _ _
      _ ≤ ∑ _v ∈ V, δ := by
        apply Finset.sum_le_sum
        intro v hv
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (hbound v x).1]
        calc b v x * ‖φ v - v‖ ≤ 1 * δ :=
            mul_le_mul (hbound v x).2 (hnorm v hv) (norm_nonneg _) zero_le_one
          _ = δ := one_mul _
      _ = (V.card : ℝ) * δ := by rw [Finset.sum_const, nsmul_eq_mul]
  have hkη : (kd : ℝ) < η := hδC.trans_le (min_le_left _ _)
  have hk1 : kd < 1 := hδC.trans_le (min_le_right _ _)
  refine ⟨fun x => x + d x, kd, ?_, hkη, hk1,
    isPLHomeomorphOn_id_add_of_lipschitz hd hdlip hk1, ?_, ?_, ?_, ?_⟩
  · simpa only [add_sub_cancel_left] using hdlip
  · intro x
    simpa only [dist_eq_norm, add_sub_cancel_left] using hdnorm x
  · intro x hx
    have hd0 : d x = 0 := Finset.sum_eq_zero fun v _ => by rw [hzero v hx, zero_smul]
    change x + d x = x
    rw [hd0, add_zero]
  · intro x hx
    have hdmap : d x = simplicialMap K (fun v => φ v - v) x :=
      sum_vertex_functions_smul_eq_simplicialMap K V hV b (fun v _ => hfix v) _ hx
    obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
    have hsub : simplicialMap K (fun v => φ v - v) x = simplicialMap K φ x - x := by
      rw [simplicialMap_eq_of_mem K _ hs hxs, simplicialMap_eq_of_mem K φ hs hxs]
      simp_rw [smul_sub]
      rw [Finset.sum_sub_distrib, sum_weights_smul hxs]
    change x + d x = simplicialMap K φ x
    rw [hdmap, hsub]
    abel
  · intro x hx
    have hd0 : d x = 0 := by
      apply Finset.sum_eq_zero
      intro v _
      by_cases hv : v ∈ B.vertices
      · rw [hφfix hv]
        simp only [id_eq, sub_self, smul_zero]
      · rw [hzeroQ v hv hx, zero_smul]
    change x + d x = x
    rw [hd0, add_zero]

open Classical in
theorem exists_isPLHomeomorphOn_extension_of_small_vertex_perturbation [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {U : Set E}
    (hU : IsOpen U) (hKU : K.space ⊆ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ φ : E → E, (∀ v ∈ K.vertices, dist (φ v) v < δ) →
      ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧
        EqOn h id Uᶜ ∧ EqOn h (simplicialMap K φ) K.space := by
  obtain ⟨δ, hδ, hext⟩ :=
    exists_lipschitz_displacement_extending_vertex_perturbation_fixing_polyhedron K ⊥
      (by rw [Geometry.SimplicialComplex.faces_bot]; exact empty_subset _)
      (Q := ∅) IsPolyhedron.empty (by simp [space_bot]) hU hKU
      (empty_subset _) hε zero_lt_one
  refine ⟨δ, hδ, fun φ hφ => ?_⟩
  have hfix : EqOn φ id (⊥ : Geometry.SimplicialComplex ℝ E).vertices := by
    intro v hv
    change {v} ∈ (⊥ : Geometry.SimplicialComplex ℝ E).faces at hv
    simp only [Geometry.SimplicialComplex.faces_bot, mem_empty_iff_false] at hv
  obtain ⟨h, k, _, _, _, hh, hclose, hzero, hagree, _⟩ := hext φ hφ hfix
  exact ⟨h, hh, hclose, hzero, hagree⟩

open Classical in
theorem exists_small_homeomorph_generalPosition_relative [FiniteDimensional ℝ E]
    (K B L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hBK : B.faces ⊆ K.faces) (hK : IsCombinatorialManifoldWithBoundary 2 K)
    (hL : IsCombinatorialManifoldWithBoundary 2 L) (hdimE : Module.finrank ℝ E = 3)
    (hB : ∀ s ∈ B.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤)
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ (h : E → E) (G : Geometry.SimplicialComplex ℝ E),
      IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧ EqOn h id B.space ∧
        G.faces.Finite ∧ G.space = h '' K.space ∩ L.space ∧
          IsCombinatorialManifoldWithBoundary 1 G ∧
          ∀ x ∈ h '' K.space ∩ L.space, HasPLCrossingAt (h '' K.space) L.space x := by
  have : Finite B.faces := ((Set.toFinite K.faces).subset hBK).to_subtype
  let hc := centroid_mem_openSimplex_of_mem_faces K
  let R := relDerived hBK (IsSubdivision.refl B) hc
  have hR : IsSubdivision R K := relDerived_isSubdivision hBK (IsSubdivision.refl B) hc
  have : Finite R.faces := (relDerived_faces_finite hBK (IsSubdivision.refl B) hc).to_subtype
  have hBR : B.faces ⊆ R.faces := faces_subset_relDerived hBK (IsSubdivision.refl B) hc
  have hRman : IsCombinatorialManifoldWithBoundary 2 R := hK.of_isSubdivision hR
  have hRU : R.space ⊆ U := by rwa [hR.space_eq]
  obtain ⟨δ, hδ, hext⟩ := exists_isPLHomeomorphOn_extension_of_small_vertex_perturbation R hU hRU hε
  have hcard : ∀ s ∈ R.faces, s.card ≤ Module.finrank ℝ E + 1 := by
    intro s hs
    have h := hRman.card_le R hs
    omega
  have hfixed : ∀ s ∈ R.faces, (s : Set E) ⊆ B.vertices →
      AffineIndependent ℝ (fun v : s => id (v : E)) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image id : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
          vectorSpan ℝ (s.image id : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
    intro s hs hsub
    have hsB := mem_faces_of_mem_relDerived_of_forall_singleton_mem hBK (IsSubdivision.refl B)
      hc hs (fun v hv => hsub hv)
    refine ⟨R.indep hs, ?_⟩
    simpa only [Finset.image_id] using hB s hsB
  obtain ⟨φ, hφfix, hφclose, hgood⟩ :=
    exists_small_vertexMap_transverse_relative R L hcard id B.vertices hfixed hδ
  obtain ⟨h, hh, hclose, hzero, hagree⟩ := hext φ (fun v _ => hφclose v)
  have hinj : InjOn (simplicialMap R φ) R.space := by
    intro x hx y hy hxy
    apply hh.bijOn.injOn (mem_univ x) (mem_univ y)
    rw [hagree hx, hagree hy]
    exact hxy
  have hind : ∀ s ∈ R.faces, AffineIndependent ℝ ((↑) : ↥(s.image φ : Set E) → E) := by
    intro s hs
    exact ((affineIndependent_image_iff s φ).mp (hgood s hs).1).2
  let M := simplicialImage R φ hind hinj
  have : Finite M.faces := (simplicialImage_faces_finite R φ hind hinj).to_subtype
  have hMman : IsCombinatorialManifoldWithBoundary 2 M :=
    hRman.of_isPLHomeomorphOn (isPLHomeomorphOn_simplicialImage R φ hind hinj)
  have hMspace : M.space = h '' K.space := by
    rw [simplicialImage_space]
    have himage : simplicialMap R φ '' R.space = h '' R.space := image_congr hagree.symm
    rw [himage, hR.space_eq]
  have htrans : ∀ s ∈ M.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
    rintro _ ⟨s, hs, rfl⟩ t ht hinter
    exact (hgood s hs).2 t ht hinter
  obtain ⟨G, hGfinite, hGspace, hGman⟩ :=
    exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces M L hMman hL hdimE htrans
  rw [hMspace] at hGspace
  refine ⟨h, G, hh, hclose, hzero, ?_, hGfinite, hGspace, hGman, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := B.mem_space_iff.mp hx
    have hxR : x ∈ R.space := R.convexHull_subset_space (hBR hs) hxs
    change h x = x
    rw [hagree hxR, simplicialMap_eq_of_mem R φ (hBR hs) hxs]
    calc ∑ v ∈ s, weights s x v • φ v = ∑ v ∈ s, weights s x v • v := by
          apply Finset.sum_congr rfl
          intro v hv
          rw [hφfix (B.down_closed hs (Finset.singleton_subset_iff.mpr hv)
            (Finset.singleton_nonempty v))]
          rfl
      _ = x := sum_weights_smul hxs
  · intro x hx
    have hxM : x ∈ M.space ∩ L.space := by rwa [hMspace]
    have hcross := hasPLCrossingAt_of_transverse_faces M L hMman hL hdimE htrans hxM
    rwa [hMspace] at hcross

open Classical in
private theorem exists_small_homeomorph_generalPosition_fixing_polyhedron_of_subcomplex
    [FiniteDimensional ℝ E]
    (K B L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hBK : B.faces ⊆ K.faces)
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {Q : Set E} (hQ : IsPolyhedron Q)
    (hBspace : B.space = K.space ∩ Q) {U : Set E} (hU : IsOpen U)
    (hKU : K.space ⊆ U) (hQU : Q ⊆ U) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∃ (h : E → E) (k : NNReal), LipschitzWith k (fun x => h x - x) ∧
      (k : ℝ) < η ∧ k < 1 ∧ IsPLHomeomorphOn h univ univ ∧
      (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧ EqOn h id Q ∧
      ∀ x ∈ h '' K.space ∩ L.space, x ∉ Q → HasPLCrossingAt (h '' K.space) L.space x := by
  have : Finite B.faces := ((Set.toFinite K.faces).subset hBK).to_subtype
  let hc := centroid_mem_openSimplex_of_mem_faces K
  let R := relDerived hBK (IsSubdivision.refl B) hc
  have hR : IsSubdivision R K := relDerived_isSubdivision hBK (IsSubdivision.refl B) hc
  have : Finite R.faces := (relDerived_faces_finite hBK (IsSubdivision.refl B) hc).to_subtype
  have hBR : B.faces ⊆ R.faces := faces_subset_relDerived hBK (IsSubdivision.refl B) hc
  have hRman : IsCombinatorialManifoldWithBoundary 2 R := hK.of_isSubdivision hR
  have hRU : R.space ⊆ U := by rwa [hR.space_eq]
  have hBspaceR : B.space = R.space ∩ Q := by rwa [hR.space_eq]
  obtain ⟨δ, hδ, hext⟩ :=
    exists_lipschitz_displacement_extending_vertex_perturbation_fixing_polyhedron R B hBR
      hQ hBspaceR hU hRU hQU hε hη
  have hcard : ∀ s ∈ R.faces, s.card ≤ Module.finrank ℝ E + 1 := by
    intro s hs
    have h := hRman.card_le R hs
    omega
  obtain ⟨φ, hφfix, hφclose, hgood⟩ := exists_small_vertexMap_transverse_off_fixed R L hcard id
    B.vertices
    (fun s hs _ => R.indep hs) hδ
  obtain ⟨h, k, hklip, hkη, hk1, hh, hclose, hzero, hagree, hfixQ⟩ :=
    hext φ (fun v _ => hφclose v) hφfix
  have hinj : InjOn (simplicialMap R φ) R.space := by
    intro x hx y hy hxy
    apply hh.bijOn.injOn (mem_univ x) (mem_univ y)
    rw [hagree hx, hagree hy]
    exact hxy
  have hind : ∀ s ∈ R.faces, AffineIndependent ℝ ((↑) : ↥(s.image φ : Set E) → E) := by
    intro s hs
    exact ((affineIndependent_image_iff s φ).mp (hgood s hs).1).2
  let M := simplicialImage R φ hind hinj
  have : Finite M.faces := (simplicialImage_faces_finite R φ hind hinj).to_subtype
  have hMman : IsCombinatorialManifoldWithBoundary 2 M :=
    hRman.of_isPLHomeomorphOn (isPLHomeomorphOn_simplicialImage R φ hind hinj)
  have hMspace : M.space = h '' K.space := by
    rw [simplicialImage_space]
    have himage : simplicialMap R φ '' R.space = h '' R.space := image_congr hagree.symm
    rw [himage, hR.space_eq]
  have hfixedHull : ∀ s ∈ R.faces, convexHull ℝ (id '' ((s : Set E) ∩ B.vertices)) ⊆ B.space := by
    intro s hs
    let r := s.filter (fun v => v ∈ B.vertices)
    have hrset : (r : Set E) = (s : Set E) ∩ B.vertices := by
      simp only [r, Finset.coe_filter]
      rfl
    rw [image_id, ← hrset]
    by_cases hrne : r.Nonempty
    · have hrR := R.down_closed hs (Finset.filter_subset _ _) hrne
      have hrB := mem_faces_of_mem_relDerived_of_forall_singleton_mem hBK (IsSubdivision.refl B)
        hc hrR (fun v hv => (Finset.mem_filter.mp hv).2)
      exact B.convexHull_subset_space hrB
    · rw [Finset.not_nonempty_iff_eq_empty.mp hrne, Finset.coe_empty, convexHull_empty]
      exact empty_subset _
  refine ⟨h, k, hklip, hkη, hk1, hh, hclose, hzero, hfixQ, fun x hx hxQ => ?_⟩
  have hxM : x ∈ M.space := hMspace.symm ▸ hx.1
  obtain ⟨u, hu, hxu⟩ := exists_face_mem_openSimplex M hxM
  obtain ⟨t, ht, hxt⟩ := exists_face_mem_openSimplex L hx.2
  have htrans : vectorSpan ℝ (u : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
    obtain ⟨s, hs, rfl⟩ := hu
    rcases (hgood s hs).2 t ht with htop | hsub
    · exact htop
    · exact False.elim (hxQ ((hBspace ▸ hfixedHull s hs (hsub
        ⟨DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxu, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt⟩)).2))
  have hcross := hasPLCrossingAt_of_transverse_face M L hMman hL hdimE hu ht hxu hxt htrans
  rwa [hMspace] at hcross

open Classical in
theorem exists_small_homeomorph_generalPosition_off_polyhedron_with_lipschitz_displacement
    [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {Q : Set E} (hQ : IsPolyhedron Q)
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) (hQU : Q ⊆ U)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∃ (h : E → E) (k : NNReal), LipschitzWith k (fun x => h x - x) ∧
      (k : ℝ) < η ∧ k < 1 ∧ IsPLHomeomorphOn h univ univ ∧
      (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧ EqOn h id Q ∧
      ∀ x ∈ h '' K.space ∩ L.space, x ∉ Q → HasPLCrossingAt (h '' K.space) L.space x := by
  obtain ⟨R, hR, hRfinite, hBspace⟩ := exists_isSubdivision_restrict_space K
    ((isPolyhedron_space K).inter hQ) inter_subset_left
  let _ := hRfinite.to_subtype
  have hBspaceR : (restrict R (K.space ∩ Q)).space = R.space ∩ Q := by
    rwa [hR.space_eq]
  obtain ⟨h, k, hklip, hkη, hk1, hh, hclose, hzero, hfix, hcross⟩ :=
    exists_small_homeomorph_generalPosition_fixing_polyhedron_of_subcomplex R
      (restrict R (K.space ∩ Q)) L (restrict_faces_subset R (K.space ∩ Q))
      (hK.of_isSubdivision hR) hL hdimE hQ hBspaceR hU
      (by rwa [hR.space_eq]) hQU hε hη
  rw [hR.space_eq] at hcross
  exact ⟨h, k, hklip, hkη, hk1, hh, hclose, hzero, hfix, hcross⟩

open Classical in
theorem exists_small_homeomorph_generalPosition_off_subcomplex [FiniteDimensional ℝ E]
    (K B L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hBK : B.faces ⊆ K.faces)
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧
      EqOn h id Uᶜ ∧ EqOn h id B.space ∧
        ∀ x ∈ h '' K.space ∩ L.space, x ∉ B.space → HasPLCrossingAt (h '' K.space) L.space x := by
  have : Finite B.faces := ((Set.toFinite K.faces).subset hBK).to_subtype
  obtain ⟨h, k, _, _, _, hh, hclose, hzero, hfix, hcross⟩ :=
    exists_small_homeomorph_generalPosition_off_polyhedron_with_lipschitz_displacement K L
      hK hL hdimE (isPolyhedron_space B) hU hKU
      ((space_mono_of_faces_subset hBK).trans hKU) hε zero_lt_one
  exact ⟨h, hh, hclose, hzero, hfix, hcross⟩

end DifferentialGeometry.Topology.PiecewiseLinear
