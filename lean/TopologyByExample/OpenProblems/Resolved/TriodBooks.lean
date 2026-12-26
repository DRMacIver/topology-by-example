/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Squeeze
public import TopologyByExample.OpenProblems.Resolved.Books
import all TopologyByExample.OpenProblems.Resolved.SymmetricPeano
import Mathlib.Tactic

/-!
# Books at the vertices of triods

Let `r` be the vertex of a simple triod in a Hausdorff space, and let `x₁, …, xₘ` be further
points, each in the interior of an arc. Then `{r, x₁, …, xₘ}` is the centre of an
`(m+1)`-dimensional book in the symmetric product `F_{m+1}` (`isBookCenter_tuple`). In a
path connected space the points which are in the interior of an arc are dense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Z : Type} [TopologicalSpace Z] {m : ℕ}

/-- The point `x` is in the interior of an arc. -/
@[expose] public def IsInner (x : Z) : Prop :=
  ∃ γ : ℝ → Z, Continuous γ ∧ InjOn γ (Icc (-1) 1) ∧ γ 0 = x

/-- The projection to the interval `[-1, 1]`. -/
noncomputable def cut (t : ℝ) : ℝ := max (-1) (min 1 t)

theorem continuous_cut : Continuous cut := by
  unfold cut
  fun_prop

