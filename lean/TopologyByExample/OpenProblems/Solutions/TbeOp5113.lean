/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-5113: a connected metrizable `T₀` space failing compact-open homeomorphism group

We prove `HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1`:
there exists a connected, metrizable `T₀` space that is not uniquely homogeneous and whose
homeomorphism group is not a topological group in the compact-open topology.

Witness: the geometric cone in `ℝ × ℝ` over the embedded copy
`B = {i + 1 | i : ℕ} ∪ {i + 1 + 1 / (k + 2) | i, k : ℕ}` of `ℕ × OnePoint ℕ`, i.e.
`Sp = {(0, 0)} ∪ {(t * x, t) | t ∈ (0, 1], x ∈ B}`. As a subspace of `ℝ × ℝ` it is metrizable
and `T₀`; it is star-shaped from `(0, 0)`, hence path-connected and connected. Lifting the
`shift n` homeomorphisms of `ℕ × OnePoint ℕ` radially yields autohomeomorphisms `shift n` of
`Sp` fixing `(0, 0)`. Since `shift 0 ≠ id` also fixes `(0, 0)`, `Sp` is not uniquely homogeneous.
Finally `shift n → id` in the compact-open topology, while `(shift n)⁻¹` maps the point
`(1 + 1 / (n + 2), 1)` of the compact set `{(x, 1) | x ∈ B ∩ [1, 2]}` to `(n + 5 / 2, 1)`,
outside the open neighborhood `{(u, t) | t > 1 / 2 ∧ u < 2 * t}`, so inversion is discontinuous.

Adaptation of `TopologyByExample.SpaceProperties.NatProdOpcHomeo`; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5113

/-- Embedded copy of `ℕ × OnePoint ℕ` inside `[1, ∞)`. -/
private def inBase (x : ℝ) : Prop :=
  ∃ i : ℕ, x = (i : ℝ) + 1 ∨ ∃ k : ℕ, x = (i : ℝ) + 1 + 1 / ((k : ℝ) + 2)

private theorem one_le_of_inBase {x : ℝ} (hx : inBase x) : 1 ≤ x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · linarith [Nat.cast_nonneg (α := ℝ) i]
  · have hk : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
    linarith [Nat.cast_nonneg (α := ℝ) i]

/-- Points of the geometric cone over `inBase` in `ℝ × ℝ`. -/
private def inCone (p : ℝ × ℝ) : Prop :=
  p = (0, 0) ∨ (0 < p.2 ∧ p.2 ≤ 1 ∧ inBase (p.1 / p.2))

private abbrev Sp : Type := {p : ℝ × ℝ // inCone p}

private theorem preconnected : PreconnectedSpace Sp := by
  let o : Sp := ⟨(0, 0), Or.inl rfl⟩
  have hjoined : ∀ p : Sp, Joined o p := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    have hmem : ∀ s : unitInterval, inCone ((s : ℝ) * u, (s : ℝ) * t) := fun s ↦ by
      by_cases hs : (s : ℝ) = 0
      · left; ext <;> simp [hs]
      · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs)
        rcases hp with h0 | ⟨ht0, ht1, hb⟩
        · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
          left; ext <;> simp
        · right
          refine ⟨mul_pos hspos ht0, by nlinarith [s.property.2], ?_⟩
          dsimp only
          rw [mul_div_mul_left _ _ hspos.ne']
          exact hb
    refine ⟨{ toFun := fun s ↦ ⟨((s : ℝ) * u, (s : ℝ) * t), hmem s⟩
              continuous_toFun :=
                Continuous.subtype_mk ((continuous_subtypeVal.mul continuous_const).prodMk
                  (continuous_subtypeVal.mul continuous_const)) _
              source' := by ext <;> simp [o]
              target' := by ext <;> simp }⟩
  have : PathConnectedSpace Sp := ⟨⟨o⟩, fun x y ↦ (hjoined x).symm.trans (hjoined y)⟩
  infer_instance

private theorem inBase_inj_idx {i₁ i₂ : ℕ} {x : ℝ}
    (h1 : x = (i₁ : ℝ) + 1 ∨ ∃ k : ℕ, x = (i₁ : ℝ) + 1 + 1 / ((k : ℝ) + 2))
    (h2 : x = (i₂ : ℝ) + 1 ∨ ∃ k : ℕ, x = (i₂ : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    i₁ = i₂ := by
  have bnd : ∀ i : ℕ, (x = (i : ℝ) + 1 ∨ ∃ k : ℕ, x = (i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) →
      (i : ℝ) + 1 ≤ x ∧ x < (i : ℝ) + 2 := by
    rintro i (rfl | ⟨k, rfl⟩)
    · exact ⟨le_rfl, by linarith⟩
    · have hk1 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      have hk2 : 1 / ((k : ℝ) + 2) < 1 := by
        rw [div_lt_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      exact ⟨by linarith, by linarith⟩
  have ⟨a1, b1⟩ := bnd i₁ h1
  have ⟨a2, b2⟩ := bnd i₂ h2
  by_contra hne
  rcases (show i₁ + 1 ≤ i₂ ∨ i₂ + 1 ≤ i₁ by omega) with h | h
  · have : (i₁ : ℝ) + 1 ≤ (i₂ : ℝ) := by exact_mod_cast h
    linarith
  · have : (i₂ : ℝ) + 1 ≤ (i₁ : ℝ) := by exact_mod_cast h
    linarith

private theorem lim_ne_pt (i j k : ℕ) : (i : ℝ) + 1 ≠ (j : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
  intro hk
  have hi := inBase_inj_idx (i₁ := i) (i₂ := j) (Or.inl rfl) (Or.inr ⟨k, hk⟩)
  subst hi
  have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
  linarith

private theorem pt_inj_k {i k₁ k₂ : ℕ}
    (h : (i : ℝ) + 1 + 1 / ((k₁ : ℝ) + 2) = (i : ℝ) + 1 + 1 / ((k₂ : ℝ) + 2)) : k₁ = k₂ := by
  have h1 : 1 / ((k₁ : ℝ) + 2) = 1 / ((k₂ : ℝ) + 2) := by linarith
  have h2 : (k₁ : ℝ) + 2 = (k₂ : ℝ) + 2 := by
    have p1 : (0 : ℝ) < (k₁ : ℝ) + 2 := by positivity
    have p2 : (0 : ℝ) < (k₂ : ℝ) + 2 := by positivity
    field_simp at h1; linarith
  exact Nat.cast_injective (by linarith : (k₁ : ℝ) = (k₂ : ℝ))

open Classical in
private def fwdBase (n : ℕ) (x : ℝ) : ℝ :=
  if h0 : ∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h0
    if k < n then x else 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)
  else if h1 : ∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h1
    if k = 0 then 1 + 1 / ((n : ℝ) + 2)
    else ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)
  else x

open Classical in
private def bwdBase (n : ℕ) (x : ℝ) : ℝ :=
  if h0 : ∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h0
    if k = n then ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2
    else if k < n then x
    else 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)
  else if h1 : ∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) then
    let k := Classical.choose h1
    ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)
  else x

private theorem fwdBase_zero (n k : ℕ) :
    fwdBase n (1 + 1 / ((k : ℝ) + 2)) =
      if k < n then 1 + 1 / ((k : ℝ) + 2) else 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) := by
  have h0 : ∃ m : ℕ, (1 : ℝ) + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [fwdBase]
  simp only [h0, ↓reduceDIte]
  have hk : Classical.choose h0 = k :=
    (pt_inj_k (i := 0) (by
      simp only [Nat.cast_zero, zero_add]; exact Classical.choose_spec h0)).symm
  rw [hk]

private theorem fwdBase_succ (n k : ℕ) :
    fwdBase n (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
      if k = 0 then 1 + 1 / ((n : ℝ) + 2)
      else ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) := by
  have hnot0 : ¬∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
    rintro ⟨m, hm⟩
    have := inBase_inj_idx (i₁ := n + 1) (i₂ := 0) (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩)
    omega
  have h1 : ∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [fwdBase]
  simp only [hnot0, h1, ↓reduceDIte]
  have hk : Classical.choose h1 = k := (pt_inj_k (Classical.choose_spec h1)).symm
  rw [hk]

private theorem fwdBase_other (n : ℕ) {x : ℝ}
    (h0 : ¬∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2))
    (h1 : ¬∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    fwdBase n x = x := by
  dsimp only [fwdBase]; simp only [h0, h1, ↓reduceDIte]

private theorem bwdBase_zero (n k : ℕ) :
    bwdBase n (1 + 1 / ((k : ℝ) + 2)) =
      if k = n then ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2
      else if k < n then 1 + 1 / ((k : ℝ) + 2)
      else 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) := by
  have h0 : ∃ m : ℕ, (1 : ℝ) + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [bwdBase]
  simp only [h0, ↓reduceDIte]
  have hk : Classical.choose h0 = k :=
    (pt_inj_k (i := 0) (by
      simp only [Nat.cast_zero, zero_add]; exact Classical.choose_spec h0)).symm
  rw [hk]

