/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CodedStage

/-!
# A missing trace by diagonalisation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

open Forcing

variable {m a g d : Idx (succ μ)} {f : Table (Idx (succ μ))}

/-- A code above the cut can disagree with each earlier record
on one of the fixed ordinal markers. -/
theorem Complete.diagonal (hf : Complete f)
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : 𝔠 ≤ μ) (hm : #(Iio m) = μ)
    (a : Idx (succ μ)) : ∃ g, a ≤ g ∧ Missing f m a g := by
  obtain ⟨e⟩ : Nonempty (Iio (mark a) ↪ Iio m) := (record_bound_next h a).trans_eq hm.symm
  let P (x : ZFSet.{0}) := ∃ t, (number (e t).val).toZFSet = x ∧
    ¬(f t.val).answer [mark (e t).val]
  let X := ZFSet.sep P (number m).toZFSet
  have hl := aleph0_le_continuum.trans h
  have hs : X ⊆ (number m).toZFSet := fun _ hx ↦ (ZFSet.mem_sep.mp hx).1
  obtain ⟨g, hg, z, hz, _, he⟩ :=
    hf.high_code hl a ((ordinal_envelope m).subset_stage hL hl hs)
  refine ⟨g, hg.le, 1, .relation 3, [z], inside_cons.mpr ⟨hz, inside_nil _⟩, ?_⟩
  rintro ⟨u, hu, hr⟩
  let t : Iio (mark a) := ⟨u, hu⟩
  have hi : (e t).val < m := (e t).property
  have ha : (f u).answer [mark (e t).val] ↔ (f (mark (e t).val)).value ∈ (f z).value :=
    hr [mark (e t).val] rfl (inside_cons.mpr ⟨(mark_lt_mark.mpr hi).le, inside_nil _⟩)
  rw [hf.value_mark, he, ZFSet.mem_sep, and_iff_right (ordinal_member hi)] at ha
  have hn : ¬(f u).answer [mark (e t).val] := by
    intro hy
    obtain ⟨s, heq, hn⟩ := ha.mp hy
    have hst : s = t := e.injective (Subtype.ext (ordinal_point_inj heq))
    subst s
    exact hn hy
  exact hn (ha.mpr ⟨t, rfl, hn⟩)

end TopologyByExample.Approachability