theorem cut_mem (t : ℝ) : cut t ∈ Icc (-1 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

theorem cut_eq {t : ℝ} (ht : |t| ≤ 1) : cut t = t := by
  rw [cut, min_eq_right (abs_le.1 ht).2, max_eq_right (abs_le.1 ht).1]

/-- Points of an arc other than its end points are inner points. -/
theorem isInner_of_mem {p : I → Z} (hp : Continuous p) (hi : Function.Injective p) {t : ℝ}
    (h0 : 0 < t) (h1 : t < 1) : IsInner (p ⟨t, h0.le, h1.le⟩) := by
  let δ := min t (1 - t)
  have hδ : 0 < δ := lt_min h0 (sub_pos.2 h1)
  have h2 : ∀ s ∈ Icc (-1 : ℝ) 1, t + δ * s ∈ Icc (0 : ℝ) 1 := fun s hs ↦ by
    have := min_le_left t (1 - t)
    have := min_le_right t (1 - t)
    constructor <;> nlinarith [hs.1, hs.2]
  refine ⟨fun s ↦ p (projIcc 0 1 zero_le_one (t + δ * s)), hp.comp (continuous_projIcc.comp
    (by fun_prop)), fun s hs s' hs' h ↦ ?_, ?_⟩
  · have h3 := hi h
    rw [projIcc_of_mem zero_le_one (h2 s hs), projIcc_of_mem zero_le_one (h2 s' hs')] at h3
    exact mul_left_cancel₀ hδ.ne' (add_left_cancel (congrArg Subtype.val h3))
  · dsimp only
    rw [mul_zero, add_zero, projIcc_of_mem zero_le_one ⟨h0.le, h1.le⟩]

/-- Inner points of arcs are dense in a nondegenerate path connected Hausdorff space, even
without finitely many of them. -/
public theorem exists_inner [T2Space Z] [Nontrivial Z] [PathConnectedSpace Z] {U : Set Z}
    (hU : IsOpen U) (hne : U.Nonempty) {s : Set Z} (hs : s.Finite) :
    ∃ x ∈ U, IsInner x ∧ x ∉ s := by
  have : InjectivelyPathConnectedSpace Z := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
  have h1 : p.extend ⁻¹' U ∈ 𝓝 (0 : ℝ) := p.continuous_extend.continuousAt.preimage_mem_nhds
    (hU.mem_nhds (by rw [p.extend_zero]; exact hx))
  obtain ⟨r, hr, h2⟩ := Metric.mem_nhds_iff.1 h1
  have hinf : (Ioo 0 (min r 1)).Infinite := Ioo_infinite (lt_min hr one_pos)
  have h3 : ∀ t ∈ Ioo 0 (min r 1), p.extend t ∈ U ∧ IsInner (p.extend t) := fun t ht ↦ by
    have ht1 : t < 1 := ht.2.trans_le (min_le_right _ _)
    refine ⟨h2 ?_, ?_⟩
    · rw [mem_ball_zero_iff, Real.norm_of_nonneg ht.1.le]
      exact ht.2.trans_le (min_le_left _ _)
    · rw [p.extend_apply ⟨ht.1.le, ht1.le⟩]
      exact isInner_of_mem p.continuous hp ht.1 ht1
  have h4 : InjOn p.extend (Ioo 0 (min r 1)) := fun t ht t' ht' h ↦ by
    have ht1 : t < 1 := ht.2.trans_le (min_le_right _ _)
    have ht1' : t' < 1 := ht'.2.trans_le (min_le_right _ _)
    rw [p.extend_apply ⟨ht.1.le, ht1.le⟩, p.extend_apply ⟨ht'.1.le, ht1'.le⟩] at h
    exact congrArg Subtype.val (hp h)
  obtain ⟨_, ⟨t, ht, rfl⟩, h5⟩ := (hinf.image h4).exists_notMem_finite hs
  exact ⟨_, (h3 t ht).1, (h3 t ht).2, h5⟩

/-- Books at the vertices of triods. -/
public theorem isBookCenter_tuple [T2Space Z] {r : Z} (hr : IsVertex r) {x : Fin m → Z}
    (hx : ∀ j, IsInner (x j)) (hi : Function.Injective x) (hxr : ∀ j, x j ≠ r) :
    IsBookCenter m univ (tuple (Fin.cons r x : Fin (m + 1) → Z)) := by
  obtain ⟨p, hp, hpi, hp0, hpp⟩ := hr
  choose γ hγ hγi hγ0 using hx
  -- disjoint neighbourhoods
  have hinj : Function.Injective (Fin.cons r x : Fin (m + 1) → Z) :=
    Fin.cons_injective_iff.2 ⟨fun ⟨j, hj⟩ ↦ hxr j hj, hi⟩
  obtain ⟨O, hO, hOd⟩ := (finite_range (Fin.cons r x : Fin (m + 1) → Z)).t2_separation
  let U : Fin (m + 1) → Set Z := fun k ↦ O ((Fin.cons r x : Fin (m + 1) → Z) k)
  have hU : ∀ k l, k ≠ l → Disjoint (U k) (U l) := fun k l h ↦
    hOd (mem_range_self k) (mem_range_self l) (hinj.ne h)
  let P : Fin 3 → ℝ → Z := fun i t ↦ p i (projIcc 0 1 zero_le_one t)
  have hP : ∀ i, Continuous (P i) := fun i ↦ (hp i).comp continuous_projIcc
  have hP0 : ∀ i, P i 0 = r := fun i ↦ by
    simp only [P]
    rw [projIcc_of_le_left zero_le_one le_rfl]
    exact hp0 i
  have h1 : ∀ᶠ t in 𝓝 (0 : ℝ), (∀ i, P i t ∈ U 0) ∧ ∀ j, γ j t ∈ U (Fin.succ j) := by
    refine (eventually_all.2 fun i ↦ ?_).and (eventually_all.2 fun j ↦ ?_)
    · exact (hP i).continuousAt.preimage_mem_nhds ((hO _).2.mem_nhds (by
        rw [hP0]
        exact (hO _).1))
    · exact (hγ j).continuousAt.preimage_mem_nhds ((hO _).2.mem_nhds (by
        rw [hγ0]
        exact (hO _).1))
  obtain ⟨δ', hδ', h2⟩ := Metric.eventually_nhds_iff.1 h1
  obtain ⟨δ, hδ, hδδ, hδ1⟩ : ∃ δ > 0, δ < δ' ∧ δ ≤ 1 :=
    ⟨min (δ' / 2) 1, lt_min (half_pos hδ') one_pos,
      (min_le_left _ _).trans_lt (half_lt_self hδ'), min_le_right _ _⟩
  have hcut : ∀ t, |δ * cut t| ≤ δ := fun t ↦ by
    rw [abs_mul, abs_of_pos hδ]
    exact mul_le_of_le_one_right hδ.le (abs_le.2 (cut_mem t))
  have h3 : ∀ t, (∀ i, P i (δ * cut t) ∈ U 0) ∧ ∀ j, γ j (δ * cut t) ∈ U (Fin.succ j) :=
    fun t ↦ h2 (by
      rw [dist_zero_right, Real.norm_eq_abs]
      exact (hcut t).trans_lt hδδ)
  let v : Fin 3 → (Fin (m + 1) → ℝ) → Fin (m + 1) → Z := fun i z ↦
    Fin.cons (P i (δ * cut (z 0))) fun j ↦ γ j (δ * cut (z j.succ))
  have hv : ∀ i, Continuous (v i) := fun i ↦ continuous_pi fun k ↦ by
    induction k using Fin.cases with
    | zero => exact (hP i).comp (continuous_const.mul (continuous_cut.comp (continuous_apply 0)))
    | succ j => exact (hγ j).comp (continuous_const.mul (continuous_cut.comp (continuous_apply _)))
  have hvU : ∀ i z k, v i z k ∈ U k := fun i z k ↦ by
    induction k using Fin.cases with
    | zero => exact (h3 _).1 i
    | succ j => exact (h3 _).2 j
  refine ⟨fun i z ↦ tuple (v i z), ⟨fun i ↦ continuous_tuple.comp (hv i), fun i ↦ ?_,
    fun i j z hz ↦ ?_, fun i j z w hz hw hz1 hw1 h ↦ ?_⟩, fun _ _ ↦ mem_univ _⟩
  · have hc0 : δ * cut 0 = 0 := by rw [cut_eq (by simp), mul_zero]
    refine congrArg tuple (funext fun k ↦ ?_)
    induction k using Fin.cases with
    | zero =>
      change P i (δ * cut 0) = r
      rw [hc0, hP0]
    | succ j =>
      change γ j (δ * cut 0) = x j
      rw [hc0, hγ0]
  · refine congrArg tuple (funext fun k ↦ ?_)
    induction k using Fin.cases with
    | zero =>
      change P i (δ * cut (z 0)) = P j (δ * cut (z 0))
      rw [hz, cut_eq (by simp), mul_zero, hP0, hP0]
    | succ j => rfl
  · have h4 := tuple_eq hU (hvU i z) (hvU j w) h
    have hzc : ∀ k, cut (z k) = z k := fun k ↦ cut_eq ((norm_le_pi_norm z k).trans hz1)
    have hwc : ∀ k, cut (w k) = w k := fun k ↦ cut_eq ((norm_le_pi_norm w k).trans hw1)
    have hzi : δ * z 0 ∈ Icc (0 : ℝ) 1 := ⟨mul_nonneg hδ.le hz,
      (mul_le_of_le_one_left hz hδ1).trans
        ((le_abs_self _).trans ((norm_le_pi_norm z 0).trans hz1))⟩
    have hwi : δ * w 0 ∈ Icc (0 : ℝ) 1 := ⟨mul_nonneg hδ.le hw,
      (mul_le_of_le_one_left hw hδ1).trans
        ((le_abs_self _).trans ((norm_le_pi_norm w 0).trans hw1))⟩
    have h5 : p i ⟨δ * z 0, hzi⟩ = p j ⟨δ * w 0, hwi⟩ := by
      have h6 : P i (δ * cut (z 0)) = P j (δ * cut (w 0)) := congrFun h4 0
      simp only [P] at h6
      rwa [hzc, hwc, projIcc_of_mem zero_le_one hzi, projIcc_of_mem zero_le_one hwi] at h6
    have hzero : ∀ t : ℝ, ∀ ht : δ * t ∈ Icc (0 : ℝ) 1, (⟨δ * t, ht⟩ : I) = 0 → t = 0 :=
      fun t ht h ↦ (mul_eq_zero.1 (congrArg Subtype.val h)).resolve_left hδ.ne'
    have h7 : z 0 = w 0 ∧ (i = j ∨ z 0 = 0) := by
      rcases hpp i j _ _ h5 with h7 | h7
      · subst h7
        exact ⟨mul_left_cancel₀ hδ.ne' (congrArg Subtype.val (hpi i h5)), Or.inl rfl⟩
      · have h8 := hzero _ _ h7
        rw [h7, hp0, ← hp0 j] at h5
        exact ⟨h8.trans (hzero _ _ (hpi j h5).symm).symm, Or.inr h8⟩
    refine ⟨funext fun k ↦ ?_, h7.2⟩
    induction k using Fin.cases with
    | zero => exact h7.1
    | succ l =>
      have h8 : γ l (δ * cut (z l.succ)) = γ l (δ * cut (w l.succ)) := congrFun h4 l.succ
      have h9 : ∀ t, δ * cut t ∈ Icc (-1 : ℝ) 1 := fun t ↦ abs_le.1 ((hcut t).trans hδ1)
      have h10 := mul_left_cancel₀ hδ.ne' (hγi l (h9 _) (h9 _) h8)
      rwa [hzc, hwc] at h10

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
