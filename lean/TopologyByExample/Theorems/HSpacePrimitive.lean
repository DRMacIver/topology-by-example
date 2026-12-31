/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HSpaceCaps
public import TopologyByExample.Theorems.HSpaceGrades
import all TopologyByExample.Theorems.CWHopf
import Mathlib.Tactic.TypeStar

/-!
# Finite support for primitives in an H-space

Choose a homology class on which a maximal number of successive
positive caps can be nonzero. A primitive with a coordinate outside
the first support of its diagonal would allow one more cap. Indeed,
multiplying by that primitive and capping by its dual recovers the
chosen class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {X : Type u} [TopologicalSpace X] [HSpace X] [PathConnectedSpace X] (s : Split X)

omit [HSpace X] [PathConnectedSpace X] in
private theorem cap_coord_zero (i : SX X) (r : 𝕜) (w : V (SX X × SX X))
    (hi : ∀ p ∈ w.support, p.1 ≠ i) :
    cap (r • (Finsupp.lapply i : V (SX X) →ₗ[𝕜] 𝕜)) w = 0 := by
  classical
  have he : w = ∑ a ∈ w.support, w a • e a := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he, map_sum]
  apply Finset.sum_eq_zero
  rintro ⟨a, b⟩ hab
  have h : a ≠ i := hi _ hab
  rw [map_smul, ← tens_e, cap_tens]
  simp [e, h]

private theorem detect_level {n : ℕ}
    (h : ∀ x, s.P x = x → x ∈ s.capLevel (n + 1))
    {x} (hp : s.P x = x) (hn : x ∉ s.capLevel n) :
    ∃ T, s.DetectsPrimitives T := by
  classical
  let W := s.com.app x
  refine ⟨s.U.support ∪ W.support.image Prod.fst, fun z hz hprim ht ↦ ?_⟩
  ext i
  rw [Finsupp.zero_apply]
  by_contra hi
  let m := (sing X).g i
  let w := part (sing X).g m z
  obtain ⟨hw, hprim'⟩ := s.part_primitive hz hprim m
  let u : V (SX X) →ₗ[𝕜] 𝕜 := (z i)⁻¹ • Finsupp.lapply i
  have hwu : u w = 1 := by
    rw [show u w = (z i)⁻¹ * w i from rfl, show w i = z i from part_coord _ _ z i rfl]
    exact inv_mul_cancel₀ hi
  have hu : u s.U = 0 := by
    have hu' : s.U i = 0 := Finsupp.notMem_support_iff.mp
      fun h ↦ hi (ht i (Finset.mem_union_left _ h))
    simp [u, hu']
  have hgrade (p) (hpm : p ≠ m) (a) (ha : a ∈ G (sing X).g p) : u a = 0 := by
    have ha' : a i = 0 := Finsupp.notMem_support_iff.mp
      fun h ↦ hpm ((Finsupp.mem_supported 𝕜 _).mp ha h : m = p).symm
    simp [u, ha']
  have hux : cap u W = 0 := cap_coord_zero i _ W fun p h e ↦
    hi (ht i (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨p, h, e⟩)))
  have hx' : cap u (s.com.app (s.raise w x)) = x := by
    change cap u (s.com.app (s.mul.app (tens w x))) = x
    rw [s.compatible hw hp, hprim']
    change cap u ((tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
      (tens (tens w s.U + tens s.U w) (s.PP.app ((δ X).app x))))) = x
    rw [s.cap_mul (part_mem _ m z) hw hwu hgrade]
    change cap (aug (sing X).g) (s.com.app x) +
      (-1 : 𝕜) ^ m • s.raise w (cap u W) = x
    rw [hux, map_zero, smul_zero, add_zero, s.second_com hp]
  exact hn (hx' ▸ (((s.mem_capLevel_succ).mp (h _ (s.raise_fixed w x))).2 u hu).1)

/-- A uniform bound on the lengths of cap strings implies finite total
homology, expressed by finite generation of the representative space. -/
theorem finite_of_capLevel
    (h : ∃ n, ∀ x, s.P x = x → x ∈ s.capLevel n) :
    Module.Finite 𝕜 (LinearMap.range s.P) := by
  classical
  let n := Nat.find h
  have hn : ∀ x, s.P x = x → x ∈ s.capLevel n := Nat.find_spec h
  obtain ⟨T, ht⟩ : ∃ T, s.DetectsPrimitives T := by
    cases he : n with
    | zero =>
      rw [he, capLevel] at hn
      exact ⟨∅, fun z hz _ _ ↦ (Submodule.mem_bot 𝕜).mp (hn z hz)⟩
    | succ k =>
      have hk : k < n := he.symm ▸ Nat.lt_succ_self k
      obtain ⟨x, hx⟩ := not_forall.mp (Nat.find_min h hk)
      obtain ⟨hp, hk'⟩ := not_imp.mp hx
      rw [he] at hn
      exact s.detect_level hn hp hk'
  have := s.capLevel_finite ht n
  have hi : LinearMap.range s.P ≤ s.capLevel n := by
    rintro _ ⟨x, rfl⟩
    exact hn _ (s.idempotent x)
  exact Module.Finite.of_injective (Submodule.inclusion hi) (Submodule.inclusion_injective hi)

end TopologyByExample.CWComplexes.Hopf.Split
