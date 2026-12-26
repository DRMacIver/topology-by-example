/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBetaBlocks
import Mathlib.Data.Nat.Nth
import Mathlib.Analysis.Real.Cardinality

/-!
# TBE-OP-1902. A counterexample at a singular cardinal

A discrete C*-embedded set can meet only finitely many components.
Otherwise choose one point in each of an increasing sequence of
components. A bounded function alternating between 0 and 1 there
cannot extend continuously at infinity.

Take successively larger index sets so that each one has more points
than all the preceding compactified components together with the
point at infinity. The whole cube consequently has more coordinates
than any discrete C*-embedded set can have points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Function Topology
open scoped OnePoint Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpBeta

private theorem bounded_support {A : ℕ → Type} (D : Set (Space A)) (hd : IsDiscrete D)
    (he : IsCStarEmbedded D) :
    ∃ n : ℕ, ∀ (m : ℕ) (u : Ultrafilter (A m)), ((⟨m, u⟩ : Parts A) : Space A) ∈ D → m < n := by
  classical
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  let p (m : ℕ) := ∃ u : Ultrafilter (A m), ((⟨m, u⟩ : Parts A) : Space A) ∈ D
  by_cases hs : (Set.ofPred p).Finite
  · obtain ⟨N, hN⟩ := hs.bddAbove
    exact ⟨N + 1, fun _ u hu ↦ Nat.lt_succ_of_le (hN ⟨u, hu⟩)⟩
  let j := Nat.nth p
  have hj : StrictMono j := Nat.nth_strictMono hs
  have hj' (n : ℕ) : ∃ u : Ultrafilter (A (j n)),
      ((⟨j n, u⟩ : Parts A) : Space A) ∈ D := Nat.nth_mem_of_infinite hs n
  choose u hu using hj'
  let v (n : ℕ) : D := ⟨_, hu n⟩
  have hv : Injective v := by
    intro a b h
    have h' : ((⟨j a, u a⟩ : Parts A) : Space A) = ((⟨j b, u b⟩ : Parts A) : Space A) :=
      congrArg Subtype.val h
    exact hj.injective (congrArg Sigma.fst (OnePoint.coe_injective h'))
  let F (x : D) : ℝ := if x ∈ range (fun k : ℕ ↦ v (2 * k)) then 0 else 1
  have hb (x : D) : |F x| ≤ 1 := by unfold F; split <;> norm_num
  obtain ⟨g, hg⟩ := he ⟨F, continuous_of_discreteTopology⟩ ⟨1, hb⟩
  obtain ⟨C, -, hc, hC⟩ := OnePoint.continuousAt_infty.mp
    (g.continuous.continuousAt (x := ∞)) (Metric.ball (g ∞) (1 / 3))
    (Metric.ball_mem_nhds _ (by norm_num))
  obtain ⟨s, t, hfin, -, heq⟩ := IsCompact.sigma_exists_finite_sigma_eq C hc
  obtain ⟨N, hN⟩ := hfin.bddAbove
  have small (n : ℕ) (hn : N < n) : |F (v n) - g ∞| < 1 / 3 := by
    have hx : (⟨j n, u n⟩ : Parts A) ∉ C := by
      rw [← heq]
      intro h
      exact (hn.trans_le (hj.id_le n)).not_ge (hN h.1)
    have h : g (v n) = F (v n) := hg (v n)
    rw [← h, ← Real.dist_eq]
    exact Metric.mem_ball.mp (hC hx)
  have h₀ := small (2 * (N + 1)) (by omega)
  have h₁ := small (2 * (N + 1) + 1) (by omega)
  have hzero : F (v (2 * (N + 1))) = 0 := ite_eq_left ⟨N + 1, rfl⟩
  have hone : F (v (2 * (N + 1) + 1)) = 1 := by
    apply ite_eq_right
    rintro ⟨k, h⟩
    have := hv h
    omega
  rw [hzero, abs_lt] at h₀
  rw [hone, abs_lt] at h₁
  exfalso
  linarith

private abbrev Prefix (A : ℕ → Type) (n : ℕ) :=
  Option (Σ i : Fin n, Ultrafilter (A i.val))

private def labels (n : ℕ) : Type :=
  Nat.strongRecOn n (motive := fun _ ↦ Type) fun m prev ↦
    ℝ × Set (Option (Σ i : Fin m, Ultrafilter (prev i.val i.isLt)))

private theorem labels_eq (n : ℕ) : labels n = (ℝ × Set (Prefix labels n)) := by
  rw [labels, Nat.strongRecOn_eq]
  rfl

private def incl (n : ℕ) : ℝ × Set (Prefix labels n) ↪ (Σ i, labels i) :=
  (Equiv.cast (labels_eq n).symm).toEmbedding.trans ⟨Sigma.mk n, sigma_mk_injective⟩

/-- TBE-OP-1902. At a singular index cardinal of countable cofinality
the continuous surjection need not yield a discrete C*-embedded subset
of that cardinality. -/
public theorem op1902 : ¬ TkachukCpVol4.CompactCpMapsOntoCubeDiscreteCStarEmbedded := by
  intro h
  let I := Σ i, labels i
  have hu : ¬ Countable I := by
    intro hc
    have hi : Injective (fun x : ℝ ↦ incl 0 (x, ∅)) :=
      fun _ _ e ↦ congrArg Prod.fst ((incl 0).injective e)
    exact Cardinal.not_countable_real (countable_univ_iff.mpr hi.countable)
  have : WeaklyLocallyCompactSpace (Parts labels) := by
    constructor
    rintro ⟨n, x⟩
    exact ⟨range (Sigma.mk n), isCompact_range continuous_sigmaMk,
      isOpen_range_sigmaMk.mem_nhds ⟨x, rfl⟩⟩
  obtain ⟨D, hd, he, hcard⟩ := h (Space labels) I inferInstance inferInstance inferInstance
    hu (onto labels)
  obtain ⟨n, hn⟩ := bounded_support D hd he
  let f (w : Prefix labels n) : Space labels :=
    w.elim ∞ (fun i ↦ ((⟨i.1.val, i.2⟩ : Parts labels) : Space labels))
  have hD : D ⊆ range f := by
    intro x hx
    induction x using OnePoint.rec with
    | infty => exact ⟨none, rfl⟩
    | coe x =>
      rcases x with ⟨m, u⟩
      exact ⟨some ⟨⟨m, hn m u hx⟩, u⟩, rfl⟩
  have hsmall : #I ≤ #(Prefix labels n) := by
    rw [← hcard]
    exact (Cardinal.mk_le_mk_of_subset hD).trans Cardinal.mk_range_le
  have hi : Injective (fun s : Set (Prefix labels n) ↦ incl n (0, s)) :=
    fun _ _ e ↦ congrArg Prod.snd ((incl n).injective e)
  have hbig := (Cardinal.mk_le_of_injective hi).trans hsmall
  rw [Cardinal.mk_set] at hbig
  exact (Cardinal.cantor _).not_ge hbig

end TopologyByExample.OpenProblems.Resolved.CpBeta