private theorem bwdBase_succ (n k : ℕ) :
    bwdBase n (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) := by
  have hnot0 : ¬∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
    rintro ⟨m, hm⟩
    have := inBase_inj_idx (i₁ := n + 1) (i₂ := 0) (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩)
    omega
  have h1 : ∃ m : ℕ, ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
      ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := ⟨k, rfl⟩
  dsimp only [bwdBase]
  simp only [hnot0, h1, ↓reduceDIte]
  have hk : Classical.choose h1 = k := (pt_inj_k (Classical.choose_spec h1)).symm
  rw [hk]

private theorem bwdBase_other (n : ℕ) {x : ℝ}
    (h0 : ¬∃ k : ℕ, x = 1 + 1 / ((k : ℝ) + 2))
    (h1 : ¬∃ k : ℕ, x = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) :
    bwdBase n x = x := by
  dsimp only [bwdBase]; simp only [h0, h1, ↓reduceDIte]

private theorem fwdBase_inBase (n : ℕ) {x : ℝ} (hx : inBase x) : inBase (fwdBase n x) := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · rw [fwdBase_other n]
    · exact ⟨i, Or.inl rfl⟩
    · rintro ⟨k, hk⟩
      have hi := inBase_inj_idx (i₁ := i) (i₂ := 0) (Or.inl rfl) (Or.inr ⟨k, by simpa using hk⟩)
      subst hi
      have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      simp at hk; linarith
    · rintro ⟨k, hk⟩
      have hi := inBase_inj_idx (i₁ := i) (i₂ := n + 1) (Or.inl rfl) (Or.inr ⟨k, hk⟩)
      subst hi
      have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      linarith
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [fwdBase_zero]
      split_ifs
      · exact ⟨0, Or.inr ⟨k, by simp⟩⟩
      · exact ⟨0, Or.inr ⟨k + 1, by simp⟩⟩
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [fwdBase_succ]
        split_ifs
        · exact ⟨0, Or.inr ⟨n, by simp⟩⟩
        · exact ⟨n + 1, Or.inr ⟨k - 1, rfl⟩⟩
      · rw [fwdBase_other n]
        · exact ⟨i, Or.inr ⟨k, rfl⟩⟩
        · rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        · rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwdBase_inBase (n : ℕ) {x : ℝ} (hx : inBase x) : inBase (bwdBase n x) := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · rw [bwdBase_other n]
    · exact ⟨i, Or.inl rfl⟩
    · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [bwdBase_zero]
      split_ifs
      · exact ⟨n + 1, Or.inr ⟨0, by norm_num⟩⟩
      · exact ⟨0, Or.inr ⟨k, by simp⟩⟩
      · exact ⟨0, Or.inr ⟨k - 1, by simp⟩⟩
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [bwdBase_succ]
        exact ⟨n + 1, Or.inr ⟨k + 1, rfl⟩⟩
      · rw [bwdBase_other n]
        · exact ⟨i, Or.inr ⟨k, rfl⟩⟩
        · rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        · rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwd_fwd (n : ℕ) {x : ℝ} (hx : inBase x) : bwdBase n (fwdBase n x) = x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · have h0 : ¬∃ k : ℕ, (i : ℝ) + 1 = 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    have h1 : ¬∃ k : ℕ, (i : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    rw [fwdBase_other n h0 h1, bwdBase_other n h0 h1]
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [fwdBase_zero]
      by_cases hk : k < n
      · simp only [hk, ↓reduceIte, bwdBase_zero, hk.ne]
      · simp only [hk, ↓reduceIte, bwdBase_zero]
        have h1 : ¬(k + 1 = n) := by omega
        have h2 : ¬(k + 1 < n) := by omega
        simp only [h1, h2, ↓reduceIte, Nat.add_sub_cancel]
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [fwdBase_succ]
        by_cases hk : k = 0
        · subst hk
          simp only [↓reduceIte, bwdBase_zero]
          norm_num
        · simp only [hk, ↓reduceIte, bwdBase_succ]
          have : k - 1 + 1 = k := by omega
          rw [this]
      · have h0 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        have h1 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
        rw [fwdBase_other n h0 h1, bwdBase_other n h0 h1]

private theorem fwd_bwd (n : ℕ) {x : ℝ} (hx : inBase x) : fwdBase n (bwdBase n x) = x := by
  rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
  · have h0 : ¬∃ k : ℕ, (i : ℝ) + 1 = 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
    have h1 : ¬∃ k : ℕ, (i : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) := by
      rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    rw [bwdBase_other n h0 h1, fwdBase_other n h0 h1]
  · by_cases hi0 : i = 0
    · subst hi0; simp only [Nat.cast_zero, zero_add]
      rw [bwdBase_zero]
      by_cases hkn : k = n
      · subst k
        simp only [↓reduceIte]
        have h0 : ((n + 1 : ℕ) : ℝ) + 1 + 1 / 2 =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((0 : ℕ) : ℝ) + 2) := by norm_num
        rw [h0, fwdBase_succ]
        simp
      · by_cases hkl : k < n
        · simp only [hkn, hkl, ↓reduceIte, fwdBase_zero]
        · simp only [hkn, hkl, ↓reduceIte, fwdBase_zero]
          have h1 : ¬(k - 1 < n) := by omega
          have h2 : k - 1 + 1 = k := by omega
          simp only [h1, ↓reduceIte, h2]
    · by_cases hi1 : i = n + 1
      · subst hi1; rw [bwdBase_succ, fwdBase_succ]
        have h1 : ¬(k + 1 = 0) := by omega
        simp only [h1, ↓reduceIte, Nat.add_sub_cancel]
      · have h0 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) = 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
        have h1 : ¬∃ m : ℕ, (i : ℝ) + 1 + 1 / ((k : ℝ) + 2) =
            ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((m : ℝ) + 2) := by
          rintro ⟨m, hm⟩
          exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
        rw [bwdBase_other n h0 h1, fwdBase_other n h0 h1]

