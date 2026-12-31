/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Deletions
public import Mathlib.Topology.Instances.RatLemmas
import TopologyByExample.Theorems.RegularDiagonalCriteria
import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# The rational cofinite mapping torus and its finite deletions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

/-- The contracting homeomorphism of the rationals. -/
def half : ℚ ≃ₜ ℚ := Homeomorph.mulRight₀ (1 / 2) (by norm_num)

/-- The cofinite mapping torus of halving, with countably many heights. -/
abbrev Rational := Space half ℕ

/-- Rational points have no compact neighbourhoods. -/
theorem nowhere_rat : NowhereLocallyCompactSpace ℚ := ⟨fun _ ↦ Rat.interior_compact_eq_empty⟩

/-- Countable closed pseudocharacter of the rational base. -/
theorem closed_character_rat : CountableClosedPseudocharacter ℚ := by
  have : SubmetrizableSpace ℚ := ⟨inferInstance, le_rfl, inferInstance⟩
  exact RegularGDeltaDiagonal.of_submetrizable.closedPoints

/-- Halving iterates converge to zero. -/
theorem tendsto_half (x : ℚ) : Tendsto (fun n : ℕ ↦ half^[n] x) atTop (𝓝 0) := by
  have he : (fun n : ℕ ↦ half^[n] x) = fun n : ℕ ↦ x * (1 / 2) ^ n := by
    funext n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [iterate_succ_apply', ih, pow_succ, ← mul_assoc]
      rfl
  rw [he]
  have h : Tendsto (fun n : ℕ ↦ (1 / 2 : ℚ) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [mul_zero] using h.const_mul x

/-- A common point of all forward orbit closures forces all continuous
Hausdorff-valued maps out of the torus to be constant. -/
theorem constant_of_orbits {X ι Y : Type*} [TopologicalSpace X] [Infinite ι]
    [TopologicalSpace Y] [T2Space Y] {g : X ≃ₜ X} {a : X}
    (h : ∀ x, a ∈ closure (range fun n : ℕ ↦ g^[n] x))
    (F : Space g ι → Y) (hF : Continuous F) (p q : Space g ι) : F p = F q := by
  obtain ⟨f, hf, hi, rfl⟩ := (continuous_iff g ι F).mp hF
  have eq (x : X) : f x = f a := by
    have he : EqOn (fun _ ↦ f x) f (range fun n : ℕ ↦ g^[n] x) := by
      rintro _ ⟨n, rfl⟩
      change f x = f (g^[n] x)
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [iterate_succ_apply', hi]
        exact ih
    exact he.closure continuous_const hf (h x)
  obtain ⟨x, rfl⟩ := surjective_fold g ι p
  obtain ⟨z, rfl⟩ := surjective_fold g ι q
  rw [induced_fold g ι hi, induced_fold g ι hi, eq x.1, eq z.1]

/-- Every continuous Hausdorff-valued map on the rational torus is constant. -/
theorem constant {Y : Type*} [TopologicalSpace Y] [T2Space Y] (F : Rational → Y)
    (hF : Continuous F) (p q : Rational) : F p = F q :=
  constant_of_orbits (a := 0) (fun x ↦ mem_closure_of_tendsto (tendsto_half x)
    (Eventually.of_forall fun _ ↦ mem_range_self _)) F hF p q

/-- Every continuous real map is constant. -/
theorem stronglyConnected : StronglyConnectedSpace Rational :=
  ⟨fun F ↦ constant F F.continuous⟩

/-- Paracompactness descends from the rational base. -/
theorem paracompact : ParacompactSpace Rational :=
  (paracompact_iff half ℕ).mpr inferInstance

/-- No point of the torus has a compact neighbourhood. -/
theorem nowhere : NowhereLocallyCompactSpace Rational := by
  have := nowhere_rat
  infer_instance

/-- Every nonempty finite deletion is strongly connected, nowhere locally
compact and fails to be countably paracompact. -/
theorem finite_deletions {K : Set Rational} (hk : K.Finite) (hne : K.Nonempty) :
    StronglyConnectedSpace (Kᶜ : Set Rational) ∧
      NowhereLocallyCompactSpace (Kᶜ : Set Rational) ∧
      ¬CountablyParacompactSpace (Kᶜ : Set Rational) := by
  have := nowhere_rat
  exact ⟨⟨fun F ↦ constant_off_finite hk constant F.continuous⟩,
    nowhere_of_vertical (vertical_of_finite hk),
    not_countablyParacompact_off_finite closed_character_rat hk hne⟩

end TopologyByExample.CofiniteTorus
