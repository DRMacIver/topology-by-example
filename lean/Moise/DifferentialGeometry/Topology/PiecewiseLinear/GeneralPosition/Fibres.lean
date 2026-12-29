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

public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.Cofaces

@[expose] public section

open Set Topology Metric

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def HasPLCrossingAt (A B : Set E) (x : E) : Prop :=
  ∃ (U V : Set E) (h : E → E) (P Q : Submodule ℝ E) (α β : E →ₗ[ℝ] ℝ),
    IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ IsPLHomeomorphOn h U V ∧ h x = 0 ∧
      Module.finrank ℝ P = 2 ∧ Module.finrank ℝ Q = 2 ∧
      Module.finrank ℝ (P ⊓ Q : Submodule ℝ E) = 1 ∧ P ⊔ Q = ⊤ ∧
      (α = 0 ∨ ∃ u ∈ P ⊓ Q, α u ≠ 0) ∧ (β = 0 ∨ ∃ u ∈ P ⊓ Q, β u ≠ 0) ∧
      (α = 0 ∨ β = 0) ∧ ∀ᶠ y in 𝓝 x,
        (y ∈ A ↔ h y ∈ P ∧ 0 ≤ α (h y)) ∧ (y ∈ B ↔ h y ∈ Q ∧ 0 ≤ β (h y))

protected theorem HasPLCrossingAt.symm {A B : Set E} {x : E} (hAB : HasPLCrossingAt A B x) :
    HasPLCrossingAt B A x := by
  obtain ⟨U, V, h, P, Q, α, β, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hα, hβ, hzero, hlocal⟩ := hAB
  refine ⟨U, V, h, Q, P, β, α, hU, hV, hxU, hh, hhx, hQ, hP, ?_, ?_, ?_, ?_, hzero.symm, ?_⟩
  · exact (congrArg (fun R : Submodule ℝ E => Module.finrank ℝ R) (inf_comm Q P)).trans hI
  · simpa only [sup_comm] using hsup
  · simpa only [inf_comm] using hβ
  · simpa only [inf_comm] using hα
  · filter_upwards [hlocal] with y hy
    exact hy.symm

open Classical in
theorem hasPLCrossingAt_of_codimension_one [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsc : s.card = 2) (htc : t.card = 3) {x : E} (hxs : x ∈ Analysis.Convex.openSimplex s)
    (hxt : x ∈ Analysis.Convex.openSimplex t)
    (hcompl : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))) :
    HasPLCrossingAt K.space L.space x := by
  let S := vectorSpan ℝ (s : Set E)
  let T := vectorSpan ℝ (t : Set E)
  have hSdim : Module.finrank ℝ S = 1 := by
    have h := (K.indep hs).finrank_vectorSpan (show Fintype.card s = 1 + 1 by
      simpa only [Fintype.card_coe] using hsc)
    have hrange : Set.range ((↑) : s → E) = (s : Set E) := by ext y; simp
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : s → E))) = 1 at h
    rwa [hrange] at h
  have hTdim : Module.finrank ℝ T = 2 := by
    have h := (L.indep ht).finrank_vectorSpan (show Fintype.card t = 2 + 1 by
      simpa only [Fintype.card_coe] using htc)
    have hrange : Set.range ((↑) : t → E) = (t : Set E) := by ext y; simp
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : t → E))) = 2 at h
    rwa [hrange] at h
  have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
    intro u hu _
    rw [htc]
    exact hL.card_le L hu
  obtain ⟨u, h, huT, hu, hh, hhx, hT, hmodel⟩ :=
    exists_isPLHomeomorphOn_linearize_codimension_one K hK hs hsc hxs T hcompl
  have huS : u ∉ S := fun h => hu (Submodule.disjoint_def.mp hcompl.disjoint _ h huT)
  let P : Submodule ℝ E := S ⊔ Submodule.span ℝ {u}
  have huP : u ∈ P := Submodule.mem_sup_right (Submodule.subset_span (Set.mem_singleton u))
  have hspan1 : Module.finrank ℝ (Submodule.span ℝ ({u} : Set E)) = 1 := finrank_span_singleton hu
  have hI0 : Module.finrank ℝ (S ⊓ Submodule.span ℝ {u} : Submodule ℝ E) = 0 :=
    Submodule.finrank_eq_zero.mpr (disjoint_iff.mp (Submodule.disjoint_span_singleton_of_notMem
      huS))
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq S (Submodule.span ℝ {u})
  have hPdim : Module.finrank ℝ P = 2 := by
    change Module.finrank ℝ P + Module.finrank ℝ (S ⊓ Submodule.span ℝ {u} : Submodule ℝ E) =
      Module.finrank ℝ S + Module.finrank ℝ (Submodule.span ℝ ({u} : Set E)) at hdim
    omega
  have hPQT : P ⊔ T = ⊤ := by
    apply top_unique
    rw [← hcompl.sup_eq_top]
    exact sup_le_sup le_sup_left le_rfl
  have hdimPT := Submodule.finrank_sup_add_finrank_inf_eq P T
  rw [hPQT] at hdimPT
  have hIdim : Module.finrank ℝ (P ⊓ T : Submodule ℝ E) = 1 := by
    have hdim' : Module.finrank ℝ E + Module.finrank ℝ (P ⊓ T : Submodule ℝ E) =
        Module.finrank ℝ P + Module.finrank ℝ T := by simpa using hdimPT
    omega
  have hLmodel : ∀ᶠ y in 𝓝 x, y ∈ L.space ↔ h y ∈ T := by
    filter_upwards [eventually_mem_space_iff_sub_mem_vectorSpan L ht htmax hxt] with y hy
    exact hy.trans (hT y)
  rcases hmodel with hfull | hhalf
  · refine ⟨univ, univ, h, P, T, 0, 0, isOpen_univ, isOpen_univ, mem_univ x,
      hh, hhx, hPdim, hTdim, hIdim, hPQT, Or.inl rfl, Or.inl rfl, Or.inl rfl, ?_⟩
    filter_upwards [hfull, hLmodel] with y hyK hyL
    constructor
    · simpa only [LinearMap.zero_apply, le_refl, and_true] using hyK
    · simpa only [LinearMap.zero_apply, le_refl, and_true] using hyL
  · obtain ⟨ℓ, _, hℓu, hℓmodel⟩ := exists_linearMap_eq_one_halfSpace S huS
    have hℓne : ℓ u ≠ 0 := by rw [hℓu]; norm_num
    refine ⟨univ, univ, h, P, T, ℓ, 0, isOpen_univ, isOpen_univ, mem_univ x,
      hh, hhx, hPdim, hTdim, hIdim, hPQT, Or.inr ⟨u, ⟨huP, huT⟩, hℓne⟩,
        Or.inl rfl, Or.inr rfl, ?_⟩
    filter_upwards [hhalf, hLmodel] with y hyK hyL
    constructor
    · exact hyK.trans (hℓmodel (h y))
    · simpa only [LinearMap.zero_apply, le_refl, and_true] using hyL

