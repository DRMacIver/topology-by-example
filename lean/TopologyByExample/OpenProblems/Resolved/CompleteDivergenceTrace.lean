/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceStems
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Following a branch through a merge

In the list construction following A. Dow's *Compact C-closed spaces need not be
sequential*, the first label of a prefix may be supplied by an unrelated block.
Knowing the label in both filters suffices to transfer each cited lower label and
its bit. Equality of the two entire branches in the new filter is unnecessary.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable (W : Run.{u}) {p a b i j γ β : ZFSet.{u}}

/-- The raw list at an ordinary coordinate. -/
abbrev seq (p β : ZFSet.{u}) := apply W.D.e (apply p β)

/-- The list of actions at a tree slot. -/
abbrev list (p β j : ZFSet.{u}) := stem W.O W.D.A j (W.seq p β)

/-- Every entry in a condition of this filter exhibits its decoded list. -/
theorem occurs_at (hp : p ∈ W.G) (h : β ∈ dom p) : Occurs W.D.e β W.G (W.seq p β) := by
  have hv := W.code_mem hp h
  exact ⟨p, hp, _, (Book.dom_apply W.B.index_top (W.generic.subset hp) h).2,
    pair_apply_mem (isFunction_of_isFunc W.D.split.onto.1)
      ((dom_eq_of_isFunc W.D.split.onto.1).symm ▸ hv)⟩

/-- Each level cited in an action is below its split. -/
theorem below (hj : j ∈ W.O) {x : Bool} (h : (Sum.inr i, x) ∈ W.list p β j) : i ∈ j :=
  legal W.decoder hj h

/-- The declared label and branch bit survive in a new generic, and the slot
belongs to the old support. -/
structure Fixed (p : ZFSet.{u}) (H : W.Alternative) (a j : ZFSet.{u}) : Prop where
  mem : W.L a j ∈ dom p
  label : (W.change H).L a j = W.L a j
  bit : (W.change H).T a j = W.T a j

/-- Earlier restrictions decide every label and bit used by the condition. -/
structure Prepared (p : ZFSet.{u}) : Prop where
  tree : ∀ a ∈ W.κ, ∀ j ∈ W.O, slot W.O a j ∈ dom p →
    ∀ H : W.Alternative, restrict p (slot W.O a j) ∈ H.val →
      ∀ i x, (Sum.inr i, x) ∈ W.list p (slot W.O a j) j → W.Fixed p H a i
  promise : ∀ a ∈ W.κ, W.last a ∈ dom p → ∀ H : W.Alternative, restrict p (W.last a) ∈ H.val →
    (W.change H).bound a = W.bound a ∧ ∀ i ∈ W.levels p a, W.Fixed p H a i

/-- The levels represented somewhere in the support of p. -/
def Used (p j : ZFSet.{u}) := ∃ a ∈ W.κ, slot W.O a j ∈ dom p

/-- A labeling of a prefix by this slot identifies all its lower bits and labels. -/
theorem lower (ha : a ∈ W.κ) (hb : b ∈ W.κ) (hj : j ∈ W.O) (hi : i ∈ j)
    (he : W.L a j = slot W.O b j) : W.L a i = W.L b i ∧ W.T a i = W.T b i := by
  have hf := W.first (W.branch ha) j
  have hh := ZFSet.mem_insert_of_mem W.O hj
  have h := (Slots.unique hf.1 hb hh hh he).1
  rw [h] at hf
  refine ⟨W.label_eq (W.branch ha) (W.branch hb) (fun x hx ↦
    (hf.2.1 x ((isOrdinal_aleph1In.mem hj).isTransitive _ hi hx)).symm), ?_⟩
  exact Bool.eq_iff_iff.mpr (bit_true.trans ((hf.2.1 i hi).symm.trans bit_true.symm))

variable {W} {H : W.Alternative}

/-- Every fixed split contributes its height to the finite list of levels. -/
theorem Fixed.used (h : W.Fixed p H a j) (ha : a ∈ W.κ) : W.Used p j :=
  ⟨_, (W.first (W.branch ha) j).1, h.mem⟩

/-- An old prefix in the new generic puts all smaller restrictions there too. -/
theorem shorter (hp : restrict p γ ∈ H.val) (hγ : γ ∈ W.κ) (hβ : β ∈ γ) :
    restrict p β ∈ H.val := by
  have hs := W.B.subset_of_mem (W.B.index_lt hγ) hβ
  have hh := W.B.index_lt (isOrdinal_aleph2In.isTransitive _ hγ hβ)
  have h := (Book.restrict_mem_res W.B.index_top hh (W.B.index_subset hh) H.property hp).1
  rwa [restrict_restrict_of_subset hs] at h

/-- A fixed split in the relevant prefix passes its fixed data down to each
cited predecessor, even if the actual slot comes from another block. -/
theorem Prepared.down (h : W.Prepared p) (ha : a ∈ W.κ) (hj : j ∈ W.O)
    (hf : W.Fixed p H a j) (hp : restrict p (W.L a j) ∈ H.val)
    {x : Bool} (hc : (Sum.inr i, x) ∈ W.list p (W.L a j) j) :
    W.Fixed p H a i := by
  let b := W.block (W.r a) j
  have hb : b ∈ W.κ := (W.first (W.branch ha) j).1
  have hi := W.below hj hc
  have h0 := h.tree b hb j hj hf.mem H hp i x hc
  have he := W.lower ha hb hj hi rfl
  have he' := (W.change H).lower ha (b := b) hb hj hi hf.label
  exact ⟨he.1.symm ▸ h0.mem, he'.1.trans (h0.label.trans he.1.symm),
    he'.2.trans (h0.bit.trans he.2.symm)⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
