/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Circle
import Mathlib.Tactic

/-!
# Plane embeddings of circle-like spaces

Let `π 0, π 1, …` be continuous maps of a compact space `P` to the circle which separate the points
of `P`, such that `π n x = π (n + 1) x * exp (p n (π (n + 1) x))` for real functions `p n` on the
circle. Then `P` embeds in the plane. We choose injective continuous maps `F n` of the cylinder
`Circle × ℝ` to the plane such that the maps `x ↦ F n (π n x, 0)` converge quickly: `F (n + 1)` is
`F n` after the injective map `(z, y) ↦ (z * exp (p n z + y), ε * (p n z + y))` for a small `ε`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TowerPlane

variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

/-- A continuous injection of the cylinder in the plane, together with a positive number. -/
structure Stage where
  /-- The map of the cylinder. -/
  map : C(Circle × ℝ, ℂ)
  /-- The number. -/
  size : ℝ
  inj : Injective map
  pos : 0 < size

/-- The map of the space given by the zero section of the cylinder. -/
def curve (π : ℕ → C(P, Circle)) (n : ℕ) (s : Stage) : C(P, ℂ) :=
  ⟨fun x ↦ s.map (π n x, 0), by fun_prop⟩

/-- The number is small in comparison with the distances of certain points. -/
def Fine (π : ℕ → C(P, Circle)) (n : ℕ) (s : Stage) : Prop :=
  ∀ x y, 1 / ((n.unpair.2 : ℝ) + 1) ≤ dist (π n.unpair.1 x) (π n.unpair.1 y) →
    4 * s.size < dist (curve π n s x) (curve π n s y)

theorem exists_first (F : C(Circle × ℝ, ℂ)) (hF : Injective F) {π : ℕ → C(P, Circle)}
    (hsep : ∀ n, ∀ m ≤ n, ∀ x y, π n x = π n y → π m x = π m y) (n : ℕ) {b : ℝ} (hb : 0 < b) :
    ∃ s : Stage, s.map = F ∧ s.size ≤ b ∧ Fine π n s := by
  let f : P × P → ℝ := fun q ↦ dist (F (π n q.1, 0)) (F (π n q.2, 0))
  have hf : Continuous f := by fun_prop
  let K : Set (P × P) := {q | 1 / ((n.unpair.2 : ℝ) + 1) ≤
    dist (π n.unpair.1 q.1) (π n.unpair.1 q.2)}
  have hK : IsCompact K := (isClosed_le (by fun_prop) (by fun_prop)).isCompact
  obtain ⟨a, ha, h1⟩ := hK.exists_forall_le' hf.continuousOn (a := 0) fun q hq ↦ by
    refine dist_pos.2 fun h ↦ ?_
    have h2 := hsep n _ (Nat.unpair_left_le n) _ _ (congrArg Prod.fst (hF h))
    have h3 : 1 / ((n.unpair.2 : ℝ) + 1) ≤ dist (π n.unpair.1 q.1) (π n.unpair.1 q.2) := hq
    rw [h2, dist_self] at h3
    exact absurd h3 (not_le.2 (by positivity))
  refine ⟨⟨F, min b (a / 8), hF, lt_min hb (by positivity)⟩, rfl, min_le_left _ _,
    fun x y hxy ↦ ?_⟩
  refine lt_of_lt_of_le ?_ (h1 (x, y) hxy)
  have h4 : min b (a / 8) ≤ a / 8 := min_le_right _ _
  change 4 * min b (a / 8) < a
  linarith

theorem exists_next {π : ℕ → C(P, Circle)} {p : ℕ → C(Circle, ℝ)}
    (hπ : ∀ n x, π n x = π (n + 1) x * Circle.exp (p n (π (n + 1) x)))
    (hsep : ∀ n, ∀ m ≤ n, ∀ x y, π n x = π n y → π m x = π m y) (n : ℕ) (s : Stage) :
    ∃ t : Stage, Fine π (n + 1) t ∧ t.size ≤ s.size / 2 ∧
      dist (curve π n s) (curve π (n + 1) t) ≤ s.size / 2 := by
  obtain ⟨F, c, hF, hc⟩ := s
  let g : ℝ × P → ℝ := fun q ↦ dist (F (π n q.2, 0)) (F (π n q.2, q.1 * p n (π (n + 1) q.2)))
  have hg : Continuous g := by fun_prop
  have h1 : ∀ᶠ ε : ℝ in 𝓝 0, ∀ x ∈ (univ : Set P), g (ε, x) < c / 2 :=
    isCompact_univ.eventually_forall_of_forall_eventually fun x _ ↦
      hg.continuousAt.eventually_lt_const (by simp [g, hc])
  obtain ⟨ε, hε, hε0⟩ := ((h1.filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0))).exists
  change 0 < ε at hε0
  let F' : C(Circle × ℝ, ℂ) :=
    ⟨fun q ↦ F (q.1 * Circle.exp (p n q.1 + q.2), ε * (p n q.1 + q.2)), by fun_prop⟩
  have hF' : Injective F' := by
    rintro ⟨z, y⟩ ⟨z', y'⟩ h
    have h2 := hF h
    have h3 := congrArg Prod.fst h2
    have h4 := mul_left_cancel₀ hε0.ne' (congrArg Prod.snd h2)
    change z * Circle.exp (p n z + y) = z' * Circle.exp (p n z' + y') at h3
    change p n z + y = p n z' + y' at h4
    rw [h4] at h3
    obtain rfl := mul_right_cancel h3
    rw [add_left_cancel h4]
  obtain ⟨t, ht, ht1, ht2⟩ := exists_first F' hF' hsep (n + 1) (half_pos hc)
  refine ⟨t, ht2, ht1, (ContinuousMap.dist_le (half_pos hc).le).2 fun x ↦ ?_⟩
  have h5 : curve π (n + 1) t x = F (π n x, ε * p n (π (n + 1) x)) := by
    change t.map (π (n + 1) x, 0) = _
    rw [ht, hπ n x]
    change F (π (n + 1) x * Circle.exp (p n (π (n + 1) x) + 0), ε * (p n (π (n + 1) x) + 0)) = _
    rw [add_zero]
  rw [h5]
  exact (hε x (mem_univ x)).le