open Classical in
theorem hasPLCrossingAt_of_transverse_face [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    {x : E} (hxs : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t)
    (hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    HasPLCrossingAt K.space L.space x := by
  have hfaceRank : ∀ (P : Geometry.SimplicialComplex ℝ E) (u : Finset E), u ∈ P.faces →
      Module.finrank ℝ (vectorSpan ℝ (u : Set E)) + 1 = u.card := by
    intro P u hu
    obtain ⟨v, hv⟩ := P.nonempty_of_mem_faces hu
    have : Nonempty u := ⟨⟨v, hv⟩⟩
    have hrange : Set.range ((↑) : u → E) = (u : Set E) := by ext y; simp
    have h := (P.indep hu).finrank_vectorSpan_add_one
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : u → E))) + 1 = Fintype.card u at h
    rw [hrange] at h
    simpa only [Fintype.card_coe] using h
  have hsRank := hfaceRank K s hs
  have htRank := hfaceRank L t ht
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq
    (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))
  rw [hst] at hdim
  have hdim' : Module.finrank ℝ E +
      Module.finrank ℝ (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) =
        Module.finrank ℝ (vectorSpan ℝ (s : Set E)) +
          Module.finrank ℝ (vectorSpan ℝ (t : Set E)) := by simpa using hdim
  have hsbound := hK.card_le K hs
  have htbound := hL.card_le L ht
  have hcases : (s.card = 2 ∧ t.card = 3) ∨ (s.card = 3 ∧ t.card = 2) ∨
      (s.card = 3 ∧ t.card = 3) := by omega
  rcases hcases with ⟨hsc, htc⟩ | ⟨hsc, htc⟩ | ⟨hsc, htc⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    exact hasPLCrossingAt_of_codimension_one K L hK hL hdimE hs ht hsc htc hxs hxt
      (IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst)
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    exact (hasPLCrossingAt_of_codimension_one L K hL hK hdimE ht hs htc hsc hxt hxs
      (IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst).symm).symm
  · have hSdim : Module.finrank ℝ (vectorSpan ℝ (s : Set E)) = 2 := by omega
    have hTdim : Module.finrank ℝ (vectorSpan ℝ (t : Set E)) = 2 := by omega
    have hIdim : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 1 := by omega
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    have hh : IsPLHomeomorphOn (fun y : E => y - x) univ univ := by
      simpa only [sub_eq_add_neg] using isPLHomeomorphOn_add_const (-x)
    refine ⟨univ, univ, fun y => y - x, vectorSpan ℝ (s : Set E), vectorSpan ℝ (t : Set E),
      0, 0, isOpen_univ, isOpen_univ, mem_univ x, hh, sub_self x, hSdim, hTdim, hIdim, hst,
        Or.inl rfl, Or.inl rfl, Or.inl rfl, ?_⟩
    filter_upwards [eventually_mem_space_iff_sub_mem_vectorSpan K hs hsmax hxs,
      eventually_mem_space_iff_sub_mem_vectorSpan L ht htmax hxt] with y hyK hyL
    constructor
    · simpa only [LinearMap.zero_apply, le_refl, and_true] using hyK
    · simpa only [LinearMap.zero_apply, le_refl, and_true] using hyL

open Classical in
theorem hasPLCrossingAt_of_transverse_faces [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3)
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤)
    {x : E} (hx : x ∈ K.space ∩ L.space) : HasPLCrossingAt K.space L.space x := by
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hx.1
  obtain ⟨t, ht, hxt⟩ := exists_face_mem_openSimplex L hx.2
  have hst := htrans s hs t ht ⟨x, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxs,
    DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt⟩
  exact hasPLCrossingAt_of_transverse_face K L hK hL hdimE hs ht hxs hxt hst

open Classical in
theorem exists_small_homeomorph_generalPosition [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hL : IsCombinatorialManifoldWithBoundary 2 L)
    (hdimE : Module.finrank ℝ E = 3) {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (h : E → E) (G : Geometry.SimplicialComplex ℝ E),
      IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧
        G.faces.Finite ∧ G.space = h '' K.space ∩ L.space ∧
          IsCombinatorialManifoldWithBoundary 1 G ∧
          ∀ x ∈ h '' K.space ∩ L.space, HasPLCrossingAt (h '' K.space) L.space x := by
  obtain ⟨a, h, _, hh, hclose, hfix, hKA, htrans⟩ :=
    exists_small_homeomorph_transverse_affineImage K L hU hKU hε
  let A := AffineEquiv.constVAdd ℝ E a
  let K' := affineImage K A
  have : Finite K'.faces := (affineImage_faces_finite K A).to_subtype
  have hK' : IsCombinatorialManifoldWithBoundary 2 K' :=
    hK.of_isPLHomeomorphOn (isPLHomeomorphOn_affineImage K A)
  obtain ⟨G, hGfin, hGspace, hGman⟩ :=
    exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces K' L hK' hL hdimE htrans
  rw [hKA] at hGspace
  refine ⟨h, G, hh, hclose, hfix, hGfin, hGspace, hGman, ?_⟩
  intro x hx
  have hx' : x ∈ K'.space ∩ L.space := by rw [hKA]; exact hx
  have hcross := hasPLCrossingAt_of_transverse_faces K' L hK' hL hdimE htrans hx'
  rwa [hKA] at hcross

open Classical in
theorem exists_continuousLinearMap_injOn [FiniteDimensional ℝ E] {A : Set E}
    (hA : A.Finite) (ℓ₀ : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ ℓ : E →L[ℝ] ℝ, dist ℓ ℓ₀ < ε ∧ Set.InjOn ℓ A := by
  have : Finite A := hA.to_subtype
  let I := {p : A × A // p.1 ≠ p.2}
  let B : I → AffineSubspace ℝ (E →L[ℝ] ℝ) := fun i =>
    (LinearMap.ker ((ContinuousLinearMap.apply ℝ ℝ
      ((i.1.1 : E) - (i.1.2 : E))).toLinearMap)).toAffineSubspace
  have hB : ∀ i, B i ≠ ⊤ := by
    intro i hi
    have hd : (i.1.1 : E) - (i.1.2 : E) ≠ 0 := fun h =>
      i.2 (Subtype.ext (sub_eq_zero.mp h))
    obtain ⟨f, _, hf⟩ := LinearMap.exists_extend_of_notMem
      (0 : (⊥ : Submodule ℝ E) →ₗ[ℝ] ℝ) (by simpa using hd) 1
    have hmem : LinearMap.toContinuousLinearMap f ∈ B i := by rw [hi]; trivial
    change f ((i.1.1 : E) - (i.1.2 : E)) = 0 at hmem
    rw [hf] at hmem
    exact one_ne_zero hmem
  obtain ⟨ℓ, hclose, havoid⟩ := exists_mem_ball_notMem_affineSubspaces B hB hε
  refine ⟨ℓ, hclose, fun x hx y hy hxy => ?_⟩
  by_contra hne
  let i : I := ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun h => hne (congrArg Subtype.val h)⟩
  apply havoid i
  change ℓ (x - y) = 0
  rw [map_sub, hxy, sub_self]

theorem add_smul_sub_mem_openSimplex {s : Finset E} {x y : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hy : y ∈ convexHull ℝ (s : Set E))
    {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1) : x + r • (y - x) ∈ Analysis.Convex.openSimplex s := by
  obtain ⟨α, hαpos, hαsum, hαx⟩ := hx
  obtain ⟨β, hβpos, hβsum, hβy⟩ := mem_convexHull_iff_exists_weights.mp hy
  refine ⟨fun v => (1 - r) * α v + r * β v, fun v hv => ?_, ?_, ?_⟩
  · exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hr1) (hαpos v hv))
      (mul_nonneg hr (hβpos v hv))
  · rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hαsum, hβsum]
    ring
  · simp_rw [add_smul, mul_smul]
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, ← Finset.smul_sum, hαx, hβy]
    simp only [sub_smul, one_smul, smul_sub]
    abel

