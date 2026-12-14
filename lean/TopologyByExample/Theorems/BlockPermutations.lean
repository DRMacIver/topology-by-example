/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Basic.Denumerable

/-!
# Permutations of `ℕ` with prescribed cycle lengths

For `l : ℕ → ℕ` the permutation `blockPerm l` of `ℕ` is obtained by identifying `ℕ` with the
disjoint union of the blocks `Fin (l m + 1)` (`m : ℕ`) and rotating each block by one step. Its
orbits are exactly the images of the blocks, so it has one cycle of length `l m + 1` for each `m`
and no other cycles.

## Main results

* `BlockPerm.ncard_orb_blockPerm`: the orbit of a point of the `m`-th block has `l m + 1`
  elements.
* `BlockPerm.blockPerm_iter`: iterates of `blockPerm l` rotate the block.
* `BlockPerm.exists_block_avoiding`: a finite set misses all but finitely many blocks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped Fin.NatCast Fin.CommRing

namespace TopologyByExample.BlockPerm

/-- The orbit of `x` under the map `f`, as a set of iterates. -/
def orb (f : ℕ → ℕ) (x : ℕ) : Set ℕ := {y | ∃ k, f^[k] x = y}

variable (l : ℕ → ℕ)

/-- The disjoint union of the blocks `Fin (l m + 1)`. -/
abbrev Blk : Type := Σ m : ℕ, Fin (l m + 1)

instance : Infinite (Blk l) :=
  Infinite.of_injective (fun m : ℕ => (⟨m, 0⟩ : Blk l)) fun _ _ h => congrArg Sigma.fst h

/-- An identification of the blocks with `ℕ`. -/
noncomputable def enc : Blk l ≃ ℕ :=
  haveI : Denumerable (Blk l) := Denumerable.ofEncodableOfInfinite _
  Denumerable.eqv _

/-- Rotation of every block by one step. -/
def rot : Equiv.Perm (Blk l) :=
  Equiv.sigmaCongrRight fun m => Equiv.addRight (1 : Fin (l m + 1))

/-- The permutation of `ℕ` rotating each block `Fin (l m + 1)` by one step. -/
noncomputable def blockPerm : Equiv.Perm ℕ :=
  ((enc l).symm.trans (rot l)).trans (enc l)

variable {l}

theorem blockPerm_enc (m : ℕ) (i : Fin (l m + 1)) :
    blockPerm l (enc l ⟨m, i⟩) = enc l ⟨m, i + 1⟩ := by
  simp [blockPerm, rot]

theorem blockPerm_iter (k m : ℕ) (i : Fin (l m + 1)) :
    (⇑(blockPerm l))^[k] (enc l ⟨m, i⟩) = enc l ⟨m, i + (k : Fin (l m + 1))⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, blockPerm_enc]
    congr 2
    push_cast
    exact add_assoc _ _ _

theorem enc_injective_snd {m : ℕ} {i j : Fin (l m + 1)} (h : enc l ⟨m, i⟩ = enc l ⟨m, j⟩) :
    i = j := by
  have := (enc l).injective h
  exact eq_of_heq (Sigma.mk.inj_iff.1 this).2

/-- The orbit of a point of the `m`-th block is the image of that block. -/
theorem orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    orb (blockPerm l) (enc l ⟨m, i⟩) = range (fun j : Fin (l m + 1) => enc l ⟨m, j⟩) := by
  ext y
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨_, by rw [blockPerm_iter]⟩
  · rintro ⟨j, rfl⟩
    refine ⟨(j - i).val, ?_⟩
    rw [blockPerm_iter, Fin.cast_val_eq_self]
    simp

theorem ncard_orb_blockPerm (m : ℕ) (i : Fin (l m + 1)) :
    (orb (blockPerm l) (enc l ⟨m, i⟩)).ncard = l m + 1 := by
  rw [orb_blockPerm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (fun a b h => enc_injective_snd h), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_fin]

/-- Every point lies in some block. -/
theorem exists_enc (x : ℕ) : ∃ (m : ℕ) (i : Fin (l m + 1)), x = enc l ⟨m, i⟩ :=
  ⟨((enc l).symm x).1, ((enc l).symm x).2, by simp⟩

/-- If the block lengths `l m + 1` for `m` in an infinite set `M` do not divide `k`, then the
`k`-th iterate of `blockPerm l` moves infinitely many points. -/
theorem infinite_moved {k : ℕ} {M : Set ℕ} (hM : M.Infinite)
    (hnd : ∀ m ∈ M, ¬ (l m + 1) ∣ k) : {n | (⇑(blockPerm l))^[k] n ≠ n}.Infinite := by
  have hinj : Function.Injective (fun m : ℕ => enc l ⟨m, 0⟩) := fun a b h => by
    have := (enc l).injective h
    exact (Sigma.mk.inj_iff.1 this).1
  refine ((hM.image hinj.injOn).mono ?_)
  rintro _ ⟨m, hm, rfl⟩
  intro h
  rw [blockPerm_iter] at h
  have := enc_injective_snd h
  have h2 : ((k : ℕ) : Fin (l m + 1)) = 0 := by simpa using this
  exact hnd m hm (Fin.natCast_eq_zero.1 h2)

/-- A finite set misses all the blocks with index in a given infinite set, up to finitely many
exceptions. -/
theorem exists_block_avoiding {F : Set ℕ} (hF : F.Finite) {M : Set ℕ} (hM : M.Infinite) :
    ∃ m ∈ M, ∀ j : Fin (l m + 1), enc l ⟨m, j⟩ ∉ F := by
  have hB : {m | ∃ j : Fin (l m + 1), enc l ⟨m, j⟩ ∈ F}.Finite := by
    refine (hF.image fun y => ((enc l).symm y).1).subset ?_
    rintro m ⟨j, hj⟩
    exact ⟨_, hj, by simp⟩
  obtain ⟨m, hmM, hmB⟩ := (hM.sdiff hB).nonempty
  exact ⟨m, hmM, fun j hj => hmB ⟨j, hj⟩⟩

/-- The cycle structure of `blockPerm l` when `l` is injective: every point is periodic, every
orbit has size `l m + 1` for some `m`, and for each such size there is a single orbit. -/
theorem blockPerm_spectrum (hl : Function.Injective l) :
    (∀ x : ℕ, ∃ k : ℕ, 0 < k ∧ (⇑(blockPerm l))^[k] x = x) ∧
    (∀ x : ℕ, ∃ m, (orb (blockPerm l) x).ncard = l m + 1) ∧
    ∀ m : ℕ, ∃ x : ℕ, (orb (blockPerm l) x).ncard = l m + 1 ∧
      ∀ z : ℕ, (orb (blockPerm l) z).ncard = l m + 1 → ∃ k : ℕ, (⇑(blockPerm l))^[k] x = z := by
  refine ⟨?_, ?_, ?_⟩
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    refine ⟨l m + 1, Nat.succ_pos _, ?_⟩
    rw [blockPerm_iter]
    simp
  · intro x
    obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
    exact ⟨m, ncard_orb_blockPerm m i⟩
  · intro m
    refine ⟨enc l ⟨m, 0⟩, ncard_orb_blockPerm m 0, fun z hz => ?_⟩
    obtain ⟨m', j, rfl⟩ := exists_enc (l := l) z
    rw [ncard_orb_blockPerm] at hz
    obtain rfl : m' = m := hl (by omega)
    have : enc l ⟨m', j⟩ ∈ orb (blockPerm l) (enc l ⟨m', 0⟩) := by
      rw [orb_blockPerm]
      exact ⟨j, rfl⟩
    exact this

end TopologyByExample.BlockPerm
