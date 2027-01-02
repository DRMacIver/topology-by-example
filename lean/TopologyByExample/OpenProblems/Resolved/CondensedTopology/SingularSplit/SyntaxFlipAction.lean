/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlip
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Flips as actions on conditions

Every subalphabet defined by index and label sets is invariant. The same
flip agrees on codes of overlapping alphabets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

namespace Flip

variable {I L w x y z i ν n b a : ZFSet.{u}}

variable (hi : I ∈ V) (hl : L ∈ V)

local notation "A" => alphabet (aleph1In V) I L


variable (hw : w ∈ V)

include hi hl in
theorem sub : (frame hi hl).conds (frame hi hl).L ⊆ (frame hi hl).W := by
  have ha := alphabet_mem aleph1In_mem hi hl
  intro p hp
  obtain ⟨hpV, hs, hf, hd⟩ := ((frame hi hl).mem_conds (frame hi hl).L_mem).1 hp
  refine Syntax.of_countable ha hpV
    (isCountableIn_of_isFiniteIn hpV (isFiniteIn_of_isFunction_dom_finite hpV hf hd)) fun z hz ↦ ?_
  obtain ⟨β, hβ, u, hu, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  exact pair_mem_codes ha (Syntax.ordinal_mem ha hβ) hu

theorem actsOn : (motion hi hl hw).ActsOn (frame hi hl) where
  sub := sub hi hl
  carrier := motion_mem hi hl hw
  set p hp t := by
    have ha := alphabet_mem aleph1In_mem hi hl
    have hpW := sub hi hl hp
    obtain ⟨hpV, -, hf, hd⟩ := ((frame hi hl).mem_conds (frame hi hl).L_mem).1 hp
    have hn := notMem_atoms (large hi hl)
      (isCountableIn_of_isFiniteIn hpV (isFiniteIn_of_isFunction_dom_finite hpV hf hd))
    rw [motion_eq hi hl hw hpW, Syntax.mem_move hn]
    exact exists_congr fun z ↦ and_congr_right fun hz ↦ by
      rw [motion_eq hi hl hw (Syntax.subset_of_not_atom ha hpW hn hz)]
  pair β hβ u hu := by
    have ha := alphabet_mem aleph1In_mem hi hl
    have hb : β ∈ aleph1In V := hβ
    rw [motion_eq hi hl hw (pair_mem_codes ha (Syntax.ordinal_mem ha hb) hu),
      motion_eq hi hl hw hu, move_pair (large hi hl) (trans aleph1In_mem hb)
        (trans (Syntax.W_mem ha) hu), move_ordinal (large hi hl) hb]

variable {E B : ZFSet.{u}}

theorem atom_sub (hx : x ∈ A) (he : x ∈ alphabet (aleph1In V) E B) :
    atom hi hl hw x ∈ alphabet (aleph1In V) E B := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases atom_cases hx with ⟨a, ha, rfl⟩ | ⟨i, hk, ν, hv, n, hn, b, hb, rfl⟩
  · rwa [atom_label hi hl hw ha]
  · rw [atom_bit hi hl hw hk hv hn hb]
    exact (digitAt_mem ho).2 ⟨((digitAt_mem ho).1 he).1, hv, hn, bit_mem _ _ hb⟩

theorem support_sub (hx : x ∈ (frame hi hl).W)
    (he : Syntax.support A x ⊆ alphabet (aleph1In V) E B) :
    Syntax.support A ((motion hi hl hw).fn x) ⊆ alphabet (aleph1In V) E B := by
  rw [motion_eq hi hl hw hx]
  intro z hz
  obtain ⟨a, ha, rfl⟩ := ((isLocal hi hl hw).support_image (alphabet_mem aleph1In_mem hi hl)
    (large hi hl) (fun _ ↦ atom_mem hi hl hw) hx).1 hz
  exact atom_sub hi hl hw (Syntax.support_sub _ _ ha) (he ha)

theorem support_iff (hx : x ∈ (frame hi hl).W) :
    Syntax.support A ((motion hi hl hw).fn x) ⊆ alphabet (aleph1In V) E B ↔
      Syntax.support A x ⊆ alphabet (aleph1In V) E B := by
  refine ⟨fun h ↦ ?_, support_sub hi hl hw hx⟩
  have ht := support_sub hi hl hw ((motion_mem hi hl hw x).2 hx) h
  rwa [motion_twice] at ht

theorem restrict (he : E ∈ V) (hb : B ∈ V) (hs : E ⊆ I) (ht : B ⊆ L)
    (hx : x ∈ (frame he hb).W) : (motion hi hl hw).fn x = (motion he hb hw).fn x := by
  induction x using ZFSet.inductionOn with | _ x ih
  have ha := alphabet_mem aleph1In_mem he hb
  have hx' := frame_mono he hb hi hl hs ht hx
  rw [motion_eq hi hl hw hx', motion_eq he hb hw hx]
  by_cases h : x ∈ alphabet (aleph1In V) E B
  · rw [Syntax.move_atom h, Syntax.move_atom (alphabet_mono _ hs ht h)]
    rcases atom_cases h with ⟨a, hl', rfl⟩ | ⟨j, hj, ν, hv, n, hn, b, hbit, rfl⟩
    · rw [atom_label hi hl hw (ht hl'), atom_label he hb hw hl']
    · rw [atom_bit hi hl hw (hs hj) hv hn hbit, atom_bit he hb hw hj hv hn hbit]
  have h' := notMem_atoms (large hi hl) (Syntax.countable_of_not_atom ha hx h)
  ext z
  rw [Syntax.mem_move h', Syntax.mem_move h]
  refine exists_congr fun t ↦ and_congr_right fun ht' ↦ ?_
  have hu := Syntax.subset_of_not_atom ha hx h ht'
  rw [← motion_eq hi hl hw (frame_mono he hb hi hl hs ht hu), ← motion_eq he hb hw hu, ih t ht' hu]

end Flip

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
