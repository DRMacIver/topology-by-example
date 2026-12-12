/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengAnalysisWave

/-!
# Simultaneous approximation in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ}

private theorem condensation (A : Set (Fin k → Ω)) (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (β : Ω) :
    ∃ a ∈ A, (∀ i, β < a i) ∧ ∀ V ∈ 𝓝 (theta ∘ a), ∀ γ,
      ∃ u ∈ A, theta ∘ u ∈ V ∧ ∀ i, γ < u i := by
  choose f hf hg using fun ξ ↦ ha (max β ξ)
  by_contra! h
  have hx (ξ : Ω) : ∃ V ∈ countableBasis (Fin k → ℝ), theta ∘ f ξ ∈ V ∧
      ∃ γ, ∀ u ∈ A, theta ∘ u ∈ V → ∃ i, u i ≤ γ := by
    obtain ⟨U, hu, γ, hγ⟩ := h _ (hf ξ) (fun i ↦ (le_max_left _ _).trans_lt (hg ξ i))
    obtain ⟨V, hv, hx, hvu⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp hu
    exact ⟨V, hv, hx, γ, fun u h' hu' ↦ hγ u h' (hvu hu')⟩
  choose V hv hV γ hγ using hx
  obtain ⟨_, -, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ)
    (f := V) (countable_countableBasis _) (fun ξ _ ↦ hv ξ)
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
  obtain ⟨η, hη, hη'⟩ := not_bddAbove_iff.mp hS (γ ξ)
  have he : V ξ = V η := Eq.trans hξ.2 (Eq.symm hη.2)
  obtain ⟨i, hi⟩ := hγ ξ _ (hf η) (he.symm ▸ hV η)
  exact (hη'.trans ((le_max_right _ _).trans_lt (hg η i))).not_ge hi

/-- Oscillation count used for the Peng–Wu generators. -/
abbrev count := osc (fun b a ↦ weight a b) traceBelow

private theorem bounded_orbit {A : Set (Fin k → Ω)} (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (hm : ∀ a ∈ A, StrictMono a) {U : Set (Fin k → UnitAddCircle)} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ N : ℕ, ∃ A' ⊆ A, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      ∀ a ∈ A', ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
        u + m • (fun i ↦ (theta (a i) : UnitAddCircle)) ∈ U := by
  choose f hf hg using ha
  choose N hN using fun ξ ↦ uniformKronecker k _ (theta_independent.comp _ (hm _ (hf ξ)).injective)
    U ho hu
  obtain ⟨n, hs⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) N
  refine ⟨n, f '' (univ ∩ N ⁻¹' {n}), image_subset_iff.mpr (fun ξ _ ↦ hf ξ), ?_, ?_⟩
  · intro γ
    obtain ⟨ξ, hξ, hh⟩ := not_bddAbove_iff.mp hs γ
    exact ⟨f ξ, mem_image_of_mem _ hξ, fun i ↦ hh.trans (hg ξ i)⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    rw [← show N ξ = n from hξ.2]
    exact hN ξ

/-- Proposition 11 of Peng and Wu, assuming the two oscillation principles.
The tuple of coordinates can be chosen strictly below the generator indices. -/
theorem simultaneous (hc : OscHypothesis count) (hd : OffsetHypothesis count)
    {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (hb : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j)
    (hma : ∀ a ∈ A, StrictMono a) (hmb : ∀ b ∈ B, StrictMono b)
    (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (U : Fin k → Set ℝ)
    (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (U i).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, (∑ j, (n j : ℝ) * generator (b j) (a i)) ∈ U i := by
  obtain ⟨A', hA, B', hB, ha', hb', d, he⟩ := hd k l A B ha hb hma hmb
  obtain ⟨σ, hσ, -, hnearA⟩ := condensation A' ha' ⊥
  obtain ⟨δ, hδ⟩ := (finite_range σ).bddAbove
  obtain ⟨η, hη, hη', hnearB⟩ := condensation B' hb' δ
  choose O hO hne V hv W hw hhit using fun i ↦ phase_neighbourhood (hmb _ (hB hη))
    ((hδ (mem_range_self i)).trans_lt (hη' 0)) (d i) n hn (ho i) (hu i)
  let A₀ := {a ∈ A' | ∀ i, theta (a i) ∈ V i}
  let B₀ := {b ∈ B' | ∀ i, theta ∘ b ∈ W i}
  have ha₀ : ∀ γ, ∃ a ∈ A₀, ∀ i, γ < a i := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ σ), ∀ i, x i ∈ V i :=
      eventually_all.mpr fun i ↦ (continuous_apply i).continuousAt (hv i)
    obtain ⟨a, h, hh, h'⟩ := hnearA _ hev γ
    exact ⟨a, ⟨h, hh⟩, h'⟩
  have hb₀ : ∀ γ, ∃ b ∈ B₀, ∀ j, γ < b j := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ η), ∀ i, x ∈ W i := eventually_all.mpr hw
    obtain ⟨b, h, hh, h'⟩ := hnearB _ hev γ
    exact ⟨b, ⟨h, hh⟩, h'⟩
  choose t ht using hne
  obtain ⟨N, A₁, hsub, ha₁, horbit⟩ := bounded_orbit ha₀
    (fun a h ↦ hma a (hA h.1)) (isOpen_set_pi (toFinite univ) (fun i _ ↦ hO i))
    ⟨t, fun i _ ↦ ht i⟩
  let C := (fun b : Fin (l + 1) → Ω ↦ b 0) '' B₀
  have hC : ∀ γ, ∃ c ∈ C, γ < c := by
    intro γ
    obtain ⟨b, h, h'⟩ := hb₀ γ
    exact ⟨b 0, mem_image_of_mem _ h, h' 0⟩
  obtain ⟨a, ha₁', f, hf, hlt, hosc⟩ := hc k A₁ C ha₁ hC N
  obtain ⟨m, hm, hphase⟩ := horbit a ha₁' fun i ↦
    count (a i) (f 0) • (theta (a i) : UnitAddCircle)
  let m' : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨b, hb₀', hb'⟩ := hf m'
  change b 0 = f m' at hb'
  have hab (i) : a i < b 0 := hb'.symm ▸ hlt i m'
  have ha₀' := hsub ha₁'
  refine ⟨a, hA ha₀'.1, b, hB hb₀'.1, hab, fun i ↦ ?_⟩
  let x := theta (a i) * count (a i) (b 0)
  have hx : (x : UnitAddCircle) ∈ O i := by
    unfold x
    rw [hb', hosc, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, add_smul]
    exact hphase i trivial
  convert hhit i x hx _ (ha₀'.2 i) _ (hb₀'.2 i) using 1
  apply Finset.sum_congr rfl
  intro j _
  have hbj : a i < b j := (hab i).trans_le ((hmb b (hB hb₀'.1)).monotone (Fin.zero_le j))
  rw [generator, ite_eq_left hbj]
  have hij : (count (a i) (b j) : ℝ) = count (a i) (b 0) + (d i j : ℝ) := by
    exact_mod_cast he a ha₀'.1 b hb₀'.1 hab i j
  change _ * pulse (theta (a i) * count (a i) (b j) + theta (b j)) = _
  rw [hij, mul_add, add_assoc]
  rfl

end TopologyByExample.PengWu
