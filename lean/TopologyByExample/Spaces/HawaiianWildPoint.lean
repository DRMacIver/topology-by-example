/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WildPoints
public import TopologyByExample.Theorems.HawaiianEarringGroups
import all TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Spaces.Circle

/-!
# The unique wild point of the Hawaiian earring

Inversion identifies the punctured earring with a sum of real
lines, which contains no simple closed curve. The common point of
the circles is therefore the only wild point. In particular, the
earring cannot homotopy dominate a curve with two wild points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped OnePoint

namespace TopologyByExample.HawaiianEarring

open HomeoGroups

/-- The set of points with arbitrarily small circles is exactly the
singleton consisting of the common point of the circles. -/
theorem circleAccumulation_eq : circleAccumulation HawaiianEarring = {origin} := by
  let f : ℕ × ℝ → HawaiianEarring := fun z ↦ earringHomeomorph z
  have hf : IsOpenEmbedding f :=
    earringHomeomorph.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe
  have hn : NoSimpleClosedCurve (ℕ × ℝ) := by
    intro e he
    exact Circle.not_injective_of_continuous _ e.continuous.snd fun a b h ↦
      he (Prod.ext (e.continuous.fst.isConst_of_preconnectedSpace a b) h)
  have hsub : circleAccumulation HawaiianEarring ⊆ {origin} := by
    intro x hx
    have ho : earringHomeomorph ∞ = origin :=
      OnePoint.equivOfIsEmbeddingOfRangeEq_apply_infty _ _ _ _
    obtain ⟨y, rfl⟩ := earringHomeomorph.surjective x
    cases y with
    | infty => exact ho
    | coe z =>
      exact False.elim (disjoint_left.mp (disjoint_circleAccumulation_range hf hn)
        hx (mem_range_self z))
  obtain ⟨x, hx⟩ := circleAccumulation_nonempty_of_not_semiSimple HomotopyMore.earring
  exact hsub.antisymm (singleton_subset_iff.mpr (mem_singleton_iff.mp (hsub hx) ▸ hx))

/-- A homotopy of the identity of the earring fixes the origin. -/
theorem apply_origin_of_homotopic_id {f : C(HawaiianEarring, HawaiianEarring)}
    (h : f.Homotopic (ContinuousMap.id HawaiianEarring)) : f origin = origin := by
  have := dimAtMostOneSpace
  have hx : origin ∈ circleAccumulation HawaiianEarring := by rw [circleAccumulation_eq]; rfl
  exact (eq_at_of_homotopic_of_small_circles hx injective_id h.symm).symm

/-- No curve with two wild points is homotopy dominated by the earring. -/
theorem not_homotopic_id {X : Type*} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    [DimAtMostOneSpace X] (hx : (circleAccumulation X).Nontrivial)
    (f : C(X, HawaiianEarring)) (g : C(HawaiianEarring, X)) :
    ¬ (g.comp f).Homotopic (ContinuousMap.id X) := by
  have : WeakHausdorffSpace HawaiianEarring := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
  exact not_homotopic_id_of_subsingleton_circleAccumulation hx
    (by rw [circleAccumulation_eq]; exact subsingleton_singleton) f g

/-- Arbitrarily close to the origin are loops distinguished by
homomorphisms on the ambient abelianised fundamental group. -/
theorem small_separated_loops {U : Set HawaiianEarring} (hu : U ∈ 𝓝 origin) :
    ∃ p : (ℕ → Bool) → Path origin origin, (∀ a t, p a t ∈ U) ∧
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup HawaiianEarring origin) →*
        Multiplicative ℤ, χ (Group.Abelianization.of (loopClass (p a))) ≠
          χ (Group.Abelianization.of (loopClass (p b))) := by
  have := dimAtMostOneSpace
  have hx : origin ∈ circleAccumulation HawaiianEarring := by rw [circleAccumulation_eq]; rfl
  exact exists_integer_separated_loops_in_of_small_circles hx hu

end TopologyByExample.HawaiianEarring