open Classical in
theorem exists_affineIndependent_openSimplex_superset [FiniteDimensional ℝ E]
    (n : ℕ) (hn : Module.finrank ℝ E = n) {C : Set E} (hC : Bornology.IsBounded C) :
    ∃ T : Finset E, AffineIndependent ℝ ((↑) : T → E) ∧ T.card = n + 1 ∧
      C ⊆ Analysis.Convex.openSimplex T := by
  obtain ⟨S, hS, hScard, h0, _, hnhds⟩ := exists_openSimplex_nhds n hn (0 : E) Filter.univ_mem
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hnhds
  obtain ⟨R, hR⟩ := hC.subset_ball (0 : E)
  let a : ℝ := 2 * (|R| + 1) / r
  have ha : 0 < a := by dsimp [a]; positivity
  let A : E →ᵃ[ℝ] E := a • AffineMap.id ℝ E
  have hA : ∀ x, A x = a • x := fun _ => rfl
  have hAinj : Function.Injective A := fun _ _ h => smul_right_injective E ha.ne' h
  refine ⟨S.image A, affineIndependent_image_of_injOn_convexHull A hS hAinj.injOn, ?_, ?_⟩
  · rw [Finset.card_image_of_injective _ hAinj, hScard]
  · intro y hy
    have hyR : ‖y‖ < |R| + 1 := by
      have hy' : ‖y‖ < R := by simpa only [Metric.mem_ball, dist_zero_right] using hR hy
      linarith [le_abs_self R]
    have hnorm : ‖(2 : ℝ) • (a⁻¹ • y)‖ < r := by
      rw [norm_smul, norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2),
        Real.norm_of_nonneg (inv_nonneg.mpr ha.le)]
      have haeq : a * r = 2 * (|R| + 1) := by dsimp [a]; exact div_mul_cancel₀ _ hr.ne'
      apply (mul_lt_mul_iff_right₀ ha).mp
      calc a * (2 * (a⁻¹ * ‖y‖)) = 2 * ‖y‖ := by field_simp
        _ < 2 * (|R| + 1) := by linarith
        _ = a * r := haeq.symm
    have hz : a⁻¹ • y ∈ Analysis.Convex.openSimplex S := by
      have h := add_smul_sub_mem_openSimplex h0
        (hball (by simpa only [Metric.mem_ball, dist_zero_right] using hnorm))
        (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (1 : ℝ) / 2 < 1)
      simpa only [sub_zero, zero_add, smul_smul, show (1 : ℝ) / 2 * (2 * a⁻¹) = a⁻¹ by ring] using h
    obtain ⟨w, hwpos, hwsum, hwy⟩ := hz
    rw [mem_openSimplex_image_iff hAinj.injOn]
    refine ⟨w, hwpos, hwsum, ?_⟩
    rw [← affineMap_apply_sum_smul_comp A (fun v => v) hwsum, hwy, hA, smul_smul,
      mul_inv_cancel₀ ha.ne', one_smul]

theorem sup_ker_eq_top_of_apply_ne_zero {V : Type*} [AddCommGroup V] [Module ℝ V]
    (S : Submodule ℝ V) (ℓ : V →ₗ[ℝ] ℝ) {w : V} (hw : w ∈ S) (hℓw : ℓ w ≠ 0) :
    S ⊔ LinearMap.ker ℓ = ⊤ := by
  apply top_unique
  intro z _
  refine Submodule.mem_sup.mpr ⟨(ℓ z / ℓ w) • w, S.smul_mem _ hw,
    z - (ℓ z / ℓ w) • w, ?_, by abel⟩
  change ℓ (z - (ℓ z / ℓ w) • w) = 0
  rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hℓw, sub_self]

