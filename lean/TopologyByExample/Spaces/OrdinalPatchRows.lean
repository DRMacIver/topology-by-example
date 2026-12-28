/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBasic

/-!
# Countable rows on the countable ordinals

Each row lists every predecessor and repeats its own index infinitely
often. A prescribed limit strictly below the index is retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Function

/-- A row lists all predecessors of its index and fixes that index infinitely often. -/
structure Row (a : OmegaOne) where
  /-- The entries. -/
  val : ℕ → OmegaOne
  le : ∀ i, val i ≤ a
  lists : ∀ b < a, ∃ i, val i = b
  fixed : {i | val i = a}.Infinite

/-- A table of ordinal labels with rows indexed by the countable ordinals. -/
abbrev Rows := ∀ a, Row a

theorem Row.fill (a : OmegaOne) (t : ℕ → OmegaOne) (hle : ∀ i, t i ≤ a)
    (hi : {i | t i = a}.Infinite) : ∃ r : Row a, ∀ i, t i ≠ a → r.val i = t i := by
  classical
  have := (OmegaOne.countable_Iic a).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Iic a × ℕ)
  let g := Set.Infinite.natEmbedding _ hi
  let j : Iic a × ℕ → ℕ := fun p ↦ (g (e p)).val
  have hj : Injective j := Subtype.val_injective.comp (g.injective.comp he)
  let u := fun p : Iic a × ℕ ↦ p.1.val
  let f := Function.extend j u t
  have h (p) : f (j p) = p.1.val := hj.extend_apply u t p
  have hl (i) : f i ≤ a := by
    by_cases hm : ∃ p, j p = i
    · obtain ⟨p, rfl⟩ := hm
      rw [h]
      exact p.1.property
    · rw [show f i = t i from extend_apply' _ _ _ hm]
      exact hle _
  have hb (b) (hb : b < a) : ∃ i, f i = b := ⟨_, h (⟨b, hb.le⟩, 0)⟩
  let x : Iic a := ⟨a, mem_Iic.mpr le_rfl⟩
  have hfix : {i | f i = a}.Infinite :=
    infinite_of_injective_forall_mem (f := fun n : ℕ ↦ j (x, n))
      (fun _ _ hn ↦ congrArg Prod.snd (hj hn)) fun n ↦ h (x, n)
  refine ⟨⟨f, hl, hb, hfix⟩, fun i hi ↦ extend_apply' _ _ _ ?_⟩
  rintro ⟨p, rfl⟩
  exact hi (g (e p)).property

/-- An unconstrained choice of a row at every ordinal. -/
def defaultRow : Rows :=
  fun a ↦ (Row.fill a (fun _ ↦ a) (fun _ ↦ le_rfl) (by simpa using infinite_univ (α := ℕ))).choose

end TopologyByExample.OrdinalPatches.Construction