/-- The limit of a tower of circles with bonding maps of degree one embeds in the plane. -/
public theorem exists_embedding {π : ℕ → C(P, Circle)} {p : ℕ → C(Circle, ℝ)}
    (hπ : ∀ n x, π n x = π (n + 1) x * Circle.exp (p n (π (n + 1) x)))
    (hinj : ∀ x y, (∀ n, π n x = π n y) → x = y) : ∃ e : P → ℂ, IsEmbedding e := by
  have hsep : ∀ n, ∀ m ≤ n, ∀ x y, π n x = π n y → π m x = π m y := fun n m hmn x y ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact id
    | succ n _ ih => exact fun h ↦ ih (by rw [hπ, hπ n y, h])
  let F₀ : C(Circle × ℝ, ℂ) := ⟨fun q ↦ (q.1 : ℂ) * (Real.exp q.2 : ℝ), by fun_prop⟩
  have hF₀ : Injective F₀ := by
    rintro ⟨z, y⟩ ⟨z', y'⟩ h
    change (z : ℂ) * (Real.exp y : ℝ) = z' * (Real.exp y' : ℝ) at h
    have h1 := congrArg norm h
    rw [norm_mul, norm_mul, Circle.norm_coe, Circle.norm_coe, one_mul, one_mul,
      Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos y).le,
      Real.norm_of_nonneg (Real.exp_pos y').le] at h1
    obtain rfl := Real.exp_injective h1
    have h2 : ((Real.exp y : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (Real.exp_pos y).ne'
    rw [Circle.ext (mul_right_cancel₀ h2 h)]
  obtain ⟨s₀, -, -, hs₀⟩ := exists_first F₀ hF₀ hsep 0 one_pos
  choose N hN1 hN2 hN3 using fun n s ↦ exists_next (π := π) hπ hsep n s
  let S : ℕ → Stage := fun n ↦ Nat.rec s₀ (fun n s ↦ N n s) n
  have hS : ∀ n, S (n + 1) = N n (S n) := fun n ↦ rfl
  have hfine : ∀ n, Fine π n (S n) := fun n ↦ by
    cases n with
    | zero => exact hs₀
    | succ n => exact hN1 n (S n)
  let E : ℕ → C(P, ℂ) := fun n ↦ curve π n (S n)
  have hc : ∀ n k, (S (n + k)).size ≤ (S n).size / 2 ^ k := fun n k ↦ by
    induction k with
    | zero => simp
    | succ k ih =>
      have h1 : (S (n + k + 1)).size ≤ (S (n + k)).size / 2 := hN2 _ _
      rw [pow_succ, ← div_div, ← add_assoc]
      linarith
  have hE : ∀ n k, dist (E (n + k)) (E (n + k + 1)) ≤ (S n).size / 2 / 2 ^ k := fun n k ↦ by
    refine (hN3 (n + k) (S (n + k))).trans ?_
    rw [div_right_comm]
    linarith [hc n k]
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (C := (S 0).size)
    (f := E) fun k ↦ by simpa using hE 0 k)
  have hEe : ∀ n, dist (E n) e ≤ (S n).size := fun n ↦
    dist_le_of_le_geometric_two_of_tendsto₀ (f := fun k ↦ E (n + k)) (hE n)
      (he.comp (tendsto_add_atTop_nat n |>.congr fun k ↦ add_comm k n))
  refine ⟨e, e.continuous.isClosedEmbedding (fun x y hxy ↦ ?_) |>.isEmbedding⟩
  by_contra hne
  obtain ⟨m, hm⟩ : ∃ m, π m x ≠ π m y := by
    by_contra! h
    exact hne (hinj x y h)
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.2 hm)
  have h1 := hfine (Nat.pair m k) x y (by rw [Nat.unpair_pair]; exact hk.le)
  have h2 := (E (Nat.pair m k)).dist_apply_le_dist (g := e) x
  have h3 := (E (Nat.pair m k)).dist_apply_le_dist (g := e) y
  have h4 := hEe (Nat.pair m k)
  have h5 := dist_triangle4 (E (Nat.pair m k) x) (e x) (e y) (E (Nat.pair m k) y)
  rw [hxy, dist_self, dist_comm (e y)] at h5
  rw [hxy] at h2
  have h6 := (S (Nat.pair m k)).pos
  have h7 : dist (E (Nat.pair m k) x) (E (Nat.pair m k) y) =
    dist (curve π (Nat.pair m k) (S (Nat.pair m k)) x)
      (curve π (Nat.pair m k) (S (Nat.pair m k)) y) := rfl
  linarith

end TopologyByExample.OpenProblems.Resolved.TowerPlane
