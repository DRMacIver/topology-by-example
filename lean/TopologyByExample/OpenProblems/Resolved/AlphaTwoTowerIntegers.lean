/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.AlphaTwoLargeRules
import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Tactic.Ring

/-!
# TBE-OP-0866 when the tower number exceeds ℵ₁

Every generator would lie in a compact subgroup. The algebraic map to the
integers taking that generator to one contradicts compactness by iteration
of a continuous self-map. The homomorphism need not be continuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LargeTower

open ArhangelskiiTkachenkoGroups2 CardinalCharacteristics


private theorem compact_obstruction {K : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K]
    (a : K) (χ : K →* Multiplicative ℤ) (ha : (χ a).toAdd = 1) : False := by
  let f (x : K) := a * x ^ 3
  have hf : Continuous f := continuous_const.mul (continuous_id.pow 3)
  let C (n : ℕ) := range f^[n]
  have hm (n : ℕ) : C (n + 1) ⊆ C n := by
    rintro _ ⟨x, rfl⟩
    exact ⟨f x, (iterate_succ_apply f n x).symm⟩
  have hc (n : ℕ) : IsCompact (C n) := isCompact_range (hf.iterate n)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    C hm (fun _ ↦ range_nonempty _) (hc 0) (fun n ↦ (hc n).isClosed)
  let ψ (x : K) := 2 * (χ x).toAdd + 1
  have he (x : K) : ψ (f x) = 3 * ψ x := by
    unfold ψ f
    rw [map_mul, map_pow, toAdd_mul, ha, toAdd_pow, nsmul_eq_mul]
    ring
  have hp (n : ℕ) (x : K) : ψ (f^[n] x) = 3 ^ n * ψ x := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [iterate_succ_apply', he, ih, pow_succ]
      ring
  have hpos : 0 < |ψ y| := abs_pos.mpr (by unfold ψ; omega)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt |ψ y| (by decide : (1 : ℤ) < 3)
  obtain ⟨x, hx⟩ := mem_iInter.mp hy n
  have hd : (3 : ℤ) ^ n ∣ ψ y := ⟨ψ x, hx ▸ hp n x⟩
  exact hn.not_ge (Int.le_of_dvd hpos ((dvd_abs _ _).mpr hd))

/-- A countably compact Hausdorff free abelian group of positive rank cannot
have countable tightness when the tower number exceeds ℵ₁. -/
theorem op0866_not (h : towerNumber ≠ ℵ₁) :
    ¬FreeAbelianContinuumCountablyCompactCountablyTightZFC := by
  rintro ⟨I, G, g, t, ι, hI, hfree, hg, ht, hc, hd⟩
  obtain ⟨i⟩ : Nonempty I := mk_ne_zero_iff.mp (by rw [hI]; exact continuum_pos.ne')
  obtain ⟨χ, hχ, -⟩ := hfree (Multiplicative ℤ) (fun _ ↦ Multiplicative.ofAdd 1)
  obtain ⟨K, hk, -, hK, -⟩ := Alpha.LargeTower.hull
    (Alpha.LargeTower.large_p h) ({ι i} : Set G)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let a : K := ⟨ι i, hk (mem_singleton _)⟩
  exact compact_obstruction a (χ.comp K.subtype) (congrArg Multiplicative.toAdd (hχ i))

end TopologyByExample.OpenProblems.Resolved.LargeTower
