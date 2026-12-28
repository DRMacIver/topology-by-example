/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Covering.AddCircle
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic

/-!
# Halves of maps to the circle

Let `T = ℝ / ℤ`. The map `a ↦ 2 a` of `T` is a covering map. For a map `f : Z → T` and a path `p`
in `Z` there is a unique path `s` in `T` which starts at `0` and satisfies
`2 s(t) = f(p(t)) - f(p(0))`. We call its end point the turn of `f` along `p`. The turn is additive
in `f` and in `p`. If the turn of `f` is `0` along all loops at a point, and `Z` is path connected
and locally path connected, then there is a map `s : Z → T` with `2 s = f`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-- The circle. -/
abbrev T : Type := UnitAddCircle

/-- Doubling is a covering map of the circle. -/
theorem isCoveringMap_two : IsCoveringMap fun a : T ↦ 2 • a :=
  (AddCircle.isAddQuotientCoveringMap_nsmul_of_ne_zero (1 : ℝ) 2).isCoveringMap

/-- Each point of the circle has a half. -/
theorem exists_two (a : T) : ∃ b : T, 2 • b = a := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective a
  refine ⟨((x / 2 : ℝ) : T), ?_⟩
  rw [← AddCircle.coe_nsmul]
  congr 1
  simp [mul_div_cancel₀]

/-- There is only one point of order two. -/
theorem eq_of_torsion {a b : T} (ha : 2 • a = 0) (hb : 2 • b = 0) (ha0 : a ≠ 0) (hb0 : b ≠ 0) :
    a = b := by
  have key {c : T} (hc : 2 • c = 0) (hc0 : c ≠ 0) : c = ((1 / 2 : ℝ) : T) := by
    obtain ⟨m, hm, h⟩ := (AddCircle.nsmul_eq_zero_iff (p := (1 : ℝ)) two_pos).1 hc
    interval_cases m
    · simp at h
      exact absurd h.symm hc0
    · rw [← h]
      simp
  rw [key ha ha0, key hb hb0]

/-- Maps with the same double are equal if they are equal at a point. -/
theorem eq_of_two {S : Type*} [TopologicalSpace S] [PreconnectedSpace S] {f g : S → T}
    (hf : Continuous f) (hg : Continuous g) (h : ∀ x, 2 • f x = 2 • g x) (x₀ : S)
    (h₀ : f x₀ = g x₀) (x : S) : f x = g x :=
  congrFun (isCoveringMap_two.eq_of_comp_eq hf hg (funext h) x₀ h₀) x

/-- Maps of order two are constant on connected sets. -/
theorem eq_of_torsion_map {S : Type*} [TopologicalSpace S] {K : Set S} (hK : IsPreconnected K)
    {f : S → T} (hf : ContinuousOn f K) (h : ∀ x ∈ K, 2 • f x = 0) {x y : S} (hx : x ∈ K)
    (hy : y ∈ K) : f x = f y := by
  have := isPreconnected_iff_preconnectedSpace.1 hK
  exact eq_of_two (S := K) (f := K.domRestrict f) (g := fun _ ↦ f y) hf.domRestrict continuous_const
    (fun z ↦ (h z z.property).trans (h y hy).symm) ⟨y, hy⟩ rfl ⟨x, hx⟩

/-- Near `0` there is a continuous choice of halves. -/
theorem exists_root : ∃ δ > 0, ∃ r : T → T, ContinuousOn r (Metric.ball 0 δ) ∧ r 0 = 0 ∧
    ∀ a ∈ Metric.ball (0 : T) δ, 2 • r a = a := by
  obtain ⟨e, he, heq⟩ := isCoveringMap_two.isLocalHomeomorph 0
  have h0 : e 0 = 0 := by rw [← heq]; simp
  have h1 : (0 : T) ∈ e.target := h0 ▸ e.map_source he
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 e.open_target 0 h1
  refine ⟨δ, hδ, e.symm, e.continuousOn_symm.mono hsub, ?_, fun a ha ↦ ?_⟩
  · nth_rw 1 [← h0]
    exact e.left_inv he
  · have := e.right_inv (hsub ha)
    rwa [← heq] at this

