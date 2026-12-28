/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasis

/-!
# The closed discrete set of tips

Finite tests with pairwise conflicts on a set of tips are exactly
a specification of disjoint open neighbourhoods at those tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- The closed discrete part of the space. -/
def tips : Set D.Space := range tip

theorem tip_injective : Function.Injective (tip : D.Y → D.Space) :=
  fun _ _ ↦ tip.inj

theorem closed_tips : IsClosed D.tips := by
  simpa only [tips, image_univ] using D.tips_closed univ

theorem discrete_tips : IsDiscrete D.tips := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨y, rfl⟩
  refine ⟨D.patch y ∅ 0, D.patch_open _ _ _, ?_⟩
  ext x
  constructor
  · rintro ⟨hz, ⟨z, rfl⟩⟩
    exact congrArg tip (show z = y from hz)
  rintro rfl
  exact ⟨D.mem_patch y _ _, mem_range_self _⟩

/-- The correspondence between a label and the corresponding tip. -/
def asTip : D.Y ≃ D.tips := Equiv.ofInjective _ D.tip_injective

theorem separates_iff :
    D.Separates ↔ ∃ U : D.tips → Set D.Space, (∀ i, IsOpen (U i) ∧ i.val ∈ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  constructor
  · rintro ⟨h, hh⟩
    refine ⟨fun t ↦ D.patch (D.asTip.symm t) (h (D.asTip.symm t)) 0,
      fun t ↦ ⟨D.patch_open _ _ _, ?_⟩, fun i j hn ↦ D.disjoint_iff.mpr
        (hh _ _ (D.asTip.symm.injective.ne hn))⟩
    have e : tip (D.asTip.symm t) = t.val := congrArg Subtype.val (D.asTip.apply_symm_apply t)
    exact e ▸ D.mem_patch _ _ _
  rintro ⟨U, hu, hd⟩
  choose h k hh using fun y ↦ D.open_iff.mp (hu (D.asTip y)).1 y (hu (D.asTip y)).2
  exact ⟨h, fun y z hn ↦ D.disjoint_iff.mp
    ((hd (D.asTip.injective.ne hn)).mono (hh y) (hh z))⟩

theorem separates_of_cwh (h : CollectionwiseHausdorffSpace D.Space) : D.Separates := by
  obtain ⟨U, hu, hm, hd⟩ := h.expand _ D.closed_tips D.discrete_tips
  exact D.separates_iff.mpr ⟨U, fun t ↦ ⟨hu t, hm t⟩, hd⟩

end TopologyByExample.FiniteTests.Data
