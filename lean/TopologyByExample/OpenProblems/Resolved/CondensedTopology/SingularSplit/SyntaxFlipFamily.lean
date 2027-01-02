/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlip
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Families of changes of Cohen digits

The internal graph of the action can be selected simultaneously over any
set of parameters. On nonatoms the graph is determined by the action on members.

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


/-- The equations for the image of every code. -/
def Equations (d I L W w r : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, (x ∈ alphabet d I L → Acts d I L w x (apply r x)) ∧
    (x ∉ alphabet d I L → (∀ z ∈ apply r x, ∃ t ∈ x, z = apply r t) ∧
      ∀ t ∈ x, apply r t ∈ apply r x)

theorem equations_iff (hw : w ∈ V) {r : ZFSet.{u}} :
    Equations (aleph1In V) I L (frame hi hl).W w r ↔
      ∀ x ∈ (frame hi hl).W, apply r x = (motion hi hl hw).fn x := by
  have ha := alphabet_mem aleph1In_mem hi hl
  constructor
  · intro h x
    induction x using ZFSet.inductionOn with | _ x ih
    intro hx
    rw [motion_eq hi hl hw hx]
    by_cases hxA : x ∈ A
    · rw [Syntax.move_atom hxA]
      exact ((h x hx).1 hxA).unique isOrdinal_aleph1In
        ((exists_atom hi hl hw).choose_spec.2.2 _ hxA)
    have he (t) (ht : t ∈ x) : apply r t = Syntax.move A (atom hi hl hw) t := by
      have ht' := Syntax.subset_of_not_atom ha hx hxA ht
      rw [ih t ht ht', motion_eq hi hl hw ht']
    obtain ⟨h₁, h₂⟩ := (h x hx).2 hxA
    ext z
    rw [Syntax.mem_move hxA]
    constructor
    · intro hz
      obtain ⟨t, ht, rfl⟩ := h₁ z hz
      exact ⟨_, ht, he _ ht⟩
    · rintro ⟨t, ht, rfl⟩
      rw [← he _ ht]
      exact h₂ _ ht
  · intro h x hx
    rw [h x hx, motion_eq hi hl hw hx]
    refine ⟨fun hxa ↦ ?_, fun hxa ↦ ?_⟩
    · rw [Syntax.move_atom hxa]
      exact (exists_atom hi hl hw).choose_spec.2.2 _ hxa
    · have he (t) (ht : t ∈ x) : apply r t = Syntax.move A (atom hi hl hw) t := by
        have ht' := Syntax.subset_of_not_atom ha hx hxa ht
        rw [h t ht', motion_eq hi hl hw ht']
      constructor
      · intro z hz
        obtain ⟨t, ht, rfl⟩ := (Syntax.mem_move hxa).1 hz
        exact ⟨_, ht, (he _ ht).symm⟩
      · exact fun t ht ↦ (Syntax.mem_move hxa).2 ⟨_, ht, he _ ht⟩

/-- Uniform ground graphs for a family of address sets. -/
theorem family {Y : ZFSet.{u}} (hy : Y ∈ V) :
    ∃ c ∈ V, ZFSet.IsFunc Y (funsIn V (frame hi hl).W (frame hi hl).W) c ∧
    ∀ w, ∀ hw : w ∈ Y, ∀ x ∈ (frame hi hl).W,
      apply (apply c w) x = (motion hi hl (trans hy hw)).fn x := by
  have hm := (frame hi hl).W_mem
  obtain ⟨c, hc, hcf, he⟩ := exists_selector_of_definable hy (funsIn_mem hm hm)
    (P := Equations (aleph1In V) I L (frame hi hl).W) (by
      have hd := aleph1In_mem (M := V)
      have ha := alphabet_mem hd hi hl
      unfold Equations Acts Change digitAt digit label mark
      zfdef) (by
        intro w hw
        obtain ⟨r, hr, hf, h⟩ := exists_graph hi hl (trans hy hw)
        exact ⟨r, (mem_funsIn hm hm).2 ⟨hr, hf⟩, (equations_iff hi hl (trans hy hw)).2 h⟩)
  exact ⟨c, hc, hcf, fun w hw ↦ (equations_iff hi hl (trans hy hw)).1 (he w hw)⟩


/-- A sequence of ground graphs for the single-bit changes in one column. -/
theorem singletons {j : ZFSet.{u}} (hj : j ∈ V) :
    ∃ c ∈ V, ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ x ∈ (frame hi hl).W,
      apply (apply c n) x =
        (motion hi hl (singleton_mem (pair_mem hj (trans omega_mem hn)))).fn x := by
  have hm := (frame hi hl).W_mem
  have hy := prod_mem (singleton_mem hj) omega_mem
  obtain ⟨c, hc, hcf, he⟩ := family hi hl (powersetIn_mem hy)
  have hw (n) (hn : n ∈ ZFSet.omega) :
      {ZFSet.pair j n} ∈ powersetIn V (ZFSet.prod {j} ZFSet.omega) := by
    refine (mem_powersetIn hy).2 ⟨singleton_mem (pair_mem hj (trans omega_mem hn)), ?_⟩
    intro z hz
    rw [ZFSet.mem_singleton.1 hz]
    exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_singleton.2 rfl, hn⟩
  obtain ⟨d, hd, _, h⟩ := exists_selector_of_definable omega_mem (funsIn_mem hm hm)
    (P := fun n f ↦ f = apply c {ZFSet.pair j n}) (by zfdef) (by
      intro n hn
      exact ⟨_, apply_mem_codomain hcf (hw n hn), rfl⟩)
  exact ⟨d, hd, fun n hn x hx ↦ by rw [h n hn]; exact he _ (hw n hn) x hx⟩

end Flip

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
