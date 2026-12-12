/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastKleinPerfect
public import TopologyByExample.Wip.FiniteT0FastPerfectRows
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free involutions with perfect fundamental group and homology torsion

Attach two copies of the perfect model to an aspherical homology
three-sphere with a free involution. Each subsequent pair of homology
three-spheres lowers the Euler characteristic by two. Thus both zero
and negative Euler characteristic can be achieved without losing the
involution or the torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open FiniteT0 UpperBound SphereProduct CWComplexes HigmanAspherical.FreeSeam

private theorem lower {n : ℤ} (h : Free false n) : Free false (n - 2) := by
  have eq := h.attachPair block
  rw [show n + 2 * (0 - 1) = n - 2 by ring] at eq
  exact eq

private theorem normalize (n : ℕ) (h : Free false (2 * n)) : Free false 0 := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    apply ih
    have e := lower h
    rw [show (2 : ℤ) * (n.succ : ℤ) - 2 = 2 * n by omega] at e
    exact e

theorem torsionZero : Free false 0 := by
  obtain ⟨X, _, _, _, _, hc, ha, hh, h1, hp⟩ := DoubleCylinder.klein_perfect
  have := t0Space_of_isUpperSet (α := X)
  have ns : ¬ SimplyConnectedSpace X := by
    intro hs
    have := TopologyByExample.acyclic_of_simplyConnected_aspherical ha
    exact hh.not_rationallyAcyclic acyclic_rationallyAcyclic
  have na : ¬ AbelianFundamentalGroupSpace X :=
    fun _ ↦ ns pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected
  have nf : ¬ FiniteFundamentalGroupSpace X :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have hd : ¬ DimAtMostOneSpace X := fun _ ↦
    na (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)
  have h : Piece X false (eulerNumber X) := by
    refine ⟨hc, ?_, rfl, hd⟩
    exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true ha rfl,
      iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
      iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
      iff_of_false (fun _ ↦ hh.not_rationallyAcyclic acyclic_rationallyAcyclic) Bool.false_ne_true,
      iff_of_false hh.not_rationallyAcyclic Bool.false_ne_true,
      iff_of_false hh.not_torsionFree Bool.false_ne_true, iff_of_true h1 rfl⟩
  apply normalize (eulerNumber X - 1).toNat
  rw [show (2 : ℤ) * ((eulerNumber X - 1).toNat : ℤ) = 0 + 2 * (eulerNumber X - 1) by omega]
  exact freeBlock.attachPair h

theorem torsionConnected (eu ab : Bool) :
    wordRow32 ((if eu then 3296732160 else 1149248512) + (if ab then 128 else 0)) ∈
      realisedRows := by
  have eq : profile (values false) eu ab true =
      wordRow32 ((if eu then 3296732160 else 1149248512) + (if ab then 128 else 0)) := by
    funext i
    cases eu <;> cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  cases eu
  · exact (lower torsionZero).connected_mem ab
  · exact torsionZero.connected_mem ab

theorem torsionIsolated (eu ab : Bool) :
    wordRow32 ((if eu then 3298821120 else 1151337472) + (if ab then 128 else 0)) ∈
      realisedRows := by
  have eq : symmetryRow false true (values false) eu ab true =
      wordRow32 ((if eu then 3298821120 else 1151337472) + (if ab then 128 else 0)) := by
    funext i
    cases eu <;> cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  cases eu
  · exact torsionZero.isolated_mem ab
  · exact (lower torsionZero).isolated_mem ab

assert_standard_axioms torsionConnected
assert_standard_axioms torsionIsolated

end TopologyByExample.FinitePoset.PerfectWedge
