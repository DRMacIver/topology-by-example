/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4380.Spaces
public import TopologyByExample.OpenProblems.Solutions.TbeOp2253.Reconstruct

/-!
# Order facts about Johnstone's dcpo

For Johnstone's dcpo `J = ℕ × (ℕ ∪ {∞})` (the type `JPt` of `TbeOp4380`, with
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`) we prove:

* `JPt.isDcpo`: `J` is a dcpo;
* `JPt.exists_isLUB_of_ordIrred`: every irreducible set (with respect to Scott-closed sets) that
  is bounded above has a supremum;
* principal ideals of points `(m, n)` with `n` finite are finite, and `(m, 0)` is minimal;
* `JPt.eq_inf_of_unbounded`: an element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`.

The second item is the one-factor case of the strong completeness used by Chen and He
(arXiv:2609.40191, preprint, Section 4.2, where it is derived from quasicontinuity of the
principal ideals of `J`); the case analysis here is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt

/-- A finite nonempty directed set has a greatest element. -/
theorem exists_isGreatest_of_finite_directed {X : Type*} [PartialOrder X] {d : Set X}
    (hfin : d.Finite) (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d) :
    ∃ g, IsGreatest d g := by
  obtain ⟨g, hg⟩ := hfin.exists_maximal hne
  exact ⟨g, hg.1, fun x hx ↦ by
    obtain ⟨c, hc, hgc, hxc⟩ := hdir g hg.1 x hx
    exact hxc.trans (hg.2 hc hgc)⟩

namespace JPt

/-- The points `(m, ∞)` are maximal. -/
theorem eq_of_inf_le {m : ℕ} {y : JPt} (h : inf m ≤ y) : y = inf m := by
  cases y with
  | fin m' n' => exact absurd h not_inf_le_fin
  | inf m' => rw [inf_le_inf_iff.1 h]

/-- The points below `(m, n)` with `n` finite are the `(m, k)` with `k ≤ n`. -/
theorem le_fin_iff {x : JPt} {m n : ℕ} : x ≤ fin m n ↔ ∃ k ≤ n, x = fin m k := by
  cases x with
  | fin m' k =>
    rw [fin_le_fin_iff]
    constructor
    · rintro ⟨rfl, hk⟩; exact ⟨k, hk, rfl⟩
    · rintro ⟨k', hk', h⟩
      cases h
      exact ⟨rfl, hk'⟩
  | inf m' =>
    simp only [not_inf_le_fin, false_iff]
    rintro ⟨k, -, h⟩
    cases h

/-- `(m, 0)` is minimal. -/
theorem eq_of_le_fin_zero {x : JPt} {m : ℕ} (h : x ≤ fin m 0) : x = fin m 0 := by
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 h
  rw [Nat.le_zero.1 hk]

/-- Principal ideals of points with finite second coordinate are finite. -/
theorem finite_Iic_fin (m n : ℕ) : (Iic (fin m n)).Finite := by
  refine ((finite_Iic n).image (fun k ↦ fin m k)).subset ?_
  intro x hx
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 hx
  exact ⟨k, hk, rfl⟩

