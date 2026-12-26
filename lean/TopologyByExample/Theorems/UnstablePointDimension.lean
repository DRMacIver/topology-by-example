/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointLocal
public import TopologyByExample.Theorems.CompatibleIndices
import Mathlib.Topology.Algebra.Algebra
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Instantaneous avoidance from compatible indices

To decide how small a later push has to be, test an earlier endpoint
against all possible choices of the preceding times. These choices
form a compact cube. The resulting increasing open covers allow a
compatible continuous choice of times when the source admits compatible
indices. This holds in particular for normal paracompact spaces with
Haver's property C and for domains of proper maps to such spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

variable {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] {a : X}

private def scale (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem scale_pos (n : ℕ) : 0 < scale n :=
  one_div_pos.mpr (by positivity)

private theorem scale_anti : Antitone scale := by
  intro i j hij
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij)

private def run (n : ℕ) (t : I) : I :=
  Set.projIcc 0 1 zero_le_one ((t : ℝ) / scale n)

private theorem continuous_run (n : ℕ) : Continuous (run n) :=
  continuous_projIcc.comp (continuous_subtypeVal.div_const _)

private theorem run_zero (n : ℕ) : run n 0 = 0 :=
  projIcc_eq_zero.mpr (by rw [Set.Icc.coe_zero, zero_div])

private theorem run_one {n : ℕ} {t : I} (ht : scale n ≤ t) : run n t = 1 :=
  projIcc_eq_one.mpr ((one_le_div (scale_pos n)).mpr ht)

private theorem continuous_limit {Z : Type*} [TopologicalSpace Z]
    {F : ℕ → Z → X} (hf : ∀ n, Continuous (F n))
    (hm : ∀ n z, F (n + 1) z = F n z ∨
      F n z ∈ ball a (scale n) ∧ F (n + 1) z ∈ ball a (scale n))
    {G : Z → X} (hg : ∀ z, ∀ᶠ n in atTop, F n z = G z) : Continuous G := by
  have hu : TendstoUniformly F G atTop := by
    apply Metric.tendstoUniformly_iff.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    refine eventually_atTop.mpr ⟨N, fun n hn z ↦ ?_⟩
    have hstep (k) (hk : n ≤ k) :
        F k z = F n z ∨ F n z ∈ ball a (ε / 2) ∧ F k z ∈ ball a (ε / 2) := by
      induction k, hk using Nat.le_induction with
      | base => exact Or.inl rfl
      | succ k hk ih =>
        rcases hm k z with he | ⟨hx, hy⟩
        · rwa [he]
        have hb : ball a (scale k) ⊆ ball a (ε / 2) :=
          ball_subset_ball ((scale_anti (hn.trans hk)).trans hN.le)
        refine Or.inr ⟨?_, hb hy⟩
        rcases ih with h | h
        · rw [← h]
          exact hb hx
        exact h.1
    obtain ⟨k, hk, he⟩ := ((eventually_ge_atTop n).and (hg z)).exists
    rw [← he]
    rcases hstep k hk with h | ⟨hx, hy⟩
    · rwa [h, dist_self]
    exact (dist_triangle_right _ _ a).trans_lt
      ((add_lt_add (mem_ball.mp hy) (mem_ball.mp hx)).trans_eq (add_halves ε))
  exact hu.continuous (Eventually.frequently (Eventually.of_forall hf))

