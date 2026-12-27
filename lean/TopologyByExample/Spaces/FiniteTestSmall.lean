/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestRepresent
public import TopologyByExample.Spaces.FiniteTestCountable

/-!
# The strong obstruction from countable alphabets

No uncountable subfamily of tips can have disjoint open expansions
when the alphabet is countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

theorem onlySmall_of_small (hc : D.SmallColumns) : OnlySmall D.tips := by
  classical
  intro B U ho hd
  let A := D.asTip ⁻¹' B
  have aux (y : D.Y) :
      ∃ J k, y ∈ A → D.patch y J k ⊆ U (D.asTip y) := by
    by_cases hy : y ∈ A
    · obtain ⟨J, k, h⟩ := D.open_iff.mp (ho _ hy).1 y (ho _ hy).2
      exact ⟨J, k, fun _ ↦ h⟩
    exact ⟨∅, 0, fun h ↦ (hy h).elim⟩
  choose g k hg using aux
  have hc : A.Countable := D.conflicts_countable hc g A fun y hy z hz hn ↦
    D.disjoint_iff.mp ((hd _ hy _ hz (D.asTip.injective.ne hn)).mono (hg y hy) (hg z hz))
  apply (hc.image D.asTip).mono
  exact fun t ht ↦ ⟨D.asTip.symm t, show D.asTip (D.asTip.symm t) ∈ B by
    rw [Equiv.apply_symm_apply]
    exact ht, D.asTip.apply_symm_apply _⟩

theorem onlySmall [Countable D.K] : OnlySmall D.tips :=
  D.onlySmall_of_small D.small_of_countable

theorem strong_obstruction [Countable D.K] {κ : Cardinal.{0}} (hy : #D.Y = ℵ₁)
    (hi : #D.I < κ) (h : D.Universal) : StrongObstruction κ :=
  ⟨D.Space, inferInstance, D.tips, D.normal_of_universal h, inferInstance,
    D.closed_tips, D.discrete_tips, D.cardinality_tips.trans hy,
    ⟨range D.column, mk_range_le.trans_lt hi, D.witnesses h⟩, D.onlySmall⟩

end TopologyByExample.FiniteTests.Data
