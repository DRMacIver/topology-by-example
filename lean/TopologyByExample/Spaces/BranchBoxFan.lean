/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxCells
public import TopologyByExample.Spaces.BranchBoxOmitted
public import TopologyByExample.Theorems.AlphaProperties

/-!
# A fan obstruction to the fourth α-property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

namespace Copy

variable (E : Copy) (A : Set Branch) (e : ℕ → ℕ × Word)

/-- Each position offers one word. Accept the offer exactly on word
classes certifying that the first true bit in row m is at k. -/
def point (m k : ℕ) : Space A := by
  classical
  exact UniformFun.ofFun fun i ↦
    let (n, w) := e i
    if E.cell m k n w then ⟨n, w, Nat.pair m k + 1⟩ else ⟨n, blank n, 0⟩

theorem rows (m : ℕ) : Tendsto (E.point A e m) atTop (𝓝 (vacant A e)) := by
  classical
  rw [tendsto_def]
  intro U hu
  obtain ⟨N, F, hf, h⟩ := Space.basis.mp hu
  filter_upwards [eventually_ge_atTop N,
    (eventually_all_finite hf).mpr (fun a _ ↦ E.misses a m)] with k hk ht
  refine h _ fun i ↦ ?_
  obtain ⟨n, w, hi⟩ : ∃ n w, e i = (n, w) := ⟨_, _, rfl⟩
  simp only [Space.coord, vacant, point, UniformFun.toFun_ofFun, hi]
  split
  · next hw =>
    refine ⟨rfl, fun hn ↦ (Nat.not_lt.mpr (hk.trans hw.1) hn).elim,
      fun a ha ↦ iff_of_false (never _ _) ?_⟩
    change w ≠ word a n
    rintro rfl
    exact ht a ha n hw
  · exact Letter.agrees.refl _ _ _

variable {e} (he : Surjective e)

include he in
theorem distinct (m j k l : ℕ) (h : E.point A e m k = E.point A e j l) : m = j ∧ k = l := by
  classical
  obtain ⟨t, ht⟩ := first_all (fun _ ↦ k)
  obtain ⟨n, hn⟩ := E.find_cell (ht m)
  obtain ⟨i, hi⟩ := he (n, word (E.code t) n)
  have hd := congrArg (fun x : Space A ↦ (x.coord i).datum) h
  simp only [Space.coord, point, UniformFun.toFun_ofFun, hi, ite_eq_left hn] at hd
  split at hd
  · exact Nat.pair_eq_pair.mp (Nat.succ.inj hd)
  · exact (Nat.succ_ne_zero _ hd).elim

variable {A}

include he in
theorem diagonal (ha : range E.code ⊆ A) (d : ℕ → ℕ) :
    ∃ U ∈ 𝓝 (vacant A e), ∀ m, E.point A e m (d m) ∉ U := by
  classical
  obtain ⟨t, ht⟩ := first_all d
  let a : A := ⟨E.code t, ha (mem_range_self _)⟩
  refine ⟨_, (Space.clopen (vacant A e) 0 (finite_singleton a)).isOpen.mem_nhds
    (Space.agree.refl _ _ _), fun m h ↦ ?_⟩
  obtain ⟨n, hn⟩ := E.find_cell (ht m)
  obtain ⟨i, hi⟩ := he (n, word (E.code t) n)
  have hh := (h i).2.2 a (mem_singleton _)
  simp only [Letter.tests, Space.coord, vacant, point, UniformFun.toFun_ofFun,
    hi, ite_eq_left hn] at hh
  exact never n a (hh.mpr rfl)

theorem not_four (ha : range E.code ⊆ A) : ¬Alpha.Space .four (Space A) := by
  obtain ⟨u, hu⟩ := exists_surjective_nat (ℕ × Word)
  exact Alpha.not_four_of_fan (vacant A u) (E.point A u)
    (E.distinct A hu) (E.rows A u) (E.diagonal hu ha)

end Copy

end TopologyByExample.BranchBox