private theorem compatible_times (hc : HasCompatibleIndices Y)
    (S : ℕ → Y × (ℕ → I) → X) (hs : ∀ i, Continuous (S i)) (hm : ∀ i p, S i p ≠ a) :
    ∃ u : ℕ → Y → I, (∀ i, Continuous (u i)) ∧ (∀ y m, ∃ i ≥ m, u i y = 1) ∧
      ∀ y i j, i < j → u i y ≠ 0 → u j y ≠ 0 →
        ∀ v, scale j < dist (S i (y, v)) a := by
  let E (i j : ℕ) := {q | scale j < dist (S i q) a}
  have ho (i j) : IsOpen (E i j) :=
    isOpen_lt continuous_const ((hs i).dist continuous_const)
  have hcov (i q) : ∃ j, q ∈ E i j := exists_nat_one_div_lt (dist_pos.mpr (hm i q))
  have hmono (i) : Monotone (E i) :=
    fun _ _ hj _ hy ↦ (scale_anti hj).trans_lt hy
  obtain ⟨u, hu, he, hcomp⟩ := hc.on_fibres isProperMap_fst_of_compactSpace ho hcov hmono
  exact ⟨u, hu, he, fun y i j hij hi hj v ↦ hcomp (y, v) i j hij hi hj⟩

/-- A map from a space admitting compatible indices can be
deformed instantly off a homotopically unstable point, keeping every value
outside a prescribed neighbourhood fixed. -/
theorem SmallPushes.instantOn_of_compatible_indices
    (h : SmallPushes a) (hc : HasCompatibleIndices Y)
    {f : Y → X} (hf : Continuous f)
    {U : Set X} (hu : U ∈ 𝓝 a) :
    ∃ G : Y × I → X, Continuous G ∧ (∀ y, G (y, 0) = f y) ∧
      (∀ y, f y ∉ U → ∀ t, G (y, t) = f y) ∧ ∀ y (t : I), 0 < (t : ℝ) → G (y, t) ≠ a := by
  choose H hH hz hs hm using fun n ↦ (smallPushes_iff_supported.mp h) _
    (inter_mem hu (ball_mem_nhds a (scale_pos n)))
  let R : ℕ → Y × (ℕ → I) → X :=
    Nat.rec (fun p ↦ f p.1) (fun i r p ↦ H i (r p, p.2 i))
  have hr (i) : Continuous (R i) := by
    induction i with
    | zero => exact hf.comp continuous_fst
    | succ i ih => exact (hH i).comp (ih.prodMk ((continuous_apply i).comp continuous_snd))
  let S (i : ℕ) (p : Y × (ℕ → I)) := H i (R i p, 1)
  obtain ⟨u, hcont, hcov, hcomp⟩ := compatible_times hc S
    (fun i ↦ (hH i).comp ((hr i).prodMk continuous_const)) (fun i _ ↦ hm i _ 1 rfl)
  let v (p : Y × I) (i : ℕ) := u i p.1 * run i p.2
  have hv : Continuous v := continuous_pi fun i ↦
    ((hcont i).comp continuous_fst).mul ((continuous_run i).comp continuous_snd)
  let F (n : ℕ) (p : Y × I) := R n (p.1, v p)
  have he (n p) : F (n + 1) p = H n (F n p, v p n) := rfl
  have hzero (n y) : F n (y, 0) = f y := by
    induction n with
    | zero => rfl
    | succ n ih => rw [he, show v (y, 0) n = 0 by simp only [v, run_zero, mul_zero], hz, ih]
  have hoff (n y) (hy : f y ∉ U) (t : I) : F n (y, t) = f y := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [he, ih]
      exact (hs n _ _).resolve_right fun h ↦ hy h.1.1
  have hlim (p : Y × I) : ∃ z, (∀ᶠ n in atTop, F n p = z) ∧ (0 < (p.2 : ℝ) → z ≠ a) := by
    rcases p with ⟨y, t⟩
    by_cases ht : t = 0
    · subst t
      exact ⟨_, Eventually.of_forall (fun n ↦ hzero n y), fun h ↦ (lt_irrefl _ h).elim⟩
    have hpos : 0 < (t : ℝ) := unitInterval.pos_iff_ne_zero.mpr ht
    obtain ⟨m, htime⟩ := exists_nat_one_div_lt hpos
    obtain ⟨i, hi, hui⟩ := hcov y m
    have hvi : v (y, t) i = 1 := by
      simp only [v, hui, run_one ((scale_anti hi).trans htime.le), one_mul]
    refine ⟨S i (y, v (y, t)), eventually_atTop.mpr ⟨i + 1, ?_⟩, fun _ ↦ hm i _ 1 rfl⟩
    intro j hj
    induction j, hj using Nat.le_induction with
    | base => rw [he, hvi]
    | succ j hj ih =>
      rw [he, ih]
      by_cases hjy : u j y = 0
      · simp only [v, hjy, zero_mul, hz]
      apply (hs j _ _).resolve_right
      intro hb
      have hdist := hcomp y i j hj (hui ▸ one_ne_zero) hjy (v (y, t))
      exact hdist.not_ge (mem_ball.mp hb.1.2).le
  choose G hG hsafe using hlim
  have hg (p : Y × I) (z : X) (he : ∀ n, F n p = z) : G p = z := by
    obtain ⟨n, hn⟩ := (hG p).exists
    exact hn.symm.trans (he n)
  refine ⟨G, continuous_limit (a := a)
    (fun i ↦ (hr i).comp (continuous_fst.prodMk hv)) ?_ hG,
    fun y ↦ hg _ _ (fun n ↦ hzero n y), fun y hy t ↦ hg _ _ (fun n ↦ hoff n y hy t),
    fun y t ↦ hsafe (y, t)⟩
  intro n p
  exact (hs n (F n p) (v p n)).imp_right fun h ↦ ⟨h.1.2, h.2.2⟩

