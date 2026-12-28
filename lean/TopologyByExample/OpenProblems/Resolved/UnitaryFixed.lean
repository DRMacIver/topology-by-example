/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Convex.StrictConvexSpace
import Mathlib.Analysis.Convex.Uniform
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Analysis.InnerProductSpace.Projection.Minimal
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Representations of the unitary group of a Hilbert space

Let `H` be an infinite-dimensional complex Hilbert space and let `ρ` be a unitary representation of
the group of all unitary operators of `H` on a Hilbert space `V`.

* If `ρ` is strongly continuous, then the vectors of `V` which are fixed by the pointwise stabilizer
  of a finite set of basis vectors of `H` are dense in `V`.
* If `ρ` has no nonzero fixed vector, if `v` and `w` are fixed by the pointwise stabilizer of a
  finite set `A`, and if `g` maps `A` to vectors orthogonal to `A`, then `w` is orthogonal to
  `ρ g v`.

For the first statement one takes the vector of least norm in the closed convex hull of an orbit of
the stabilizer. For the second one a reflection shows that the inner product does not depend on
`g`. As the vector of least norm in the closed convex hull of the orbit of `v` is fixed, it is
zero, and so the inner product is zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.UnitaryT

variable {H V : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V]

omit [InnerProductSpace ℂ H] in
/-- The product of unitary operators is their composition. -/
public theorem mul_ap [InnerProductSpace ℂ H] (g h : H ≃ₗᵢ[ℂ] H) (x : H) : (g * h) x = g (h x) :=
  rfl

/-- The closed convex hull of an orbit of a group of unitary operators contains a fixed vector. -/
theorem exists_fixed [CompleteSpace V] {G : Type*} [Group G] (ρ : G →* (V ≃ₗᵢ[ℂ] V)) (v : V) :
    ∃ w ∈ closure (convexHull ℝ (range fun g ↦ ρ g v)), ∀ g, ρ g w = w := by
  let _ : InnerProductSpace ℝ V := InnerProductSpace.complexToReal
  let K : Set V := closure (convexHull ℝ (range fun g ↦ ρ g v))
  have hK : Convex ℝ K := (convex_convexHull ℝ _).closure
  have hne : K.Nonempty := ⟨ρ 1 v, subset_closure (subset_convexHull ℝ _ ⟨1, rfl⟩)⟩
  obtain ⟨w, hw, hmin⟩ := exists_norm_eq_iInf_of_complete_convex hne
    (isClosed_closure.isComplete) hK 0
  have hle (y : V) (hy : y ∈ K) : ‖w‖ ≤ ‖y‖ := by
    have h1 : (⨅ z : K, ‖(0 : V) - z‖) ≤ ‖(0 : V) - y‖ :=
      ciInf_le ⟨0, forall_mem_range.2 fun _ ↦ norm_nonneg _⟩ (⟨y, hy⟩ : K)
    rw [← hmin] at h1
    simpa using h1
  refine ⟨w, hw, fun g ↦ ?_⟩
  have hgw : ρ g w ∈ K := by
    let f : V →ₗ[ℝ] V := (ρ g).toLinearEquiv.toLinearMap.restrictScalars ℝ
    have h1 : MapsTo (ρ g) (convexHull ℝ (range fun g ↦ ρ g v))
        (convexHull ℝ (range fun g ↦ ρ g v)) := by
      have h2 := f.image_convexHull (range fun g ↦ ρ g v)
      intro y hy
      have h3 : f y ∈ convexHull ℝ (f '' range fun g ↦ ρ g v) := h2 ▸ mem_image_of_mem f hy
      refine convexHull_mono ?_ h3
      rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨g * k, by simp [f]⟩
    exact h1.closure (ρ g).continuous hw
  by_contra hcon
  have h1 := (norm_midpoint_lt_iff (x := w) (y := ρ g w) ((ρ g).norm_map w).symm).mpr (Ne.symm hcon)
  refine h1.not_ge (hle _ ?_)
  rw [smul_add]
  exact hK hw hgw (by norm_num) (by norm_num) (by norm_num)

