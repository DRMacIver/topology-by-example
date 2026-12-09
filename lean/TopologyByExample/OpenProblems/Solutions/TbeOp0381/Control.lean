/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Pieces

/-!
# Control pairs

In Balogh's construction the preference of the column `β` at a stage is read off from a
*control pair* `(A_β, d_β)` attached to `β`: a set `A_β` of columns (countable in the
application) and a table `d_β` assigning preferences to *traces* of requests on `A_β`. The trace
of a binary cover keeps the parts of its two members inside the columns of `A`; the trace of a
family keeps its level, and the parts inside the columns of `A` of the members with index in `A`.

The key observation (`mem_piece_of_pref_eq`): if a point `y` lies in the target of `x` at a stage
and the preference of the column of `y` at that stage is the index of `x`, then `y` lies in the
piece of `x` (for family stages, provided `y` lies in the level).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type}

/-- A control pair: a set of columns and a table of preferences on traces. -/
structure Ctrl (C : Type) where
  /-- The set of columns on which traces are taken. -/
  A : Set C
  /-- The preference attached to a trace: a side for binary covers, a member for families. -/
  d : Request C → Option (Bool ⊕ C)

open Classical in
/-- The trace of a request on the columns of `A`. -/
def trace (A : Set C) : Request C → Request C
  | .pair S₀ S₁ => .pair (S₀ ∩ {x | x.1 ∈ A}) (S₁ ∩ {x | x.1 ∈ A})
  | .seq n S => .seq n fun ρ ↦ if ρ ∈ A then S ρ ∩ {x | x.1 ∈ A} else ∅

variable [LinearOrder C]

/-- The frame whose preferences are read off from the control pairs `ctrl β`. -/
def baloghFrame (req : I → Request C) (ctrl : C → Ctrl C) : Frame C I where
  req := req
  pref₁ ξ β := decide ((ctrl β).d (trace (ctrl β).A (req ξ)) = some (Sum.inl true))
  pref₂ ξ β :=
    match (ctrl β).d (trace (ctrl β).A (req ξ)) with
    | some (Sum.inr ρ) => some ρ
    | _ => none

namespace Frame

variable [WellFoundedLT C] (F : Frame C I)

open Classical in
/-- The index of `x` at stage `ξ`: its side at a binary stage, the index of its piece at a family
stage (`none` outside the level). -/
def index (ξ : I) (x : C × ℕ) : Option (Bool ⊕ C) :=
  match F.req ξ with
  | .pair S₀ S₁ => some (Sum.inl (decide (x ∈ F.pairPiece ξ S₀ S₁)))
  | .seq n S => (F.seqIndex ξ n S x).map Sum.inr

/-- The height of the request at stage `ξ`: the level of a family, and `0` for binary covers. -/
def height (ξ : I) : ℕ :=
  match F.req ξ with
  | .pair _ _ => 0
  | .seq n _ => n

end Frame

section balogh

variable [WellFoundedLT C] (req : I → Request C) (ctrl : C → Ctrl C)

/-- The preference of column `β` at stage `ξ` in the Balogh frame. -/
def pref (ξ : I) (β : C) : Option (Bool ⊕ C) := (ctrl β).d (trace (ctrl β).A (req ξ))

/-- **Observation.** If `y` lies in the target of `x` at a stage, `y` lies in the level if the
request is a family, and the preference of the column of `y` is the index of `x`, then `y` lies
in the piece of `x`. -/
theorem mem_piece_of_pref_eq {ξ : I} {x y : C × ℕ}
    (hy : y ∈ (baloghFrame req ctrl).target ξ x)
    (hlev : ∀ n S, req ξ = .seq n S → y.2 < n)
    (hp : pref req ctrl ξ y.1 = (baloghFrame req ctrl).index ξ x) :
    y ∈ (baloghFrame req ctrl).piece ξ x := by
  classical
  set F := baloghFrame req ctrl
  have hreq : F.req = req := rfl
  unfold Frame.target at hy
  unfold Frame.index at hp
  unfold Frame.piece
  split
  · rename_i S₀ S₁ heq
    rw [heq] at hy hp
    simp only at hy hp
    by_cases hx : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [hx, ite_true] at hy ⊢
      simp only [hx, decide_true] at hp
      left
      refine ⟨?_, hy⟩
      change decide (pref req ctrl ξ y.1 = some (Sum.inl true)) = true
      simp [hp]
    · simp only [hx, ite_false] at hy ⊢
      simp only [hx, decide_false] at hp
      rintro (⟨h1, -⟩ | h2)
      · change decide (pref req ctrl ξ y.1 = some (Sum.inl true)) = true at h1
        simp [hp] at h1
      · exact h2 hy
  · rename_i n S heq
    rw [heq] at hy hp
    simp only at hy hp
    have hn := hlev n S (hreq ▸ heq)
    split
    · rename_i ρ hρ
      rw [hρ] at hy hp
      simp only [Option.map_some] at hp
      have hpref : F.pref₂ ξ y.1 = some ρ := by
        change (match (ctrl y.1).d (trace (ctrl y.1).A (req ξ)) with
          | some (Sum.inr ρ) => some ρ
          | _ => none) = some ρ
        change pref req ctrl ξ y.1 = _ at hp
        unfold pref at hp
        rw [hp]
      change F.seqIndex ξ n S y = some ρ
      unfold Frame.seqIndex
      split_ifs with h₁ h₂
      · have := hpref.symm.trans h₂.choose_spec.1
        exact congrArg some (Option.some_injective _ this).symm
      · exact absurd ⟨ρ, hpref, hy⟩ h₂
      · exact absurd ⟨hn, ρ, hy⟩ h₁
    · exact mem_univ y

end balogh

end TopologyByExample.ScreenableDowker