open Classical in
theorem exists_affineIndependent_openSimplex_superset_of_subset_fiber [FiniteDimensional ℝ E]
    {n : ℕ} (hn : Module.finrank ℝ E = n + 1) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    {r : ℝ} {C : Set E} (hC : Bornology.IsBounded C) (hCr : C ⊆ {x | ℓ x = r}) :
    ∃ T : Finset E, AffineIndependent ℝ ((↑) : T → E) ∧ T.card = n + 1 ∧
      C ⊆ Analysis.Convex.openSimplex T ∧ convexHull ℝ (T : Set E) ⊆ {x | ℓ x = r} ∧
        vectorSpan ℝ (T : Set E) = LinearMap.ker ℓ := by
  obtain ⟨x₀, hx₀⟩ := DFunLike.ne_iff.mp hℓ
  rw [LinearMap.zero_apply] at hx₀
  let v : E := (ℓ x₀)⁻¹ • x₀
  have hv : ℓ v = 1 := by dsimp [v]; rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hx₀]
  have hrange : LinearMap.range ℓ = ⊤ := LinearMap.range_eq_top.mpr fun c =>
    ⟨c • v, by rw [map_smul, hv, smul_eq_mul, mul_one]⟩
  have hdim : Module.finrank ℝ (LinearMap.ker ℓ) = n := by
    have h := LinearMap.finrank_range_add_finrank_ker ℓ
    rw [hrange, finrank_top, Module.finrank_self, hn] at h
    omega
  let π : E →ₗ[ℝ] LinearMap.ker ℓ :=
    { toFun := fun x => ⟨x - ℓ x • v, by
        rw [LinearMap.mem_ker, map_sub, map_smul, hv, smul_eq_mul, mul_one, sub_self]⟩
      map_add' := fun x y => by
        apply Subtype.ext
        change x + y - ℓ (x + y) • v = (x - ℓ x • v) + (y - ℓ y • v)
        rw [map_add, add_smul]
        abel
      map_smul' := fun c x => by
        apply Subtype.ext
        change c • x - ℓ (c • x) • v = c • (x - ℓ x • v)
        simp only [map_smul, smul_eq_mul, smul_sub, smul_smul, v, mul_assoc] }
  obtain ⟨S, hS, hScard, hCS⟩ := exists_affineIndependent_openSimplex_superset n hdim
    ((LinearMap.toContinuousLinearMap π).lipschitzWith.isBounded_image hC)
  let A : LinearMap.ker ℓ →ᵃ[ℝ] E :=
    (LinearMap.ker ℓ).subtype.toAffineMap + AffineMap.const ℝ (LinearMap.ker ℓ) (r • v)
  have hA : ∀ w, A w = (w : E) + r • v := fun _ => rfl
  have hAinj : Function.Injective A := fun _ _ h => Subtype.ext (add_right_cancel h)
  let T : Finset E := S.image A
  have hT : AffineIndependent ℝ ((↑) : T → E) :=
    affineIndependent_image_of_injOn_convexHull A hS hAinj.injOn
  have hTcard : T.card = n + 1 := by
    dsimp [T]
    rw [Finset.card_image_of_injective _ hAinj, hScard]
  have hTlevel : ∀ w ∈ T, ℓ w = r := by
    intro w hw
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hw
    rw [hA, map_add, map_smul, hv, smul_eq_mul, mul_one,
      show ℓ (z : E) = 0 from z.2, zero_add]
  have hspan : vectorSpan ℝ (T : Set E) ≤ LinearMap.ker ℓ := by
    rw [vectorSpan_def]
    apply Submodule.span_le.mpr
    rintro _ ⟨y, hy, z, hz, rfl⟩
    change ℓ (y - z) = 0
    rw [map_sub, hTlevel y hy, hTlevel z hz, sub_self]
  refine ⟨T, hT, hTcard, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨w, hwpos, hwsum, hwx⟩ := hCS ⟨x, hx, rfl⟩
    rw [mem_openSimplex_image_iff hAinj.injOn]
    refine ⟨w, hwpos, hwsum, ?_⟩
    rw [← affineMap_apply_sum_smul_comp A (fun z => z) hwsum, hwx, hA]
    change x - ℓ x • v + r • v = x
    rw [hCr hx, sub_add_cancel]
  · intro x hx
    obtain ⟨w, _, hwsum, hwx⟩ := mem_convexHull_iff_exists_weights.mp hx
    change ℓ x = r
    rw [← hwx, map_sum]
    simp_rw [map_smul, smul_eq_mul]
    calc ∑ y ∈ T, w y * ℓ y = ∑ y ∈ T, w y * r :=
        Finset.sum_congr rfl fun y hy => by rw [hTlevel y hy]
      _ = r := by rw [← Finset.sum_mul, hwsum, one_mul]
  · apply Submodule.eq_of_le_of_finrank_eq hspan
    have h := hT.finrank_vectorSpan (show Fintype.card T = n + 1 by
      simpa only [Fintype.card_coe] using hTcard)
    have hrangeT : Set.range ((↑) : T → E) = (T : Set E) := by ext x; simp
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : T → E))) = n at h
    rw [hrangeT] at h
    exact h.trans hdim.symm

protected theorem HasPLCrossingAt.congr {A B A' B' : Set E} {x : E} (hAB : HasPLCrossingAt A B x)
    (hA : ∀ᶠ y in 𝓝 x, y ∈ A ↔ y ∈ A') (hB : ∀ᶠ y in 𝓝 x, y ∈ B ↔ y ∈ B') :
    HasPLCrossingAt A' B' x := by
  obtain ⟨U, V, h, P, Q, α, β, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hα, hβ, hzero, hlocal⟩ := hAB
  refine ⟨U, V, h, P, Q, α, β, hU, hV, hxU, hh, hhx, hP, hQ, hI, hsup, hα, hβ, hzero, ?_⟩
  filter_upwards [hlocal, hA, hB] with y hy hyA hyB
  exact ⟨hyA.symm.trans hy.1, hyB.symm.trans hy.2⟩

theorem vectorSpan_sup_ker_eq_top_of_mem_fiber (K : Geometry.SimplicialComplex ℝ E)
    (ℓ : E →ₗ[ℝ] ℝ) {r : ℝ} (hr : ∀ v, {v} ∈ K.faces → ℓ v ≠ r)
    {s : Finset E} (hs : s ∈ K.faces) {x : E} (hx : x ∈ convexHull ℝ (s : Set E))
    (hxr : ℓ x = r) : vectorSpan ℝ (s : Set E) ⊔ LinearMap.ker ℓ = ⊤ := by
  obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hs
  have hvface := K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)
  have hd : x - v ∈ vectorSpan ℝ (s : Set E) := by
    have h := AffineSubspace.vsub_mem_direction (convexHull_subset_affineSpan _ hx)
      (subset_affineSpan ℝ (s : Set E) hv)
    simpa only [direction_affineSpan, vsub_eq_sub] using h
  refine sup_ker_eq_top_of_apply_ne_zero _ ℓ hd ?_
  rw [map_sub, hxr]
  exact sub_ne_zero.mpr (Ne.symm (hr v hvface))

open Classical in
theorem exists_simplex_containing_fiber [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {n : ℕ}
    (hdimE : Module.finrank ℝ E = n + 1) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0) (r : ℝ) :
    ∃ T : Finset E, AffineIndependent ℝ ((↑) : T → E) ∧ T.card = n + 1 ∧
      K.space ∩ convexHull ℝ (T : Set E) = K.space ∩ {x | ℓ x = r} ∧
      K.space ∩ {x | ℓ x = r} ⊆ Analysis.Convex.openSimplex T ∧
      convexHull ℝ (T : Set E) ⊆ {x | ℓ x = r} ∧
      vectorSpan ℝ (T : Set E) = LinearMap.ker ℓ := by
  have hcompact : IsCompact (K.space ∩ {x | ℓ x = r}) :=
    (isPolyhedron_space K).isCompact.inter_right
      (isClosed_eq ℓ.continuous_of_finiteDimensional continuous_const)
  obtain ⟨T, hT, hTcard, hKT, hTlevel, hspan⟩ :=
    exists_affineIndependent_openSimplex_superset_of_subset_fiber hdimE ℓ hℓ hcompact.isBounded
      inter_subset_right
  have hspace : K.space ∩ convexHull ℝ (T : Set E) = K.space ∩ {x | ℓ x = r} :=
    Set.Subset.antisymm (fun _ hx => ⟨hx.1, hTlevel hx.2⟩)
      (fun _ hx => ⟨hx.1, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ (hKT hx)⟩)
  exact ⟨T, hT, hTcard, hspace, hKT, hTlevel, hspan⟩