/-- Two families of vectors with the same inner products which are orthogonal to each other can be
interchanged by a reflection. -/
theorem exists_swap [CompleteSpace H] {ι : Type*} (a b : ι → H)
    (hab : ∀ i j, inner ℂ (a i) (a j) = inner ℂ (b i) (b j)) (h0 : ∀ i j, inner ℂ (a i) (b j) = 0) :
    ∃ h : H ≃ₗᵢ[ℂ] H, (∀ i, h (a i) = b i) ∧
      ∀ z, (∀ i, inner ℂ (a i) z = 0) → (∀ i, inner ℂ (b i) z = 0) → h z = z := by
  let K : Submodule ℂ H := Submodule.span ℂ (range fun i ↦ a i - b i)
  have : CompleteSpace Kᗮ := K.isClosed_orthogonal.completeSpace_coe
  have hmem (z : H) (hz : ∀ i, inner ℂ (a i - b i) z = 0) : z ∈ Kᗮ := by
    refine K.mem_orthogonal z |>.mpr fun u hu ↦ ?_
    induction hu using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      exact hz i
    | zero => exact inner_zero_left z
    | add x y _ _ hx hy => rw [inner_add_left, hx, hy, add_zero]
    | smul c x _ hx => rw [inner_smul_left, hx, mul_zero]
  refine ⟨Kᗮ.reflection, fun i ↦ ?_, fun z ha hb ↦ ?_⟩
  · have h1 : Kᗮ.reflection (a i - b i) = -(a i - b i) :=
      Submodule.reflection_mem_subspace_orthogonalComplement_eq_neg
        (K.le_orthogonal_orthogonal (Submodule.subset_span ⟨i, rfl⟩))
    have h2 : Kᗮ.reflection (a i + b i) = a i + b i := by
      refine Submodule.reflection_mem_subspace_eq_self (hmem _ fun j ↦ ?_)
      have h3 : inner ℂ (b j) (a i) = 0 := by
        rw [← inner_conj_symm, h0, map_zero]
      rw [inner_sub_left, inner_add_right, inner_add_right, h0, h3, hab]
      ring
    rw [map_sub] at h1
    rw [map_add] at h2
    have h3 : (2 : ℂ) • Kᗮ.reflection (a i) = (2 : ℂ) • b i := by
      rw [two_smul, two_smul]
      linear_combination (norm := module) h1 + h2
    exact smul_right_injective H two_ne_zero h3
  · refine Submodule.reflection_mem_subspace_eq_self (hmem _ fun j ↦ ?_)
    rw [inner_sub_left, ha, hb, sub_zero]

