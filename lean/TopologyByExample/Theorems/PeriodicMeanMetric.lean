/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.Minimal
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Invariant mean pseudometrics

For a countable periodic abelian group acting minimally on a compact space,
take an ultrafilter limit of mean differences along an exhaustion by finite
subgroups. Countable approximation in mean and the Baire theorem ensure
continuity. Every commuting symmetry acts isometrically.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

open Filter
open scoped BigOperators

variable {X G H : Type*}

/-- Exhaust a countable periodic abelian group by right-invariant finite
samples, with invariance under each fixed element from some stage on. -/
theorem finite_samples [CommGroup H] [Countable H] (ht : ∀ h : H, IsOfFinOrder h) :
    ∃ F : ℕ → Finset H, (∀ n, (F n).Nonempty) ∧ ∀ a : H, ∀ᶠ n in atTop,
      ∀ v : H → ℝ, (𝔼 h ∈ F n, v (h * a)) = 𝔼 h ∈ F n, v h := by
  classical
  obtain ⟨f, hf⟩ := exists_surjective_nat H
  let T (n : ℕ) := (Finset.range n).image f
  let K (n : ℕ) := Subgroup.closure (T n : Set H)
  have hfin (n : ℕ) : Finite (K n) := by
    have : Group.FG (K n) := (Subgroup.fg_iff _).mpr ⟨_, rfl, (T n).finite_toSet⟩
    apply CommGroup.finite_of_fg_isMulTorsion
    intro g
    exact (Submonoid.isOfFinOrder_coe (H := (K n).toSubmonoid) (x := g)).mp (ht g.val)
  let F (n : ℕ) := (Set.toFinite (K n : Set H)).toFinset
  have hm (n : ℕ) (h : H) : h ∈ F n ↔ h ∈ K n := Set.Finite.mem_toFinset _
  refine ⟨F, fun n ↦ ⟨1, (hm _ _).mpr (Subgroup.one_mem _)⟩, fun a ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hf a
  filter_upwards [eventually_gt_atTop i] with n hn
  intro v
  have ha : f i ∈ K n := Subgroup.subset_closure (Finset.mem_image_of_mem _
    (Finset.mem_range.mpr hn))
  refine Finset.expect_equiv (Equiv.mulRight (f i)) (fun h ↦ ?_) fun _ _ ↦ rfl
  rw [hm, hm]
  exact ⟨fun hh ↦ (K n).mul_mem hh ha,
    fun hh ↦ by simpa using (K n).mul_mem hh ((K n).inv_mem ha)⟩

private theorem exists_mean_limit (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty)
    (u : H → X → ℝ) (hu : ∀ h x, u h x ∈ Icc (0 : ℝ) 1) :
    ∃ d : X → X → ℝ, ∀ x y, Tendsto
      (fun n ↦ 𝔼 h ∈ F n, dist (u h x) (u h y))
      (Ultrafilter.of (atTop : Filter ℕ)) (𝓝 (d x y)) := by
  let L := Ultrafilter.of (atTop : Filter ℕ)
  let v (x y : X) (n : ℕ) := 𝔼 h ∈ F n, dist (u h x) (u h y)
  have hm (x y : X) : ∀ᶠ n in L, v x y n ∈ Icc (0 : ℝ) 1 := by
    refine Eventually.of_forall fun n ↦ ⟨Finset.expect_nonneg (fun _ _ ↦ dist_nonneg),
      Finset.expect_le (hne n) fun h _ ↦ ?_⟩
    rw [Real.dist_eq, abs_le]
    obtain ⟨ha, hb⟩ := hu h x
    obtain ⟨hc, hd⟩ := hu h y
    constructor <;> linarith
  choose d _ hd using fun x y ↦
    isCompact_Icc.ultrafilter_le_nhds' (L.map (v x y)) (hm x y)
  exact ⟨d, hd⟩

variable [TopologicalSpace X]

