/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Free
public import TopologyByExample.Theorems.ChartLoops.Lifted
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Algebraic consequences of the chart decomposition

The Hurewicz isomorphism identifies the first integral homology with
the free abelian group on the charts following the initial chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    (C : Cover X ι)

include C

/-- Each fundamental group is torsion-free. -/
theorem torsion_free : TorsionFreeFundamentalGroupSpace X where
  out x g n hn he := by
    obtain ⟨e⟩ := C.free x
    apply e.injective
    rw [map_one]
    exact freeGroup_torsionFree _ _ hn (by rw [← map_pow, he, map_one])

/-- At least two charts after the initial one yield noncommuting loops. -/
theorem not_abelian [Nontrivial ι] : ¬ AbelianFundamentalGroupSpace X := by
  intro h
  obtain ⟨x⟩ := C.path_connected.nonempty
  obtain ⟨e⟩ := C.free x
  obtain ⟨a, b, hab⟩ := freeGroup_not_abelian (ι := ι)
  apply hab
  simpa only [map_mul, MulEquiv.apply_symm_apply] using
    congrArg e (h.out x (e.symm a) (e.symm b))

/-- Infinitely many charts prevent finite generation. -/
theorem not_fg_pi [Infinite ι] : ¬ FinitelyGeneratedFundamentalGroupSpace X := by
  intro h
  obtain ⟨x⟩ := C.path_connected.nonempty
  obtain ⟨e⟩ := C.free x
  have := h.out x
  exact freeGroup_not_fg_of_infinite (ι := ι)
    (Group.fg_of_surjective (f := e.toMonoidHom) e.surjective)

/-- The free generators abelianise to a basis of first homology. -/
theorem first : Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] (ι →₀ ℤ)) := by
  have hp := C.path_connected
  obtain ⟨x⟩ := hp.nonempty
  obtain ⟨e⟩ := C.free x
  let a := (hurewiczH1 x).symm.trans (e.abelianizationCongr.trans (freeGroupAbelianizationEquiv ι))
  exact ⟨a.toAdditive.toIntLinearEquiv⟩

/-- At least one chart after the initial one gives nonzero first homology. -/
theorem not_trivial [Nonempty ι] : ¬ TrivialFirstHomologySpace X := by
  intro h
  obtain ⟨e⟩ := C.first
  have := h.out
  exact (not_subsingleton (ι →₀ ℤ)) e.symm.injective.subsingleton

/-- Infinite rank in degree one precludes finitely generated total homology. -/
theorem not_fg_homology [Infinite ι] : ¬ FinitelyGeneratedHomologySpace X := by
  intro h
  obtain ⟨e⟩ := C.first
  have := h.fg 1
  have : Module.Finite ℤ (ι →₀ ℤ) := Module.Finite.equiv e
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have : Finite ι := b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)
  exact _root_.not_finite ι

/-- The integral homology groups are torsion-free in all degrees. -/
theorem torsion_free_homology : TorsionFreeHomologySpace X where
  out n x k hk hx := by
    match n with
    | 0 => exact CWComplexes.singularHomology_zero_torsionFree x k hk hx
    | 1 =>
      obtain ⟨e⟩ := C.first
      have he : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
      apply e.injective
      rw [map_zero]
      ext i
      have hi : k • e x i = 0 := DFunLike.congr_fun he i
      have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk
      exact (mul_eq_zero.mp (by simpa [nsmul_eq_mul] using hi)).resolve_left hk'
    | n + 2 => exact (C.higher ℤ n).elim x 0

end Cover

end TopologyByExample.ChartLoops
