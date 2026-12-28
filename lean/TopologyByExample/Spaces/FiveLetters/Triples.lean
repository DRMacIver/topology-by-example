/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Letters
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.EquivFin

/-!
# Transporting a three-element subset

A choice of order on each set of three letters records the effect
of a permutation as a change of subset and a change of order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function

namespace TopologyByExample.FiveLetters

/-- One surface factor for each set of three letters. -/
abbrev Triple := {s : Finset Letter // s.card = 3}

theorem card_triple : Fintype.card Triple = 10 := by
  unfold Triple
  rw [Fintype.card_finset_len, Fintype.card_fin]
  decide +kernel

/-- Order chosen on the three letters. -/
def order (s : Triple) : Fin 3 ≃ s.val := (Finset.equivFinOfCardEq s.property).symm

/-- The letter attached to an index. -/
def label (s : Triple) (i : Fin 3) : Letter := order s i

theorem label_mem (s : Triple) (i : Fin 3) : label s i ∈ s.val := (order s i).property

theorem label_inj (s : Triple) : Injective (label s) :=
  Subtype.val_injective.comp (order s).injective

theorem mem_iff_label (s : Triple) (a : Letter) : a ∈ s.val ↔ ∃ i, label s i = a := by
  constructor
  · intro h
    obtain ⟨i, hi⟩ := (order s).surjective ⟨a, h⟩
    exact ⟨i, congrArg Subtype.val hi⟩
  rintro ⟨i, rfl⟩
  exact label_mem _ _

/-- The image of a three-element set. -/
def move (g : Perm Letter) (s : Triple) : Triple :=
  ⟨s.val.map g.toEmbedding, by rw [Finset.card_map, s.property]⟩

theorem mem_move (g : Perm Letter) (s : Triple) (a : Letter) :
    g a ∈ (move g s).val ↔ a ∈ s.val := by
  simp [move]

theorem move_mul (g h : Perm Letter) (s : Triple) :
    move (g * h) s = move g (move h s) := by
  apply Subtype.ext
  exact (Finset.map_map h.toEmbedding g.toEmbedding s.val).symm

theorem move_one (s : Triple) : move 1 s = s := by
  apply Subtype.ext
  exact Finset.map_refl

/-- The permutation of the ten subsets. -/
def blocks : Perm Letter →* Perm Triple where
  toFun g :=
    { toFun := move g
      invFun := move g⁻¹
      left_inv := fun s ↦ by rw [← move_mul, inv_mul_cancel, move_one]
      right_inv := fun s ↦ by rw [← move_mul, mul_inv_cancel, move_one] }
  map_one' := Equiv.ext move_one
  map_mul' g h := Equiv.ext (move_mul g h)

theorem blocks_mem (g : Perm Letter) (s : Triple) (a : Letter) :
    g a ∈ (blocks g s).val ↔ a ∈ s.val := mem_move _ _ _

/-- The index corresponding to the transported letter. -/
def position (g : Perm Letter) (s : Triple) (i : Fin 3) : Fin 3 :=
  (order (blocks g s)).symm ⟨g (label s i), (blocks_mem g s _).mpr (label_mem s i)⟩

theorem label_position (g : Perm Letter) (s : Triple) (i : Fin 3) :
    label (blocks g s) (position g s i) = g (label s i) :=
  congrArg Subtype.val ((order _).apply_symm_apply _)

/-- The permutation of indices from a subset to its image. -/
def shuffle (g : Perm Letter) (s : Triple) : Perm (Fin 3) :=
  Equiv.ofBijective (position g s) (Finite.injective_iff_bijective.mp (by
    intro i j h
    apply label_inj s
    apply g.injective
    rw [← label_position g s i, ← label_position g s j, h]))

theorem label_shuffle (g : Perm Letter) (s : Triple) (i : Fin 3) :
    label (blocks g s) (shuffle g s i) = g (label s i) := label_position _ _ _

theorem shuffle_mul (g h : Perm Letter) (s : Triple) :
    shuffle (g * h) s = shuffle g (blocks h s) * shuffle h s := by
  apply Equiv.ext
  intro i
  apply label_inj (blocks (g * h) s)
  rw [label_shuffle, map_mul, Perm.mul_apply, Perm.mul_apply, Perm.mul_apply,
    label_shuffle, label_shuffle]

theorem shuffle_one (s : Triple) : shuffle 1 s = 1 := by
  apply Equiv.ext
  intro i
  have h := label_shuffle 1 s i
  rw [map_one] at h
  exact label_inj s h

end TopologyByExample.FiveLetters
