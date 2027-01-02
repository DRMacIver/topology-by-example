/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction

/-!
# The small suborders of the iteration

For each index k of a memory structure we consider the atoms of the labels active at k and the
digits of the columns of k and of the indices remembered by k. The codes built from these atoms
give a smaller iteration frame. Its conditions are the conditions whose support consists of these
atoms, which are the conditions read at k.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms Supported

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {k p x α : ZFSet.{u}}

/-- The atoms which are available at an index. -/
def cut (D : Memory V) (k : ZFSet.{u}) : ZFSet.{u} :=
  alphabet (aleph1In V) (own D k) (D.active k)

theorem own_subset (hk : k ∈ D.I) : own D k ⊆ D.I := fun x hx ↦ by
  rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
  exacts [hk, (D.mem_memIndices.1 hx).1]

theorem active_subset : D.active k ⊆ D.L := fun _ h ↦ (D.mem_active.1 h).1

theorem cut_mem (hk : k ∈ D.I) : cut D k ∈ V :=
  alphabet_mem aleph1In_mem (own_mem hk) (D.active_mem hk)

theorem cut_subset (hk : k ∈ D.I) : cut D k ⊆ atoms D :=
  alphabet_mono _ (own_subset hk) active_subset

theorem cut_large (hk : k ∈ D.I) : Syntax.Large V (cut D k) :=
  large (own_mem hk) (D.active_mem hk)

/-- The frame of all codes. -/
abbrev fullFrame (D : Memory V) : FSFrame V := frame D.memI D.memL

/-- The frame of the codes built from the atoms available at an index. -/
abbrev cutFrame (hk : k ∈ D.I) : FSFrame V := frame (own_mem hk) (D.active_mem hk)

theorem fullFrame_W : (fullFrame D).W = Syntax.W V (atoms D) := rfl

theorem cutFrame_W (hk : k ∈ D.I) : (cutFrame hk).W = Syntax.W V (cut D k) := rfl

theorem cutFrame_L (hk : k ∈ D.I) : (cutFrame hk).L = (fullFrame D).L := rfl

theorem cutFrame_sub (hk : k ∈ D.I) : (cutFrame hk).W ⊆ (fullFrame D).W :=
  frame_mono _ _ _ _ (own_subset hk) active_subset

/-- The codes of the smaller frame are the codes with a support in the cut. -/
theorem mem_cutFrame_W (hk : k ∈ D.I) : x ∈ (cutFrame hk).W ↔
    x ∈ (fullFrame D).W ∧ Syntax.support (atoms D) x ⊆ cut D k :=
  ⟨fun h ↦ ⟨cutFrame_sub hk h,
    Syntax.support_le (cut_mem hk) (cut_subset hk) (atoms_large D) h⟩,
    fun h ↦ Syntax.W_restrict (atoms_mem D) (cut_mem hk) h.1 h.2⟩

/-- The conditions of the smaller frame are the conditions with a support in the cut. -/
theorem mem_cutFrame_conds (hk : k ∈ D.I) (hα : α ∈ insert (fullFrame D).L (fullFrame D).L) :
    p ∈ (cutFrame hk).conds α ↔
      p ∈ (fullFrame D).conds α ∧ Syntax.support (atoms D) p ⊆ cut D k := by
  have hα' : α ∈ insert (cutFrame hk).L (cutFrame hk).L := hα
  have hA := atoms_mem D
  have hαV : α ∈ V := (fullFrame D).stage_mem hα
  have hαL : α ⊆ aleph1In V := (fullFrame D).stage_subset hα
  rw [(cutFrame hk).mem_conds hαV, (fullFrame D).mem_conds hαV]
  constructor
  · rintro ⟨hp, hs, hf, hd⟩
    have hpW : p ∈ (cutFrame hk).W := Syntax.of_countable (cut_mem hk) hp
      (isCountableIn_of_isFiniteIn hp (isFiniteIn_of_isFunction_dom_finite hp hf hd))
      fun z hz ↦ by
        obtain ⟨β, hβ, w, hw, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
        exact pair_mem_codes (cut_mem hk) (Syntax.ordinal_mem (cut_mem hk) (hαL hβ)) hw
    refine ⟨⟨hp, fun z hz ↦ ?_, hf, hd⟩, ((mem_cutFrame_W hk).1 hpW).2⟩
    obtain ⟨β, hβ, w, hw, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
    exact ZFSet.pair_mem_prod.2 ⟨hβ, cutFrame_sub hk hw⟩
  · rintro ⟨⟨hp, hs, hf, hd⟩, hsup⟩
    refine ⟨hp, fun z hz ↦ ?_, hf, hd⟩
    obtain ⟨β, hβ, w, hw, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
    have hn := notMem_atoms (atoms_large D)
      (isCountableIn_of_isFiniteIn hp (isFiniteIn_of_isFunction_dom_finite hp hf hd))
    have hpair (a b : ZFSet.{u}) (ha : a ∈ V) (hb : b ∈ V) : ({a, b} : ZFSet.{u}) ∉ atoms D :=
      notMem_atoms (atoms_large D) (isCountableIn_insert ha (singleton_mem hb)
        (isCountableIn_singleton hb))
    have hβV := trans hαV hβ
    have hwV := trans (fullFrame D).W_mem hw
    have h₁ : ({β, w} : ZFSet.{u}) ∈ V := insert_mem hβV (singleton_mem hwV)
    have hw₁ : Syntax.support (atoms D) w ⊆ Syntax.support (atoms D) p :=
      ((Syntax.support_down (hpair β w hβV hwV) (ZFSet.mem_pair.2 (.inr rfl))).trans
        (Syntax.support_down (hpair {β} {β, w} (singleton_mem hβV) h₁)
          (ZFSet.mem_pair.2 (.inr rfl)))).trans (Syntax.support_down hn hz)
    exact ZFSet.pair_mem_prod.2 ⟨hβ, (mem_cutFrame_W hk).2 ⟨hw, hw₁.trans hsup⟩⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
