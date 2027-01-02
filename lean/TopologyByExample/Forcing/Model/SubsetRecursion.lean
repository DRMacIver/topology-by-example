/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recursion for subsets of a set in a model

A definable rule decides membership at each index by inspecting earlier decisions.
The order can be partial. Both the rule and its dependence on earlier decisions
need only be valid on internal subsets. The recursion is performed by separation
over all partial solutions, so it does not require an internal choice function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {I : ZFSet.{u}}

/-- An ordinal enumerates itself. -/
theorem WellOrderableIn.ordinal (hI : I ∈ M) (ho : ZFSet.IsOrdinal I) :
    WellOrderableIn M I := ⟨_, hI, ho, hasSurjectionIn_refl hI⟩

/-- Use the first occurrence of each index in an enumeration by an ordinal. -/
theorem WellOrderableIn.embedding (hw : WellOrderableIn M I) (hI : I ∈ M) :
    ∃ α ∈ M, ZFSet.IsOrdinal α ∧ HasInjectionIn M I α := by
  obtain ⟨α, hα, ho, he⟩ := hw
  exact ⟨α, hα, ho, (WellOrderableIn.ordinal hα ho).injection_of_surjection hI hα he⟩

/-- Solve a recursive membership test on a transitive well-founded relation. -/
theorem subset_recursion (hI : I ∈ M) {R P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hp : Definable2 M P) (hw : WellFounded R)
    (ht : ∀ i ∈ I, ∀ j ∈ I, ∀ k ∈ I, R k j → R j i → R k i)
    (hl : ∀ i ∈ I, ∀ x ∈ powersetIn M I, ∀ y ∈ powersetIn M I,
      (∀ j ∈ I, R j i → (j ∈ x ↔ j ∈ y)) → (P i x ↔ P i y)) :
    ∃! x, x ∈ powersetIn M I ∧ ∀ i ∈ I, i ∈ x ↔ P i x := by
  let good (i x : ZFSet.{u}) := ∀ j ∈ I, R j i → (j ∈ x ↔ P j x)
  let a := ZFSet.sep (fun i ↦ ∃ x ∈ powersetIn M I, good i x ∧ P i x) I
  have ha : a ∈ powersetIn M I := by
    refine (mem_powersetIn hI).mpr ⟨sep_mem_of_definable ?_ hI, ZFSet.sep_subset⟩
    unfold good
    zfdef [hr, hp]
  have sol : ∀ i ∈ I, i ∈ a ↔ P i a := by
    intro i
    apply hw.induction i
    intro i ih hi
    have hag : good i a := fun j hj h ↦ ih j h hj
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨hi, a, ha, hag, h⟩⟩
    obtain ⟨-, x, hx, hg, h⟩ := ZFSet.mem_sep.mp h
    apply (hl i hi x hx a ha ?_).mp h
    intro j
    apply hw.induction j
    intro j hj hji hji'
    rw [hg j hji hji', hag j hji hji']
    exact hl j hji x hx a ha fun k hk hkj ↦ hj k hkj hk (ht i hi j hji k hk hkj hji')
  refine ⟨a, ⟨ha, sol⟩, ?_⟩
  rintro x ⟨hx, hs⟩
  apply ZFSet.ext
  intro i
  apply hw.induction i
  intro i ih
  by_cases hi : i ∈ I
  · rw [hs i hi, sol i hi]
    exact hl i hi x hx a ha fun j _ hji ↦ ih j hji
  exact iff_of_false (fun h ↦ hi (((mem_powersetIn hI).mp hx).2 h))
    (fun h ↦ hi (((mem_powersetIn hI).mp ha).2 h))

end TopologyByExample.Forcing
