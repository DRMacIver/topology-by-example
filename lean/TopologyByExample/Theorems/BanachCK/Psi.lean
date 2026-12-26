/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.BanachCK.Martin
public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Approximation on spaces of almost disjoint families

Each function vanishing at infinity on a Ψ-space is approximated, away
from finitely many isolated points, by the sum of its values at finitely
many branches times the corresponding clopen indicators. The converse
criterion permits finitely many isolated exceptions at each tolerance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

variable {A : Set (Set ℕ)}

/-- A compact set is covered by finitely many basic branch neighbourhoods
and finitely many isolated points. -/
theorem compact_cover {K : Set (PsiSpace A)} (hk : IsCompact K) :
    ∃ F : Finset A, (∀ a : A, point a ∈ K → a ∈ F) ∧
      ∀ᶠ n in atTop, nat n ∈ K → ∃ a ∈ F, n ∈ a.val := by
  classical
  let U : PsiSpace A → Set (PsiSpace A)
    | nat n => {nat n}
    | point a => basic a ∅
  have ho (x : PsiSpace A) : IsOpen (U x) := by
    cases x with
    | nat n => exact isOpen_singleton_nat n
    | point a => exact isOpen_basic a ∅
  have hx (x : PsiSpace A) : x ∈ U x := by
    cases x with
    | nat n => exact rfl
    | point a => exact mem_basic a ∅
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  have hp : Function.Injective (point : A → PsiSpace A) := fun _ _ h ↦ point.inj h
  have hn : Function.Injective (nat : ℕ → PsiSpace A) := fun _ _ h ↦ nat.inj h
  let F := s.finite_toSet.preimage hp.injOn
  refine ⟨F.toFinset, ?_, ?_⟩
  · intro a ha
    obtain ⟨x, hxs, hx⟩ := mem_iUnion₂.mp (hs ha)
    cases x with
    | nat n => cases (show point a = nat n from hx)
    | point b =>
      obtain rfl := inr_mem_basic_iff.mp hx
      exact F.mem_toFinset.mpr hxs
  rw [← Nat.cofinite_eq_atTop]
  refine (s.finite_toSet.preimage hn.injOn).eventually_cofinite_notMem.mono ?_
  intro n hn hk
  obtain ⟨x, hxs, hx⟩ := mem_iUnion₂.mp (hs hk)
  cases x with
  | nat m =>
    obtain rfl := nat.inj (show nat n = nat m from hx)
    exact (hn hxs).elim
  | point a => exact ⟨a, F.mem_toFinset.mpr hxs, (inl_mem_basic_iff.mp hx).1⟩

