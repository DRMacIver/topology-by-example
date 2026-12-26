/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# An `snf`-countable space without a boundary-compact representation

Let a nonempty set of natural numbers be open if it contains `0`. The map `(n, t) ↦ n` for `t = 0`
and `(n, t) ↦ 0` for `t ≠ 0` from `ℕ × ℝ` onto this space is sequentially quotient and has separable
fibres. If `g` is any sequentially quotient map from a metric space onto it, then the boundary of
the fibre over `0` contains a point of every fibre, because the constant sequence `0` converges
to every point. So this boundary is not compact, as an injective sequence has no limit in the space.

This refutes the statement of Question 4.2 in the survey of S. Lin and J. Zhang on point-countable
covers for spaces without separation axioms. The space is not a `T₁`-space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ParticularPointImage

open SpmAndArxivSurveys

/-- The points of the space. -/
private def X : Type := ℕ

/-- The nonempty open sets are the sets that contain `0`. -/
private instance : TopologicalSpace X where
  IsOpen U := ∀ n ∈ U, (0 : ℕ) ∈ U
  isOpen_univ := fun _ _ ↦ mem_univ _
  isOpen_inter U V hU hV n hn := ⟨hU n hn.1, hV n hn.2⟩
  isOpen_sUnion F hF n := by
    rintro ⟨U, hU, hn⟩
    exact ⟨U, hU, hF U hU n hn⟩

private theorem isOpen_iff {U : Set X} : IsOpen U ↔ ∀ n ∈ U, (0 : ℕ) ∈ U := Iff.rfl

/-- The smallest neighbourhood of a point. -/
private def B (n : X) : Set X := {m | m = (0 : ℕ) ∨ m = n}

private theorem B_mem_nhds (n : X) : B n ∈ 𝓝 n :=
  (isOpen_iff.mpr fun _ _ ↦ .inl rfl : IsOpen (B n)).mem_nhds (.inr rfl)

private theorem B_subset {U : Set X} (hU : IsOpen U) {n : X} (hn : n ∈ U) : B n ⊆ U := by
  rintro m (rfl | rfl)
  exacts [hU n hn, hn]

private theorem snfCountable : IsSnfCountable X := by
  refine ⟨fun n ↦ {B n}, ⟨fun n ↦ ⟨singleton_nonempty _, ?_, ?_⟩, ?_, ?_⟩,
    fun n ↦ countable_singleton _⟩
  · rintro _ rfl
    exact .inr rfl
  · rintro _ rfl _ rfl
    exact ⟨_, rfl, (inter_self _).ge⟩
  · rintro n _ rfl s hs
    exact hs (B_mem_nhds n)
  · exact fun n U hU hn ↦ ⟨_, rfl, B_subset hU hn⟩

open Classical in
/-- The map from the sum of countably many lines. -/
private noncomputable def f (p : ℕ × ℝ) : X := if p.2 = 0 then p.1 else (0 : ℕ)

private theorem continuous_f : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases U.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · exact isOpen_empty
  have h0 : (0 : ℕ) ∈ U := hU n hn
  have : f ⁻¹' U = {p | p.2 ≠ 0} ∪ Prod.fst ⁻¹' {n : ℕ | n ∈ U} := by
    ext p
    by_cases hp : p.2 = 0
    · have h : f p = p.1 := ite_eq_left hp
      exact ⟨fun h1 ↦ .inr (h ▸ h1 : p.1 ∈ U), fun h1 ↦ h1.elim (absurd hp) fun h2 ↦ by
        rw [mem_preimage, h]
        exact h2⟩
    · have h : f p = (0 : ℕ) := ite_eq_right hp
      refine ⟨fun _ ↦ .inl hp, fun _ ↦ ?_⟩
      rw [mem_preimage, h]
      exact h0
  rw [this]
  exact (isOpen_ne_fun continuous_snd continuous_const).union
    ((isOpen_discrete _).preimage continuous_fst)

private theorem quotient_f : IsSequentiallyQuotientMap f := by
  classical
  refine ⟨continuous_f, fun n ↦ ⟨(n, 0), ite_eq_left rfl⟩, fun y n hy ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hy (B_mem_nhds n))
  let t : ℕ → ℝ := fun j ↦ if y (j + N) = n then 0 else 1 / ((j : ℝ) + 1)
  have ht : Tendsto t atTop (𝓝 0) := by
    refine squeeze_zero (fun j ↦ ?_) (fun j ↦ ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    · dsimp only [t]
      split_ifs <;> positivity
    · dsimp only [t]
      split_ifs
      exacts [by positivity, le_rfl]
  refine ⟨fun j ↦ j + N, fun j ↦ ((n : ℕ), t j), ((n : ℕ), 0), fun i j h ↦ Nat.add_lt_add_right h N,
    tendsto_const_nhds.prodMk_nhds ht, ite_eq_left rfl, fun j ↦ ?_⟩
  by_cases hj : y (j + N) = n
  · exact (ite_eq_left (ite_eq_left hj)).trans hj.symm
  · have hp : t j ≠ 0 := by
      have h : t j = 1 / ((j : ℝ) + 1) := ite_eq_right hj
      rw [h]
      positivity
    rcases hN (j + N) (Nat.le_add_left N j) with h | h
    · exact (ite_eq_right hp).trans h.symm
    · exact absurd h hj

/-- An `snf`-countable sequentially quotient image of a metric space under a map with separable
fibres need not be such an image under a boundary-compact map. -/
public theorem op4558 : ¬ LinZhangSnfCountableSeqQuotientSImageBoundaryCompact := by
  intro H
  obtain ⟨M, _, g, ⟨hg, -, hq⟩, hb, -⟩ :=
    H X snfCountable ⟨ℕ × ℝ, inferInstance, f, quotient_f, fun x ↦ inferInstance⟩
  have key : ∀ n : ℕ, ∃ z ∈ frontier (g ⁻¹' {((0 : ℕ) : X)}), g z = (n + 1 : ℕ) := by
    intro n
    obtain ⟨-, x, z, -, hx, hz, hgx⟩ := hq (fun _ ↦ (0 : ℕ)) (n + 1 : ℕ)
      (tendsto_nhds.mpr fun U hU h ↦ Eventually.of_forall fun _ ↦ hU _ h)
    refine ⟨z, ⟨mem_closure_of_tendsto hx (.of_forall fun j ↦ hgx j), fun hi ↦ ?_⟩, hz⟩
    have h0 : g z = (0 : ℕ) := interior_subset hi
    exact Nat.succ_ne_zero n (hz.symm.trans h0)
  choose z hz hgz using key
  obtain ⟨a, -, φ, hφ, ha⟩ := (hb (0 : ℕ)).tendsto_subseq hz
  obtain ⟨N, hN⟩ := eventually_atTop.mp (((hg.tendsto a).comp ha) (B_mem_nhds (g a)))
  have hv (j : ℕ) (hj : N ≤ j) : ((φ j + 1 : ℕ) : X) = g a := by
    rcases hN j hj with h | h
    · exact absurd ((hgz (φ j)).symm.trans h) (Nat.succ_ne_zero _)
    · exact (hgz (φ j)).symm.trans h
  have h1 : φ N + 1 = φ (N + 1) + 1 := (hv N le_rfl).trans (hv (N + 1) (Nat.le_succ N)).symm
  exact (hφ (Nat.lt_succ_self N)).ne (Nat.succ_injective h1)

end TopologyByExample.OpenProblems.Resolved.ParticularPointImage
