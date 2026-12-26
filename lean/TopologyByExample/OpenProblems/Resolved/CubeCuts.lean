/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleRoots
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Sets which cut a product are connected if they are minimal

Let `Y` be a connected compact metric space. If the union of two disjoint closed sets cuts the
product `Y × [0, 1]`, then one of the two sets cuts it. For the proof we write a function which is
zero below and one above the union as a sum of two functions, one for each of the two sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CircleRoots

variable {Y : Type*} [TopologicalSpace Y]

/-- A function whose values outside `M` are multiples of `2π` and which is constant and not zero on
the top gives a separation outside `M`. -/
theorem exists_split {M : Set (Y × unitInterval)} {G : Y × unitInterval → ℝ} (hG : Continuous G)
    {c : ℝ} (h0 : ∀ y, G (y, 0) = 0) (h1 : ∀ y, G (y, 1) = c) (hc : c ≠ 0)
    (hc1 : Circle.exp c = 1) (hM : ∀ p ∉ M, Circle.exp (G p) = 1) :
    ∃ A B : Set (Y × unitInterval), IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ A ∪ B ∪ M = univ ∧
      (∀ y, (y, 0) ∈ A) ∧ ∀ y, (y, 1) ∈ B := by
  have hpi := Real.pi_pos
  have key : ∀ x : ℝ, Circle.exp x = 1 → ∃ n : ℤ, x = n * (2 * Real.pi) := fun x hx ↦ by
    obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 (hx.trans Circle.exp_zero.symm)
    exact ⟨n, by linarith⟩
  have hne : ∀ x : ℝ, Circle.exp x = 1 → |x| ≠ Real.pi := fun x hx h ↦ by
    obtain ⟨n, rfl⟩ := key x hx
    rw [abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)] at h
    have h2 : |(n : ℝ)| * 2 = 1 := by
      have : (|(n : ℝ)| * 2 - 1) * Real.pi = 0 := by linarith
      linarith [(mul_eq_zero.1 this).resolve_right hpi.ne']
    have h3 : |n| * 2 = 1 := by exact_mod_cast h2
    omega
  have hcπ : Real.pi < |c| := by
    obtain ⟨n, rfl⟩ := key c hc1
    have hn : n ≠ 0 := by
      rintro rfl
      simp at hc
    have h2 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn
    rw [abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
    nlinarith
  refine ⟨{p | |G p| < Real.pi}, {p | Real.pi < |G p|}, isOpen_lt hG.abs continuous_const,
    isOpen_lt continuous_const hG.abs, disjoint_left.2 fun p h2 h3 ↦ lt_asymm (a := |G p|) h2 h3,
    eq_univ_of_forall fun p ↦ ?_, fun y ↦ ?_, fun y ↦ ?_⟩
  · by_cases hp : p ∈ M
    · exact Or.inr hp
    · exact Or.inl (lt_or_gt_of_ne (hne _ (hM p hp)))
  · change |G (y, 0)| < Real.pi
    rwa [h0, abs_zero]
  · change Real.pi < |G (y, 1)|
    rwa [h1]

/-- The exponential of a function on an open set, extended by one. -/
theorem exists_partial_exp {M M' : Set (Y × unitInterval)} (hM : IsOpen M) (hM' : IsOpen M')
    (hd : Disjoint M M') {Φ : Y × unitInterval → ℝ} (hΦ : Continuous Φ)
    (h : ∀ p ∉ M ∪ M', Circle.exp (Φ p) = 1) (h0 : ∀ y, Φ (y, 0) = 0) :
    ∃ G : Y × unitInterval → ℝ, Continuous G ∧ (∀ y, G (y, 0) = 0) ∧
      (∀ p ∈ M, Circle.exp (G p) = Circle.exp (Φ p)) ∧ ∀ p ∉ M, Circle.exp (G p) = 1 := by
  classical
  let F : Y × unitInterval → Circle := fun p ↦ if p ∈ M then Circle.exp (Φ p) else 1
  have hF : Continuous F := by
    refine Continuous.if (fun p hp ↦ h p ?_) (by fun_prop) continuous_const
    have h1 : p ∈ frontier M := hp
    rintro (h2 | h2)
    · rw [hM.frontier_eq] at h1
      exact h1.2 h2
    · exact disjoint_left.1 (hd.closure_left hM') h1.1 h2
  have h1 : ∀ p ∈ M, F p = Circle.exp (Φ p) := fun p hp ↦ by simp [F, hp]
  have h2 : ∀ p ∉ M, F p = 1 := fun p hp ↦ by simp [F, hp]
  have h3 : ∀ y, F (y, 0) = 1 := fun y ↦ by
    by_cases hy : (y, (0 : unitInterval)) ∈ M
    · rw [h1 _ hy, h0, Circle.exp_zero]
    · exact h2 _ hy
  obtain ⟨G, hG, hG0, hGF⟩ := exists_log_prod hF
  have h4 : ∀ p, Circle.exp (G p) = F p := fun p ↦ by
    rw [hGF p.1 p.2, h3, one_mul]
  exact ⟨G, hG, hG0, fun p hp ↦ by rw [h4, h1 p hp], fun p hp ↦ by rw [h4, h2 p hp]⟩

/-- If the union of two disjoint closed sets cuts the product, then so does one of them. -/
theorem Cuts.of_union [NormalSpace (Y × unitInterval)] [ConnectedSpace Y]
    {L₁ L₂ : Set (Y × unitInterval)} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) (hd : Disjoint L₁ L₂)
    (h : Cuts (L₁ ∪ L₂)) : Cuts L₁ ∨ Cuts L₂ := by
  by_contra! hcon
  obtain ⟨hn₁, hn₂⟩ := hcon
  unfold Cuts at hn₁ hn₂
  push Not at hn₁ hn₂
  obtain ⟨O₁, hO₁, hLO₁, hn₁⟩ := hn₁
  obtain ⟨O₂, hO₂, hLO₂, hn₂⟩ := hn₂
  obtain ⟨N₁, N₂, hN₁, hN₂, hLN₁, hLN₂, hN⟩ := normal_separation h₁ h₂ hd
  have hM₁ : IsOpen (N₁ ∩ O₁) := hN₁.inter hO₁
  have hM₂ : IsOpen (N₂ ∩ O₂) := hN₂.inter hO₂
  have hM : Disjoint (N₁ ∩ O₁) (N₂ ∩ O₂) := hN.mono inter_subset_left inter_subset_left
  obtain ⟨A, B, hA, hB, hAB, hcov, h0, h1⟩ := h _ (hM₁.union hM₂)
    (union_subset_union (subset_inter hLN₁ hLO₁) (subset_inter hLN₂ hLO₂))
  set M := N₁ ∩ O₁ ∪ N₂ ∩ O₂ with hMdef
  have hMo : IsOpen M := hM₁.union hM₂
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed
    (s := (B ∪ M)ᶜ ∪ {p | p.2 = 0}) (t := (A ∪ M)ᶜ ∪ {p | p.2 = 1})
    ((hB.union hMo).isClosed_compl.union (isClosed_eq continuous_snd continuous_const))
    ((hA.union hMo).isClosed_compl.union (isClosed_eq continuous_snd continuous_const)) (by
      refine disjoint_left.2 ?_
      rintro ⟨y, s⟩ (h2 | h2) (h3 | h3)
      · rcases hcov.ge (mem_univ (y, s)) with (h4 | h4) | h4
        exacts [h3 (Or.inl h4), h2 (Or.inl h4), h2 (Or.inr h4)]
      · obtain rfl : s = 1 := h3
        exact h2 (Or.inl (h1 y))
      · obtain rfl : s = 0 := h2
        exact h3 (Or.inl (h0 y))
      · exact zero_ne_one ((show s = 0 from h2).symm.trans h3))
  let Φ : Y × unitInterval → ℝ := fun p ↦ 2 * Real.pi * φ p
  have hΦ : Continuous Φ := by fun_prop
  have hΦ0 : ∀ y, Φ (y, 0) = 0 := fun y ↦ by
    simp only [Φ, hφ0 (Or.inr rfl : (y, (0 : unitInterval)) ∈ _), Pi.zero_apply, mul_zero]
  have hΦ1 : ∀ y, Φ (y, 1) = 2 * Real.pi := fun y ↦ by
    simp only [Φ, hφ1 (Or.inr rfl : (y, (1 : unitInterval)) ∈ _), Pi.one_apply, mul_one]
  have hΦM : ∀ p ∉ M, Circle.exp (Φ p) = 1 := fun p hp ↦ by
    by_cases hpA : p ∈ A
    · have h2 : φ p = 0 := hφ0 (Or.inl fun h3 ↦ h3.elim (disjoint_left.1 hAB hpA) hp)
      simp only [Φ, h2, mul_zero, Circle.exp_zero]
    · have h2 : φ p = 1 := hφ1 (Or.inl fun h3 ↦ h3.elim hpA hp)
      simp only [Φ, h2, mul_one, Circle.exp_two_pi]
  obtain ⟨G₁, hG₁, hG₁0, hG₁M, hG₁n⟩ := exists_partial_exp hM₁ hM₂ hM hΦ hΦM hΦ0
  obtain ⟨G₂, hG₂, hG₂0, hG₂M, hG₂n⟩ := exists_partial_exp hM₂ hM₁ hM.symm hΦ
    (by rwa [union_comm]) hΦ0
  have hsum : ∀ p, Circle.exp (G₁ p + G₂ p) = Circle.exp (Φ p) := fun p ↦ by
    rw [Circle.exp_add]
    by_cases hp1 : p ∈ N₁ ∩ O₁
    · rw [hG₁M p hp1, hG₂n p (disjoint_left.1 hM hp1), mul_one]
    · rw [hG₁n p hp1, one_mul]
      by_cases hp2 : p ∈ N₂ ∩ O₂
      · exact hG₂M p hp2
      · rw [hG₂n p hp2, hΦM p fun h ↦ h.elim hp1 hp2]
  obtain ⟨y₀⟩ : Nonempty Y := inferInstance
  have htop : G₁ (y₀, 1) + G₂ (y₀, 1) = 2 * Real.pi := by
    have h2 := CircleMaps.sub_eq_sub (φ := fun p ↦ G₁ p + G₂ p) (ψ := Φ) isPreconnected_univ
      (hG₁.add hG₂).continuousOn hΦ.continuousOn (fun p _ ↦ hsum p) (mem_univ (y₀, 1))
      (mem_univ (y₀, 0))
    simp only [hG₁0, hG₂0, hΦ0, hΦ1] at h2
    linarith
  have hconst : ∀ {G : Y × unitInterval → ℝ}, Continuous G →
      (∀ y, Circle.exp (G (y, 1)) = 1) → ∀ y, G (y, 1) = G (y₀, 1) := fun {G} hG h2 y ↦ by
    have h3 := CircleMaps.sub_eq_sub (φ := fun y ↦ G (y, 1)) (ψ := fun _ ↦ 0) isPreconnected_univ
      (by fun_prop) continuousOn_const (fun y _ ↦ by rw [h2, Circle.exp_zero]) (mem_univ y)
      (mem_univ y₀)
    simpa using h3
  have hexp : ∀ {G : Y × unitInterval → ℝ} {N : Set (Y × unitInterval)},
      (∀ p ∈ N, Circle.exp (G p) = Circle.exp (Φ p)) → (∀ p ∉ N, Circle.exp (G p) = 1) →
      ∀ y, Circle.exp (G (y, 1)) = 1 := fun {G N} h2 h3 y ↦ by
    by_cases hy : (y, (1 : unitInterval)) ∈ N
    · rw [h2 _ hy, hΦ1, Circle.exp_two_pi]
    · exact h3 _ hy
  have he₁ := hexp hG₁M hG₁n
  have he₂ := hexp hG₂M hG₂n
  by_cases hz : G₁ (y₀, 1) = 0
  · have hz2 : G₂ (y₀, 1) ≠ 0 := by
      rw [hz, zero_add] at htop
      rw [htop]
      positivity
    obtain ⟨A', B', hA', hB', hAB', hc', h0', h1'⟩ := exists_split hG₂ hG₂0 (hconst hG₂ he₂) hz2
      (he₂ y₀) hG₂n
    obtain ⟨y, hy⟩ := hn₂ A' B' hA' hB' hAB' (eq_univ_of_subset
      (union_subset_union_right _ inter_subset_right) hc') h0'
    exact hy (h1' y)
  · obtain ⟨A', B', hA', hB', hAB', hc', h0', h1'⟩ := exists_split hG₁ hG₁0 (hconst hG₁ he₁) hz
      (he₁ y₀) hG₁n
    obtain ⟨y, hy⟩ := hn₁ A' B' hA' hB' hAB' (eq_univ_of_subset
      (union_subset_union_right _ inter_subset_right) hc') h0'
    exact hy (h1' y)

end TopologyByExample.OpenProblems.Resolved.CircleRoots
