/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformSupport
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Function spaces of rigid compacta and their squares

Let `X` be a nonempty compact Hausdorff space such that every continuous injective map of an open
subset of `X` to `X` is the identity there. We show that there is no bijection between the
continuous functions on `X` and on the disjoint sum of two copies of `X` which is uniformly
continuous in both directions for the topology of pointwise convergence.

By the theorem on finite supports there is a nonempty open set of points `v` such that the values
of the image of `f` at the two copies of `v` are controlled by the values of `f` at `v` and at
finitely many points `x`, where the values at `x` of the inverse images of `g` are controlled by
the values of `g` at finitely many points different from both copies of `v`. We then have a plane of
functions `g`, whose inverse images are controlled at all points except `v`. By the intermediate
value theorem there are opposite points on a large circle in this plane with the same value at
`v`. This is a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.RigidSquare

open UniformSupport

/-- Uniform continuity of a real function on the continuous functions on `X` with the topology of
pointwise convergence. -/
@[expose] def UC {X : Type} [TopologicalSpace X] (l : C(X, ℝ) → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ (K : Finset X) (δ : ℝ), 0 < δ ∧ ∀ f g : C(X, ℝ),
    (∀ x ∈ K, |f x - g x| < δ) → |l f - l g| < ε

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem UC.exists_ctrl {l : C(X, ℝ) → ℝ} (h : UC l) :
    ∃ F : Set X, F.Finite ∧ ∃ m, Ctrl l F m := by
  obtain ⟨K, δ, hδ, hK⟩ := h 1 one_pos
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hN0 : 0 < N := Nat.cast_pos.1 ((one_div_pos.2 hδ).trans hN)
  refine ⟨K, K.finite_toSet, N * 1, fun f g hfg ↦ chain (d := δ)
    (fun f g h ↦ (hK f g h).le) hN0 fun x hx ↦ (hfg x hx).trans ?_⟩
  rwa [div_lt_iff₀ hδ] at hN

private theorem UC.continuous {T : Type} [TopologicalSpace T] {l : C(X, ℝ) → ℝ} (h : UC l)
    {u : T → C(X, ℝ)} (hu : ∀ x, Continuous fun t ↦ u t x) : Continuous fun t ↦ l (u t) := by
  rw [continuous_iff_continuousAt]
  intro t₀
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨K, δ, hδ, hK⟩ := h ε hε
  have h1 : ∀ᶠ t in 𝓝 t₀, ∀ x ∈ K, dist (u t x) (u t₀ x) < δ :=
    (Filter.eventually_all_finset K).2 fun x _ ↦ Metric.tendsto_nhds.1 (hu x).continuousAt δ hδ
  filter_upwards [h1] with t ht
  exact hK _ _ ht

/-- If a copy of each point belongs to a set that depends only on the image under `ψ`, then `ψ`
is injective on an open set. -/
private theorem exists_eq_self [T2Space Y]
    (hrig : ∀ (W : Set X) (f : X → X), IsOpen W → ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x)
    {W : Set X} (hW : IsOpen W) (hne : W.Nonempty) {ψ : X → X} (hψ : ContinuousOn ψ W) {n : ℕ}
    {φ : X → Fin n → Y} (hφ : ContinuousOn φ W) (hinj : ∀ v ∈ W, Injective (φ v))
    (hr : ∀ v ∈ W, ∀ v' ∈ W, ψ v = ψ v' → range (φ v) = range (φ v'))
    {e : X → Y} (he : Continuous e) (hei : Injective e) (hm : ∀ v ∈ W, e v ∈ range (φ v)) :
    ∃ W' ⊆ W, IsOpen W' ∧ W'.Nonempty ∧ ∀ v ∈ W', ψ v = v := by
  obtain ⟨v₀, hv₀⟩ := hne
  obtain ⟨i₀, hi₀⟩ := hm v₀ hv₀
  have h1 : ∀ i, ∃ P Q : Set Y, IsOpen P ∧ IsOpen Q ∧ Disjoint P Q ∧
      (i ≠ i₀ → e v₀ ∈ P ∧ φ v₀ i ∈ Q) := by
    intro i
    by_cases hi : i = i₀
    · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, disjoint_empty _, fun h ↦ (h hi).elim⟩
    · obtain ⟨P, Q, hP, hQ, h, h', hd⟩ := t2_separation
        (show e v₀ ≠ φ v₀ i from hi₀ ▸ (hinj v₀ hv₀).ne (Ne.symm hi))
      exact ⟨P, Q, hP, hQ, hd, fun _ ↦ ⟨h, h'⟩⟩
  choose P Q hP hQ hd hPQ using h1
  have h2 : ∀ᶠ v in 𝓝 v₀, v ∈ W ∧ ∀ i, i ≠ i₀ → e v ∈ P i ∧ φ v i ∈ Q i := by
    refine Filter.Eventually.and (hW.mem_nhds hv₀) (Filter.eventually_all.2 fun i ↦ ?_)
    by_cases hi : i = i₀
    · exact .of_forall fun v h ↦ (h hi).elim
    · have h3 := he.continuousAt.preimage_mem_nhds ((hP i).mem_nhds (hPQ i hi).1)
      have h4 := ((continuous_apply i).continuousAt.comp
        (hφ.continuousAt (hW.mem_nhds hv₀))).preimage_mem_nhds ((hQ i).mem_nhds (hPQ i hi).2)
      filter_upwards [h3, h4] with v h3 h4 _
      exact ⟨h3, h4⟩
  obtain ⟨W', hW', hWo, hvW⟩ := mem_nhds_iff.1 h2
  refine ⟨W', fun v hv ↦ (hW' hv).1, hWo, ⟨v₀, hvW⟩,
    hrig W' ψ hWo (hψ.mono fun v hv ↦ (hW' hv).1) ?_⟩
  have h3 {v v' : X} (hv : v ∈ W') (hv' : v' ∈ W') (h : ψ v = ψ v') : e v = φ v' i₀ := by
    obtain ⟨j, hj⟩ : e v ∈ range (φ v') := hr v (hW' hv).1 v' (hW' hv').1 h ▸ hm v (hW' hv).1
    by_cases hji : j = i₀
    · rw [← hj, hji]
    · exact (disjoint_left.1 (hd j) ((hW' hv).2 j hji).1 (hj ▸ ((hW' hv').2 j hji).2)).elim
  exact fun v hv v' hv' h ↦ hei ((h3 hv hv' h).trans (h3 hv' hv' rfl).symm)

variable [CompactSpace X] [T2Space X]

/-- A property of a continuous map `ψ` on an open set: it is the identity, or the values at `ψ v`
are controlled by finitely many points different from both copies of `v`. -/
private def Good (S : C(X ⊕ X, ℝ) → C(X, ℝ)) (ψ : X → X) (v : X) : Prop :=
  ψ v = v ∨ ∃ L : Set (X ⊕ X), L.Finite ∧ Sum.inl v ∉ L ∧ Sum.inr v ∉ L ∧
    ∃ m, Ctrl (fun g ↦ S g (ψ v)) L m

private theorem exists_good
    (hrig : ∀ (W : Set X) (f : X → X), IsOpen W → ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x)
    {S : C(X ⊕ X, ℝ) → C(X, ℝ)} (hS : ∀ x, UC fun g ↦ S g x) {V : Set X} (hV : IsOpen V)
    (hne : V.Nonempty) {ψ : X → X} (hψ : ContinuousOn ψ V) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ v ∈ W, Good S ψ v := by
  obtain ⟨W, n, m, φ, hW, hWne, hWV, hφ, h⟩ := exists_support hV hne
    (l := fun v g ↦ S g (ψ v)) (fun g ↦ (S g).continuous.comp_continuousOn hψ)
    fun v _ ↦ (hS (ψ v)).exists_ctrl
  have hr (v) (hv : v ∈ W) (v') (hv' : v' ∈ W) (hvv : ψ v = ψ v') :
      range (φ v) = range (φ v') := by
    have h1 := (h v hv).2.1
    simp only [hvv] at h1
    exact (h v' hv').2.2 _ h1
  -- the points of an open set for which the copy belongs to the finite set
  have key {e : X → X ⊕ X} (he : Continuous e) (hei : Injective e) {U : Set X} (hU : IsOpen U)
      (hUne : U.Nonempty) (hUW : U ⊆ W) (hm : ∀ v ∈ U, e v ∈ range (φ v)) :
      ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ v ∈ W, Good S ψ v := by
    obtain ⟨W', hW', hWo, hWn, hid⟩ := exists_eq_self hrig hU hUne
      (hψ.mono (hUW.trans hWV)) (hφ.mono hUW) (fun v hv ↦ (h v (hUW hv)).1)
      (fun v hv v' hv' ↦ hr v (hUW hv) v' (hUW hv')) he hei hm
    exact ⟨W', hW'.trans (hUW.trans hWV), hWo, hWn, fun v hv ↦ .inl (hid v hv)⟩
  have hopen {e : X → X ⊕ X} (he : Continuous e) {U : Set X} (hU : IsOpen U) (hUW : U ⊆ W) :
      IsOpen {v ∈ U | e v ∉ range (φ v)} := by
    rw [isOpen_iff_mem_nhds]
    rintro v ⟨hv, hv'⟩
    refine Filter.Eventually.and (hU.mem_nhds hv) ?_
    have h1 : ∀ᶠ w in 𝓝 v, ∀ i, φ w i ≠ e w := Filter.eventually_all.2 fun i ↦
      (((continuous_apply i).continuousAt.comp
        (hφ.continuousAt (hW.mem_nhds (hUW hv)))).ne_iff_eventually_ne he.continuousAt).1
          fun h ↦ hv' ⟨i, h⟩
    filter_upwards [h1] with w hw
    rintro ⟨i, hi⟩
    exact hw i hi
  rcases Set.eq_empty_or_nonempty {v ∈ W | (Sum.inl v : X ⊕ X) ∉ range (φ v)} with h1 | h1
  · refine key continuous_inl Sum.inl_injective hW hWne subset_rfl fun v hv ↦ ?_
    by_contra h2
    exact (h1 ▸ (⟨hv, h2⟩ : v ∈ {v ∈ W | (Sum.inl v : X ⊕ X) ∉ range (φ v)}) : v ∈ (∅ : Set X))
  have hU := hopen continuous_inl hW subset_rfl
  have hUW : {v ∈ W | (Sum.inl v : X ⊕ X) ∉ range (φ v)} ⊆ W := sep_subset _ _
  generalize hUdef : {v ∈ W | (Sum.inl v : X ⊕ X) ∉ range (φ v)} = U at h1 hU hUW
  rcases Set.eq_empty_or_nonempty {v ∈ U | (Sum.inr v : X ⊕ X) ∉ range (φ v)} with h2 | h2
  · refine key continuous_inr Sum.inr_injective hU h1 hUW fun v hv ↦ ?_
    by_contra h3
    exact (h2 ▸ (⟨hv, h3⟩ : v ∈ {v ∈ U | (Sum.inr v : X ⊕ X) ∉ range (φ v)}) : v ∈ (∅ : Set X))
  refine ⟨_, (sep_subset _ _).trans (hUW.trans hWV), hopen continuous_inr hU hUW, h2,
    fun v hv ↦ .inr ⟨_, finite_range (φ v), ?_, hv.2, m, (h v (hUW hv.1)).2.1⟩⟩
  have h3 := hv.1
  rw [← hUdef] at h3
  exact h3.2

private theorem exists_good_all
    (hrig : ∀ (W : Set X) (f : X → X), IsOpen W → ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x)
    {S : C(X ⊕ X, ℝ) → C(X, ℝ)} (hS : ∀ x, UC fun g ↦ S g x) {ι : Type} (s : Finset ι)
    {ψ : ι → X → X} {V : Set X} (hV : IsOpen V) (hne : V.Nonempty)
    (hψ : ∀ i, ContinuousOn (ψ i) V) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ i ∈ s, ∀ v ∈ W, Good S (ψ i) v := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨V, subset_rfl, hV, hne, by simp⟩
  | insert i s _ ih =>
    obtain ⟨W, hWV, hW, hWn, h⟩ := ih
    obtain ⟨W', hWW, hW', hWn', h'⟩ := exists_good hrig hS hW hWn ((hψ i).mono hWV)
    refine ⟨W', hWW.trans hWV, hW', hWn', fun j hj v hv ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact h' v hv
    · exact h j hj v (hWW hv)

/-- The point at which both values are controlled. -/
private theorem exists_point [Nonempty X]
    (hrig : ∀ (W : Set X) (f : X → X), IsOpen W → ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x)
    {Φ : C(X, ℝ) → C(X ⊕ X, ℝ)} (hΦ : ∀ y, UC fun f ↦ Φ f y)
    {S : C(X ⊕ X, ℝ) → C(X, ℝ)} (hS : ∀ x, UC fun g ↦ S g x) :
    ∃ (v : X) (F : Set X) (m : ℝ) (L : Set (X ⊕ X)) (M : ℝ), F.Finite ∧ L.Finite ∧
      Ctrl (fun f ↦ Φ f (.inl v)) F m ∧ Ctrl (fun f ↦ Φ f (.inr v)) F m ∧
      Sum.inl v ∉ L ∧ Sum.inr v ∉ L ∧ ∀ x ∈ F, x ≠ v → Ctrl (fun g ↦ S g x) L M := by
  obtain ⟨W₁, n₁, m₁, φ₁, hW₁, hne₁, -, hφ₁, h₁⟩ := exists_support isOpen_univ univ_nonempty
    (l := fun v f ↦ Φ f (.inl v)) (fun f ↦ ((Φ f).continuous.comp continuous_inl).continuousOn)
    fun v _ ↦ (hΦ (.inl v)).exists_ctrl
  obtain ⟨W₂, n₂, m₂, φ₂, hW₂, hne₂, hW, hφ₂, h₂⟩ := exists_support hW₁ hne₁
    (l := fun v f ↦ Φ f (.inr v)) (fun f ↦ ((Φ f).continuous.comp continuous_inr).continuousOn)
    fun v _ ↦ (hΦ (.inr v)).exists_ctrl
  let ψ : Fin n₁ ⊕ Fin n₂ → X → X := Sum.elim (fun i v ↦ φ₁ v i) fun i v ↦ φ₂ v i
  obtain ⟨W, hWW, -, ⟨v, hv⟩, h⟩ := exists_good_all hrig hS Finset.univ (ψ := ψ) hW₂ hne₂ (by
    rintro (i | i)
    · exact (continuous_apply i).comp_continuousOn (hφ₁.mono hW)
    · exact (continuous_apply i).comp_continuousOn hφ₂)
  have h3 (i) : ∃ (L : Set (X ⊕ X)) (M : ℝ), L.Finite ∧ Sum.inl v ∉ L ∧ Sum.inr v ∉ L ∧
      (ψ i v ≠ v → Ctrl (fun g ↦ S g (ψ i v)) L M) := by
    rcases h i (Finset.mem_univ i) v hv with h4 | ⟨L, hL, h5, h6, M, hM⟩
    · exact ⟨∅, 0, finite_empty, by simp, by simp, fun h ↦ (h h4).elim⟩
    · exact ⟨L, M, hL, h5, h6, fun _ ↦ hM⟩
  choose L M hL hl hr hLM using h3
  refine ⟨v, range fun i ↦ ψ i v, max m₁ m₂, ⋃ i, L i, ∑ i, |M i|, finite_range _,
    finite_iUnion hL, (h₁ v (hW (hWW hv))).2.1.mono ?_ (le_max_left _ _),
    (h₂ v (hWW hv)).2.1.mono ?_ (le_max_right _ _), by simpa using hl, by simpa using hr, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨.inl i, rfl⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨.inr i, rfl⟩
  · rintro _ ⟨i, rfl⟩ hi
    exact (hLM i hi).mono (subset_iUnion _ _) ((le_abs_self _).trans
      (Finset.single_le_sum (f := fun i ↦ |M i|) (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)))

/-- The spaces of continuous functions on a rigid compactum and on its double are not uniformly
homeomorphic for the topology of pointwise convergence. -/
theorem not_exists_equiv [Nonempty X]
    (hrig : ∀ (W : Set X) (f : X → X), IsOpen W → ContinuousOn f W → InjOn f W → ∀ x ∈ W, f x = x)
    (Φ : C(X, ℝ) ≃ C(X ⊕ X, ℝ)) (hΦ : ∀ y, UC fun f ↦ Φ f y)
    (hS : ∀ x, UC fun g ↦ Φ.symm g x) : False := by
  classical
  obtain ⟨v, F, m, L, M, hF, hL, h1, h2, hl, hr, hM⟩ := exists_point hrig hΦ hS
  have hfin : (insert (Sum.inl v) (insert (Sum.inr v) L)).Finite := (hL.insert _).insert _
  obtain ⟨b₁, hb₁⟩ := exists_eqOn hfin fun y ↦ if y = Sum.inl v then (1 : ℝ) else 0
  obtain ⟨b₂, hb₂⟩ := exists_eqOn hfin fun y ↦ if y = Sum.inr v then (1 : ℝ) else 0
  have hL₁ (y) (hy : y ∈ L) : b₁ y = 0 := by
    rw [hb₁ y (by simp [hy]), ite_eq_right]
    exact fun h ↦ hl (h ▸ hy)
  have hL₂ (y) (hy : y ∈ L) : b₂ y = 0 := by
    rw [hb₂ y (by simp [hy]), ite_eq_right]
    exact fun h ↦ hr (h ▸ hy)
  have h11 : b₁ (.inl v) = 1 := by simp [hb₁]
  have h12 : b₁ (.inr v) = 0 := by simp [hb₁]
  have h21 : b₂ (.inl v) = 0 := by simp [hb₂]
  have h22 : b₂ (.inr v) = 1 := by simp [hb₂]
  obtain ⟨N, hN⟩ := exists_nat_gt (max M 0)
  have hN0 : 0 < N := Nat.cast_pos.1 ((le_max_right _ _).trans_lt hN)
  have hm0 : 0 ≤ m := (abs_nonneg _).trans (h1 0 0 (by simp))
  let R : ℝ := N * m + 1
  let u (s : ℝ) (t : ℝ) : C(X ⊕ X, ℝ) := (s * R * Real.cos t) • b₁ + (s * R * Real.sin t) • b₂
  have hu (s t : ℝ) (y) : u s t y = s * R * Real.cos t * b₁ y + s * R * Real.sin t * b₂ y := rfl
  let h (t : ℝ) : ℝ := Φ.symm (u 1 t) v - Φ.symm (u (-1) t) v
  have hc : Continuous h := by
    refine .sub ((hS v).continuous fun y ↦ ?_) ((hS v).continuous fun y ↦ ?_) <;>
    · simp only [hu]
      fun_prop
  have hpi : h Real.pi = -h 0 := by
    have h3 : u 1 Real.pi = u (-1) 0 := by ext y; simp [hu]
    have h4 : u (-1) Real.pi = u 1 0 := by ext y; simp [hu]
    simp only [h, h3, h4]
    ring
  obtain ⟨t, ht⟩ : ∃ t, h t = 0 := by
    rcases le_total (h 0) 0 with h0 | h0
    · exact mem_range_of_exists_le_of_exists_ge hc ⟨0, h0⟩ ⟨Real.pi, by linarith⟩
    · exact mem_range_of_exists_le_of_exists_ge hc ⟨Real.pi, by linarith⟩ ⟨0, h0⟩
  have h3 (x) (hx : x ∈ F) : |Φ.symm (u 1 t) x - Φ.symm (u (-1) t) x| < N * 1 := by
    rw [mul_one]
    by_cases hxv : x = v
    · rw [hxv]
      change |h t| < N
      rw [ht, abs_zero]
      exact_mod_cast hN0
    · refine (hM x hx hxv (u 1 t) (u (-1) t) fun y hy ↦ ?_).trans_lt
        ((le_max_left _ _).trans_lt hN)
      simp [hu, hL₁ y hy, hL₂ y hy]
  have h4 := chain h1 hN0 h3
  have h5 := chain h2 hN0 h3
  simp only [Equiv.apply_symm_apply, hu, h11, h12, h21, h22] at h4 h5
  have h6 := Real.sin_sq_add_cos_sq t
  have hR : 0 ≤ N * m := by positivity
  have h7 : (2 * (R * Real.cos t)) ^ 2 ≤ (N * m) ^ 2 := by
    refine sq_le_sq' ?_ ?_ <;> linarith [abs_le.1 h4]
  have h8 : (2 * (R * Real.sin t)) ^ 2 ≤ (N * m) ^ 2 := by
    refine sq_le_sq' ?_ ?_ <;> linarith [abs_le.1 h5]
  have h9 : (2 * (R * Real.cos t)) ^ 2 + (2 * (R * Real.sin t)) ^ 2 = 4 * R ^ 2 := by
    linear_combination (4 * R ^ 2) * h6
  have h10 : R = N * m + 1 := rfl
  nlinarith

end TopologyByExample.OpenProblems.Resolved.RigidSquare
