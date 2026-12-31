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

public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.Basic

@[expose] public section

open Set Topology Metric

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem dist_simplicialMap_le_of_dist_vertices_le {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (K : Geometry.SimplicialComplex ℝ E)
    {φ ψ : E → F} {ε : ℝ} (h : ∀ v ∈ K.vertices, dist (φ v) (ψ v) ≤ ε)
    {x : E} (hx : x ∈ K.space) : dist (simplicialMap K φ x) (simplicialMap K ψ x) ≤ ε := by
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  have hsum : ∑ v ∈ s, weights s x v • (φ v - ψ v) ∈ closedBall (0 : F) ε :=
    (convex_closedBall (0 : F) ε).sum_mem (fun v hv => weights_nonneg hxs hv) (sum_weights hxs)
      fun v hv => by
        have hvK := K.down_closed hs (Finset.singleton_subset_iff.mpr hv)
          (Finset.singleton_nonempty v)
        simpa only [Metric.mem_closedBall, dist_zero_right, dist_eq_norm, sub_zero] using h v hvK
  rw [simplicialMap_eq_of_mem K φ hs hxs, simplicialMap_eq_of_mem K ψ hs hxs, dist_eq_norm]
  simpa only [Metric.mem_closedBall, dist_zero_right, smul_sub, Finset.sum_sub_distrib] using hsum

theorem dist_simplicialMap_lt_of_dist_vertices_lt {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (K : Geometry.SimplicialComplex ℝ E)
    {φ ψ : E → F} {ε : ℝ} (h : ∀ v ∈ K.vertices, dist (φ v) (ψ v) < ε)
    {x : E} (hx : x ∈ K.space) : dist (simplicialMap K φ x) (simplicialMap K ψ x) < ε := by
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  have hsum : ∑ v ∈ s, weights s x v • (φ v - ψ v) ∈ ball (0 : F) ε :=
    (convex_ball (0 : F) ε).sum_mem (fun v hv => weights_nonneg hxs hv) (sum_weights hxs)
      fun v hv => by
        have hvK := K.down_closed hs (Finset.singleton_subset_iff.mpr hv)
          (Finset.singleton_nonempty v)
        simpa only [Metric.mem_ball, dist_zero_right, dist_eq_norm, sub_zero] using h v hvK
  rw [simplicialMap_eq_of_mem K φ hs hxs, simplicialMap_eq_of_mem K ψ hs hxs, dist_eq_norm]
  simpa only [Metric.mem_ball, dist_zero_right, smul_sub, Finset.sum_sub_distrib] using hsum

theorem simplicialMap_eqOn_of_eqOn_vertices {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) {φ ψ : E → F} (h : EqOn φ ψ K.vertices) :
    EqOn (simplicialMap K φ) (simplicialMap K ψ) K.space := by
  intro x hx
  apply dist_le_zero.mp
  exact dist_simplicialMap_le_of_dist_vertices_le K
    (fun v hv => by rw [h hv, dist_self]) hx

theorem simplicialMap_eqOn_of_faces_subset {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K L : Geometry.SimplicialComplex ℝ E) (hLK : L.faces ⊆ K.faces) (φ : E → F) :
    EqOn (simplicialMap K φ) (simplicialMap L φ) L.space := by
  intro x hx
  obtain ⟨s, hs, hxs⟩ := L.mem_space_iff.mp hx
  rw [simplicialMap_eq_of_mem K φ (hLK hs) hxs, simplicialMap_eq_of_mem L φ hs hxs]

theorem simplicialMap_eqOn_subcomplex_of_eqOn_vertices {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (K L : Geometry.SimplicialComplex ℝ E)
    (hLK : L.faces ⊆ K.faces) {φ ψ : E → F} (h : EqOn φ ψ L.vertices) :
    EqOn (simplicialMap K φ) (simplicialMap K ψ) L.space :=
  (simplicialMap_eqOn_of_faces_subset K L hLK φ).trans
    ((simplicialMap_eqOn_of_eqOn_vertices L h).trans (simplicialMap_eqOn_of_faces_subset K L hLK
      ψ).symm)

open Classical in
theorem convexHull_insert_inter_affineSubspace {s : Finset E} {p : E}
    (A : AffineSubspace ℝ E) (hs : (s : Set E) ⊆ A) (hp : p ∉ A) :
    convexHull ℝ ((insert p s : Finset E) : Set E) ∩ (A : Set E) = convexHull ℝ (s : Set E) := by
  have hsA : convexHull ℝ (s : Set E) ⊆ A := convexHull_min hs A.convex
  apply Set.Subset.antisymm
  · rintro x ⟨hx, hxA⟩
    have hps : p ∉ s := fun h => hp (hs h)
    rcases exists_combo_of_mem_convexHull_insert hps hx with rfl | ⟨z, hz, c, _, _, hxc⟩
    · exact False.elim (hp hxA)
    by_cases hc : c = 1
    · rw [hc, one_smul, add_sub_cancel] at hxc
      rwa [hxc]
    · have hzA := hsA hz
      have hdir : x - z ∈ A.direction := AffineSubspace.vsub_mem_direction hxA hzA
      have heq : x - z = (1 - c) • (p - z) := by
        rw [hxc]
        simp only [smul_sub, sub_smul, one_smul]
        abel
      have hpd := A.direction.smul_mem (1 - c)⁻¹ hdir
      rw [heq, smul_smul, inv_mul_cancel₀ (sub_ne_zero.mpr (Ne.symm hc)), one_smul] at hpd
      exact False.elim (hp ((AffineSubspace.vsub_right_mem_direction_iff_mem hzA p).mp hpd))
  · intro x hx
    exact ⟨convexHull_mono (by intro y hy; exact Finset.mem_insert_of_mem hy) hx, hsA hx⟩

open Classical in
theorem convexHull_insert_inter_eq_of_notMem_affineSpan {s t : Finset E} {p : E}
    (hp : p ∉ affineSpan ℝ ((s : Set E) ∪ (t : Set E))) :
    convexHull ℝ ((insert p s : Finset E) : Set E) ∩ convexHull ℝ (t : Set E) =
      convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E) := by
  let A := affineSpan ℝ ((s : Set E) ∪ (t : Set E))
  have hsA : (s : Set E) ⊆ A := fun x hx => subset_affineSpan ℝ _ (Or.inl hx)
  have htA : convexHull ℝ (t : Set E) ⊆ A :=
    convexHull_min (fun x hx => subset_affineSpan ℝ _ (Or.inr hx)) A.convex
  apply Set.Subset.antisymm
  · intro x hx
    exact ⟨(convexHull_insert_inter_affineSubspace A hsA hp).subset ⟨hx.1, htA hx.2⟩, hx.2⟩
  · intro x hx
    exact ⟨convexHull_mono (by intro y hy; exact Finset.mem_insert_of_mem hy) hx.1, hx.2⟩

open Classical in
theorem exists_affineSubspace_insert_transverse_or_inter_eq [FiniteDimensional ℝ E] (s t : Finset
  E) :
    ∃ A : AffineSubspace ℝ E, A ≠ ⊤ ∧ ∀ p ∉ A,
      vectorSpan ℝ ((insert p s : Finset E) : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ ∨
        convexHull ℝ ((insert p s : Finset E) : Set E) ∩ convexHull ℝ (t : Set E) =
          convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E) := by
  let S := vectorSpan ℝ (s : Set E)
  let T := vectorSpan ℝ (t : Set E)
  have hgrow : ∀ p, S ⊔ T ≤ vectorSpan ℝ ((insert p s : Finset E) : Set E) ⊔ T := fun p =>
    sup_le_sup (vectorSpan_mono ℝ (by intro x hx; exact Finset.mem_insert_of_mem hx)) le_rfl
  have hbot : (⊥ : AffineSubspace ℝ E) ≠ ⊤ := by
    intro h
    have hz : (0 : E) ∈ (⊥ : AffineSubspace ℝ E) := by rw [h]; trivial
    exact hz
  by_cases hST : S ⊔ T = ⊤
  · refine ⟨⊥, hbot, fun p _ => Or.inl (top_unique ?_)⟩
    rw [← hST]
    exact hgrow p
  let U := affineSpan ℝ ((s : Set E) ∪ (t : Set E))
  by_cases hU : U ≠ ⊤
  · exact ⟨U, hU, fun _ hp => Or.inr (convexHull_insert_inter_eq_of_notMem_affineSpan hp)⟩
  have hUtop : U = ⊤ := not_ne_iff.mp hU
  have hsne : s.Nonempty := by
    by_contra hs
    have hs0 : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp hs
    have hdir := congrArg AffineSubspace.direction hUtop
    apply hST
    simpa only [U, S, T, hs0, Finset.coe_empty, Set.empty_union, direction_affineSpan,
      vectorSpan_empty, bot_sup_eq, AffineSubspace.direction_top] using hdir
  have htne : t.Nonempty := by
    by_contra ht
    have ht0 : t = ∅ := Finset.not_nonempty_iff_eq_empty.mp ht
    have hdir := congrArg AffineSubspace.direction hUtop
    apply hST
    simpa only [U, S, T, ht0, Finset.coe_empty, Set.union_empty, direction_affineSpan,
      vectorSpan_empty, sup_bot_eq, AffineSubspace.direction_top] using hdir
  obtain ⟨a, ha⟩ := hsne
  obtain ⟨b, hb⟩ := htne
  have hdir : (S ⊔ T) ⊔ Submodule.span ℝ {b - a} = ⊤ := by
    have h := congrArg AffineSubspace.direction hUtop
    dsimp [U] at h
    rw [AffineSubspace.span_union, AffineSubspace.direction_sup
      (subset_affineSpan ℝ (s : Set E) ha) (subset_affineSpan ℝ (t : Set E) hb),
      direction_affineSpan, direction_affineSpan, AffineSubspace.direction_top] at h
    exact h
  have hba : b - a ∉ S ⊔ T := by
    intro h
    have hsub : Submodule.span ℝ {b - a} ≤ S ⊔ T := Submodule.span_le.mpr
      (Set.singleton_subset_iff.mpr h)
    rw [sup_eq_left.mpr hsub] at hdir
    exact hST hdir
  let A := AffineSubspace.mk' a (S ⊔ T)
  have hA : A ≠ ⊤ := by
    intro h
    have h' := congrArg AffineSubspace.direction h
    rw [AffineSubspace.direction_mk', AffineSubspace.direction_top] at h'
    exact hST h'
  refine ⟨A, hA, fun p hp => Or.inl ?_⟩
  have hpa : p - a ∉ S ⊔ T := by
    intro h
    apply hp
    exact AffineSubspace.mem_mk'.mpr h
  have htop : (S ⊔ T) ⊔ Submodule.span ℝ {p - a} = ⊤ :=
    (Submodule.sup_span_singleton_eq_top_iff hpa).mpr
      ((Submodule.sup_span_singleton_eq_top_iff hba).mp hdir)
  apply top_unique
  rw [← htop]
  refine sup_le (hgrow p) (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr ?_))
  exact Submodule.mem_sup_left (vsub_mem_vectorSpan ℝ
    (show p ∈ ((insert p s : Finset E) : Set E) from Finset.mem_insert_self p s)
    (show a ∈ ((insert p s : Finset E) : Set E) from Finset.mem_insert_of_mem ha))

open Classical in
theorem exists_affineSubspace_insert_transverse [FiniteDimensional ℝ E] (s t : Finset E)
    (htrans : (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
      vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    ∃ A : AffineSubspace ℝ E, A ≠ ⊤ ∧ ∀ p ∉ A,
      (convexHull ℝ ((insert p s : Finset E) : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ ((insert p s : Finset E) : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
  obtain ⟨A, hA, hgood⟩ := exists_affineSubspace_insert_transverse_or_inter_eq s t
  refine ⟨A, hA, fun p hp hinter => ?_⟩
  rcases hgood p hp with htop | heq
  · exact htop
  · rw [heq] at hinter
    apply top_unique
    rw [← htrans hinter]
    exact sup_le_sup (vectorSpan_mono ℝ (by intro x hx; exact Finset.mem_insert_of_mem hx)) le_rfl

open Classical in
theorem affineIndependent_insert_of_notMem_affineSpan {s : Finset E}
    (hs : AffineIndependent ℝ ((↑) : s → E)) {p : E} (hp : p ∉ affineSpan ℝ (s : Set E)) :
    AffineIndependent ℝ ((↑) : ↥(insert p s : Finset E) → E) := by
  apply (affineIndependent_insert_iff (fun h => hp (subset_affineSpan ℝ _ h)) hs).mpr
  rintro ⟨w, hw, hwp⟩
  apply hp
  have hmem := affineCombination_mem_affineSpan_image hw
    (s' := (s : Set E)) (fun v hv hnot => False.elim (hnot hv)) (id : E → E)
  rw [Finset.affineCombination_eq_linear_combination s id w hw] at hmem
  simpa only [id_eq, Set.image_id', hwp] using hmem

open Classical in
theorem exists_small_point_affineIndependent_insert_transverse_or_inter_eq [FiniteDimensional ℝ E]
    {ι κ : Type*} [Finite ι] [Finite κ] (s : ι → Finset E) (t : κ → Finset E)
    (hs : ∀ i, AffineIndependent ℝ ((↑) : s i → E))
    (hcard : ∀ i, (s i).card ≤ Module.finrank ℝ E)
    (p₀ : E) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : E, dist p p₀ < ε ∧
      (∀ i, p ∉ affineSpan ℝ (s i : Set E) ∧
        AffineIndependent ℝ ((↑) : ↥(insert p (s i) : Finset E) → E)) ∧
      ∀ i j, vectorSpan ℝ ((insert p (s i) : Finset E) : Set E) ⊔ vectorSpan ℝ (t j : Set E) = ⊤ ∨
        convexHull ℝ ((insert p (s i) : Finset E) : Set E) ∩ convexHull ℝ (t j : Set E) =
          convexHull ℝ (s i : Set E) ∩ convexHull ℝ (t j : Set E) := by
  have hspan : ∀ i, affineSpan ℝ (s i : Set E) ≠ ⊤ := by
    intro i htop
    have hrange : Set.range ((↑) : s i → E) = (s i : Set E) := by ext x; simp
    have htop' : affineSpan ℝ (Set.range ((↑) : s i → E)) = ⊤ := by rwa [hrange]
    have h := (hs i).affineSpan_eq_top_iff_card_eq_finrank_add_one.mp htop'
    simp only [Fintype.card_coe] at h
    have hi := hcard i
    omega
  choose B hB hgood using fun q : ι × κ => exists_affineSubspace_insert_transverse_or_inter_eq
    (s q.1) (t q.2)
  let A : ι ⊕ (ι × κ) → AffineSubspace ℝ E := Sum.elim (fun i => affineSpan ℝ (s i : Set E)) B
  have hA : ∀ q, A q ≠ ⊤ := by
    rintro (i | q)
    · exact hspan i
    · exact hB q
  obtain ⟨p, hp, havoid⟩ := exists_mem_ball_notMem_affineSubspaces A hA hε
  exact ⟨p, hp, fun i => ⟨havoid (Sum.inl i),
      affineIndependent_insert_of_notMem_affineSpan (hs i) (havoid (Sum.inl i))⟩,
    fun i j => hgood (i, j) p (havoid (Sum.inr (i, j)))⟩

open Classical in
theorem exists_small_point_affineIndependent_insert_transverse [FiniteDimensional ℝ E]
    {ι κ : Type*} [Finite ι] [Finite κ] (s : ι → Finset E) (t : κ → Finset E)
    (hs : ∀ i, AffineIndependent ℝ ((↑) : s i → E))
    (hcard : ∀ i, (s i).card ≤ Module.finrank ℝ E)
    (htrans : ∀ i j, (convexHull ℝ (s i : Set E) ∩ convexHull ℝ (t j : Set E)).Nonempty →
      vectorSpan ℝ (s i : Set E) ⊔ vectorSpan ℝ (t j : Set E) = ⊤)
    (p₀ : E) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : E, dist p p₀ < ε ∧
      (∀ i, p ∉ affineSpan ℝ (s i : Set E) ∧
        AffineIndependent ℝ ((↑) : ↥(insert p (s i) : Finset E) → E)) ∧
      ∀ i j, (convexHull ℝ ((insert p (s i) : Finset E) : Set E) ∩
        convexHull ℝ (t j : Set E)).Nonempty →
          vectorSpan ℝ ((insert p (s i) : Finset E) : Set E) ⊔ vectorSpan ℝ (t j : Set E) = ⊤ := by
  obtain ⟨p, hp, hind, hgood⟩ := exists_small_point_affineIndependent_insert_transverse_or_inter_eq
    s t hs hcard p₀ hε
  refine ⟨p, hp, hind, fun i j hinter => ?_⟩
  rcases hgood i j with htop | heq
  · exact htop
  · rw [heq] at hinter
    apply top_unique
    rw [← htrans i j hinter]
    exact sup_le_sup (vectorSpan_mono ℝ (by intro x hx; exact Finset.mem_insert_of_mem hx)) le_rfl

open Classical in
theorem affineIndependent_image_iff {ι V : Type*} [AddCommGroup V] [Module ℝ V]
    (s : Finset ι) (φ : ι → V) :
    AffineIndependent ℝ (fun v : s => φ v) ↔
      Set.InjOn φ (s : Set ι) ∧ AffineIndependent ℝ ((↑) : s.image φ → V) := by
  have hrange : Set.range (fun v : s => φ v) = (s.image φ : Set V) := by
    ext y
    simp
  constructor
  · intro h
    refine ⟨fun x hx y hy hxy => ?_, ?_⟩
    · exact congrArg Subtype.val (h.injective
        (show (fun v : s => φ v) ⟨x, hx⟩ = (fun v : s => φ v) ⟨y, hy⟩ from hxy))
    · change AffineIndependent ℝ ((↑) : ↥(s.image φ : Set V) → V)
      rw [← hrange]
      exact h.range
  · rintro ⟨hinj, h⟩
    apply AffineIndependent.of_set_of_injective
    · rw [hrange]
      exact h
    · intro x y hxy
      exact Subtype.ext (hinj x.property y.property hxy)

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
open Classical in
theorem image_update_insert {ι : Type*} (s : Finset ι) (φ : ι → E) {v : ι}
    (hv : v ∉ s) (p : E) :
    (insert v s).image (Function.update φ v p) = insert p (s.image φ) := by
  rw [Finset.image_insert]
  have hsame : s.image (Function.update φ v p) = s.image φ :=
    Finset.image_congr fun x hx => Function.update_of_ne (ne_of_mem_of_not_mem hx hv) p φ
  simp only [Function.update_self, hsame]

open Classical in
theorem affineIndependent_update_insert {ι : Type*} {s : Finset ι} {φ : ι → E} {v : ι}
    (hv : v ∉ s) (hs : AffineIndependent ℝ (fun x : s => φ x)) {p : E}
    (hp : p ∉ affineSpan ℝ (s.image φ : Set E)) :
    AffineIndependent ℝ (fun x : (insert v s : Finset ι) => Function.update φ v p x) := by
  have hold := (affineIndependent_image_iff s φ).mp hs
  have hneq : ∀ x ∈ s, p ≠ φ x := fun x hx h =>
    hp (h ▸ subset_affineSpan ℝ _ (Finset.mem_image_of_mem φ hx))
  apply (affineIndependent_image_iff (insert v s) (Function.update φ v p)).mpr
  refine ⟨?_, ?_⟩
  · intro x hx y hy hxy
    by_cases hxv : x = v
    · by_cases hyv : y = v
      · exact hxv.trans hyv.symm
      · rw [hxv, Function.update_self, Function.update_of_ne hyv] at hxy
        exact False.elim (hneq y ((Finset.mem_insert.mp hy).resolve_left hyv) hxy)
    · by_cases hyv : y = v
      · rw [hyv, Function.update_self, Function.update_of_ne hxv] at hxy
        exact False.elim (hneq x ((Finset.mem_insert.mp hx).resolve_left hxv) hxy.symm)
      · rw [Function.update_of_ne hxv, Function.update_of_ne hyv] at hxy
        exact hold.1 ((Finset.mem_insert.mp hx).resolve_left hxv)
          ((Finset.mem_insert.mp hy).resolve_left hyv) hxy
  · rw [image_update_insert s φ hv p]
    exact affineIndependent_insert_of_notMem_affineSpan hold.2 hp

open Classical in
theorem exists_small_vertexMap_transverse_off_fixed {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces]
    (hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1)
    (φ₀ : E → F) (A : Set E)
    (hfixed : ∀ s ∈ K.faces, (s : Set E) ⊆ A → AffineIndependent ℝ (fun v : s => φ₀ v))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ φ : E → F, EqOn φ φ₀ A ∧ (∀ x, dist (φ x) (φ₀ x) < ε) ∧
      ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
        ∀ t ∈ L.faces, vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ ∨
          convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F) ⊆
            convexHull ℝ (φ₀ '' ((s : Set E) ∩ A)) := by
  let good (φ : E → F) (s : Finset E) : Prop :=
    AffineIndependent ℝ (fun v : s => φ v) ∧
      ∀ t ∈ L.faces, vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ ∨
        convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F) ⊆
          convexHull ℝ (φ₀ '' ((s : Set E) ∩ A))
  have hgood_empty : ∀ φ, good φ ∅ := by
    intro φ
    refine ⟨affineIndependent_of_subsingleton ℝ _, ?_⟩
    intro t _
    right
    simp only [Finset.image_empty, Finset.coe_empty, convexHull_empty, Set.empty_inter,
      empty_subset]
  have build : ∀ U : Finset E, (U : Set E) ⊆ Aᶜ →
      ∃ φ : E → F, EqOn φ φ₀ (U : Set E)ᶜ ∧ (∀ x, dist (φ x) (φ₀ x) < ε) ∧
        ∀ s ∈ K.faces, (s : Set E) ⊆ A ∪ (U : Set E) → good φ s := by
    intro U
    induction U using Finset.induction_on with
    | empty =>
      intro _
      refine ⟨φ₀, fun _ _ => rfl, fun x => ?_, ?_⟩
      · simpa only [dist_self] using hε
      · intro s hs hsub
        have hsA : (s : Set E) ⊆ A := by simpa only [Finset.coe_empty, Set.union_empty] using hsub
        refine ⟨hfixed s hs hsA, fun t _ => Or.inr ?_⟩
        apply inter_subset_left.trans
        apply convexHull_mono
        rintro z hz
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
        exact ⟨x, ⟨hx, hsA hx⟩, rfl⟩
    | @insert v U hv ih =>
      intro hUA
      have hUA' : (U : Set E) ⊆ Aᶜ := fun x hx => hUA (Finset.mem_insert_of_mem hx)
      obtain ⟨φ, hfix, hclose, hgood⟩ := ih hUA'
      let I := {s : Finset E // s ∈ K.faces ∧ v ∈ s ∧
        (s.erase v : Set E) ⊆ A ∪ (U : Set E)}
      have : Finite I := ((Set.toFinite K.faces).subset (t := {s | s ∈ K.faces ∧ v ∈ s ∧
        (s.erase v : Set E) ⊆ A ∪ (U : Set E)}) (fun _ hs => hs.1)).to_subtype
      have hold : ∀ s : I, good φ (s.val.erase v) := by
        intro s
        by_cases hne : (s.val.erase v).Nonempty
        · exact hgood _ (K.down_closed s.property.1 (Finset.erase_subset v s.val) hne)
            s.property.2.2
        · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
          exact hgood_empty φ
      let S (s : I) := (s.val.erase v).image φ
      have hS : ∀ s, AffineIndependent ℝ ((↑) : S s → F) := fun s =>
        ((affineIndependent_image_iff _ φ).mp (hold s).1).2
      have hScard : ∀ s, (S s).card ≤ Module.finrank ℝ F := by
        intro s
        calc
          (S s).card ≤ (s.val.erase v).card := Finset.card_image_le
          _ = s.val.card - 1 := Finset.card_erase_of_mem s.property.2.1
          _ ≤ Module.finrank ℝ F := Nat.sub_le_iff_le_add.mpr (hcard s.val s.property.1)
      obtain ⟨p, hp, hpS, hptrans⟩ :=
        exists_small_point_affineIndependent_insert_transverse_or_inter_eq
        S (fun t : L.faces => t.val) hS hScard (φ₀ v) hε
      let ψ := Function.update φ v p
      have hsame : ∀ x ≠ v, ψ x = φ x := fun x hx => Function.update_of_ne hx p φ
      have hψv : ψ v = p := Function.update_self v p φ
      refine ⟨ψ, ?_, ?_, ?_⟩
      · intro x hx
        have hxu : x ∉ U := fun h => hx (Finset.mem_insert_of_mem h)
        have hxv : x ≠ v := fun h => hx (h ▸ Finset.mem_insert_self v U)
        exact (hsame x hxv).trans (hfix hxu)
      · intro x
        by_cases hxv : x = v
        · rw [hxv, hψv]
          exact hp
        · rw [hsame x hxv]
          exact hclose x
      · intro s hs hsub
        by_cases hvs : v ∈ s
        · have herase : (s.erase v : Set E) ⊆ A ∪ (U : Set E) := by
            intro x hx
            rcases hsub (Finset.mem_of_mem_erase hx) with hxA | hxU
            · exact Or.inl hxA
            · exact Or.inr ((Finset.mem_insert.mp hxU).resolve_left (Finset.ne_of_mem_erase hx))
          let i : I := ⟨s, hs, hvs, herase⟩
          have himage : s.image ψ = insert p (S i) := by
            simpa only [Finset.insert_erase hvs] using
              image_update_insert (s.erase v) φ (Finset.notMem_erase v s) p
          refine ⟨?_, ?_⟩
          · have hind := affineIndependent_update_insert (s := s.erase v) (φ := φ)
              (Finset.notMem_erase v s) (hold i).1 (hpS i).1
            rw [Finset.insert_erase hvs] at hind
            exact hind
          · intro t ht
            rw [himage]
            rcases hptrans i ⟨t, ht⟩ with htop | heq
            · exact Or.inl htop
            · rcases (hold i).2 t ht with htop | hsub
              · left
                apply top_unique
                rw [← htop]
                exact sup_le_sup (vectorSpan_mono ℝ (by
                  intro x hx
                  exact Finset.mem_insert_of_mem hx)) le_rfl
              · right
                rw [heq]
                apply hsub.trans
                apply convexHull_mono
                exact image_mono (inter_subset_inter_left A (by
                  intro x hx
                  exact Finset.mem_of_mem_erase hx))
        · have hsub' : (s : Set E) ⊆ A ∪ (U : Set E) := by
            intro x hx
            rcases hsub hx with hxA | hxU
            · exact Or.inl hxA
            · exact Or.inr ((Finset.mem_insert.mp hxU).resolve_left (ne_of_mem_of_not_mem hx hvs))
          have hEq : EqOn ψ φ (s : Set E) := fun x hx => hsame x (ne_of_mem_of_not_mem hx hvs)
          have hfamily : (fun x : s => ψ x) = (fun x : s => φ x) := funext fun x => hEq x.property
          have himage : s.image ψ = s.image φ := Finset.image_congr hEq
          have hprev := hgood s hs hsub'
          refine ⟨?_, ?_⟩
          · change AffineIndependent ℝ (fun x : s => ψ x)
            rw [hfamily]
            exact hprev.1
          · intro t ht
            rw [himage]
            exact hprev.2 t ht
  have hV : K.vertices.Finite :=
    Set.Finite.preimage Finset.singleton_injective.injOn (Set.toFinite K.faces)
  let U := hV.toFinset.filter (fun x => x ∉ A)
  have hUA : (U : Set E) ⊆ Aᶜ := fun _ hx => (Finset.mem_filter.mp hx).2
  obtain ⟨φ, hfix, hclose, hgood⟩ := build U hUA
  refine ⟨φ, fun x hx => hfix (fun hxU => hUA hxU hx), hclose, ?_⟩
  intro s hs
  apply hgood s hs
  intro x hx
  by_cases hxA : x ∈ A
  · exact Or.inl hxA
  · refine Or.inr (Finset.mem_filter.mpr ⟨?_, hxA⟩)
    apply hV.mem_toFinset.mpr
    exact K.down_closed hs (Finset.singleton_subset_iff.mpr hx) (Finset.singleton_nonempty x)

open Classical in
theorem exists_small_vertexMap_transverse_relative {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (L : Geometry.SimplicialComplex ℝ F)
    [Finite K.faces] [Finite L.faces]
    (hcard : ∀ s ∈ K.faces, s.card ≤ Module.finrank ℝ F + 1)
    (φ₀ : E → F) (A : Set E)
    (hfixed : ∀ s ∈ K.faces, (s : Set E) ⊆ A →
      AffineIndependent ℝ (fun v : s => φ₀ v) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image φ₀ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
          vectorSpan ℝ (s.image φ₀ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ φ : E → F, EqOn φ φ₀ A ∧ (∀ x, dist (φ x) (φ₀ x) < ε) ∧
      ∀ s ∈ K.faces, AffineIndependent ℝ (fun v : s => φ v) ∧
        ∀ t ∈ L.faces, (convexHull ℝ (s.image φ : Set F) ∩ convexHull ℝ (t : Set F)).Nonempty →
          vectorSpan ℝ (s.image φ : Set F) ⊔ vectorSpan ℝ (t : Set F) = ⊤ := by
  obtain ⟨φ, hfix, hclose, hgood⟩ := exists_small_vertexMap_transverse_off_fixed K L hcard φ₀ A
    (fun s hs hsA => (hfixed s hs hsA).1) hε
  refine ⟨φ, hfix, hclose, fun s hs => ⟨(hgood s hs).1, fun t ht hinter => ?_⟩⟩
  rcases (hgood s hs).2 t ht with htop | hsub
  · exact htop
  · obtain ⟨x, hxs, hxt⟩ := hinter
    let r := s.filter (fun v => v ∈ A)
    have hrimage : (r.image φ₀ : Set F) = φ₀ '' ((s : Set E) ∩ A) := by
      simp only [r, Finset.coe_image, Finset.coe_filter]
      rfl
    have hxr : x ∈ convexHull ℝ (r.image φ₀ : Set F) := by
      rw [hrimage]
      exact hsub ⟨hxs, hxt⟩
    have hrne : r.Nonempty := by
      by_contra h
      have hr0 := Finset.not_nonempty_iff_eq_empty.mp h
      simp only [hr0, Finset.image_empty, Finset.coe_empty, convexHull_empty, notMem_empty] at hxr
    have hrs : r ⊆ s := Finset.filter_subset _ _
    have hr : r ∈ K.faces := K.down_closed hs hrs hrne
    have hrA : (r : Set E) ⊆ A := fun _ hv => (Finset.mem_filter.mp hv).2
    have htrans := (hfixed r hr hrA).2 t ht ⟨x, hxr, hxt⟩
    have hrφ : (r.image φ₀ : Set F) ⊆ (s.image φ : Set F) := by
      rintro z hz
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hz
      exact Finset.mem_image.mpr ⟨v, hrs hv, hfix (hrA hv)⟩
    apply top_unique
    rw [← htrans]
    exact sup_le_sup (vectorSpan_mono ℝ hrφ) le_rfl

end DifferentialGeometry.Topology.PiecewiseLinear
