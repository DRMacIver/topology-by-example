/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Bounded
public import TopologyByExample.Theorems.MinimalPowers.Uniform
public import TopologyByExample.Theorems.MinimalPowers.Ideal

/-!
# A uniform bound away from finitely many coordinates

If supports vanish pointwise, every character evaluates trivially on the tail of the
sequence. The binary subproduct lemma therefore supplies a uniform exponent on at least
one of those supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

variable {J : Type} (ι : Dual K →+ J →₀ ℚ)

theorem meets_bounded (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (he : Essential G) (S : ℕ → Set J) (hs : ∀ j, ∀ᶠ n in atTop, j ∉ S n) :
    ∃ n, Bounded ι G p (S n) := by
  classical
  by_contra! h
  unfold Bounded at h
  push Not at h
  choose f hf using fun n ↦ h n (n + n)
  let x (n : ℕ) := onCoordinates ι (S n) (f n)
  have hx (n : ℕ) : Primary p (x n) := primary_onCoordinates _ _ _
  apply absurd (diagonal_power hp hc he x hx ?_) (not_exists.mpr hf)
  intro χ
  have hh : ∀ᶠ n in atTop, χ (x n) = 1 := by
    filter_upwards [eventually_project_zero hs (ι (Additive.ofMul χ))] with n hn
    change ev (onCoordinates ι (S n) (f n)) (Additive.ofMul χ) = 0
    rw [ev_onCoordinates, hn, map_zero, AddSubgroup.coe_zero]
  obtain ⟨r, hr⟩ := eventually_atTop.1 hh
  choose m hm using fun n ↦ hx n χ
  refine ⟨(Finset.range r).sup m, fun i ↦ ?_⟩
  rcases lt_or_ge i r with hi | hi
  · exact later_pow (hm i) (Finset.le_sup (f := m) (Finset.mem_range.mpr hi))
  rw [hr _ hi, one_pow]

theorem bounded_off_finite (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (he : Essential G) (hj : BelowMeasurable J) :
    ∃ E : Set J, E.Finite ∧ Bounded ι G p Eᶜ :=
  finite_exceptions hj _ (fun h h' ↦ h'.mono h) (fun h k ↦ h.union k)
    (meets_bounded ι hp hc he)

variable {ι}

theorem Bounded.includes {S : Set J} (h : Bounded ι G p S) (hp : p.Prime)
    (f : (J →₀ ℚ) →+ roots p) : onCoordinates ι S f ∈ G := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨g, hg⟩ := root_hom (pow_ne_zero n hp.ne_zero) f
  have hh : onCoordinates ι S f = onCoordinates ι S g ^ (p ^ n) := by
    apply eq_of_ev
    intro a
    rw [ev_onCoordinates, ev_pow, ev_onCoordinates, ← hg]
    rfl
  exact hh.symm ▸ hn g

theorem Bounded.contains {S : Set J} (h : Bounded ι G p S) (hp : p.Prime)
    (hc : IsCountablyCompact (G : Set K)) (f : (J →₀ ℚ) →+ Angles) :
    point (f.comp ((project S).comp ι)) ∈ G := by
  obtain ⟨g, hg⟩ := sum_approximation hp f
  refine seq_closed hc (fun n ↦ h.includes hp (g n)) (tendsto_chars fun χ ↦ ?_)
  let a := Additive.ofMul χ
  change Tendsto (fun n ↦ ev (onCoordinates ι S (g n)) a) atTop (𝓝 (ev (point _) a))
  simp only [ev_onCoordinates, ev_point, AddMonoidHom.comp_apply]
  exact hg _

end TopologyByExample.MinimalPowers