open Classical in
theorem exists_simplex_transverse_fiber [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {n : ℕ}
    (hdimE : Module.finrank ℝ E = n + 1) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    {r : ℝ} (hr : ∀ v, {v} ∈ K.faces → ℓ v ≠ r) :
    ∃ (T : Finset E) (hT : AffineIndependent ℝ ((↑) : T → E)), T.card = n + 1 ∧
      K.space ∩ convexHull ℝ (T : Set E) = K.space ∩ {x | ℓ x = r} ∧
      K.space ∩ {x | ℓ x = r} ⊆ Analysis.Convex.openSimplex T ∧
      vectorSpan ℝ (T : Set E) = LinearMap.ker ℓ ∧
      ∀ s ∈ K.faces, ∀ t ∈ (simplexComplex T hT).faces,
        (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
          vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
  obtain ⟨T, hT, hTcard, hspace, hKT, hTlevel, hspan⟩ :=
    exists_simplex_containing_fiber K hdimE ℓ hℓ r
  refine ⟨T, hT, hTcard, hspace, hKT, hspan, ?_⟩
  intro s hs t ht ⟨x, hxs, hxt⟩
  have hxT : x ∈ convexHull ℝ (T : Set E) :=
    convexHull_mono (Finset.coe_subset.mpr ht.2) hxt
  have hxr : ℓ x = r := hTlevel hxT
  have hxopen := hKT ⟨K.convexHull_subset_space hs hxs, hxr⟩
  have hTne : T.Nonempty := nonempty_of_mem_openSimplex hxopen
  have hTt := face_subset_of_mem_openSimplex_of_mem_convexHull (simplexComplex T hT)
    ⟨hTne, Finset.Subset.refl T⟩ ht hxopen hxt
  have htT : t = T := Finset.Subset.antisymm ht.2 hTt
  rw [htT, hspan]
  exact vectorSpan_sup_ker_eq_top_of_mem_fiber K ℓ hr hs hxs hxr

open Classical in
theorem exists_isCombinatorialManifoldWithBoundary_fiber [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) {n : ℕ}
    (hdimE : Module.finrank ℝ E = n + 2) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    {r : ℝ} (hr : ∀ v, {v} ∈ K.faces → ℓ v ≠ r) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
      G.space = K.space ∩ {x | ℓ x = r} ∧ IsCombinatorialManifoldWithBoundary 1 G := by
  obtain ⟨T, hT, hTcard, hspace, _, _, htrans⟩ :=
    exists_simplex_transverse_fiber K (show Module.finrank ℝ E = (n + 1) + 1 by omega) ℓ hℓ hr
  let L := simplexComplex T hT
  have : Finite L.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  have hLball : IsPLBall (n + 1) L.space := by
    rw [hLspace]
    exact isPLBall_convexHull_of_affineIndependent _ hT hTcard
  obtain ⟨G, hGfin, hGspace, hGman⟩ :=
    exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces K L hK
      hLball.isCombinatorialManifoldWithBoundary (show Module.finrank ℝ E = 1 + n + 1 by omega)
        htrans
  rw [hLspace, hspace] at hGspace
  exact ⟨G, hGfin, hGspace, hGman⟩

open Classical in
theorem exists_generalPosition_fiber [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hdimE : Module.finrank ℝ E = 3)
    (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0) {r : ℝ} (hr : ∀ v, {v} ∈ K.faces → ℓ v ≠ r) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
      G.space = K.space ∩ {x | ℓ x = r} ∧ IsCombinatorialManifoldWithBoundary 1 G ∧
      ∀ x ∈ K.space ∩ {y | ℓ y = r}, HasPLCrossingAt K.space {y | ℓ y = r} x := by
  obtain ⟨T, hT, hTcard, hspace, hKT, hspan, htrans⟩ :=
    exists_simplex_transverse_fiber K hdimE ℓ hℓ hr
  let L := simplexComplex T hT
  have : Finite L.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  have hLball : IsPLBall 2 L.space := by
    rw [hLspace]
    exact isPLBall_convexHull_of_affineIndependent _ hT hTcard
  have hL := hLball.isCombinatorialManifoldWithBoundary
  have hKL : K.space ∩ L.space = K.space ∩ {x | ℓ x = r} := by rw [hLspace, hspace]
  obtain ⟨G, hGfin, hGspace, hGman⟩ :=
    exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces K L hK hL hdimE htrans
  refine ⟨G, hGfin, hGspace.trans hKL, hGman, ?_⟩
  intro x hx
  have hxKL : x ∈ K.space ∩ L.space := by rw [hKL]; exact hx
  have hcross := hasPLCrossingAt_of_transverse_faces K L hK hL hdimE htrans hxKL
  apply hcross.congr (Filter.Eventually.of_forall fun _ => Iff.rfl)
  filter_upwards [eventually_mem_convexHull_iff_sub_mem_vectorSpan hT (hKT hx)] with y hy
  rw [hLspace]
  refine hy.trans ?_
  rw [hspan]
  change ℓ (y - x) = 0 ↔ ℓ y = r
  rw [map_sub, hx.2, sub_eq_zero]

open Classical in
theorem isCombinatorialManifold_one_iff [FiniteDimensional ℝ E]
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] :
    IsCombinatorialManifold 1 G ↔ (∀ s ∈ G.faces, s.card ≤ 2) ∧
      ∀ v, {v} ∈ G.faces → ∃ a b, a ≠ b ∧ {w | w ≠ v ∧ {v, w} ∈ G.faces} = {a, b} := by
  constructor
  · intro hG
    have hcard : ∀ s ∈ G.faces, s.card ≤ 2 := fun s hs => hG.card_le G hs
    refine ⟨hcard, fun v hv => ?_⟩
    have hlink : IsPLSphere 0 (SimplicialComplex.geometricLink G {v}).space := hG v hv
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard v] at hlink
    exact isPLSphere_zero_iff.mp hlink
  · rintro ⟨hcard, hneighbors⟩ v hv
    change IsPLSphere 0 (SimplicialComplex.geometricLink G {v}).space
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard v]
    exact isPLSphere_zero_iff.mpr (hneighbors v hv)

open Classical in
theorem IsCombinatorialManifold.codimension_one_cofaces [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifold (n + 1) K) {s : Finset E} (hs : s ∈ K.faces)
    (hcard : s.card = n + 1) :
    ∃ a b, a ≠ b ∧ {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b} := by
  apply hK.isCombinatorialManifoldWithBoundary.codimension_one_cofaces_of_notMem_boundary K hs hcard
  rw [hK.boundaryComplex_faces_eq_empty K]
  exact Set.notMem_empty s

open Classical in
theorem neighbors_eq_pair_of_transverse_codimension_one [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] {n : ℕ}
    (hK : IsCombinatorialManifold (n + 1) K)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2) (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (hscard : s.card = n + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  obtain ⟨a, b, hab, habset⟩ := hK.codimension_one_cofaces K hs hscard
  exact neighbors_eq_pair_of_transverse_cofaces K L G hcard hspace hcarrier
    hs ht hsbound htmax hx hxt hxG htrans hab habset

open Classical in
theorem neighbors_eq_pair_of_transverse_maximal_face [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] {m n : ℕ}
    (hK : IsCombinatorialManifold (m + 1) K) (hdimE : Module.finrank ℝ E = m + n + 1)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2) (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (htcard : t.card = n + 2)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x : E}
    (hxs : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  obtain ⟨v, hv⟩ := K.nonempty_of_mem_faces hs
  have : Nonempty s := ⟨⟨v, hv⟩⟩
  have hrange : Set.range ((↑) : s → E) = (s : Set E) := by ext y; simp
  have hsRank := (K.indep hs).finrank_vectorSpan_add_one
  change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : s → E))) + 1 = Fintype.card s at hsRank
  rw [hrange] at hsRank
  have hsRank' : Module.finrank ℝ (vectorSpan ℝ (s : Set E)) + 1 = s.card := by
    simpa only [Fintype.card_coe] using hsRank
  have htRank := (L.indep ht).finrank_vectorSpan (show Fintype.card t = (n + 1) + 1 by
    simpa only [Fintype.card_coe] using htcard)
  have hranget : Set.range ((↑) : t → E) = (t : Set E) := by ext y; simp
  change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : t → E))) = n + 1 at htRank
  rw [hranget] at htRank
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq
    (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))
  rw [hst] at hdim
  have hdim' : Module.finrank ℝ E +
      Module.finrank ℝ (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) =
        Module.finrank ℝ (vectorSpan ℝ (s : Set E)) + n + 1 := by
    simpa only [finrank_top, htRank, add_assoc] using hdim
  have hsbound := hK.card_le K hs
  have hcases : s.card = m + 1 ∨ s.card = m + 2 := by omega
  rcases hcases with hsc | hsc
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    exact neighbors_eq_pair_of_transverse_codimension_one K L G hK hcard hspace hcarrier
      hs ht hsc htmax hxs hxt hxG (IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst)
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 1 := by omega
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    exact neighbors_eq_pair_of_finrank_inter_eq_one K L G hcard hspace hcarrier
      hs ht hsmax htmax hxs hxt hxG hinf