private def liftMap (g : ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  if p.2 = 0 then (0, 0) else (p.2 * g (p.1 / p.2), p.2)

private theorem liftMap_inCone {g : ℝ → ℝ} (hg : ∀ x, inBase x → inBase (g x))
    {p : ℝ × ℝ} (hp : inCone p) : inCone (liftMap g p) := by
  rcases hp with rfl | ⟨ht0, ht1, hb⟩
  · left; simp [liftMap]
  · right
    have htne : p.2 ≠ 0 := ht0.ne'
    simp only [liftMap, htne, ↓reduceIte]
    refine ⟨ht0, ht1, ?_⟩
    rw [mul_div_cancel_left₀ _ htne]
    exact hg _ hb

private theorem continuous_lift_of_local {g : ℝ → ℝ} (hg : ∀ x, inBase x → inBase (g x))
    (B : ℝ) (hB : 0 < B) (hfar : ∀ x, inBase x → B < x → g x = x)
    (hbd : ∀ x, inBase x → x ≤ B → g x ≤ B)
    (hlim : ∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |g x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) :
    Continuous (fun p : Sp ↦ (⟨liftMap g p.val, liftMap_inCone hg p.property⟩ : Sp)) := by
  refine Continuous.subtype_mk ?_ _
  rw [continuous_iff_continuousAt]
  intro ⟨⟨u, t⟩, hp⟩
  rw [Metric.continuousAt_iff]
  intro ε hε
  rcases hp with h0 | ⟨ht0, ht1, hb⟩
  · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
    refine ⟨min (ε / (B + 1)) ε, lt_min (by positivity) hε, ?_⟩
    rintro ⟨⟨u', t'⟩, hp'⟩ hdist
    have hmax : max |u'| |t'| < min (ε / (B + 1)) ε := by
      change dist (u', t') (0, 0) < _ at hdist
      rwa [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero] at hdist
    have hd1 : |u'| < min (ε / (B + 1)) ε := lt_of_le_of_lt (le_max_left _ _) hmax
    have hd2 : |t'| < min (ε / (B + 1)) ε := lt_of_le_of_lt (le_max_right _ _) hmax
    have hu_eps : |u'| < ε := lt_of_lt_of_le hd1 (min_le_right _ _)
    have ht_eps : |t'| < ε := lt_of_lt_of_le hd2 (min_le_right _ _)
    have ht_B : |t'| < ε / (B + 1) := lt_of_lt_of_le hd2 (min_le_left _ _)
    rcases hp' with h0' | ⟨ht'0, _, hb'⟩
    · rcases Prod.mk.inj h0' with ⟨rfl, rfl⟩
      simpa [liftMap]
    · have ht'ne : t' ≠ 0 := ht'0.ne'
      change dist (liftMap g (u', t')) (liftMap g (0, 0)) < ε
      simp only [liftMap, ht'ne, ↓reduceIte, Prod.dist_eq, Real.dist_eq, sub_zero, max_lt_iff]
      refine ⟨?_, ht_eps⟩
      by_cases hbig : B < u' / t'
      · rw [hfar _ hb' hbig, mul_div_cancel₀ _ ht'ne]
        exact hu_eps
      · have hle : u' / t' ≤ B := not_lt.1 hbig
        have hg_pos : 0 ≤ g (u' / t') := by linarith [one_le_of_inBase (hg _ hb')]
        have hg_le : g (u' / t') ≤ B := hbd _ hb' hle
        rw [abs_of_nonneg (mul_nonneg ht'0.le hg_pos)]
        rw [abs_of_pos ht'0] at ht_B
        have : t' * (B + 1) < ε := (lt_div_iff₀ (by linarith)).1 ht_B
        nlinarith
  · have hbase_cont : ∀ ε₁ > 0, ∃ δ₁ > 0, ∀ x, inBase x → |x - u / t| < δ₁ →
        |g x - g (u / t)| < ε₁ := by
      intro ε₁ hε₁
      rcases hb with ⟨i, hi | ⟨k, hk⟩⟩
      · obtain ⟨δ₀, hδ₀, hlip⟩ := hlim i
        refine ⟨min δ₀ (ε₁ / 2), lt_min hδ₀ (by positivity), fun x hx hxd ↦ ?_⟩
        rw [hi] at hxd ⊢
        have hg_fix : g ((i : ℝ) + 1) = (i : ℝ) + 1 := by
          have := hlip ((i : ℝ) + 1) ⟨i, Or.inl rfl⟩ (by simpa)
          simp only [sub_self, abs_zero, mul_zero] at this
          exact sub_eq_zero.1 (abs_nonpos_iff.1 this)
        rw [hg_fix]
        have h1 := hlip x hx (lt_of_lt_of_le hxd (min_le_left _ _))
        have h2 : |x - ((i : ℝ) + 1)| < ε₁ / 2 := lt_of_lt_of_le hxd (min_le_right _ _)
        linarith
      · have hisol : ∃ δ₁ > 0, ∀ x, inBase x → |x - u / t| < δ₁ → x = u / t := by
          let δ₁ : ℝ := 1 / (((k : ℝ) + 2) * ((k : ℝ) + 3))
          refine ⟨δ₁, by positivity, fun x hx hxd ↦ ?_⟩
          rw [hk] at hxd ⊢
          rcases hx with ⟨j, rfl | ⟨m, rfl⟩⟩
          · exfalso
            have hj : j = i := by
              by_contra hne
              rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
              · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
                have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
                have h3 : δ₁ < 1 := by
                  dsimp [δ₁]; rw [div_lt_one (by positivity)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
              · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) k]
                have h3 : δ₁ < 1 / 2 := by
                  dsimp [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
            subst hj
            have hlt : δ₁ < 1 / ((k : ℝ) + 2) := by
              dsimp [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by positivity)]
              nlinarith [Nat.cast_nonneg (α := ℝ) k]
            rw [abs_lt] at hxd; linarith
          · have hj : j = i := by
              by_contra hne
              rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
              · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((m : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) m]
                have h3 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
                have h4 : δ₁ < 1 / 2 := by
                  dsimp [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
              · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
                have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
                  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
                  linarith [Nat.cast_nonneg (α := ℝ) k]
                have h3 : (0 : ℝ) < 1 / ((m : ℝ) + 2) := by positivity
                have h4 : δ₁ < 1 / 2 := by
                  dsimp [δ₁]; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
                  nlinarith [Nat.cast_nonneg (α := ℝ) k]
                rw [abs_lt] at hxd; linarith
            subst hj
            have hkm : m = k := by
              by_contra hne
              rcases (show m + 1 ≤ k ∨ k + 1 ≤ m by omega) with h | h
              · have hm1 : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast h
                have hdiff : δ₁ ≤ 1 / ((m : ℝ) + 2) - 1 / ((k : ℝ) + 2) := by
                  have hle1 : 1 / ((k : ℝ) + 1) ≤ 1 / ((m : ℝ) + 2) := by
                    rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
                  have hstep : δ₁ ≤ 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) := by
                    dsimp [δ₁]
                    have p1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
                    have p2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
                    rw [div_sub_div _ _ p1.ne' p2.ne',
                      div_le_div_iff₀ (by positivity) (by positivity)]
                    nlinarith
                  linarith
                rw [abs_lt] at hxd; linarith
              · have hk1 : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
                have hdiff : δ₁ ≤ 1 / ((k : ℝ) + 2) - 1 / ((m : ℝ) + 2) := by
                  have hle1 : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 3) := by
                    rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
                  have hstep : δ₁ = 1 / ((k : ℝ) + 2) - 1 / ((k : ℝ) + 3) := by
                    dsimp [δ₁]
                    have p2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
                    have p3 : (0 : ℝ) < (k : ℝ) + 3 := by positivity
                    rw [div_sub_div _ _ p2.ne' p3.ne']; ring
                  linarith
                rw [abs_lt] at hxd; linarith
            subst hkm; rfl
        obtain ⟨δ₁, hδ₁, huniq⟩ := hisol
        exact ⟨δ₁, hδ₁, fun x hx hxd ↦ by rw [huniq x hx hxd, sub_self, abs_zero]; exact hε₁⟩
    have hdiv_cont : ContinuousAt (fun q : ℝ × ℝ ↦ q.1 / q.2) (u, t) :=
      continuousAt_fst.div continuousAt_snd ht0.ne'
    let M : ℝ := |g (u / t)| + 1
    have hM : 0 < M := by positivity
    obtain ⟨δ₁, hδ₁, hg₁⟩ := hbase_cont (ε / (2 * (t + 1))) (by positivity)
    obtain ⟨δ₂, hδ₂, hdiv⟩ := Metric.continuousAt_iff.1 hdiv_cont δ₁ hδ₁
    refine ⟨min (min (t / 2) (ε / (2 * M))) (min δ₂ ε),
      lt_min (lt_min (by positivity) (by positivity)) (lt_min hδ₂ hε), ?_⟩
    rintro ⟨⟨u', t'⟩, hp'⟩ hdist
    have hd_all : max |u' - u| |t' - t| < min (min (t / 2) (ε / (2 * M))) (min δ₂ ε) := by
      change dist (u', t') (u, t) < _ at hdist
      rwa [Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hdist
    have hdt : |t' - t| < min (min (t / 2) (ε / (2 * M))) (min δ₂ ε) :=
      lt_of_le_of_lt (le_max_right _ _) hd_all
    have ht'_pos : 0 < t' := by
      have : |t' - t| < t / 2 := lt_of_lt_of_le hdt ((min_le_left _ _).trans (min_le_left _ _))
      rw [abs_lt] at this; linarith
    have ht'_eps : |t' - t| < ε := lt_of_lt_of_le hdt ((min_le_right _ _).trans (min_le_right _ _))
    have ht'_M : |t' - t| < ε / (2 * M) :=
      lt_of_lt_of_le hdt ((min_le_left _ _).trans (min_le_right _ _))
    have hdist_δ₂ : dist (u', t') (u, t) < δ₂ :=
      lt_of_lt_of_le hdist ((min_le_right _ _).trans (min_le_left _ _))
    have hdiv' : |u' / t' - u / t| < δ₁ := by simpa [Real.dist_eq] using hdiv hdist_δ₂
    rcases hp' with h0' | ⟨_, ht'1, hb'⟩
    · rcases Prod.mk.inj h0' with ⟨rfl, rfl⟩; linarith
    · have hg' : |g (u' / t') - g (u / t)| < ε / (2 * (t + 1)) := hg₁ _ hb' hdiv'
      change dist (liftMap g (u', t')) (liftMap g (u, t)) < ε
      simp only [liftMap, ht0.ne', ht'_pos.ne', ↓reduceIte, Prod.dist_eq, Real.dist_eq, max_lt_iff]
      refine ⟨?_, ht'_eps⟩
      have htri : |t' * g (u' / t') - t * g (u / t)| ≤
          t' * |g (u' / t') - g (u / t)| + |t' - t| * |g (u / t)| := by
        have h1 : t' * g (u' / t') - t * g (u / t) =
            t' * (g (u' / t') - g (u / t)) + (t' - t) * g (u / t) := by ring
        rw [h1]
        calc |t' * (g (u' / t') - g (u / t)) + (t' - t) * g (u / t)|
            ≤ |t' * (g (u' / t') - g (u / t))| + |(t' - t) * g (u / t)| := abs_add_le _ _
          _ = t' * |g (u' / t') - g (u / t)| + |t' - t| * |g (u / t)| := by
              rw [abs_mul, abs_mul, abs_of_pos ht'_pos]
      have ht'le : t' ≤ t + 1 := by linarith [ht'1]
      have hterm1 : t' * |g (u' / t') - g (u / t)| < ε / 2 := by
        have : (t + 1) * (ε / (2 * (t + 1))) = ε / 2 := by
          have : t + 1 ≠ 0 := by linarith
          field_simp
        nlinarith [abs_nonneg (g (u' / t') - g (u / t))]
      have hterm2 : |t' - t| * |g (u / t)| < ε / 2 := by
        have : |t' - t| * M < ε / 2 := by
          have := (lt_div_iff₀ (show 0 < 2 * M by positivity)).1 ht'_M
          linarith
        nlinarith [abs_nonneg (t' - t)]
      linarith

private theorem fwdBase_local (n : ℕ) :
    (∀ x, inBase x → ((n + 3 : ℕ) : ℝ) < x → fwdBase n x = x) ∧
    (∀ x, inBase x → x ≤ ((n + 3 : ℕ) : ℝ) → fwdBase n x ≤ ((n + 3 : ℕ) : ℝ)) ∧
    (∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |fwdBase n x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x _ hbig
    apply fwdBase_other
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
  · intro x hx hle
    rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
    · rw [fwdBase_other n]
      · exact hle
      · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add]; rw [fwdBase_zero]
        split_ifs
        · simpa using hle
        · have : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k + 1)]
          have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
          rw [show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [fwdBase_succ]
          split_ifs
          · have : 1 / ((n : ℝ) + 2) ≤ 1 := by
              rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
            push_cast; linarith [Nat.cast_nonneg (α := ℝ) n]
          · have : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
              rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
            push_cast; linarith
        · rw [fwdBase_other n]
          · exact hle
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
  · intro i
    refine ⟨1 / ((n : ℝ) + 4), by positivity, fun x hx hxd ↦ ?_⟩
    have hδ1 : 1 / ((n : ℝ) + 4) < 1 / 2 := by
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith [Nat.cast_nonneg (α := ℝ) n]
    rcases hx with ⟨j, rfl | ⟨k, rfl⟩⟩
    · rw [fwdBase_other n]
      · linarith [abs_nonneg (((j : ℝ) + 1) - ((i : ℝ) + 1))]
      · rintro ⟨k, hk⟩; exact lim_ne_pt j 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt j (n + 1) k hk
    · have hj : j = i := by
        by_contra hne
        rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
        · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
          have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]
            linarith [Nat.cast_nonneg (α := ℝ) k]
          rw [abs_lt] at hxd; linarith
        · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
          have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
          rw [abs_lt] at hxd; linarith
      subst j
      by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hxd ⊢
        rw [fwdBase_zero]
        split_ifs with hlt
        · linarith [abs_nonneg ((1 + 1 / ((k : ℝ) + 2)) - 1)]
        · have h1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
            rw [div_le_div_iff₀ (by positivity) (by positivity)]
            push_cast; linarith
          rw [show (1 : ℝ) + 1 / (((k + 1 : ℕ) : ℝ) + 2) - 1 = 1 / (((k + 1 : ℕ) : ℝ) + 2) by ring,
            show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [fwdBase_succ]
          have hkne : k ≠ 0 := by
            rintro rfl
            rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((0 : ℕ) : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / 2 by norm_num, abs_of_pos (by norm_num)] at hxd
            linarith
          simp only [hkne, ↓reduceIte]
          have h1 : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 2 * (1 / ((k : ℝ) + 2)) := by
            rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
            have hk1 : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by
              exact_mod_cast Nat.sub_add_cancel (Nat.pos_of_ne_zero hkne)
            linarith
          rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2) -
              (((n + 1 : ℕ) : ℝ) + 1) = 1 / (((k - 1 : ℕ) : ℝ) + 2) by ring,
            show ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          exact h2
        · rw [fwdBase_other n]
          · linarith [abs_nonneg (((i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) - ((i : ℝ) + 1))]
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private theorem bwdBase_local (n : ℕ) :
    (∀ x, inBase x → ((n + 3 : ℕ) : ℝ) < x → bwdBase n x = x) ∧
    (∀ x, inBase x → x ≤ ((n + 3 : ℕ) : ℝ) → bwdBase n x ≤ ((n + 3 : ℕ) : ℝ)) ∧
    (∀ i : ℕ, ∃ δ > 0, ∀ x, inBase x → |x - ((i : ℝ) + 1)| < δ →
      |bwdBase n x - ((i : ℝ) + 1)| ≤ 2 * |x - ((i : ℝ) + 1)|) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x _ hbig
    apply bwdBase_other
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
    · rintro ⟨k, rfl⟩
      have : 1 / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
      push_cast at hbig; linarith
  · intro x hx hle
    rcases hx with ⟨i, rfl | ⟨k, rfl⟩⟩
    · rw [bwdBase_other n]
      · exact hle
      · rintro ⟨k, hk⟩; exact lim_ne_pt i 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt i (n + 1) k hk
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add]; rw [bwdBase_zero]
        split_ifs
        · push_cast; linarith
        · simpa using hle
        · have : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
          have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
          rw [show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [bwdBase_succ]
          have : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k + 1)]
          rw [show ((n + 1 : ℕ) : ℝ) = (n : ℝ) + 1 by push_cast; ring,
            show ((n + 3 : ℕ) : ℝ) = (n : ℝ) + 3 by push_cast; ring]
          linarith
        · rw [bwdBase_other n]
          · exact hle
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
  · intro i
    refine ⟨1 / ((n : ℝ) + 4), by positivity, fun x hx hxd ↦ ?_⟩
    have hδ1 : 1 / ((n : ℝ) + 4) < 1 / 2 := by
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith [Nat.cast_nonneg (α := ℝ) n]
    rcases hx with ⟨j, rfl | ⟨k, rfl⟩⟩
    · rw [bwdBase_other n]
      · linarith [abs_nonneg (((j : ℝ) + 1) - ((i : ℝ) + 1))]
      · rintro ⟨k, hk⟩; exact lim_ne_pt j 0 k (by simpa using hk)
      · rintro ⟨k, hk⟩; exact lim_ne_pt j (n + 1) k hk
    · have hj : j = i := by
        by_contra hne
        rcases (show j + 1 ≤ i ∨ i + 1 ≤ j by omega) with h | h
        · have h1 : (j : ℝ) + 1 ≤ (i : ℝ) := by exact_mod_cast h
          have h2 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]
            linarith [Nat.cast_nonneg (α := ℝ) k]
          rw [abs_lt] at hxd; linarith
        · have h1 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast h
          have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
          rw [abs_lt] at hxd; linarith
      subst j
      by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hxd ⊢
        rw [bwdBase_zero]
        have hgt : n < k := by
          by_contra hle
          have hkn : (k : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.1 hle
          rw [show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
            abs_of_pos (by positivity)] at hxd
          have : 1 / ((n : ℝ) + 4) < 1 / ((k : ℝ) + 2) := by
            rw [div_lt_div_iff₀ (by positivity) (by positivity)]; linarith
          linarith
        have h1 : k ≠ n := hgt.ne'
        have h2 : ¬k < n := hgt.not_gt
        simp only [h1, h2, ↓reduceIte]
        have hpos : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
        have hle2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 2 * (1 / ((k : ℝ) + 2)) := by
          rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
          have hk1 : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by
            exact_mod_cast Nat.sub_add_cancel (by omega : 1 ≤ k)
          linarith
        rw [show (1 : ℝ) + 1 / (((k - 1 : ℕ) : ℝ) + 2) - 1 = 1 / (((k - 1 : ℕ) : ℝ) + 2) by ring,
          show (1 : ℝ) + 1 / ((k : ℝ) + 2) - 1 = 1 / ((k : ℝ) + 2) by ring,
          abs_of_pos hpos, abs_of_pos (by positivity)]
        exact hle2
      · by_cases hi1 : i = n + 1
        · subst hi1; rw [bwdBase_succ]
          have h1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
          have h2 : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
            rw [div_le_div_iff₀ (by positivity) (by positivity)]; push_cast; linarith
          rw [show ((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k + 1 : ℕ) : ℝ) + 2) -
              (((n + 1 : ℕ) : ℝ) + 1) = 1 / (((k + 1 : ℕ) : ℝ) + 2) by ring,
            show ((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2) - (((n + 1 : ℕ) : ℝ) + 1) =
              1 / ((k : ℝ) + 2) by ring,
            abs_of_pos h1, abs_of_pos (by positivity)]
          linarith
        · rw [bwdBase_other n]
          · linarith [abs_nonneg (((i : ℝ) + 1 + 1 / ((k : ℝ) + 2)) - ((i : ℝ) + 1))]
          · rintro ⟨m, hm⟩
            exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
          · rintro ⟨m, hm⟩
            exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))

private def shift (n : ℕ) : Sp ≃ₜ Sp where
  toFun p := ⟨liftMap (fwdBase n) p.val, liftMap_inCone (fun _ h ↦ fwdBase_inBase n h) p.property⟩
  invFun p := ⟨liftMap (bwdBase n) p.val, liftMap_inCone (fun _ h ↦ bwdBase_inBase n h) p.property⟩
  left_inv := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    apply Subtype.ext
    rcases hp with h0 | ⟨ht0, _, hb⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩; simp [liftMap]
    · simp only [liftMap, ht0.ne', ↓reduceIte]
      rw [mul_div_cancel_left₀ _ ht0.ne', bwd_fwd n hb, mul_div_cancel₀ _ ht0.ne']
  right_inv := fun ⟨⟨u, t⟩, hp⟩ ↦ by
    apply Subtype.ext
    rcases hp with h0 | ⟨ht0, _, hb⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩; simp [liftMap]
    · simp only [liftMap, ht0.ne', ↓reduceIte]
      rw [mul_div_cancel_left₀ _ ht0.ne', fwd_bwd n hb, mul_div_cancel₀ _ ht0.ne']
  continuous_toFun :=
    let ⟨h1, h2, h3⟩ := fwdBase_local n
    continuous_lift_of_local (fun _ h ↦ fwdBase_inBase n h) ((n + 3 : ℕ) : ℝ) (by positivity)
      h1 h2 h3
  continuous_invFun :=
    let ⟨h1, h2, h3⟩ := bwdBase_local n
    continuous_lift_of_local (fun _ h ↦ bwdBase_inBase n h) ((n + 3 : ℕ) : ℝ) (by positivity)
      h1 h2 h3

private theorem not_uniquelyHomogeneous : ¬UniquelyHomogeneousSpace Sp := by
  intro h
  let o : Sp := ⟨(0, 0), Or.inl rfl⟩
  have h1 : shift 0 o = o := Subtype.ext (by simp [shift, liftMap, o])
  have h2 : Homeomorph.refl Sp o = o := rfl
  have heq : shift 0 = Homeomorph.refl Sp :=
    (h.out o o).unique h1 h2
  let pt : Sp := ⟨(1 + 1 / 2, 1), Or.inr ⟨zero_lt_one, le_rfl,
    ⟨0, Or.inr ⟨0, by norm_num⟩⟩⟩⟩
  have hpt := congrArg (fun f : Sp ≃ₜ Sp ↦ (f pt).val.1) heq
  change (liftMap (fwdBase 0) (1 + 1 / 2, 1)).1 = 1 + 1 / 2 at hpt
  simp only [liftMap, one_ne_zero, ↓reduceIte, div_one, one_mul] at hpt
  have h0 : (1 : ℝ) + 1 / 2 = 1 + 1 / (((0 : ℕ) : ℝ) + 2) := by norm_num
  rw [h0, fwdBase_zero] at hpt
  norm_num at hpt

private theorem exists_ball_subset_of_compact {K U : Set Sp} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∃ δ > 0, ∀ p ∈ K, ∀ q : Sp, dist q p < δ → q ∈ U := by
  choose r hr_pos hr_sub using fun p : K ↦
    Metric.isOpen_iff.1 hU p.val (hKU p.property)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun p : K ↦ ball p.val (r p / 2))
    (fun _ ↦ isOpen_ball) (fun x hx ↦ mem_iUnion.2
      ⟨⟨x, hx⟩, mem_ball_self (by linarith [hr_pos ⟨x, hx⟩])⟩)
  by_cases hte : t.Nonempty
  · refine ⟨t.inf' hte (fun p ↦ r p / 2), (Finset.lt_inf'_iff hte).2 fun p _ ↦
      by linarith [hr_pos p], fun p hp q hq ↦ ?_⟩
    obtain ⟨p₀, hp₀t, hp₀⟩ := mem_iUnion₂.1 (ht hp)
    have hδle : t.inf' hte (fun p ↦ r p / 2) ≤ r p₀ / 2 := Finset.inf'_le _ hp₀t
    apply hr_sub p₀
    rw [mem_ball] at hp₀ ⊢
    calc dist q p₀.val ≤ dist q p + dist p p₀.val := dist_triangle q p p₀.val
      _ < t.inf' hte (fun p ↦ r p / 2) + r p₀ / 2 := add_lt_add hq hp₀
      _ ≤ r p₀ / 2 + r p₀ / 2 := by linarith
      _ = r p₀ := by ring
  · refine ⟨1, zero_lt_one, fun p hp _ _ ↦ ?_⟩
    have := ht hp
    rw [Finset.not_nonempty_iff_eq_empty.1 hte] at this
    simp at this

private theorem shift_tendsto :
    @Tendsto ℕ (Sp ≃ₜ Sp) shift atTop
      (@nhds _ (compactOpenHomeoTopology Sp) (Homeomorph.refl Sp)) := by
  let _ : TopologicalSpace (Sp ≃ₜ Sp) := compactOpenHomeoTopology Sp
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  obtain ⟨δ, hδ, hδU⟩ := exists_ball_subset_of_compact hK hU (fun x hx ↦ hKU hx)
  let Kfar : Set Sp := K ∩ {p : Sp | δ / 4 ≤ p.val.1 ∨ δ / 4 ≤ p.val.2}
  have hKfar_compact : IsCompact Kfar :=
    hK.inter_right ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).union
      (isClosed_le continuous_const (continuous_snd.comp continuous_subtypeVal)))
  have hKfar_pos : ∀ p ∈ Kfar, 0 < p.val.2 := by
    rintro ⟨⟨u, t⟩, hp⟩ ⟨_, hfar⟩
    rcases hp with h0 | ⟨ht0, _, _⟩
    · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
      rcases hfar with h | h <;> dsimp only at h <;> linarith
    · exact ht0
  have hratio_cont : ContinuousOn (fun p : Sp ↦ p.val.1 / p.val.2) Kfar :=
    (continuous_fst.comp continuous_subtypeVal).continuousOn.div
      (continuous_snd.comp continuous_subtypeVal).continuousOn
      (fun p hp ↦ (hKfar_pos p hp).ne')
  obtain ⟨R, hR⟩ := (hKfar_compact.image_of_continuousOn hratio_cont).isBounded.subset_closedBall 0
  let M : ℕ := Nat.ceil (max R (4 / δ)) + 2
  filter_upwards [eventually_ge_atTop M] with n hn
  intro ⟨⟨u, t⟩, hp⟩ hpK
  have hmemU : ∀ q : Sp, dist q ⟨(u, t), hp⟩ < δ → q ∈ U := fun q hq ↦ hδU _ hpK q hq
  change shift n ⟨(u, t), hp⟩ ∈ U
  rcases hp with h0 | ⟨ht0, ht1, hb⟩
  · rcases Prod.mk.inj h0 with ⟨rfl, rfl⟩
    exact hmemU _ (by simp [shift, liftMap, hδ])
  · apply hmemU
    change dist (liftMap (fwdBase n) (u, t)) (u, t) < δ
    simp only [liftMap, ht0.ne', ↓reduceIte, Prod.dist_eq, Real.dist_eq, sub_self, abs_zero,
      max_lt_iff]
    refine ⟨?_, hδ⟩
    rcases hb with ⟨i, hi | ⟨k, hk⟩⟩
    · have hfix : fwdBase n (u / t) = u / t := by
        rw [hi]; apply fwdBase_other
        · rintro ⟨k, hk'⟩; exact lim_ne_pt i 0 k (by simpa using hk')
        · rintro ⟨k, hk'⟩; exact lim_ne_pt i (n + 1) k hk'
      rw [hfix, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ
    · by_cases hi0 : i = 0
      · subst hi0; simp only [Nat.cast_zero, zero_add] at hk
        rw [hk, fwdBase_zero]
        by_cases hkn : k < n
        · simp only [hkn, ↓reduceIte, ← hk, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ
        · simp only [hkn, ↓reduceIte]
          have hu_eq : u = t * (1 + 1 / ((k : ℝ) + 2)) := by rw [← hk, mul_div_cancel₀ _ ht0.ne']
          rw [hu_eq, ← mul_sub, abs_mul, abs_of_pos ht0]
          have hsub : |(1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)) - (1 + 1 / ((k : ℝ) + 2))| ≤
              1 / ((n : ℝ) + 2) := by
            have p1 : (0 : ℝ) < 1 / (((k + 1 : ℕ) : ℝ) + 2) := by positivity
            have p2 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
            have hle : 1 / (((k + 1 : ℕ) : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) := by
              rw [div_le_div_iff₀ (by positivity) (by positivity)]; push_cast; linarith
            rw [show (1 + 1 / (((k + 1 : ℕ) : ℝ) + 2)) - (1 + 1 / ((k : ℝ) + 2)) =
              -(1 / ((k : ℝ) + 2) - 1 / (((k + 1 : ℕ) : ℝ) + 2)) by ring, abs_neg,
              abs_of_nonneg (by linarith)]
            have hkn' : (n : ℝ) ≤ (k : ℝ) := by exact_mod_cast not_lt.1 hkn
            have : 1 / ((k : ℝ) + 2) ≤ 1 / ((n : ℝ) + 2) := by
              rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
            linarith
          have hnδ : 1 / ((n : ℝ) + 2) < δ := by
            have hM1 : 4 / δ ≤ (n : ℝ) := by
              have h1 : (Nat.ceil (max R (4 / δ)) : ℝ) ≤ (n : ℝ) := by
                exact_mod_cast (show Nat.ceil (max R (4 / δ)) ≤ n by omega)
              exact (le_max_right R (4 / δ)).trans ((Nat.le_ceil _).trans h1)
            rw [div_lt_iff₀ (by positivity)]
            have : 4 ≤ δ * (n : ℝ) := by
              have := (div_le_iff₀ hδ).1 hM1; linarith
            linarith
          nlinarith
      · by_cases hi1 : i = n + 1
        · subst hi1
          have hnot_far : (⟨(u, t), Or.inr ⟨ht0, ht1, ⟨n + 1, Or.inr ⟨k, hk⟩⟩⟩⟩ : Sp) ∉ Kfar := by
            intro hmem
            have hrb := hR ⟨_, hmem, rfl⟩
            simp only [mem_closedBall_zero_iff, Real.norm_eq_abs] at hrb
            have h1 : (n : ℝ) + 2 < u / t := by
              rw [hk]
              have hkpos : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
              push_cast; linarith
            have h2 : R ≤ (n : ℝ) := by
              have h3 : (Nat.ceil (max R (4 / δ)) : ℝ) ≤ (n : ℝ) := by
                exact_mod_cast (show Nat.ceil (max R (4 / δ)) ≤ n by omega)
              exact (le_max_left R (4 / δ)).trans ((Nat.le_ceil _).trans h3)
            rw [abs_of_pos (by linarith [Nat.cast_nonneg (α := ℝ) n])] at hrb
            linarith
          have hsmall : u < δ / 4 ∧ t < δ / 4 := by
            by_contra hnot
            apply hnot_far
            refine ⟨hpK, ?_⟩
            by_cases hu : δ / 4 ≤ u
            · exact Or.inl hu
            · exact Or.inr (not_lt.1 fun ht' ↦ hnot ⟨not_le.1 hu, ht'⟩)
          have hu_pos : 0 < u := by
            have : 1 ≤ u / t := one_le_of_inBase ⟨n + 1, Or.inr ⟨k, hk⟩⟩
            have := (le_div_iff₀ ht0).1 this
            linarith
          rw [hk, fwdBase_succ]
          split_ifs with hk0
          · have h1 : t * (1 + 1 / ((n : ℝ) + 2)) < δ / 2 := by
              have : 1 / ((n : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) n]
              nlinarith
            have hpos : 0 ≤ t * (1 + 1 / ((n : ℝ) + 2)) := by positivity
            rw [abs_lt]; constructor <;> linarith
          · have hu_eq : u = t * (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) := by
              rw [← hk, mul_div_cancel₀ _ ht0.ne']
            rw [hu_eq, ← mul_sub, abs_mul, abs_of_pos ht0]
            have hdiff : |(((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)) -
                (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2))| ≤ 1 := by
              have p1 : (0 : ℝ) < 1 / (((k - 1 : ℕ) : ℝ) + 2) := by positivity
              have p2 : 1 / (((k - 1 : ℕ) : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) (k - 1)]
              have p3 : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
              have p4 : 1 / ((k : ℝ) + 2) ≤ 1 := by
                rw [div_le_one (by positivity)]; linarith [Nat.cast_nonneg (α := ℝ) k]
              rw [show (((n + 1 : ℕ) : ℝ) + 1 + 1 / (((k - 1 : ℕ) : ℝ) + 2)) -
                  (((n + 1 : ℕ) : ℝ) + 1 + 1 / ((k : ℝ) + 2)) =
                  1 / (((k - 1 : ℕ) : ℝ) + 2) - 1 / ((k : ℝ) + 2) by ring, abs_le]
              constructor <;> linarith
            nlinarith
        · have hfix : fwdBase n (u / t) = u / t := by
            rw [hk]; apply fwdBase_other
            · rintro ⟨m, hm⟩
              exact hi0 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, by simpa using hm⟩))
            · rintro ⟨m, hm⟩
              exact hi1 (inBase_inj_idx (Or.inr ⟨k, rfl⟩) (Or.inr ⟨m, hm⟩))
          rw [hfix, mul_div_cancel₀ _ ht0.ne', sub_self, abs_zero]; exact hδ

private theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp := by
  intro hco
  let _ : TopologicalSpace (Sp ≃ₜ Sp) := compactOpenHomeoTopology Sp
  have hinv : Tendsto (fun n ↦ (shift n).symm) atTop (𝓝 (Homeomorph.refl Sp)) :=
    (hco.continuous_symm.tendsto (Homeomorph.refl Sp)).comp shift_tendsto
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  let seq : OnePoint ℕ → Sp := fun z ↦
    z.elim ⟨(1, 1), Or.inr ⟨zero_lt_one, le_rfl, ⟨0, Or.inl (by norm_num)⟩⟩⟩
      fun k ↦ ⟨(1 + 1 / ((k : ℝ) + 2), 1), Or.inr ⟨zero_lt_one, le_rfl,
        ⟨0, Or.inr ⟨k, by simp⟩⟩⟩⟩
  have hseq_cont : Continuous seq := by
    rw [OnePoint.continuous_iff_from_nat]
    refine tendsto_subtype_rng.2 ?_
    have h0 : Tendsto (fun k : ℕ ↦ (1 : ℝ) / ((k : ℝ) + 2)) atTop (𝓝 0) := by
      have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      refine h.congr fun k ↦ ?_
      dsimp only [Function.comp_apply]
      push_cast; ring_nf
    have h1 : Tendsto (fun k : ℕ ↦ (1 : ℝ) + 1 / ((k : ℝ) + 2)) atTop (𝓝 (1 + 0)) :=
      tendsto_const_nhds.add h0
    rw [add_zero] at h1
    exact h1.prodMk_nhds tendsto_const_nhds
  let K : Set Sp := range seq
  have hK : IsCompact K := isCompact_range hseq_cont
  let U : Set Sp := {p : Sp | 1 / 2 < p.val.2 ∧ p.val.1 < 2 * p.val.2}
  have hU : IsOpen U :=
    (isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_fst.comp continuous_subtypeVal)
        (continuous_const.mul (continuous_snd.comp continuous_subtypeVal)))
  have hKU : MapsTo (Homeomorph.refl Sp).toContinuousMap K U := by
    rintro _ ⟨t, rfl⟩
    cases t with
    | infty => exact ⟨by dsimp [seq]; norm_num, by dsimp [seq]; norm_num⟩
    | coe k =>
      have : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith [Nat.cast_nonneg (α := ℝ) k]
      exact ⟨by dsimp [seq]; norm_num, by dsimp [seq]; linarith⟩
  obtain ⟨n, hn⟩ := (hinv K hK U hU hKU).exists
  have hmem : (shift n).symm (seq (n : OnePoint ℕ)) ∈ U := hn ⟨(n : OnePoint ℕ), rfl⟩
  have hval : ((shift n).symm (seq (n : OnePoint ℕ))).val = (((n + 1 : ℕ) : ℝ) + 1 + 1 / 2, 1) := by
    change liftMap (bwdBase n) (1 + 1 / ((n : ℝ) + 2), 1) = _
    simp only [liftMap, one_ne_zero, ↓reduceIte, div_one, one_mul, bwdBase_zero]
  have hlt : ((shift n).symm (seq (n : OnePoint ℕ))).val.1 <
      2 * ((shift n).symm (seq (n : OnePoint ℕ))).val.2 := hmem.2
  rw [hval] at hlt
  dsimp only at hlt
  push_cast at hlt
  linarith [Nat.cast_nonneg (α := ℝ) n]

/-- Solution to TBE-OP-5113. -/
theorem proved : HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 :=
  ⟨Sp, inferInstance, not_compactOpen, preconnected, inferInstance, inferInstance,
    not_uniquelyHomogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5113
