/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroEmbedding
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlip
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxPair
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Initial order under simultaneous bit flips

The motion on codes agrees with flipping the decoded assignments.
For a single address, lifting a flipped Cohen condition gives exactly
the motion of the lifted condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel Atoms SplitCopy

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L w a p x y i ν n b : ZFSet.{u}}
  (hi : I ∈ V) (hl : L ∈ V) (hw : w ∈ V)

/-- Toggle the bit at every address belonging to w. -/
def toggle (w : ZFSet.{u}) : BitMap.{u} :=
  fun i ν n ↦ Flip.bit w (ZFSet.pair (ZFSet.pair i ν) n)

/-- The permitted syntax motions include all the given simultaneous flips. -/
theorem flip_action : Action hi hl (Flip.motion hi hl hw).fn (Equiv.refl _) (toggle w) :=
  ⟨fun _ ↦ Iff.rfl, fun _ _ _ _ h ↦ Flip.bit_mem _ _ h,
    fun _ _ _ _ h ↦ Flip.bit_twice _ _ h, fun _ h ↦ (Flip.motion_mem hi hl hw _).2 h,
    Flip.atom hi hl hw, fun _ h ↦ Flip.motion_eq hi hl hw h,
    fun _ hi' _ hv _ hn _ hb ↦ Flip.atom_bit hi hl hw hi' hv hn hb⟩

theorem flip_order (hx : x ∈ (frame hi hl).W) (hy : y ∈ (frame hi hl).W) :
    ZFSet.pair ((Flip.motion hi hl hw).fn x) ((Flip.motion hi hl hw).fn y) ∈
      rel hi (frame hi hl).W ↔ ZFSet.pair x y ∈ rel hi (frame hi hl).W :=
  (flip_action hi hl hw).order hx hy

theorem flip_decode (x : ZFSet.{u}) :
    decode hi ((Flip.motion hi hl hw).fn x) = push (Equiv.refl _) (toggle w) (decode hi x) :=
  (flip_action hi hl hw).move_decode x

theorem mem_flip_decode (hb : b ∈ zfNat 2) :
    assignment i ν n (toggle w i ν n b) ∈ decode hi ((Flip.motion hi hl hw).fn x) ↔
      assignment i ν n b ∈ decode hi x := by
  rw [flip_decode]
  constructor
  · intro h
    have hm := (mem_push (Equiv.refl _) (toggle w)).2 ⟨_, h, rfl⟩
    have hh := push_back (Equiv.refl _) (toggle w) hi (flip_action hi hl hw).twice
      (decode_mem hi x)
    change push (Equiv.refl _) (toggle w) _ = _ at hh
    rw [hh, change_assignment, (flip_action hi hl hw).twice i ν n b hb] at hm
    exact hm
  intro h
  exact (mem_push _ _).2 ⟨_, h, change_assignment _ _ _ _ _ _⟩

theorem push_singleton (a : ZFSet.{u}) (hp : p ∈ (poset hi).P) :
    push (Equiv.refl _) (toggle {a}) p = Cohen.turn (ZFSet.prod I (aleph1In V)) a p := by
  ext t
  constructor
  · intro ht
    obtain ⟨u, hu, rfl⟩ := (mem_push _ _).1 ht
    obtain ⟨i, hi', ν, hv, n, hn, b, hb, rfl⟩ := assignment_cases (((mem_poset hi).1 hp).1 hu)
    rw [change_assignment]
    simp only [assignment, Equiv.refl_apply, toggle, Flip.bit_singleton, Cohen.mem_turn,
      Cohen.bit_twice _ _ hb]
    exact ⟨ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hi', hv⟩, hn⟩, Cohen.bit_mem _ _ hb, hu⟩
  intro ht
  obtain ⟨u, hu, b, hb, rfl, h⟩ := ZFSet.mem_pairSep.1 ht
  obtain ⟨v, hv, n, hn, rfl⟩ := ZFSet.mem_prod.1 hu
  obtain ⟨i, _, ν, _, rfl⟩ := ZFSet.mem_prod.1 hv
  refine (mem_push _ _).2 ⟨_, h, ?_⟩
  change change _ _ (assignment i ν n _) = _
  rw [change_assignment]
  simp only [assignment, Equiv.refl_apply, toggle, Flip.bit_singleton, Cohen.bit_twice _ _ hb]

/-- The action on a lifted Cohen condition agrees with the single-address flip. -/
theorem flip_lift (ha : a ∈ V) (hp : p ∈ (poset hi).P) :
    (Flip.motion hi hl (singleton_mem ha)).fn (lift (aleph1In V) p) =
      lift (aleph1In V) (Cohen.turn (ZFSet.prod I (aleph1In V)) a p) := by
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have hA := alphabet_mem aleph1In_mem hi hl
  have hlarge := large hi hl
  have hz := Syntax.ordinal_mem hA h0
  have he (q : ZFSet.{u}) : q = ∅ →
      Cohen.turn (ZFSet.prod I (aleph1In V)) a q = ∅ := by
    rintro rfl
    rw [← push_singleton hi a (show ∅ ∈ (poset hi).P from (poset hi).one_mem_P)]
    ext z
    simp [mem_push]
  by_cases hn : p = ∅
  · rw [he _ hn, hn, lift_empty, Flip.motion_eq hi hl _ hz, Syntax.move_ordinal hlarge h0]
  have ht : Cohen.turn (ZFSet.prod I (aleph1In V)) a p ≠ ∅ := fun h ↦
    hn ((Cohen.turn_twice a hp).symm.trans (he _ h))
  have hc := code_mem hi hl hp
  have hcm := trans (frame hi hl).W_mem hc
  have hlift := Syntax.single hA (Syntax.pair hA hz hc)
  have hm := (flip_action hi hl (singleton_mem ha)).move_code hp
  rw [push_singleton hi a hp, Flip.motion_eq hi hl _ hc] at hm
  rw [lift_ne _ hn, lift_ne _ ht, Flip.motion_eq hi hl _ hlift,
    Syntax.move_single hlarge (pair_mem (empty_mem _) hcm),
    Syntax.move_pair hlarge (empty_mem _) hcm, Syntax.move_ordinal hlarge h0, hm]

assert_standard_axioms flip_lift

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