/-- Small points of order two are zero. -/
theorem exists_torsion_bound : ∃ ε > 0, ∀ a : T, 2 • a = 0 → ‖a‖ < ε → a = 0 := by
  obtain ⟨b, hb⟩ : ∃ b : ℝ, b = ‖((1 / 2 : ℝ) : T)‖ := ⟨_, rfl⟩
  have h2 : 2 • ((1 / 2 : ℝ) : T) = 0 := by
    rw [← AddCircle.coe_nsmul]
    simp
  by_cases h : ((1 / 2 : ℝ) : T) = 0
  · refine ⟨1, one_pos, fun a ha _ ↦ by_contra fun h0 ↦ ?_⟩
    have h3 : ‖((1 / 2 : ℝ) : T)‖ = 1 / 2 := by
      rw [UnitAddCircle.norm_eq]
      norm_num [round_eq]
    rw [h, norm_zero] at h3
    norm_num at h3
  · refine ⟨_, norm_pos_iff.2 h, fun a ha hlt ↦ by_contra fun h0 ↦ ?_⟩
    rw [eq_of_torsion ha h2 h0 h] at hlt
    exact lt_irrefl _ hlt

variable {Z : Type*} [TopologicalSpace Z] {x y z : Z}

/-! ### Turns along paths -/

/-- The half of the variation of a map along a path. -/
def half (f : C(Z, T)) (p : Path x y) : C(I, T) :=
  isCoveringMap_two.liftPath (f.comp p.toContinuousMap - ContinuousMap.const I (f x)) 0 (by simp)

/-- The turn of a map along a path. -/
def turn (f : C(Z, T)) (p : Path x y) : T := half f p 1

theorem half_zero (f : C(Z, T)) (p : Path x y) : half f p 0 = 0 :=
  isCoveringMap_two.liftPath_zero _ _ _

theorem two_half (f : C(Z, T)) (p : Path x y) (t : I) : 2 • half f p t = f (p t) - f x :=
  congrFun (isCoveringMap_two.liftPath_lifts
    (f.comp p.toContinuousMap - ContinuousMap.const I (f x)) 0 (by simp)) t

theorem two_turn (f : C(Z, T)) (p : Path x y) : 2 • turn f p = f y - f x := by
  rw [turn, two_half, p.target]

theorem half_eq (f : C(Z, T)) (p : Path x y) {s : I → T} (hs : Continuous s)
    (h : ∀ t, 2 • s t = f (p t)) (t : I) : half f p t = s t - s 0 := by
  refine eq_of_two (half f p).continuous (hs.sub continuous_const) (fun t ↦ ?_) 0 ?_ t
  · change _ = 2 • (s t - s 0)
    rw [two_half, smul_sub, h, h, p.source]
  · change _ = s 0 - s 0
    rw [half_zero, sub_self]

theorem turn_eq (f : C(Z, T)) (p : Path x y) {s : I → T} (hs : Continuous s)
    (h : ∀ t, 2 • s t = f (p t)) : turn f p = s 1 - s 0 := half_eq f p hs h 1

/-- A half of a map along a path with given start. -/
theorem two_add_half (f : C(Z, T)) (p : Path x y) {a : T} (ha : 2 • a = f x) (t : I) :
    2 • (a + half f p t) = f (p t) := by
  rw [smul_add, ha, two_half, add_sub_cancel]

theorem half_add (f g : C(Z, T)) (p : Path x y) (t : I) :
    half (f + g) p t = half f p t + half g p t := by
  obtain ⟨a, ha⟩ := exists_two (f x)
  obtain ⟨b, hb⟩ := exists_two (g x)
  rw [half_eq (f + g) p (s := fun t ↦ (a + half f p t) + (b + half g p t)) (by fun_prop)
    (fun t ↦ by rw [smul_add, two_add_half f p ha, two_add_half g p hb]; rfl), half_zero,
    half_zero]
  abel