private theorem small_mean_open [Nonempty X] [BaireSpace X] (F : ℕ → Finset H)
    (u : H → X → ℝ) (hu : ∀ h, Continuous (u h))
    (hm : ∀ ε : ℝ, 0 < ε → ∃ S : Set X, S.Countable ∧ ∀ x : X, ∃ c ∈ S,
      ∀ᶠ n in atTop, (𝔼 h ∈ F n, dist (u h x) (u h c)) ≤ ε)
    (d : X → X → ℝ) (hd : ∀ x y, Tendsto (fun n ↦ 𝔼 h ∈ F n, dist (u h x) (u h y))
      (Ultrafilter.of (atTop : Filter ℕ)) (𝓝 (d x y)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, ∀ y ∈ U, d x y < ε := by
  obtain ⟨S, hc, hs⟩ := hm (ε / 3) (by positivity)
  have : Countable S := hc.to_subtype
  let A (p : S × ℕ) := ⋂ n ≥ p.2, {x : X |
    (𝔼 h ∈ F n, dist (u h x) (u h p.1)) ≤ ε / 3}
  have ha (p) : IsClosed (A p) := by
    refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_le ?_ continuous_const
    simp only [Finset.expect_eq_sum_div_card]
    exact (continuous_finsetSum _ fun h _ ↦ (hu h).dist continuous_const).div_const _
  have hcov : ⋃ p, A p = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨c, hc', hh⟩ := hs x
    obtain ⟨N, hN⟩ := eventually_atTop.1 hh
    exact ⟨(⟨c, hc'⟩, N), mem_iInter₂.mpr hN⟩
  obtain ⟨p, hp⟩ := nonempty_interior_of_iUnion_of_closed ha hcov
  refine ⟨interior (A p), isOpen_interior, hp, fun x hx y hy ↦ ?_⟩
  refine lt_of_le_of_lt (le_of_tendsto (hd x y) (b := ε / 3 + ε / 3) ?_) (by linarith)
  apply Eventually.filter_mono (Ultrafilter.of_le _)
  filter_upwards [eventually_ge_atTop p.2] with n hn
  calc
    _ ≤ 𝔼 h ∈ F n, (dist (u h x) (u h p.1) + dist (u h y) (u h p.1)) :=
      Finset.expect_le_expect fun _ _ ↦ dist_triangle_right _ _ _
    _ ≤ _ := by
      rw [Finset.expect_add_distrib]
      exact add_le_add (mem_iInter₂.mp (interior_subset hx) n hn)
        (mem_iInter₂.mp (interior_subset hy) n hn)

variable [CommGroup G] [CommGroup H] [MulAction G X] [ContinuousConstSMul G X]

private theorem constant_of_mean_zero [CompactSpace X] (ρ : H →* G)
    (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x))
    (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty) (f : X → ℝ) (hf : Continuous f)
    (hz : ∀ x y : X, Tendsto
      (fun n ↦ 𝔼 h ∈ F n, dist (f (ρ h • x)) (f (ρ h • y)))
      (Ultrafilter.of (atTop : Filter ℕ)) (𝓝 0)) (x y : X) : f x = f y := by
  have hfix (a : H) : f x = f (ρ a • x) := by
    by_contra hne'
    let ε := dist (f x) (f (ρ a • x)) / 2
    have hpos : 0 < ε := half_pos (dist_pos.mpr hne')
    let V := {z : X | ε < dist (f z) (f (ρ a • z))}
    have hv : IsOpen V := isOpen_lt continuous_const
      (hf.dist (hf.comp (continuous_const_smul (ρ a))))
    have hx : x ∈ V := half_lt_self (dist_pos.mpr hne')
    let U (t : H) := (ρ t • ·) ⁻¹' V
    have hcov : univ ⊆ ⋃ t, U t := by
      intro z _
      obtain ⟨_, ⟨t, rfl⟩, ht⟩ := (hd z).exists_mem_open hv ⟨x, hx⟩
      exact mem_iUnion.mpr ⟨t, ht⟩
    obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U
      (fun _ ↦ hv.preimage (continuous_const_smul _)) hcov
    have hlim := tendsto_finsetSum T fun t _ ↦ hz (ρ t • x) (ρ a • ρ t • x)
    have hle : ε ≤ ∑ _t ∈ T, (0 : ℝ) := by
      apply ge_of_tendsto hlim
      refine Eventually.of_forall fun n ↦ ?_
      rw [← Finset.expect_sum_comm]
      refine Finset.le_expect (hne n) fun h _ ↦ ?_
      obtain ⟨t, ht, hmem⟩ := mem_iUnion₂.mp (hT (mem_univ (ρ h • x)))
      refine le_trans ?_ (Finset.single_le_sum (fun _ _ ↦ dist_nonneg) ht)
      change ε ≤ dist (f (ρ h • ρ t • x)) (f (ρ h • ρ a • ρ t • x))
      rw [smul_comm (ρ h) (ρ a), smul_comm (ρ h) (ρ t)]
      exact le_of_lt hmem
    exact hpos.not_ge (by simpa using hle)
  have hsub : range (fun h : H ↦ ρ h • x) ⊆ {z | f x = f z} := range_subset_iff.mpr hfix
  exact closure_minimal hsub (isClosed_eq continuous_const hf) (hd x y)
private theorem extend_invariance (ρ : H →* G)
    (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x))
    (d : X → X → ℝ) (hc : Continuous (Function.uncurry d))
    (hi : ∀ a x y, d (ρ a • x) (ρ a • y) = d x y)
    (g : G) (x y : X) : d (g • x) (g • y) = d x y := by
  have hsub : range (fun h : H ↦ ρ h • x) ⊆ {z | d (g • x) (g • z) = d x z} := by
    rintro _ ⟨a, rfl⟩
    change d (g • x) (g • ρ a • x) = d x (ρ a • x)
    rw [smul_comm g (ρ a)]
    have hs : range (fun h : H ↦ ρ h • x) ⊆ {z | d z (ρ a • z) = d x (ρ a • x)} := by
      rintro _ ⟨b, rfl⟩
      change d (ρ b • x) (ρ a • ρ b • x) = d x (ρ a • x)
      rw [smul_comm (ρ a) (ρ b), hi]
    exact closure_minimal hs (isClosed_eq
      (hc.comp (continuous_id.prodMk (continuous_const_smul _))) continuous_const) (hd x _)
  exact closure_minimal hsub (isClosed_eq
    (hc.comp (continuous_const.prodMk (continuous_const_smul g)))
    (hc.comp (continuous_const.prodMk continuous_id))) (hd x y)

private theorem continuous_of_small_translates (ρ : H →* G)
    (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x))
    (d : X → X → ℝ) (hcomm : ∀ x y, d x y = d y x)
    (htri : ∀ x y z, d x z ≤ d x y + d y z)
    (hi : ∀ a x y, d (ρ a • x) (ρ a • y) = d x y)
    (hs : ∀ ε : ℝ, 0 < ε → ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ x ∈ U, ∀ y ∈ U, d x y < ε) : Continuous (Function.uncurry d) := by
  have hnear (x : X) (ε : ℝ) (hε : 0 < ε) : ∀ᶠ y in 𝓝 x, d y x < ε := by
    obtain ⟨U, ho, hne, hu⟩ := hs ε hε
    obtain ⟨_, ⟨h, rfl⟩, hx⟩ := (hd x).exists_mem_open ho hne
    filter_upwards [(ho.preimage (continuous_const_smul (ρ h))).mem_nhds hx] with y hy
    exact (hi h y x) ▸ hu _ hy _ hx
  refine Metric.continuous_iff'.mpr fun p ε hε ↦ ?_
  filter_upwards [(continuous_fst.tendsto p).eventually (hnear p.1 _ (half_pos hε)),
    (continuous_snd.tendsto p).eventually (hnear p.2 _ (half_pos hε))] with q hx hy
  change dist (d q.1 q.2) (d p.1 p.2) < ε
  rw [Real.dist_eq, abs_lt]
  constructor
  · linarith [htri p.1 q.1 p.2, htri q.1 q.2 p.2, hcomm q.1 p.1]
  · linarith [htri q.1 p.1 q.2, htri p.1 p.2 q.2, hcomm q.2 p.2]

/-- Countable approximation of mean differences yields a continuous pseudometric
preserved by the whole group. It descends to the factor defined by the countable
subgroup and vanishes identically only if the initial function was constant. -/
theorem exists_mean_metric [CompactSpace X] [T2Space X] [Nonempty X]
    (ρ : H →* G) (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x))
    (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty)
    (hinv : ∀ a : H, ∀ᶠ n in atTop, ∀ v : H → ℝ,
      (𝔼 h ∈ F n, v (h * a)) = 𝔼 h ∈ F n, v h)
    (f : X → ℝ) (hf : Continuous f) (hf1 : ∀ x, f x ∈ Icc (0 : ℝ) 1)
    (hm : ∀ ε : ℝ, 0 < ε → ∃ S : Set X, S.Countable ∧ ∀ x : X, ∃ c ∈ S,
      ∀ᶠ n in atTop, (𝔼 h ∈ F n, dist (f (ρ h • x)) (f (ρ h • c))) ≤ ε) :
    ∃ d : X → X → ℝ, Continuous (Function.uncurry d) ∧
      (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
      (∀ x y z, d x z ≤ d x y + d y z) ∧ (∀ (g : G) x y, d (g • x) (g • y) = d x y) ∧
      (∀ x y, (∀ h, f (ρ h • x) = f (ρ h • y)) → d x y = 0) ∧
      ((∀ x y, d x y = 0) → ∀ x y, f x = f y) := by
  let u (h : H) (x : X) := f (ρ h • x)
  have hu (h : H) : Continuous (u h) := hf.comp (continuous_const_smul _)
  obtain ⟨d, hlim⟩ := exists_mean_limit F hne u (fun _ _ ↦ hf1 _)
  have hzero (x y : X) (he : ∀ h, f (ρ h • x) = f (ρ h • y)) : d x y = 0 := by
    apply tendsto_nhds_unique_of_eventuallyEq (hlim x y) tendsto_const_nhds
    exact Eventually.of_forall fun n ↦ Finset.expect_eq_zero fun h _ ↦
      dist_eq_zero.mpr (he h)
  have hcomm (x y : X) : d x y = d y x := by
    apply tendsto_nhds_unique_of_eventuallyEq (hlim x y) (hlim y x)
    exact Eventually.of_forall fun _ ↦ Finset.expect_congr rfl fun _ _ ↦ dist_comm _ _
  have htri (x y z : X) : d x z ≤ d x y + d y z := by
    apply le_of_tendsto_of_tendsto (hlim x z) ((hlim x y).add (hlim y z))
    refine Eventually.of_forall fun n ↦ ?_
    simp only [← Finset.expect_add_distrib]
    exact Finset.expect_le_expect fun _ _ ↦ dist_triangle _ _ _
  have hi (a : H) (x y : X) : d (ρ a • x) (ρ a • y) = d x y := by
    apply tendsto_nhds_unique_of_eventuallyEq (hlim _ _) (hlim x y)
    apply Eventually.filter_mono (Ultrafilter.of_le _)
    filter_upwards [hinv a] with n hn
    simpa only [u, map_mul, mul_smul] using hn (fun h ↦ dist (u h x) (u h y))
  have hc := continuous_of_small_translates ρ hd d hcomm htri hi
    (fun _ hε ↦ small_mean_open F u hu hm d hlim hε)
  refine ⟨d, hc, fun x ↦ hzero x x (fun _ ↦ rfl), hcomm, htri,
    extend_invariance ρ hd d hc hi, hzero, fun hz ↦ ?_⟩
  exact constant_of_mean_zero ρ hd F hne f hf (by simpa only [hz] using hlim)

end TopologyByExample.HomeoGroups.AbelianOrbit