/-- Compatible indices on a neighbourhood suffice for the instantaneous
deformation criterion. -/
theorem smallPushes_iff_instantPush_of_compatible_indices {K : Set X} (hk : K ∈ 𝓝 a)
    (hc : HasCompatibleIndices K) : SmallPushes a ↔ InstantPush a := by
  refine ⟨fun h ↦ ?_, InstantPush.smallPushes⟩
  obtain ⟨G, hg, hz, -, hm⟩ :=
    ((smallPushes_iff_subtype hk).mp h).instantOn_of_compatible_indices
      hc continuous_id Filter.univ_mem
  exact (instantPush_iff_subtype hk).mpr ⟨G, hg, hz, hm⟩

variable {Z : Type*} [TopologicalSpace Z] [ParacompactSpace Z] [NormalSpace Z]

/-- A map from a space admitting a proper map to a normal paracompact
space with Haver's property C can be deformed instantly off a homotopically
unstable point, keeping every value outside a prescribed neighbourhood fixed. -/
theorem SmallPushes.instantOn_of_proper_propertyC
    (h : SmallPushes a) (hc : HasPropertyC Z) {p : Y → Z} (hp : IsProperMap p)
    {f : Y → X} (hf : Continuous f)
    {U : Set X} (hu : U ∈ 𝓝 a) :
    ∃ G : Y × I → X, Continuous G ∧ (∀ y, G (y, 0) = f y) ∧
      (∀ y, f y ∉ U → ∀ t, G (y, t) = f y) ∧ ∀ y (t : I), 0 < (t : ℝ) → G (y, t) ≠ a :=
  h.instantOn_of_compatible_indices (hc.hasCompatibleIndices.of_proper hp) hf hu

/-- A neighbourhood admitting a proper map to a space with property C
suffices for the instantaneous deformation criterion. -/
theorem smallPushes_iff_instantPush_of_proper_propertyC {K : Set X} (hk : K ∈ 𝓝 a)
    (hc : HasPropertyC Z) {p : K → Z} (hp : IsProperMap p) : SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_compatible_indices hk (hc.hasCompatibleIndices.of_proper hp)

/-- The criterion holds, in particular, on a neighbourhood with Haver's property C. -/
theorem smallPushes_iff_instantPush_of_propertyC {K : Set X} (hk : K ∈ 𝓝 a)
    (hc : HasPropertyC K) : SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_proper_propertyC hk hc isProperMap_id

end TopologyByExample.UnstablePoint