theorem half_two (f : C(Z, T)) (p : Path x y) (t : I) : half (2 • f) p t = f (p t) - f x := by
  rw [half_eq (2 • f) p (s := fun t ↦ f (p t)) (by fun_prop) fun _ ↦ rfl, p.source]

/-- The turn along a path as a homomorphism. -/
def turnHom (p : Path x y) : C(Z, T) →+ T := AddMonoidHom.mk' (turn · p) fun f g ↦ half_add f g p 1

theorem turnHom_apply (p : Path x y) (f : C(Z, T)) : turnHom p f = turn f p := rfl

theorem turn_add (f g : C(Z, T)) (p : Path x y) : turn (f + g) p = turn f p + turn g p :=
  half_add f g p 1

theorem turn_sub (f g : C(Z, T)) (p : Path x y) : turn (f - g) p = turn f p - turn g p :=
  map_sub (turnHom p) f g

theorem turn_two (f : C(Z, T)) (p : Path x y) : turn (2 • f) p = f y - f x := by
  rw [turn, half_two, p.target]

theorem turn_trans (f : C(Z, T)) (p : Path x y) (p' : Path y z) :
    turn f (p.trans p') = turn f p + turn f p' := by
  obtain ⟨a, ha⟩ := exists_two (f x)
  have hb : 2 • (a + turn f p) = f y := by rw [smul_add, ha, two_turn, add_sub_cancel]
  let s : Path a (a + turn f p) :=
    { toFun := fun t ↦ a + half f p t
      continuous_toFun := by fun_prop
      source' := by simp [half_zero]
      target' := rfl }
  let s' : Path (a + turn f p) (a + turn f p + turn f p') :=
    { toFun := fun t ↦ a + turn f p + half f p' t
      continuous_toFun := by fun_prop
      source' := by simp [half_zero]
      target' := rfl }
  rw [turn_eq f (p.trans p') (s := s.trans s') (s.trans s').continuous fun t ↦ ?_]
  · rw [(s.trans s').target, (s.trans s').source]
    abel
  · rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · exact two_add_half f p ha _
    · exact two_add_half f p' hb _

theorem turn_refl (f : C(Z, T)) (x : Z) : turn f (Path.refl x) = 0 := by
  obtain ⟨a, ha⟩ := exists_two (f x)
  rw [turn_eq f (Path.refl x) (s := fun _ ↦ a) continuous_const fun _ ↦ ha, sub_self]

theorem turn_symm (f : C(Z, T)) (p : Path x y) : turn f p.symm = -turn f p := by
  obtain ⟨a, ha⟩ := exists_two (f x)
  rw [turn_eq f p.symm (s := fun t ↦ a + half f p (σ t)) (by fun_prop) fun t ↦
    two_add_half f p ha _]
  simp [half_zero, turn]

theorem turn_comp {W : Type*} [TopologicalSpace W] (f : C(Z, T)) (g : C(W, Z)) {a b : W}
    (p : Path a b) : turn (f.comp g) p = turn f (p.map g.continuous) := rfl

theorem turn_cast (f : C(Z, T)) (p : Path x y) {x' y' : Z} (hx : x' = x) (hy : y' = y) :
    turn f (p.cast hx hy) = turn f p := by
  subst hx hy
  rfl

/-- The turn along a loop has order two. -/
theorem two_turn_loop (f : C(Z, T)) (p : Path x x) : 2 • turn f p = 0 := by
  rw [two_turn, sub_self]

/-- Small variation gives small halves. -/
theorem exists_half_lt {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ (Z : Type*) [TopologicalSpace Z] (x y : Z)
    (f : C(Z, T)) (p : Path x y), (∀ t, ‖f (p t) - f x‖ < δ) → ∀ t, ‖half f p t‖ < ε := by
  obtain ⟨δ, hδ, r, hr, hr0, h2⟩ := exists_root
  have h1 : ContinuousAt r 0 := hr.continuousAt (Metric.ball_mem_nhds _ hδ)
  obtain ⟨δ', hδ', h3⟩ := Metric.continuousAt_iff.1 h1 ε hε
  refine ⟨min δ δ', lt_min hδ hδ', fun Z _ x y f p h t ↦ ?_⟩
  have h4 (t : I) : f (p t) - f x ∈ Metric.ball (0 : T) δ := by
    rw [mem_ball_zero_iff]
    exact (h t).trans_le (min_le_left _ _)
  have h5 : half f p t = r (f (p t) - f x) := by
    refine eq_of_two (half f p).continuous (hr.comp_continuous (by fun_prop) h4) (fun t ↦ ?_) 0 ?_ t
    · change _ = 2 • r (f (p t) - f x)
      rw [two_half, h2 _ (h4 t)]
    · change _ = r (f (p 0) - f x)
      rw [half_zero, p.source, sub_self, hr0]
  have h6 := h3 (x := f (p t) - f x) (by
    rw [dist_zero_right]
    exact (h t).trans_le (min_le_right _ _))
  rwa [hr0, dist_zero_right, ← h5] at h6

/-- The turn along a loop with small variation is zero. -/
theorem exists_turn_eq_zero : ∃ δ > 0, ∀ (Z : Type*) [TopologicalSpace Z] (x : Z)
    (f : C(Z, T)) (p : Path x x), (∀ t, ‖f (p t) - f x‖ < δ) → turn f p = 0 := by
  obtain ⟨ε, hε, h1⟩ := exists_torsion_bound
  obtain ⟨δ, hδ, h2⟩ := exists_half_lt hε
  exact ⟨δ, hδ, fun Z _ x f p h ↦ h1 _ (two_turn_loop f p) (h2 Z x x f p h 1)⟩

/-- A map without turns along loops has a half. -/
theorem exists_half [PathConnectedSpace Z] [LocallyPathConnectedSpace Z] (f : C(Z, T)) (x₀ : Z)
    (h : ∀ p : Path x₀ x₀, turn f p = 0) : ∃ s : C(Z, T), ∀ z, 2 • s z = f z := by
  obtain ⟨a, ha⟩ := exists_two (f x₀)
  let P (z : Z) : Path x₀ z := PathConnectedSpace.somePath x₀ z
  have h1 (z : Z) (p : Path x₀ z) : turn f p = turn f (P z) := by
    have := h (p.trans (P z).symm)
    rwa [turn_trans, turn_symm, ← sub_eq_add_neg, sub_eq_zero] at this
  refine ⟨⟨fun z ↦ a + turn f (P z), ?_⟩, fun z ↦ ?_⟩
  · rw [continuous_iff_continuousAt]
    intro z
    rw [Metric.continuousAt_iff']
    intro ε hε
    obtain ⟨δ, hδ, h2⟩ := exists_half_lt hε
    have h3 : {w | ‖f w - f z‖ < δ} ∈ 𝓝 z :=
      (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hδ)
    obtain ⟨V, ⟨hV, hVp⟩, hVs⟩ := (path_connected_basis z).mem_iff.1 h3
    filter_upwards [hV] with w hw
    obtain ⟨q, hq⟩ := hVp.joinedIn z (mem_of_mem_nhds hV) w hw
    rw [dist_add_left, ← h1 w ((P z).trans q), turn_trans, dist_eq_norm, add_sub_cancel_left]
    exact h2 Z z w f q (fun t ↦ hVs (hq t)) 1
  · change 2 • (a + turn f (P z)) = _
    rw [smul_add, ha, two_turn, add_sub_cancel]

end TopologyByExample.OpenProblems.Resolved.EvenCovers