/-- Continuity at a branch controls all sufficiently late members. -/
theorem eventually_close (f : C₀(PsiSpace A, ℝ)) (a : A) {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ n in atTop, n ∈ a.val → |f (nat n) - f (point a)| < ε := by
  have ho : IsOpen (f ⁻¹' Metric.ball (f (point a)) ε) :=
    Metric.isOpen_ball.preimage (map_continuous f)
  have h := isOpen_iff.mp ho a (Metric.mem_ball_self he)
  rw [← Nat.cofinite_eq_atTop]
  refine h.eventually_cofinite_notMem.mono fun n hn ha ↦ ?_
  rw [← Real.dist_eq]
  exact not_not.mp fun ht ↦ hn ⟨ha, ht⟩

/-- Approximate the tail on the naturals by finite linear combinations
of branch indicators. -/
theorem exists_tail_approximation (hd : A.Pairwise fun a b ↦ (a ∩ b).Finite)
    (f : C₀(PsiSpace A, ℝ)) {ε : ℝ} (he : 0 < ε) :
    ∃ F : Finset A, (∀ a ∉ F, |f (point a)| < ε) ∧ ∀ᶠ n in atTop,
      |f (nat n) - ∑ a ∈ F, a.val.indicator (fun _ ↦ f (point a)) n| < ε := by
  classical
  obtain ⟨K, hk, hsmall⟩ := mem_cocompact.mp
    ((zero_at_infty f) (Metric.ball_mem_nhds (0 : ℝ) he))
  have small (x : PsiSpace A) (hx : x ∉ K) : |f x| < ε := by
    simpa only [Metric.mem_ball, Real.dist_eq, sub_zero] using
      (show f x ∈ Metric.ball 0 ε from hsmall hx)
  obtain ⟨F, hF, ht⟩ := compact_cover hk
  refine ⟨F, fun a ha ↦ small _ fun h ↦ ha (hF a h), ?_⟩
  have hp : Pairwise fun a b : A ↦ (a.val ∩ b.val).Finite :=
    fun a b h ↦ hd a.property b.property (mt Subtype.ext h)
  have hc : ∀ᶠ n in atTop, ∀ a ∈ F, n ∈ a.val → |f (nat n) - f (point a)| < ε :=
    (eventually_all_finset F).mpr fun a _ ↦ eventually_close f a he
  filter_upwards [SetTheory.eventually_disjoint_tails hp F, hc, ht] with n hn close cover
  by_cases h : ∃ a ∈ F, n ∈ a.val
  · obtain ⟨a, ha, hna⟩ := h
    rw [Finset.sum_eq_single_of_mem a ha, indicator_of_mem hna]
    · exact close a ha hna
    intro b hb hba
    exact indicator_of_notMem (fun hnb ↦ hba (hn b hb a ha hnb hna)) _
  rw [Finset.sum_eq_zero, sub_zero]
  · exact small _ (mt cover h)
  exact fun a ha ↦ indicator_of_notMem (fun hna ↦ h ⟨a, ha, hna⟩) _

/-- Uniform approximation on all branch points and eventually on the naturals
suffices for continuity and vanishing at infinity. -/
theorem continuous_zero_of_approx {f : PsiSpace A → ℝ}
    (h : ∀ ε : ℝ, 0 < ε → ∃ g : C₀(PsiSpace A, ℝ),
      (∀ a : A, |f (point a) - g (point a)| < ε) ∧
      ∀ᶠ n in atTop, |f (nat n) - g (nat n)| < ε) :
    Continuous f ∧ Tendsto f (cocompact _) (𝓝 0) := by
  constructor
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun a ha ↦ ?_
    obtain ⟨ε, he, hb⟩ := Metric.isOpen_iff.mp hu _ (show f (point a) ∈ U from ha)
    obtain ⟨g, hg, hn⟩ := h (ε / 3) (by positivity)
    rw [← compl_compl (a.val \ _), ← mem_cofinite, Nat.cofinite_eq_atTop]
    filter_upwards [hn, eventually_close g a (show 0 < ε / 3 by positivity)] with n h₁ h₂
    rintro ⟨hna, hnU⟩
    apply hnU
    apply hb
    rw [Metric.mem_ball]
    have h₃ := hg a
    rw [← Real.dist_eq] at h₁ h₃
    have h₄ := h₂ hna
    rw [← Real.dist_eq] at h₄
    exact (dist_triangle4 (f (nat n)) (g (nat n)) (g (point a)) (f (point a))).trans_lt
      (by rw [dist_comm (g (point a))]; linarith)
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨g, hg, hn⟩ := h (ε / 2) (half_pos he)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hn
  have hf : ∀ᶠ x in cocompact (PsiSpace A), x ∉ nat '' Iio N :=
    cocompact_le_cofinite ((finite_Iio N).image nat).eventually_cofinite_notMem
  filter_upwards [hf, Metric.tendsto_nhds.mp (zero_at_infty g) _ (half_pos he)] with x hx hsmall
  have hclose : dist (f x) (g x) < ε / 2 := by
    rw [Real.dist_eq]
    cases x with
    | nat n => exact hN n (le_of_not_gt fun h ↦ hx ⟨n, h, rfl⟩)
    | point a => exact hg a
  exact (dist_triangle _ _ _).trans_lt (by simpa only [add_halves] using add_lt_add hclose hsmall)

end TopologyByExample.PsiSpace
