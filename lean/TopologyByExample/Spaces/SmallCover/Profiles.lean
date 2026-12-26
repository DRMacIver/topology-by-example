/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubeManifold
public import TopologyByExample.Spaces.SmallCover.OddCube
public import TopologyByExample.Theorems.LefschetzParity
public import TopologyByExample.Theorems.RankOneHomology
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWTorus
import TopologyByExample.Theorems.HomologyRank

/-!
# Asphericity and torsion on two small covers

Both cubical quotients are compact connected aspherical four-manifolds with
nonabelian fundamental group. On the join of two pentagons the quotient has
first Betti number one, but a noncyclic abelian covering group. This detects
torsion in first integral homology. Its rational homology also shows that
all self-maps admitting a homotopy left inverse have fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes

namespace CubeManifold

attribute [local instance] small_cw small_connected small_rational

/-- The quotient of the compact cubical space is compact. -/
theorem small_compact : CompactSpace Small := inferInstance

theorem small_preconnected : PreconnectedSpace Small := inferInstance

theorem small_nonempty : Nonempty Small := inferInstance

/-- Infinite fundamental group and finite abelianization. -/
theorem small_nonabelian : ¬AbelianFundamentalGroupSpace Small := by
  intro h
  have := cw_compact_finitelyGeneratedHomology (X := Small)
  exact small_infinite rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup

end CubeManifold

namespace OddCube

open CubeManifold

attribute [local instance] odd_cw odd_connected

/-- The quotient of the compact cubical space is compact. -/
theorem odd_compact : CompactSpace Odd := inferInstance

theorem odd_preconnected : PreconnectedSpace Odd := inferInstance

theorem odd_nonempty : Nonempty Odd := inferInstance

/-- The quotient inherits asphericity from its cubical cover. -/
theorem odd_aspherical : AsphericalSpace Odd :=
  base_aspherical (fun _ _ ↦ rel_symm) group_free

/-- The group of sign changes has exponent two and at least two
distinct nonidentity elements. -/
theorem noncyclic : ¬IsCyclic group := by
  intro h
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := group)
  have hg₂ : g ^ (2 : ℤ) = 1 := by
    rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, pow_two]
    exact Subtype.ext (funext fun v ↦ Int.units_mul_self (g.val v))
  have uniq (v : group) (hv : v ≠ 1) : v = g := by
    obtain ⟨z, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg v)
    rcases Int.even_or_odd' z with ⟨k, hk | hk⟩
    · rw [hk, zpow_mul, hg₂, one_zpow] at hv
      contradiction
    · rw [hk, zpow_add, zpow_mul, hg₂, one_zpow, one_mul, zpow_one]
  let a : group := ⟨word {1, 2}, word_mem _ (by decide)⟩
  let b : group := ⟨word {0, 1, 3}, word_mem _ (by decide)⟩
  have ha : a.val 1 ≠ 1 := by simp [a, word]
  have hb : b.val 1 ≠ 1 := by simp [b, word]
  have he : a = b := (uniq a (fun h ↦ ha (congrFun (congrArg Subtype.val h) 1))).trans
    (uniq b (fun h ↦ hb (congrFun (congrArg Subtype.val h) 1))).symm
  exact (show a.val 0 ≠ b.val 0 by simp [a, b, word]) (congrFun (congrArg Subtype.val he) 0)

/-- The integral first homology group contains nonzero torsion. -/
theorem torsion :
    ∃ a : SingularHomology ℤ Odd 1, a ≠ 0 ∧ ∃ n : ℕ, n ≠ 0 ∧ n • a = 0 := by
  have := pathConnected (adj := graph) (S := Set.univ)
  exact firstHomology_torsion_of_cover (covering group_free) noncyclic homology_one

theorem odd_not_torsionFree : ¬TorsionFreeHomologySpace Odd := by
  obtain ⟨a, ha, n, hn, hna⟩ := torsion
  exact fun h ↦ ha (h.out 1 a n hn hna)

theorem odd_nontrivial_first : ¬TrivialFirstHomologySpace Odd := by
  obtain ⟨a, ha, _⟩ := torsion
  exact fun h ↦ ha (h.out.elim a 0)

theorem odd_nonabelian : ¬AbelianFundamentalGroupSpace Odd := by
  intro h
  have := odd_aspherical
  exact odd_not_torsionFree cw_abelian_aspherical_torsionFreeHomology

/-- One rational homology generator in each of degrees zero, one and two. -/
theorem rational : RankOneHomology ℚ Odd {1, 2} := by
  refine ⟨by decide, fun n hn ↦ ?_, fun n hn hm ↦ ?_⟩
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hn
    rcases hn with rfl | rfl
    · exact ⟨(Module.nonempty_linearEquiv_of_finrank_eq_one homology_one).some.symm⟩
    · exact ⟨(Module.nonempty_linearEquiv_of_finrank_eq_one homology_two).some.symm⟩
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    exact homology_high n (by omega)

theorem odd_euler : HasEuler Odd 1 := by
  simpa [Finset.sum_insert] using rational.euler

theorem odd_nonzero : ¬EulerCharacteristicZeroSpace Odd :=
  fun h ↦ one_ne_zero ((HasEulerOver.zero_iff odd_euler).mp h)

theorem odd_not_rationallyAcyclic : ¬RationallyAcyclicSpace Odd := by
  intro h
  have := h.vanish 1 le_rfl
  exact zero_ne_one ((Module.finrank_zero_of_subsingleton (R := ℚ)
    (M := SingularHomology ℚ Odd 1)).symm.trans homology_one)

/-- The odd Lefschetz number ensures a fixed point for a map with
a homotopy left inverse. -/
theorem odd_fixed_of_left_inverse (f g : C(Odd, Odd))
    (h : (g.comp f).Homotopic (ContinuousMap.id Odd)) : ∃ x, f x = x :=
  fixedPoint_of_odd_euler odd_euler odd_one rational.rank_le f g h

/-- Every homeomorphism has a fixed point. -/
theorem odd_fixedHomeomorphism : HomeomorphismFixedPointProperty Odd :=
  homeomorphismFixedPoint_of_odd_euler odd_euler odd_one rational.rank_le

/-- A quarter turn on a circle gives a fixed-point-free self-map. -/
theorem odd_noFixedPoint : ¬FixedPointProperty Odd := by
  intro h
  obtain ⟨x, hx⟩ := h.out move move_continuous
  exact move_ne x hx

end OddCube

end TopologyByExample
