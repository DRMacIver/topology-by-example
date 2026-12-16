/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Spaces.LayeredMoore
import all TopologyByExample.Spaces.LayeredMoore

/-!
# A Moore space without cozero complementation

Use the layered Moore space as the block for a space of words with an
isolated sequence converging to the empty word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.MooreWords

open LayeredMoore LayeredMoore.Space

/-- Take successively smaller tails in the layered Moore space. -/
def block : BlockWords.Block LayeredMoore.Space where
  pole := pole
  tail e n := U (2 * n + 1) (pole e)
  op _ _ := by exact basic_open _ _
  mem _ _ := by exact self _ _
  shrink e n := by
    refine (closure_minimal ?_ (tail_closed e (2 * n + 2))).trans ?_ <;>
      rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega
  dis := by
    apply disjoint_left.mpr
    rintro (_ | _ | _) h h' <;> simp [U, tail, ht] at * <;> grind
  basis e V hv he := by
    obtain ⟨n, hn⟩ := LayeredMoore.op.mp hv _ he
    exact ⟨n, (LayeredMoore.mono (show n ≤ 2 * n + 1 by omega) _).trans hn⟩
  patch a ha V hv hx := by
    obtain ⟨n, hn⟩ := LayeredMoore.op.mp hv _ hx
    refine ⟨_, ⟨?_, basic_open n a⟩, self _ _, hn, ?_⟩
    · match a with
      | vertex i x => exact patch_closed n i x
      | edge _ _ _ => exact isClosed_singleton
      | pole e => exact (ha e rfl).elim
    intro e
    match a with
    | vertex _ _ => exact fun h ↦ h
    | edge _ _ _ => simp [U]
    | pole d => exact (ha d rfl).elim
  agree := equal_poles

/-- The neighbourhoods inherited from the development of the block. -/
def covers : block.Assignment where
  W n a := U n a.val
  op _ _ := by exact basic_open _ _
  mem _ _ := by exact self _ _
  mono a _ _ h := by exact LayeredMoore.mono h a.val
  basis a _ h := by exact LayeredMoore.op.mp h a.val
  unique a := by
    obtain ⟨n, hn⟩ := unique_centre a.val
    exact ⟨n, fun b h ↦ Subtype.ext (hn b.val h)⟩

/-- The finite words with their additional isolated sequence. -/
abbrev Words := block.Space

instance : Nonempty block.Letter :=
  ⟨⟨vertex 0 (fun _ ↦ false), fun _ ↦ by simp [block]⟩⟩

/-- The inherited covers give a Moore space. -/
theorem moore : Develop.Moore Words := block.moore covers

/-- The levels with unique centres give a σ-locally finite network. -/
theorem network : SigmaLocallyFiniteNetwork Words := block.sigma covers

/-- No cozero complement exists for the isolated sequence. -/
theorem not_cozero : ¬ CozeroComplementedSpace Words := block.not_cozero

end TopologyByExample.MooreWords