/-- A finite set can be moved to a set which is orthogonal to a given finite set. -/
theorem exists_move [CompleteSpace H] (hH : ¬ FiniteDimensional ℂ H) {A F : Set H} (hA : A.Finite)
    (hF : F.Finite) : ∃ g : H ≃ₗᵢ[ℂ] H, ∀ a ∈ A, ∀ y ∈ F, inner ℂ (g a) y = 0 := by
  let E : Submodule ℂ H := Submodule.span ℂ A
  let L : Submodule ℂ H := Submodule.span ℂ (A ∪ F)
  have : FiniteDimensional ℂ E := .span_of_finite ℂ hA
  have : FiniteDimensional ℂ L := .span_of_finite ℂ (hA.union hF)
  have : CompleteSpace Lᗮ := L.isClosed_orthogonal.completeSpace_coe
  obtain ⟨w, b, -⟩ := exists_hilbertBasis ℂ Lᗮ
  have hw : Infinite w := by
    by_contra hw
    rw [not_infinite_iff_finite] at hw
    have := Fintype.ofFinite w
    have : FiniteDimensional ℂ Lᗮ := .of_basis b.toOrthonormalBasis.toBasis
    have h1 : FiniteDimensional ℂ (L ⊔ Lᗮ : Submodule ℂ H) := inferInstance
    rw [Submodule.sup_orthogonal_of_hasOrthogonalProjection] at h1
    exact hH (Module.finite_def.mpr (Module.Finite.iff_fg.mp h1))
  let e := stdOrthonormalBasis ℂ E
  let f (i : Fin (Module.finrank ℂ E)) : Lᗮ := b (Infinite.natEmbedding w i)
  have hf : Orthonormal ℂ f := b.orthonormal.comp _
    ((Infinite.natEmbedding w).injective.comp Fin.val_injective)
  have hef (y : H) (hy : y ∈ L) (i) : inner ℂ (f i : H) y = 0 :=
    L.inner_left_of_mem_orthogonal hy (f i).property
  have hEL : E ≤ L := Submodule.span_mono subset_union_left
  obtain ⟨g, hg, -⟩ := exists_swap (fun i ↦ (e i : H)) (fun i ↦ (f i : H)) (fun i j ↦ by
      have h1 := orthonormal_iff_ite.mp e.orthonormal i j
      have h2 := orthonormal_iff_ite.mp hf i j
      exact h1.trans h2.symm) fun i j ↦ by
    rw [← inner_conj_symm, hef _ (hEL (e i).property), map_zero]
  refine ⟨g, fun a ha y hy ↦ ?_⟩
  have h1 := congrArg (fun x : E ↦ (x : H)) (e.sum_repr ⟨a, Submodule.subset_span ha⟩)
  simp only [Submodule.coe_sum, Submodule.coe_smul] at h1
  rw [← h1, map_sum, sum_inner]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  rw [map_smul, hg, inner_smul_left, hef _ (Submodule.subset_span (Or.inr hy)), mul_zero]

/-- A vector is fixed by the pointwise stabilizer of a set. -/
public def FixedBy (ρ : (H ≃ₗᵢ[ℂ] H) →* (V ≃ₗᵢ[ℂ] V)) (A : Set H) (v : V) : Prop :=
  ∀ g : H ≃ₗᵢ[ℂ] H, (∀ a ∈ A, g a = a) → ρ g v = v

variable {ρ : (H ≃ₗᵢ[ℂ] H) →* (V ≃ₗᵢ[ℂ] V)}

