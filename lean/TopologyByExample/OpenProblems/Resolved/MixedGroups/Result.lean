/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Obstruction
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Neither factor need admit a countably compact group topology

The divisible part has countably infinite two-torsion. The reduced quotient
is torsion of unbounded exponent. Both obstructions are compatible with the
existence of a countably compact group topology on the entire group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology Multiplicative

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

open Opit2Ch38To55

namespace Example

/-- Projection with kernel equal to the divisible part. -/
def π : Multiplicative V →* Multiplicative R :=
  (AddMonoidHom.snd D R).toMultiplicative

theorem maximal : IsMaxDivisibleSubgroup π.ker := by
  constructor
  · intro x hx n hn
    obtain ⟨y, hy⟩ := divisible hn x.toAdd.1
    have hx' : x.toAdd.2 = 0 := hx
    refine ⟨ofAdd (y, 0), rfl, toAdd.injective ?_⟩
    rw [toAdd_pow]
    exact Prod.ext hy ((smul_zero n : n • (0 : R) = 0).trans hx'.symm)
  · intro H h x hx
    apply reduced_of_divisible (y := x.toAdd.2)
    intro n hn
    obtain ⟨y, _, he⟩ := h x hx n hn
    refine ⟨y.toAdd.2, ?_⟩
    rw [← he, toAdd_pow]
    rfl

/-- The two-torsion subgroup of the divisible kernel. -/
def K := (powMonoidHom (α := π.ker) 2).ker

theorem countable_K : Countable K := by
  let g (x : K) := x.val.val.toAdd.1.2
  have hz (x : K) : x.val.val.toAdd.1.1 = 0 := by
    have he : x.val.val ^ 2 = 1 := congrArg Subtype.val (show x.val ^ 2 = 1 from x.property)
    have h : (2 : ℕ) • x.val.val.toAdd.1.1 = 0 := by
      have h' := congrArg toAdd he
      rw [toAdd_pow] at h'
      exact congrArg (fun y : V ↦ y.1.1) h'
    simpa only [nsmul_eq_mul, Nat.cast_ofNat, mul_eq_zero, OfNat.ofNat_ne_zero,
      false_or] using h
  have hp (x : K) : x.val.val.toAdd.2 = 0 := x.val.property
  have hi : Injective g := fun x y he ↦ Subtype.ext (Subtype.ext (toAdd.injective
    (Prod.ext (Prod.ext ((hz x).trans (hz y).symm) he) ((hp x).trans (hp y).symm))))
  exact hi.countable

theorem infinite_K : Infinite K := by
  let u (n : ℕ) : π.ker := ⟨ofAdd ((0, Finsupp.single n (point 2)), 0), rfl⟩
  have hu (n : ℕ) : u n ∈ K := by
    change u n ^ 2 = 1
    apply Subtype.ext
    rw [Subgroup.coe_pow, Subgroup.coe_one]
    apply toAdd.injective
    rw [toAdd_pow]
    change (2 : ℕ) • (((0, Finsupp.single n (point 2)), 0) : V) = 0
    simp [Prod.smul_mk, Finsupp.smul_single, kill_point (show 0 < 2 by decide)]
  let f (n : ℕ) : K := ⟨u n, hu n⟩
  apply Infinite.of_injective f
  intro n m h
  by_contra hne
  have he := congrArg (fun x : K ↦ x.val.val.toAdd.1.2 n) h
  change (Finsupp.single n (point 2)) n = (Finsupp.single m (point 2)) n at he
  rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne] at he
  have ho := order_point (show 0 < 2 by decide)
  simp [he] at ho

theorem no_kernel :
    ¬ ∃ t : TopologicalSpace π.ker, @IsTopologicalGroup π.ker t _ ∧
      @T2Space π.ker t ∧ @CountablyCompactSpace π.ker t := by
  rintro ⟨t, htop, ht, hc⟩
  have hclosed : IsClosed (K : Set π.ker) :=
    isClosed_eq (continuous_id.pow 2) continuous_const
  exact (not_finite_iff_infinite.mpr infinite_K) (finite_closed_of_countable K countable_K hclosed)

theorem no_quotient :
    ¬ ∃ t : TopologicalSpace (Multiplicative R), @IsTopologicalGroup (Multiplicative R) t _ ∧
      @T2Space (Multiplicative R) t ∧ @CountablyCompactSpace (Multiplicative R) t := by
  rintro ⟨t, htop, ht, hc⟩
  have h (x : Multiplicative R) : ∃ n : ℕ, 0 < n ∧ x ^ n = 1 := by
    obtain ⟨n, hn, hx⟩ := torsion x.toAdd
    exact ⟨n, hn, toAdd.injective (by rw [toAdd_pow]; exact hx)⟩
  obtain ⟨n, hn, he⟩ := bounded_exponent h
  have hy : n • generator n 0 = 0 := by
    have hx := congrArg toAdd (he (ofAdd (generator n 0)))
    rw [toAdd_pow] at hx
    exact hx
  have hz := congrArg (fun x : R ↦ x.val (n, 0)) hy
  change (n • Finsupp.single (n, (0 : ℝ)) (point (n + 1))) (n, 0) = 0 at hz
  rw [Finsupp.smul_apply, Finsupp.single_eq_same] at hz
  have hd := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hz
  rw [order_point (show 0 < n + 1 by omega)] at hd
  exact (Nat.not_succ_le_self n) (Nat.le_of_dvd hn hd)

end Example

open Example

/-- TBE-OP-2833. Both parts of a countably compactable abelian group can
fail to admit any countably compact Hausdorff group topology. -/
theorem op2833 : ¬ DikranjanShakhmatovDivisibleOrReducedInClassC := by
  intro h
  obtain ⟨t, _, -, -, hg, ht, hc, -⟩ := has_topology
  have htop : @IsTopologicalGroup (Multiplicative V) t _ := inferInstance
  exact (h (Multiplicative V) ⟨t, htop, ht, hc⟩ π.ker (Multiplicative R) π
    maximal (fun y ↦ ⟨ofAdd (0, y.toAdd), rfl⟩) (fun _ ↦ Iff.rfl)).elim no_kernel no_quotient

end TopologyByExample.OpenProblems.Resolved.MixedGroups