/-- An element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`. -/
theorem eq_inf_of_unbounded {m : ℕ} {v : JPt} (h : ∀ N, ∃ k, N ≤ k ∧ fin m k ≤ v) :
    v = inf m := by
  cases v with
  | fin m' n' =>
    obtain ⟨k, hk, hle⟩ := h (n' + 1)
    rw [fin_le_fin_iff] at hle
    omega
  | inf m' =>
    obtain ⟨k, hk, hle⟩ := h (m' + 1)
    rw [fin_le_inf_iff] at hle
    rcases hle with rfl | hle
    · rfl
    · omega

/-- Two points with finite second coordinate and a common upper bound with finite second
coordinate lie in the same column. -/
theorem col_eq_of_le_fin {m k m' k' m'' j : ℕ} (h₁ : fin m k ≤ fin m'' j)
    (h₂ : fin m' k' ≤ fin m'' j) : m = m' := by
  rw [fin_le_fin_iff] at h₁ h₂
  omega

/-- A nonempty directed set of points with finite second coordinates lies in one column. -/
theorem exists_col_of_directed {d : Set JPt} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)
    (hfin : ∀ m, inf m ∉ d) : ∃ m, ∀ x ∈ d, ∃ k, x = fin m k := by
  obtain ⟨x₀, hx₀⟩ := hne
  cases x₀ with
  | inf m => exact absurd hx₀ (hfin m)
  | fin m n₀ =>
    refine ⟨m, fun x hx ↦ ?_⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hx₀ x hx
    cases c with
    | inf m'' => exact absurd hc (hfin m'')
    | fin m'' j =>
      cases x with
      | inf m' => exact absurd h₂ not_inf_le_fin
      | fin m' k => exact ⟨k, by rw [col_eq_of_le_fin h₂ h₁]⟩

/-- A lower set of points with finite second coordinates bounded by `M` is Scott-closed. -/
theorem scottClosed_of_bounded {G : Set JPt} (hG : IsLowerSet G) (M : ℕ)
    (hb : ∀ x ∈ G, ∃ m k, k ≤ M ∧ x = fin m k) : ScottClosed G := by
  refine ⟨hG, fun d hd hne hdir a ha ↦ ?_⟩
  have hfin : ∀ m, inf m ∉ d := fun m hm ↦ by
    obtain ⟨_, _, _, h⟩ := hb _ (hd hm)
    cases h
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hfin
  have hsub : d ⊆ Iic (fin m M) := fun x hx ↦ by
    obtain ⟨k, rfl⟩ := hm x hx
    obtain ⟨m', k', hk', h⟩ := hb _ (hd hx)
    cases h
    exact ⟨rfl, hk'⟩
  exact hd (mem_of_finite_directed ((finite_Iic_fin m M).subset hsub) hne hdir ha)

/-- Johnstone's dcpo is a dcpo. -/
theorem isDcpo : IsDcpo JPt := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  by_cases hinf : ∃ m, inf m ∈ d
  · obtain ⟨m, hm⟩ := hinf
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ hu _ hm⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hm x hx
    rw [eq_of_inf_le h₁] at h₂
    exact h₂
  push Not at hinf
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hinf
  by_cases hbd : ∃ N, ∀ x ∈ d, x ≤ fin m N
  · obtain ⟨N, hN⟩ := hbd
    obtain ⟨g, hg⟩ := exists_isGreatest_of_finite_directed
      ((finite_Iic_fin m N).subset fun x hx ↦ hN x hx) hne hdir
    exact ⟨g, fun x hx ↦ hg.2 hx, fun u hu ↦ hu g hg.1⟩
  · push Not at hbd
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hm x hx
      exact Or.inl rfl
    · refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxN⟩ := hbd N
      obtain ⟨k, rfl⟩ := hm x hx
      refine ⟨k, ?_, hu _ hx⟩
      by_contra hk
      exact hxN ⟨rfl, by omega⟩

/-- **Bounded irreducible sets in Johnstone's dcpo have suprema.** -/
theorem exists_isLUB_of_ordIrred {S : Set JPt} (hS : OrdIrred S) {u : JPt}
    (hu : S ⊆ Iic u) : ∃ a, IsLUB S a := by
  by_cases hinf : ∃ m, inf m ∈ S
  · obtain ⟨m, hm⟩ := hinf
    have hum : u = inf m := eq_of_inf_le (hu hm)
    exact ⟨inf m, (IsGreatest.isLUB ⟨hm, fun x hx ↦ hum ▸ hu hx⟩)⟩
  push Not at hinf
  have hfin : ∀ x ∈ S, ∃ m k, x = fin m k := fun x hx ↦ by
    cases x with
    | fin m k => exact ⟨m, k, rfl⟩
    | inf m => exact absurd hx (hinf m)
  by_cases hbd : ∃ M, ∀ x ∈ S, ∃ m k, k ≤ M ∧ x = fin m k
  · obtain ⟨M, hM⟩ := hbd
    obtain ⟨s₀, hs₀⟩ := hS.1
    obtain ⟨p, h₀, rfl⟩ := hfin s₀ hs₀
    let G₁ : Set JPt := {x | ∃ k, k ≤ M ∧ x = fin p k}
    let G₂ : Set JPt := {x | ∃ m k, k ≤ M ∧ m ≠ p ∧ x = fin m k}
    have hG₁ : ScottClosed G₁ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M fun x ⟨k, hk, hx⟩ ↦ ⟨p, k, hk, hx⟩
      obtain ⟨k, hk, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨k', hk'.trans hk, rfl⟩
    have hG₂ : ScottClosed G₂ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M
        fun x ⟨m, k, hk, _, hx⟩ ↦ ⟨m, k, hk, hx⟩
      obtain ⟨m, k, hk, hmp, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨m, k', hk'.trans hk, hmp, rfl⟩
    have hcov : S ⊆ G₁ ∪ G₂ := fun x hx ↦ by
      obtain ⟨m, k, hk, rfl⟩ := hM x hx
      by_cases hmp : m = p
      · exact Or.inl ⟨k, hk, by rw [hmp]⟩
      · exact Or.inr ⟨m, k, hk, hmp, rfl⟩
    rcases hS.2 G₁ G₂ hG₁ hG₂ hcov with h | h
    · have hsub : S ⊆ Iic (fin p M) := fun x hx ↦ by
        obtain ⟨k, hk, rfl⟩ := h hx
        exact ⟨rfl, hk⟩
      obtain ⟨g, hg⟩ := ((finite_Iic_fin p M).subset hsub).exists_maximal ⟨_, hs₀⟩
      refine ⟨g, IsGreatest.isLUB ⟨hg.1, fun x hx ↦ ?_⟩⟩
      obtain ⟨k, -, rfl⟩ := h hx
      obtain ⟨j, -, rfl⟩ := h hg.1
      rcases le_total k j with hkj | hjk
      · exact ⟨rfl, hkj⟩
      · exact hg.2 hx ⟨rfl, hjk⟩
    · obtain ⟨m, k, -, hmp, h'⟩ := h hs₀
      cases h'
      exact absurd rfl hmp
  · push Not at hbd
    cases u with
    | fin m' n' =>
      obtain ⟨x, hx, hxM⟩ := hbd n'
      obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 (hu hx)
      exact (hxM m' k hk rfl).elim
    | inf m' =>
      refine ⟨inf m', fun x hx ↦ hu hx, fun v hv ↦ ?_⟩
      refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxM⟩ := hbd (max N m')
      obtain ⟨p, k, rfl⟩ := hfin x hx
      have hk : max N m' < k := by
        by_contra hk
        exact hxM p k (by omega) rfl
      have hp : p = m' := by
        rcases (fin_le_inf_iff.1 (hu hx)) with h | h
        · exact h
        · omega
      subst hp
      exact ⟨k, by omega, hv hx⟩

end JPt

end TopologyByExample.OpenProblems.Solutions.TbeOp2253
