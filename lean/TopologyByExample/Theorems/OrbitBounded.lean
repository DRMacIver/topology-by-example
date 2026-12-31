/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitCycles
public import TopologyByExample.Theorems.GridProperties

/-!
# Continuous functions on orbits of torsion homeomorphism groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

noncomputable section

open Function

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
  [TorsionHomeomorphismGroup X]

/-- An unbounded function on a single orbit supplies clopen patches in
successively higher disjoint bands. -/
theorem bounded_on_orbit (g : C(X, ℝ)) (x : X) :
    BddAbove (range fun f : X ≃ₜ X => g (f x)) := by
  classical
  by_contra hn
  have next (t : ℝ) : ∃ f : X ≃ₜ X, t < g (f x) := by
    obtain ⟨_, ⟨f, rfl⟩, hf⟩ := not_bddAbove_iff.mp hn t
    exact ⟨f, hf⟩
  choose pick hp using next
  let t : ℕ → ℝ := Nat.rec 0 fun _ b => g (pick b x) + 1
  let f (n : ℕ) := pick (t n)
  have step (n) : t (n + 1) = g (f n x) + 1 := rfl
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun n => by
    rw [step]
    exact (hp _).trans (lt_add_one _)
  have bound (n : ℕ) : (n : ℝ) ≤ t n := by
    induction n with
    | zero => simp [t]
    | succ n ih =>
      rw [Nat.cast_succ, step]
      exact add_le_add_left (ih.trans (hp _).le) _
  have hb := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp ‹_›
  have patch (n : ℕ) : ∃ U, IsClopen U ∧ f n x ∈ U ∧ U ⊆ g ⁻¹' Ioo (t n) (t (n+1)) := by
    apply hb.exists_subset_of_mem_open _ (isOpen_Ioo.preimage g.continuous)
    exact ⟨hp _, by rw [step]; exact lt_add_one _⟩
  choose D hc hx hs using patch
  have disj {m n} (hmn : m < n) : Disjoint (D m) (D n) := by
    refine disjoint_left.mpr fun y hy hz => ?_
    exact (hs n hz).1.not_ge ((hs m hy).2.le.trans (ht.monotone hmn))
  apply LongCycles.no_escaping_orbit x f D (fun _ _ h => h.lt_or_gt.elim disj
    fun h => (disj h).symm) hc hx
  intro q
  obtain ⟨N, hN⟩ := exists_nat_gt (g q)
  refine ⟨g ⁻¹' Iio (N : ℝ), (isOpen_Iio.preimage g.continuous).mem_nhds hN, ?_⟩
  filter_upwards [eventually_ge_atTop N] with n hn y hy hd
  exact (show g y < N from hy).not_ge
    ((Nat.cast_le.mpr hn).trans ((bound n).trans (hs n hd).1.le))

variable [FinitelyManyOrbitsSpace X]

private theorem bounded (g : C(X, ℝ)) : BddAbove (range g) := by
  let Q := Quotient (homeoOrbitSetoid X)
  have : Finite Q := FinitelyManyOrbitsSpace.out (X := X)
  choose M hM using fun q : Q => bounded_on_orbit g q.out
  obtain ⟨b, hb⟩ := (finite_range M).bddAbove
  refine ⟨b, ?_⟩
  rintro _ ⟨x, rfl⟩
  let q : Q := Quotient.mk _ x
  obtain ⟨f, hf⟩ : ∃ f : X ≃ₜ X, f q.out = x := Quotient.exact (Quotient.out_eq q)
  exact (hM q (show g x ∈ range (fun e : X ≃ₜ X => g (e q.out)) from
    ⟨f, congrArg g hf⟩)).trans (hb (mem_range_self q))

/-- Finitely many orbits turn the separate bounds into a global one. -/
theorem pseudocompact_of_finiteOrbits_torsion : PseudocompactSpace X := by
  refine ⟨fun g => ⟨bounded g, ?_⟩⟩
  obtain ⟨b, hb⟩ := bounded (-g)
  refine ⟨-b, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (show -g x ≤ b from hb (mem_range_self x))

end

end TopologyByExample.HomeoGroups
