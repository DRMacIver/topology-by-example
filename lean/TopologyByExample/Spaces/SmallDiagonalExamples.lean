/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Spaces.LeafBundle024

/-!
# Failure of small diagonals in cubes and on the line with uncountable fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The Gerlits–Efimov embedding theorem and the product obstruction imply
metrizability of any dyadic compactum with a small diagonal. -/
theorem SmallDiagonal.metrizable_of_dyadic {X : Type*} [TopologicalSpace X]
    [DyadicSpace X] (h : SmallDiagonal X) : MetrizableSpace X := by
  by_contra hn
  obtain ⟨e, he⟩ := CompactHausdorff.dyadic_not_metrizable_contains_cantorCube_omegaOne hn
  have hc := SmallDiagonal.countable_nontrivial
    (SmallDiagonal.of_injective he.continuous he.injective h)
  exact not_countable_univ (α := OmegaOne) (hc.mono fun _ _ ↦ inferInstanceAs (Nontrivial Bool))

namespace FibreLine

/-- One pair per fibre witnesses the failure of the small diagonal condition. -/
theorem not_smallDiagonal : ¬ SmallDiagonal Space := by
  let f (x : ℝ) := (Space.mk x 0, Space.mk x 1)
  have hu : ¬ (range f).Countable := by
    intro hc
    apply not_countable_univ (α := ℝ)
    apply (hc.image (fun p : Space × Space ↦ p.1.base)).mono
    intro x _
    exact ⟨f x, mem_range_self x, rfl⟩
  intro h
  obtain ⟨T, ht, htu, ho⟩ := SmallDiagonal.iff_on.mp h (range f) (by
    rintro _ ⟨x, rfl⟩ he
    exact zero_ne_one (congrArg Space.pos he)) hu
  have hc := almost_all_squares (closure T)ᶜ isClosed_closure.isOpen_compl
    (fun p hp hT ↦ ho hT hp)
  apply htu
  refine (hc.image f).mono fun p hp ↦ ?_
  obtain ⟨x, rfl⟩ := ht hp
  exact ⟨x, fun hh ↦ hh 0 1 (subset_closure hp), rfl⟩

end FibreLine

end TopologyByExample
