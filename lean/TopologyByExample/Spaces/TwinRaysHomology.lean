/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinRays
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.IndependentHomology
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.DendriteRecognition

/-!
# Independent loops between the rays

The two rays give the two high points of a pseudocircle, and a pair
of lower points its two low points. These retractions eventually
contract on every compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology CategoryTheory

namespace TopologyByExample.TwinRays

open Space Pseudocircle

private def mark (n : ℕ) : Space → Pseudocircle
  | low i => if i = n + 1 then a₁ else a₀
  | ray false _ => b₀
  | ray true _ => b₁

private def circle (n : ℕ) : Pseudocircle → Space
  | a₀ => low 0
  | a₁ => low (n + 1)
  | b₀ => ray false (n + 1)
  | b₁ => ray true (n + 1)

private def projection (n : ℕ) : C(Space, Pseudocircle) := by
  refine ⟨mark n, Topology.IsUpperSet.monotone_iff_continuous.mp ?_⟩
  intro x y h
  change below x y at h
  cases x <;> cases y <;> simp only [below] at h
  · rw [h]
  · rename_i b m
    cases b <;> simp only [mark] <;> split <;> decide
  · obtain ⟨rfl, -⟩ := h
    rename_i b i j
    cases b <;> simp [mark]

private def inclusion (n : ℕ) : C(Pseudocircle, Space) := by
  refine ⟨circle n, Topology.IsUpperSet.monotone_iff_continuous.mp ?_⟩
  rintro x y (rfl | h)
  · exact le_rfl
  change below (circle n x) (circle n y)
  cases x <;> cases y <;> simp [circle, below, IsLow] at *

private theorem retract (n) : (projection n).comp (inclusion n) = ContinuousMap.id _ := by
  ext x
  change mark n (circle n x) = x
  cases x <;> simp [mark, circle]

private theorem eventual_null (K : Set Space) (hk : IsCompact K) :
    ∀ᶠ n in atTop, ((projection n).restrict K).Nullhomotopic := by
  let V (n : ℕ) := {x : Space | match x with
    | low i => i ≤ n
    | ray _ _ => True}
  have ho (n) : IsOpen (V n) := by
    refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    intro x y h hx
    change below x y at h
    cases x <;> cases y <;> simp_all [below, V]
  have hm : Monotone V := by
    intro n m h
    rintro (i | ⟨b, i⟩) hi
    · exact le_trans (show i ≤ n from hi) h
    trivial
  have hcov : K ⊆ ⋃ n, V n := by
    rintro (i | ⟨b, i⟩) _
    · exact mem_iUnion.mpr ⟨i, Nat.le_refl i⟩
    exact mem_iUnion.mpr ⟨0, trivial⟩
  obtain ⟨m, h⟩ := hk.elim_directed_cover V ho hcov hm.directed_le
  filter_upwards [eventually_ge_atTop m] with n hn
  refine ⟨a₀, SpecializationContractions.homotopic_of_specializes fun x ↦
    Topology.IsUpperSet.specializes_iff_le.mpr ?_⟩
  have hx := h x.property
  change a₀ ≤ mark n x.val
  rcases x with ⟨i | ⟨b, i⟩, hi⟩
  · have hne := ((show i ≤ m from hx).trans hn).trans_lt n.lt_succ_self
    simp [mark, hne.ne]
  cases b <;> simp only [mark] <;> decide

/-- Retractions onto the pseudocircle vanish eventually on every finite
list of classes but are always surjective on first homology. -/
theorem not_fg_first : ¬ Module.Finite ℤ (SingularHomology ℤ Space 1) := by
  intro h
  obtain ⟨S, hs⟩ := Module.Finite.fg_top (R := ℤ) (M := SingularHomology ℤ Space 1)
  obtain ⟨n, hn⟩ := ((eventually_all_finset S).mpr fun v _ ↦
    IndependentHomology.eventually_map_zero ℤ projection eventual_null (n := 1) le_rfl v).exists
  let f := (singularHomologyMap ℤ (projection n) 1).hom
  have hk : ⊤ ≤ LinearMap.ker f := hs ▸ Submodule.span_le.mpr fun v hv ↦ hn v hv
  obtain ⟨e⟩ := Pseudocircle.h1 ℤ
  let a := e.symm 1
  have hz : (singularHomologyMap ℤ (inclusion n) 1 ≫
      singularHomologyMap ℤ (projection n) 1) a = 0 :=
    hk (show singularHomologyMap ℤ (inclusion n) 1 a ∈
      (⊤ : Submodule ℤ (SingularHomology ℤ Space 1)) from trivial)
  rw [← singularHomologyMap_comp, retract, singularHomologyMap_id] at hz
  change e.symm 1 = 0 at hz
  exact one_ne_zero (e.symm.injective (hz.trans (map_zero e.symm).symm))

/-- The first homology group already fails finite generation. -/
theorem not_fg_homology : ¬ FinitelyGeneratedHomologySpace Space :=
  fun h ↦ not_fg_first (h.fg 1)

/-- The fundamental group has a non-finitely generated abelianization. -/
theorem not_fg_pi : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := pathConnected
  exact not_fg_first PolishSpaces.fg_first_of_fg_pi

end TopologyByExample.TwinRays
