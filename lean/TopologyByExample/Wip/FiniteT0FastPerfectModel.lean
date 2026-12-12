/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastKillLoops
public import TopologyByExample.Wip.FiniteT0FastFreeSeam
public import TopologyByExample.Wip.FiniteT0FastHigmanSphere
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Killing first homology by successive Higman attachments

An attaching circle in an aspherical finite space either represents
the trivial subgroup or injects on fundamental groups. In the latter
case attach the acyclic Higman model, increasing the Euler characteristic
by one. At each step the remaining circles detect first homology and
the higher homology retains both torsion and a rational class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open CWComplexes AsphericalUnion Pi1Cert.Examples HigmanAspherical FiniteT0 Module

private theorem hop_euler : eulerNumber hopCode.Space = 1 := by
  have := hop_acyclic
  have hq : RationallyAcyclicSpace hopCode.Space := acyclic_rationallyAcyclic
  rw [← ratEulerSum_card_eq_eulerNumber]
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le'
    (show 1 ≤ Nat.card hopCode.Space from Nat.card_pos)
  rw [hn]
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ hopCode.Space 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := hopCode.Space)).finrank_eq, finrank_self]
  have hpos (m : ℕ) : finrank ℚ (SingularHomology ℚ hopCode.Space (m + 1)) = 0 := by
    have := hq.vanish (m + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp [h0, hpos]

private theorem circle_euler : eulerNumber circle4Code.Space = 0 := by
  rw [Code.eulerNumber_space]
  decide +kernel

/-- A finite aspherical model with perfect fundamental group, positive Euler
characteristic, and both integral torsion and nonvanishing rational homology
in higher degrees. -/
@[expose] def HasPerfectModel : Prop :=
  ∃ (Z : Type) (_ : PartialOrder Z) (_ : TopologicalSpace Z) (_ : Topology.IsUpperSet Z)
    (_ : Finite Z), PathConnectedSpace Z ∧ AsphericalSpace Z ∧ HigherHomology Z 2 ∧
      TrivialFirstHomologySpace Z ∧ 0 < eulerNumber Z

theorem Detects.perfectModel {X : Type} [PartialOrder X]
    [TopologicalSpace X] [Topology.IsUpperSet X]
    [Finite X] [PathConnectedSpace X] [AsphericalSpace X]
    (fs : List (circle4Code.Space →o X)) (h : Detects fs)
    (hh : HigherHomology X 2) (hn : 0 ≤ eulerNumber X)
    (hp : TrivialFirstHomologySpace X → 0 < eulerNumber X) : HasPerfectModel := by
  have := circle4_pathConnectedSpace
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have := t0Space_of_isUpperSet (α := X)
  cases fs with
  | nil =>
    exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, inferInstance, hh, h.nil, hp h.nil⟩
  | cons f fs =>
    let a : circle4Code.Space := Classical.arbitrary _
    by_cases ht : ∀ p, FundamentalGroup.map (continuousMap f) a p = 1
    · exact Detects.perfectModel fs (h.skip a ht) hh hn hp
    push Not at ht
    obtain ⟨p, hne⟩ := ht
    have := isCyclic_circle4 a
    have hi : Function.Injective (FundamentalGroup.map (continuousMap f) a) := by
      apply injective_of_isCyclic _ p
      intro hfin
      obtain ⟨n, hn, he⟩ := hfin.exists_pow_eq_one
      exact hne (torsionFreeFundamentalGroupSpace_of_aspherical.out _ _ n hn.ne' he)
    let g := FreeSeam.attachment
    have := connected f g
    have := aspherical f g a hi (FreeSeam.attachment_injective a)
    have he : 0 < eulerNumber (DoubleCylinder f g) := by
      rw [euler, hop_euler, circle_euler]
      omega
    have hy : TrivialFirstHomologySpace hopCode.Space := ⟨hop_acyclic.vanish 1 le_rfl⟩
    exact Detects.perfectModel _ (h.attach g hy) (higher f g hh) he.le (fun _ ↦ he)
termination_by fs.length
decreasing_by all_goals subst_vars; simp

assert_standard_axioms Detects.perfectModel

end TopologyByExample.FinitePoset.DoubleCylinder