private theorem inner_eq_aux [CompleteSpace H] {A : Set H} {v w : V} (hv : FixedBy ρ A v)
    (hw : FixedBy ρ A w) {g g' : H ≃ₗᵢ[ℂ] H} (hg : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g a) y = 0)
    (hg' : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g' a) y = 0)
    (h : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g a) (g' y) = 0) :
    inner ℂ w (ρ g v) = inner ℂ w (ρ g' v) := by
  obtain ⟨k, hk, hk'⟩ := exists_swap (fun a : A ↦ g a) (fun a : A ↦ g' a)
    (fun a y ↦ by rw [g.inner_map_map, g'.inner_map_map]) fun a y ↦ h a a.property y y.property
  have h1 : ρ k w = w := hw k fun z hz ↦
    hk' z (fun a ↦ hg a a.property z hz) fun a ↦ hg' a a.property z hz
  have h2 : ρ (g'⁻¹ * (k * g)) v = v := hv _ fun a ha ↦ by
    change g'.symm (k (g a)) = a
    rw [hk ⟨a, ha⟩, g'.symm_apply_apply]
  have h3 : ρ g' v = ρ k (ρ g v) := by
    conv_lhs => rw [← h2]
    rw [← mul_ap, ← mul_ap, ← map_mul, ← map_mul,
      mul_inv_cancel_left]
  rw [h3]
  conv_rhs => rw [← h1]
  exact ((ρ k).inner_map_map _ _).symm

/-- The inner product with a translate does not depend on the translation if it moves the set to
orthogonal vectors. -/
theorem inner_eq [CompleteSpace H] (hH : ¬ FiniteDimensional ℂ H) {A : Set H} (hA : A.Finite)
    {v w : V} (hv : FixedBy ρ A v) (hw : FixedBy ρ A w) {g g' : H ≃ₗᵢ[ℂ] H}
    (hg : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g a) y = 0) (hg' : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g' a) y = 0) :
    inner ℂ w (ρ g v) = inner ℂ w (ρ g' v) := by
  obtain ⟨k, hk⟩ := exists_move hH hA ((hA.union (hA.image g)).union (hA.image g'))
  have h1 : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (k a) y = 0 := fun a ha y hy ↦ hk a ha y (Or.inl (Or.inl hy))
  rw [inner_eq_aux hv hw hg h1 fun a ha y hy ↦ ?_, inner_eq_aux hv hw hg' h1 fun a ha y hy ↦ ?_]
  · rw [← inner_conj_symm, hk y hy _ (Or.inr ⟨a, ha, rfl⟩), map_zero]
  · rw [← inner_conj_symm, hk y hy _ (Or.inl (Or.inr ⟨a, ha, rfl⟩)), map_zero]

/-- If there are no fixed vectors, then the inner product with a translate vanishes. -/
public theorem inner_eq_zero [CompleteSpace H] [CompleteSpace V] (hH : ¬ FiniteDimensional ℂ H)
    (h0 : ∀ v, (∀ g, ρ g v = v) → v = 0) {A : Set H} (hA : A.Finite)
    {v w : V} (hv : FixedBy ρ A v) (hw : FixedBy ρ A w) {g : H ≃ₗᵢ[ℂ] H}
    (hg : ∀ a ∈ A, ∀ y ∈ A, inner ℂ (g a) y = 0) : inner ℂ w (ρ g v) = 0 := by
  obtain ⟨u, hu, hfix⟩ := exists_fixed ρ v
  rw [h0 u hfix] at hu
  let c : ℂ := inner ℂ w (ρ g v)
  let P : Set V := {y | ∃ F : Set H, F.Finite ∧ ∀ k : H ≃ₗᵢ[ℂ] H,
    (∀ x ∈ F, ∀ a ∈ A, inner ℂ (k x) a = 0) → inner ℂ w (ρ k y) = c}
  have hP : convexHull ℝ (range fun g ↦ ρ g v) ⊆ P := by
    refine convexHull_min ?_ ?_
    · rintro _ ⟨m, rfl⟩
      refine ⟨m '' A, hA.image m, fun k hk ↦ ?_⟩
      have h1 : ρ k (ρ m v) = ρ (k * m) v := by rw [map_mul, mul_ap]
      rw [h1]
      exact inner_eq hH hA hv hw (fun a ha y hy ↦ hk _ ⟨a, ha, rfl⟩ y hy) hg
    · rintro y ⟨F, hF, hy⟩ z ⟨F', hF', hz⟩ s t hs ht hst
      refine ⟨F ∪ F', hF.union hF', fun k hk ↦ ?_⟩
      have h1 := hy k fun x hx ↦ hk x (Or.inl hx)
      have h2 := hz k fun x hx ↦ hk x (Or.inr hx)
      have h3 : ρ k (s • y + t • z) = (s : ℂ) • ρ k y + (t : ℂ) • ρ k z := by
        rw [map_add, ← Complex.coe_smul, ← Complex.coe_smul, map_smul, map_smul]
      rw [h3, inner_add_right, inner_smul_right, inner_smul_right, h1, h2, ← add_mul,
        ← Complex.ofReal_add, hst, Complex.ofReal_one, one_mul]
  have key (ε : ℝ) (hε : 0 < ε) : ‖c‖ ≤ ‖w‖ * ε := by
    obtain ⟨y, hy, hyε⟩ := Metric.mem_closure_iff.mp hu ε hε
    obtain ⟨F, hF, h1⟩ := hP hy
    obtain ⟨k, hk⟩ := exists_move hH hF hA
    rw [← h1 k hk]
    refine (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg w))
    rw [(ρ k).norm_map, ← dist_zero_left]
    exact hyε.le
  have h1 : Tendsto (fun ε : ℝ ↦ ‖w‖ * ε) (𝓝[>] 0) (𝓝 0) := by
    have h2 : Tendsto (fun ε : ℝ ↦ ‖w‖ * ε) (𝓝 0) (𝓝 (‖w‖ * 0)) :=
      (continuous_const.mul continuous_id).tendsto 0
    rw [mul_zero] at h2
    exact h2.mono_left nhdsWithin_le_nhds
  have h2 : ‖c‖ ≤ 0 := ge_of_tendsto h1 (eventually_mem_nhdsWithin.mono fun ε hε ↦ key ε hε)
  exact norm_le_zero_iff.mp h2

/-- The pointwise stabilizer of a set. -/
private def stab (A : Set H) : Subgroup (H ≃ₗᵢ[ℂ] H) where
  carrier := {g | ∀ a ∈ A, g a = a}
  one_mem' := fun _ _ ↦ rfl
  mul_mem' := fun {g h} hg hh a ha ↦ by rw [mul_ap, hh a ha, hg a ha]
  inv_mem' := fun {g} hg a ha ↦ by
    change g.symm a = a
    rw [LinearIsometryEquiv.symm_apply_eq, hg a ha]

/-- For a continuous representation the vectors which are fixed by the stabilizer of a finite set of
basis vectors are dense. -/
public theorem exists_fixedBy_near [CompleteSpace V] {I : Type*} (b : HilbertBasis I ℂ H)
    (hρ : ∀ v, ∀ ε > 0, ∃ A : Set H, A.Finite ∧ ∃ δ > 0, ∀ g : H ≃ₗᵢ[ℂ] H,
      (∀ a ∈ A, ‖g a - a‖ < δ) → ‖ρ g v - v‖ ≤ ε) (v : V) {ε : ℝ} (hε : 0 < ε) :
    ∃ J : Finset I, ∃ v', FixedBy ρ (b '' J) v' ∧ ‖v' - v‖ ≤ ε := by
  obtain ⟨A, hA, δ, hδ, h⟩ := hρ v ε hε
  have h1 : ∀ᶠ J : Finset I in atTop, ∀ a ∈ A, dist (∑ i ∈ J, b.repr a i • b i) a < δ / 2 :=
    (eventually_all_finite hA).mpr fun a _ ↦
      (b.hasSum_repr a).eventually (Metric.ball_mem_nhds a (half_pos hδ))
  obtain ⟨J, hJ⟩ := h1.exists
  obtain ⟨w, hw, hfix⟩ := exists_fixed (ρ.comp (stab (b '' J)).subtype) v
  refine ⟨J, w, fun g hg ↦ hfix ⟨g, hg⟩, ?_⟩
  have h2 : closure (convexHull ℝ (range fun g ↦ (ρ.comp (stab (b '' J)).subtype) g v)) ⊆
      Metric.closedBall v ε := by
    refine closure_minimal (convexHull_min ?_ (convex_closedBall v ε)) Metric.isClosed_closedBall
    rintro _ ⟨⟨g, hg⟩, rfl⟩
    rw [mem_closedBall_iff_norm]
    refine h g fun a ha ↦ ?_
    let a' : H := ∑ i ∈ J, b.repr a i • b i
    have h3 : g a' = a' := by
      rw [map_sum]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      rw [map_smul, hg _ ⟨i, hi, rfl⟩]
    have h4 : g a - a = g (a - a') + (a' - a) := by rw [map_sub, h3]; abel
    have h5 : ‖a' - a‖ < δ / 2 := by
      rw [← dist_eq_norm]
      exact hJ a ha
    rw [h4]
    refine (norm_add_le _ _).trans_lt ?_
    rw [g.norm_map, norm_sub_rev a a']
    linarith
  exact mem_closedBall_iff_norm.mp (h2 hw)

end TopologyByExample.OpenProblems.Resolved.UnitaryT
