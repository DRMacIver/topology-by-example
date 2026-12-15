/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Cardinals.StandardSequentialFan
import all TopologyByExample.Spaces.ColumnLimitGrid
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Arens space inside the compactified column-limit grid

Deleting the old whole-grid limit gives an open copy of Arens space.
Indeed, a compact set contains only finitely many column limits. In
the converse direction a set containing the old whole-grid limit and
only finitely many column limits is necessarily compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter ArensSpace ColumnLimitGrid
open scoped _root_.OnePoint

/-- The top of Arens space goes to infinity and the rest of the grid is fixed. -/
def arensToOnePoint : ArensSpace → OnePoint ColumnLimitGrid
  | .top => ∞
  | .lim m => col m
  | .pt m n => grid (m, n)

private theorem arens_inj : Function.Injective arensToOnePoint := by
  intro x y
  cases x <;> cases y <;> simp [arensToOnePoint]

private theorem arens_continuous : Continuous arensToOnePoint := by
  rw [continuous_def]
  intro U hu
  obtain ⟨hc, ho⟩ := OnePoint.isOpen_def.mp hu
  refine ArensSpace.isOpen_iff.mpr ⟨fun m hm ↦ ho.2 m hm, fun h ↦ ?_⟩
  exact eventually_cofinite.mpr (finiteColumns (hc h))

private theorem arens_open : IsOpenMap arensToOnePoint := by
  intro U hu
  let V := (OnePoint.some : ColumnLimitGrid → _) ⁻¹' (arensToOnePoint '' U)
  have hn : corner ∉ V := by
    rintro ⟨x, -, he⟩
    cases x <;> simp [arensToOnePoint] at he
  have he (m : ℕ) : col m ∈ V ↔ ArensSpace.lim m ∈ U :=
    show arensToOnePoint (.lim m) ∈ arensToOnePoint '' U ↔ .lim m ∈ U from
      arens_inj.mem_set_image
  refine OnePoint.isOpen_def.mpr ⟨?_, fun h ↦ (hn h).elim, fun m hm ↦ ?_⟩
  · intro hx
    have ht : ArensSpace.top ∈ U := arens_inj.mem_set_image.mp hx
    have hf := eventually_cofinite.mp ((ArensSpace.isOpen_iff.mp hu).2 ht)
    have hk := (compactCone grid corner (fun _ h ↦ h.1) (grid ⁻¹' Vᶜ)).union
      (hf.image col).isCompact
    have heq : insert corner (grid '' (grid ⁻¹' Vᶜ)) ∪
        col '' {m | ArensSpace.lim m ∉ U} = Vᶜ := by
      ext y
      cases y <;> simp [hn, he]
    exact heq ▸ hk
  exact ((ArensSpace.isOpen_iff.mp hu).1 m ((he m).mp hm)).mono fun n h ↦
    mem_image_of_mem arensToOnePoint h

theorem arens_openEmbedding : IsOpenEmbedding arensToOnePoint :=
  .of_continuous_injective_isOpenMap arens_continuous arens_inj arens_open

theorem opc_column_character : character (OnePoint ColumnLimitGrid) = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((character_le_iff hk).mpr ?_)
    (arens_character.symm.trans_le (character_le_inducing arens_openEmbedding.isInducing))
  intro x
  cases x with
  | coe y =>
    have hy : character ColumnLimitGrid = ℵ₀ := character_eq_aleph0_iff.mpr inferInstance
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (hy.trans_le hk) y
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp arens_character.le .top
    refine ⟨Set.image arensToOnePoint '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨arens_open _ (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage arens_continuous) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

assert_standard_axioms arens_openEmbedding
assert_standard_axioms opc_column_character

end TopologyByExample.Cardinals.Standard
