/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlip
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlipAction
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Invariance of support under changes of digits

A digit change leaves the column indices and the labels unchanged. It fixes
every code which makes no use of the addresses changed.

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


variable (hw : w ∈ V) {k : ZFSet.{u}}

theorem idx_eq (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hx : x ∈ (frame hi hl).W) :
    codeIdx D (aleph1In V) ((motion hi hl hw).fn x) = codeIdx D (aleph1In V) x := by
  rw [← restrict D.memI D.memL hw hi hl hs ht hx]
  have he (E : ZFSet.{u}) := support_iff D.memI D.memL hw (E := E) (B := D.L)
    (frame_mono hi hl D.memI D.memL hs ht hx)
  simp only [support_subset_iff (D := D) isOrdinal_aleph1In] at he
  exact subset_antisymm ((he _).2 ⟨subset_rfl, ZFSet.sep_subset⟩).1
    ((he _).1 ⟨subset_rfl, ZFSet.sep_subset⟩).1

theorem lab_eq (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hx : x ∈ (frame hi hl).W) :
    codeLab D (aleph1In V) ((motion hi hl hw).fn x) = codeLab D (aleph1In V) x := by
  rw [← restrict D.memI D.memL hw hi hl hs ht hx]
  have he (B : ZFSet.{u}) := support_iff D.memI D.memL hw (E := D.I) (B := B)
    (frame_mono hi hl D.memI D.memL hs ht hx)
  simp only [support_subset_iff (D := D) isOrdinal_aleph1In] at he
  exact subset_antisymm ((he _).2 ⟨ZFSet.sep_subset, subset_rfl⟩).2
    ((he _).1 ⟨ZFSet.sep_subset, subset_rfl⟩).2

theorem fixed (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hx : x ∈ (frame hi hl).W)
    (hf : ∀ i ∈ codeIdx D (aleph1In V) x, ∀ ν ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair i ν) n ∉ w) : (motion hi hl hw).fn x = x := by
  rw [← restrict D.memI D.memL hw hi hl hs ht hx,
    motion_eq D.memI D.memL hw (frame_mono hi hl D.memI D.memL hs ht hx)]
  apply Syntax.move_fixed
  intro z hz
  rcases atom_cases (Syntax.support_sub _ _ hz) with
    ⟨a, ha, rfl⟩ | ⟨j, hj, μ, hv, m, hn, c, hc, rfl⟩
  · exact atom_label _ _ _ ha
  · have ht' := hf j (mem_codeIdx.2 ⟨hj, μ, hv, m, hn, c, hc, hz⟩) μ hv m hn
    rw [atom_bit D.memI D.memL hw hj hv hn hc, bit, ite_eq_right ht']

theorem fixed_single (hk : k ∈ V) (hv : ν ∈ V) (hn : n ∈ V)
    (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hx : x ∈ (frame hi hl).W)
    (hf : k ∉ codeIdx D (aleph1In V) x) :
    (motion hi hl (singleton_mem (pair_mem (pair_mem hk hv) hn))).fn x = x := by
  refine fixed hi hl _ hs ht hx fun i h _ _ _ _ he ↦ hf ?_
  rw [← (ZFSet.pair_inj.1 (ZFSet.pair_inj.1 (ZFSet.mem_singleton.1 he)).1).1]
  exact h

end Flip

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