open Classical in
theorem exists_isCombinatorialManifold_fiber [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (hK : IsCombinatorialManifold 2 K)
    {n : ℕ} (hdimE : Module.finrank ℝ E = n + 2) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    {r : ℝ} (hr : ∀ v, {v} ∈ K.faces → ℓ v ≠ r) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
      G.space = K.space ∩ {x | ℓ x = r} ∧ IsCombinatorialManifold 1 G := by
  obtain ⟨T, hT, hTcard, hspace, hKT, _, htrans⟩ :=
    exists_simplex_transverse_fiber K (show Module.finrank ℝ E = (n + 1) + 1 by omega) ℓ hℓ hr
  let L := simplexComplex T hT
  have : Finite L.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have ht : T ∈ L.faces := ⟨hTne, Finset.Subset.refl T⟩
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  have htrans' : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      ((fun x : E => x + 0) '' convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
    simpa only [add_zero, Set.image_id'] using htrans
  obtain ⟨G, hGfin, hGspace, hGfaces⟩ := exists_triangulation_inter_of_transverse_faces K L 0
    htrans'
  have : Finite G.faces := hGfin.to_subtype
  have hGKL : G.space = K.space ∩ L.space := by
    simpa only [add_zero, Set.image_id'] using hGspace
  have hGlevel : G.space = K.space ∩ {x | ℓ x = r} := by rw [hGKL, hLspace, hspace]
  have hcard : ∀ u ∈ G.faces, u.card ≤ 2 := by
    intro u hu
    obtain ⟨s, hs, t, ht', _, hdim⟩ := hGfaces u hu
    have hscard := hK.card_le K hs
    have htcard : t.card ≤ T.card := Finset.card_le_card ht'.2
    omega
  have hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E) := by
    intro u hu
    obtain ⟨s, hs, t, ht', hsub, _⟩ := hGfaces u hu
    exact ⟨s, hs, t, ht', by simpa only [add_zero, Set.image_id'] using hsub⟩
  refine ⟨G, hGfin, hGlevel, (isCombinatorialManifold_one_iff G).mpr ⟨hcard, ?_⟩⟩
  intro x hxG
  have hxspace : x ∈ G.space := G.subset_space hxG (Finset.mem_singleton_self x)
  have hxlevel : x ∈ K.space ∩ {x | ℓ x = r} := by rwa [← hGlevel]
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hxlevel.1
  have hxt := hKT hxlevel
  have htmax : ∀ u ∈ L.faces, T ⊆ u → u.card ≤ T.card := fun _ hu _ => Finset.card_le_card hu.2
  have hst := htrans s hs T ht ⟨x, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxs,
    DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt⟩
  exact neighbors_eq_pair_of_transverse_maximal_face K L G hK
    (show Module.finrank ℝ E = 1 + n + 1 by omega) hcard hGKL hcarrier
    hs ht hTcard htmax hxs hxt hxG hst

open Classical in
theorem exists_continuousLinearMap_ne_zero_injOn [FiniteDimensional ℝ E] [Nontrivial E]
    {A : Set E} (hA : A.Finite) (ℓ₀ : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ ℓ : E →L[ℝ] ℝ, dist ℓ ℓ₀ < ε ∧ ℓ ≠ 0 ∧ Set.InjOn ℓ A := by
  obtain ⟨v, hv⟩ := exists_ne (0 : E)
  obtain ⟨ℓ, hclose, hinj⟩ := exists_continuousLinearMap_injOn ((hA.insert v).insert 0) ℓ₀ hε
  refine ⟨ℓ, hclose, ?_, hinj.mono (by intro x hx; exact Or.inr (Or.inr hx))⟩
  intro hzero
  apply hv
  apply hinj (show v ∈ insert 0 (insert v A) by simp) (Set.mem_insert 0 _)
  rw [hzero]
  rfl

open Classical in
theorem exists_generalPosition_height [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hdimE : Module.finrank ℝ E = 3)
    (ℓ₀ : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ ℓ : E →L[ℝ] ℝ, dist ℓ ℓ₀ < ε ∧ ℓ ≠ 0 ∧ Set.InjOn ℓ K.vertices ∧
      (ℓ '' K.vertices).Finite ∧ ∀ r ∉ ℓ '' K.vertices,
        ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
          G.space = K.space ∩ {x | ℓ x = r} ∧ IsCombinatorialManifoldWithBoundary 1 G ∧
          ∀ x ∈ K.space ∩ {y | ℓ y = r}, HasPLCrossingAt K.space {y | ℓ y = r} x := by
  have : Nontrivial E := Module.nontrivial_of_finrank_pos (by omega : 0 < Module.finrank ℝ E)
  have hvertices : K.vertices.Finite :=
    Set.Finite.preimage Finset.singleton_injective.injOn (Set.toFinite K.faces)
  obtain ⟨ℓ, hclose, hℓ, hinj⟩ := exists_continuousLinearMap_ne_zero_injOn hvertices ℓ₀ hε
  refine ⟨ℓ, hclose, hℓ, hinj, hvertices.image ℓ, fun r hr => ?_⟩
  have hℓlin : ℓ.toLinearMap ≠ 0 := by
    intro hz
    apply hℓ
    ext x
    exact DFunLike.congr_fun hz x
  exact exists_generalPosition_fiber K hK hdimE ℓ.toLinearMap hℓlin
    (fun v hv hvr => hr ⟨v, hv, hvr⟩)

open Classical in
theorem exists_generalPosition_height_of_isCombinatorialManifold [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifold 2 K) (hdimE : Module.finrank ℝ E = 3)
    (ℓ₀ : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ ℓ : E →L[ℝ] ℝ, dist ℓ ℓ₀ < ε ∧ ℓ ≠ 0 ∧ Set.InjOn ℓ K.vertices ∧
      (ℓ '' K.vertices).Finite ∧ ∀ r ∉ ℓ '' K.vertices,
        ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
          G.space = K.space ∩ {x | ℓ x = r} ∧ IsCombinatorialManifold 1 G ∧
          ∀ x ∈ K.space ∩ {y | ℓ y = r}, HasPLCrossingAt K.space {y | ℓ y = r} x := by
  obtain ⟨ℓ, hclose, hℓ, hinj, hfin, hlevels⟩ :=
    exists_generalPosition_height K hK.isCombinatorialManifoldWithBoundary hdimE ℓ₀ hε
  refine ⟨ℓ, hclose, hℓ, hinj, hfin, fun r hr => ?_⟩
  have hℓlin : ℓ.toLinearMap ≠ 0 := by
    intro hz
    apply hℓ
    ext x
    exact DFunLike.congr_fun hz x
  obtain ⟨G, hGfin, hGspace, hGman⟩ := exists_isCombinatorialManifold_fiber K hK hdimE
    ℓ.toLinearMap hℓlin (fun v hv hvr => hr ⟨v, hv, hvr⟩)
  obtain ⟨_, _, _, _, hcross⟩ := hlevels r hr
  exact ⟨G, hGfin, hGspace, hGman, hcross⟩

theorem vectorSpan_sup_ker_eq_top_of_injOn {V : Type*} [AddCommGroup V] [Module ℝ V]
    {s : Finset V} (ℓ : V →ₗ[ℝ] ℝ) (hℓ : Set.InjOn ℓ (s : Set V)) (hs : 1 < s.card) :
    vectorSpan ℝ (s : Set V) ⊔ LinearMap.ker ℓ = ⊤ := by
  obtain ⟨v, hv, w, hw, hvw⟩ := Finset.one_lt_card.mp hs
  apply sup_ker_eq_top_of_apply_ne_zero _ ℓ
    (show v - w ∈ vectorSpan ℝ (s : Set V) from vsub_mem_vectorSpan ℝ hv hw)
  rw [map_sub]
  exact sub_ne_zero.mpr fun h => hvw (hℓ hv hw h)

open Classical in
theorem exists_triangulation_fiber_of_injOn_vertices [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {m n : ℕ}
    (hK : ∀ s ∈ K.faces, s.card ≤ m + 2) (hdimE : Module.finrank ℝ E = n + 1)
    (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0) (hinj : Set.InjOn ℓ K.vertices) (r : ℝ) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
      G.space = K.space ∩ {x | ℓ x = r} ∧ (∀ u ∈ G.faces, u.card ≤ m + 1) ∧
      ∀ u ∈ G.faces, ∃ s ∈ K.faces, convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) := by
  obtain ⟨T, hT, hTcard, hspace, _, _, hspan⟩ := exists_simplex_containing_fiber K hdimE ℓ hℓ r
  let L := simplexComplex T hT
  have : Finite L.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have ht : T ∈ L.faces := ⟨hTne, Finset.Subset.refl T⟩
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  obtain ⟨G, hGfin, hGspace, hcarrier⟩ := exists_triangulation_inter K L
  have hGlevel : G.space = K.space ∩ {x | ℓ x = r} := by rw [hGspace, hLspace, hspace]
  refine ⟨G, hGfin, hGlevel, ?_, ?_⟩
  · intro u hu
    obtain ⟨s, hs, t, ht', hsub⟩ := hcarrier u hu
    have hus : (u : Set E) ⊆ convexHull ℝ (s : Set E) :=
      (subset_convexHull ℝ _).trans (hsub.trans inter_subset_left)
    by_cases hs1 : s.card ≤ 1
    · have hsc : s.card = 1 := by have := Finset.card_pos.mpr (K.nonempty_of_mem_faces hs); omega
      obtain ⟨p, rfl⟩ := Finset.card_eq_one.mp hsc
      have hu1 : u.card ≤ 1 := by
        have hup : u ⊆ {p} := by
          intro v hv
          have h := hus hv
          simpa only [Finset.coe_singleton, convexHull_singleton, Set.mem_singleton_iff,
            Finset.mem_singleton] using h
        simpa only [Finset.card_singleton] using Finset.card_le_card hup
      omega
    · have htrans : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (T : Set E) = ⊤ := by
        rw [hspan]
        apply vectorSpan_sup_ker_eq_top_of_injOn ℓ (hinj.mono ?_) (by omega)
        intro v hv
        exact K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)
      have huT : (u : Set E) ⊆ convexHull ℝ (T : Set E) :=
        ((subset_convexHull ℝ _).trans (hsub.trans inter_subset_right)).trans
          (convexHull_mono (Finset.coe_subset.mpr ht'.2))
      have hsub' : (u : Set E) ⊆ (fun x : E => x + 0) '' convexHull ℝ (s : Set E) ∩
          convexHull ℝ (T : Set E) := by
        simpa only [add_zero, Set.image_id'] using Set.subset_inter hus huT
      have hbound := card_add_finrank_le_of_subset_transverse_faces K L hs ht
        (G.indep hu) (G.nonempty_of_mem_faces hu) 0 hsub' htrans
      have hsbound := hK s hs
      omega
  · intro u hu
    obtain ⟨s, hs, t, ht', hsub⟩ := hcarrier u hu
    exact ⟨s, hs, hsub.trans inter_subset_left⟩

theorem one_lt_card_of_mem_openSimplex_of_notMem_vertices
    (K : Geometry.SimplicialComplex ℝ E) {s : Finset E} (hs : s ∈ K.faces)
    {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) (hxv : x ∉ K.vertices) : 1 < s.card := by
  by_contra h
  have hspos := Finset.card_pos.mpr (K.nonempty_of_mem_faces hs)
  have hsc : s.card = 1 := by omega
  obtain ⟨v, rfl⟩ := Finset.card_eq_one.mp hsc
  have hxv' : x = v := by
    have h := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx
    simpa only [Finset.coe_singleton, convexHull_singleton, Set.mem_singleton_iff] using h
  subst x
  exact hxv hs

theorem vectorSpan_sup_ker_eq_top_of_mem_openSimplex
    (K : Geometry.SimplicialComplex ℝ E) (ℓ : E →ₗ[ℝ] ℝ) (hinj : Set.InjOn ℓ K.vertices)
    {s : Finset E} (hs : s ∈ K.faces) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) (hxv : x ∉ K.vertices) :
    vectorSpan ℝ (s : Set E) ⊔ LinearMap.ker ℓ = ⊤ := by
  apply vectorSpan_sup_ker_eq_top_of_injOn ℓ (hinj.mono ?_)
    (one_lt_card_of_mem_openSimplex_of_notMem_vertices K hs hx hxv)
  intro v hv
  exact K.down_closed hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty v)

open Classical in
theorem exists_triangulation_fiber_of_isCombinatorialManifold [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (hK : IsCombinatorialManifold 2 K)
    {n : ℕ} (hdimE : Module.finrank ℝ E = n + 2) (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    (hinj : Set.InjOn ℓ K.vertices) (r : ℝ) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
      G.space = K.space ∩ {x | ℓ x = r} ∧ (∀ u ∈ G.faces, u.card ≤ 2) ∧
      ∀ x, {x} ∈ G.faces → x ∉ K.vertices →
        ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  obtain ⟨G, hGfin, hGlevel, hcard, hGcarrier⟩ := exists_triangulation_fiber_of_injOn_vertices K
    (fun s hs => hK.card_le K hs) (show Module.finrank ℝ E = (n + 1) + 1 by omega) ℓ hℓ hinj r
  have : Finite G.faces := hGfin.to_subtype
  obtain ⟨T, hT, hTcard, hspace, hKT, _, hspan⟩ :=
    exists_simplex_containing_fiber K (show Module.finrank ℝ E = (n + 1) + 1 by omega) ℓ hℓ r
  let L := simplexComplex T hT
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have ht : T ∈ L.faces := ⟨hTne, Finset.Subset.refl T⟩
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  have hGKL : G.space = K.space ∩ L.space := by rw [hLspace, hspace, hGlevel]
  have hcarrier : ∀ u ∈ G.faces, ∃ s ∈ K.faces, ∃ t ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E) := by
    intro u hu
    obtain ⟨s, hs, hsub⟩ := hGcarrier u hu
    refine ⟨s, hs, T, ht, fun y hy => ⟨hsub hy, ?_⟩⟩
    have hyG := G.convexHull_subset_space hu hy
    rw [hGlevel] at hyG
    exact DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ (hKT hyG)
  refine ⟨G, hGfin, hGlevel, hcard, fun x hxG hxv => ?_⟩
  have hxlevel : x ∈ K.space ∩ {x | ℓ x = r} := by
    rw [← hGlevel]
    exact G.subset_space hxG (Finset.mem_singleton_self x)
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hxlevel.1
  have hxt := hKT hxlevel
  have htmax : ∀ u ∈ L.faces, T ⊆ u → u.card ≤ T.card := fun _ hu _ => Finset.card_le_card hu.2
  have hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (T : Set E) = ⊤ := by
    rw [hspan]
    exact vectorSpan_sup_ker_eq_top_of_mem_openSimplex K ℓ hinj hs hxs hxv
  exact neighbors_eq_pair_of_transverse_maximal_face K L G hK
    (show Module.finrank ℝ E = 1 + n + 1 by omega) hcard hGKL hcarrier
    hs ht hTcard htmax hxs hxt hxG hst

open Classical in
theorem hasPLCrossingAt_fiber_of_notMem_vertices [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary 2 K) (hdimE : Module.finrank ℝ E = 3)
    (ℓ : E →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0) (hinj : Set.InjOn ℓ K.vertices) {r : ℝ} {x : E}
    (hx : x ∈ K.space ∩ {y | ℓ y = r}) (hxv : x ∉ K.vertices) :
    HasPLCrossingAt K.space {y | ℓ y = r} x := by
  obtain ⟨T, hT, hTcard, _, hKT, _, hspan⟩ := exists_simplex_containing_fiber K hdimE ℓ hℓ r
  let L := simplexComplex T hT
  have : Finite L.faces := (simplexComplex_faces_finite T hT).to_subtype
  have hTne : T.Nonempty := Finset.card_pos.mp (by omega)
  have ht : T ∈ L.faces := ⟨hTne, Finset.Subset.refl T⟩
  have hLspace : L.space = convexHull ℝ (T : Set E) := simplexComplex_space T hT hTne
  have hLball : IsPLBall 2 L.space := by
    rw [hLspace]
    exact isPLBall_convexHull_of_affineIndependent _ hT hTcard
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hx.1
  have hxt := hKT hx
  have hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (T : Set E) = ⊤ := by
    rw [hspan]
    exact vectorSpan_sup_ker_eq_top_of_mem_openSimplex K ℓ hinj hs hxs hxv
  have hcross := hasPLCrossingAt_of_transverse_face K L hK
    hLball.isCombinatorialManifoldWithBoundary
    hdimE hs ht hxs hxt hst
  apply hcross.congr (Filter.Eventually.of_forall fun _ => Iff.rfl)
  filter_upwards [eventually_mem_convexHull_iff_sub_mem_vectorSpan hT hxt] with y hy
  rw [hLspace]
  refine hy.trans ?_
  rw [hspan]
  change ℓ (y - x) = 0 ↔ ℓ y = r
  rw [map_sub, hx.2, sub_eq_zero]

open Classical in
theorem exists_generalPosition_height_fibers [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifold 2 K) (hdimE : Module.finrank ℝ E = 3)
    (ℓ₀ : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ ℓ : E →L[ℝ] ℝ, dist ℓ ℓ₀ < ε ∧ ℓ ≠ 0 ∧ Set.InjOn ℓ K.vertices ∧
      (ℓ '' K.vertices).Finite ∧ (∀ r, (K.vertices ∩ {x | ℓ x = r}).Subsingleton) ∧
      ∀ r, ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧
        G.space = K.space ∩ {x | ℓ x = r} ∧ (∀ u ∈ G.faces, u.card ≤ 2) ∧
        (∀ x, {x} ∈ G.faces → x ∉ K.vertices →
          ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b}) ∧
        (r ∉ ℓ '' K.vertices → IsCombinatorialManifold 1 G) ∧
        ∀ x ∈ K.space ∩ {y | ℓ y = r}, x ∉ K.vertices →
          HasPLCrossingAt K.space {y | ℓ y = r} x := by
  obtain ⟨ℓ, hclose, hℓ, hinj, hfin, _⟩ :=
    exists_generalPosition_height_of_isCombinatorialManifold K hK hdimE ℓ₀ hε
  have hℓlin : ℓ.toLinearMap ≠ 0 := by
    intro hz
    apply hℓ
    ext x
    exact DFunLike.congr_fun hz x
  refine ⟨ℓ, hclose, hℓ, hinj, hfin, ?_, fun r => ?_⟩
  · intro r x hx y hy
    exact hinj hx.1 hy.1 (hx.2.trans hy.2.symm)
  · obtain ⟨G, hGfin, hGspace, hcard, hneighbors⟩ :=
      exists_triangulation_fiber_of_isCombinatorialManifold K hK hdimE ℓ.toLinearMap hℓlin hinj r
    change G.space = K.space ∩ {x | ℓ x = r} at hGspace
    have : Finite G.faces := hGfin.to_subtype
    refine ⟨G, hGfin, hGspace, hcard, hneighbors, ?_, ?_⟩
    · intro hr
      apply (isCombinatorialManifold_one_iff G).mpr
      refine ⟨hcard, fun x hxG => hneighbors x hxG ?_⟩
      intro hxv
      have hxlevel : x ∈ K.space ∩ {x | ℓ x = r} := by
        rw [← hGspace]
        exact G.subset_space hxG (Finset.mem_singleton_self x)
      exact hr ⟨x, hxv, hxlevel.2⟩
    · intro x hx hxv
      exact hasPLCrossingAt_fiber_of_notMem_vertices K hK.isCombinatorialManifoldWithBoundary
        hdimE ℓ.toLinearMap hℓlin hinj hx hxv

end DifferentialGeometry.Topology.PiecewiseLinear
