/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Frame

/-!
# Pieces, targets and basic neighbourhoods in a Balogh frame

At a stage `ξ` the request is served by a partition; `piece ξ x` is the member of that
partition containing `x` (the whole space if `x` lies outside the level of a family request), and
`target ξ x` is the member of the request that this piece refines. The sets
`nbhd t K x = ⋂_{ξ ∈ t} piece ξ x ∩ (W (x.2 + 1) \ K)` are the basic neighbourhoods of `x`; such a
neighbourhood is *complete* if for every `ξ ∈ t` the neighbourhood built from the stages of `t`
below `ξ` is already contained in `target ξ x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

namespace Frame

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] (F : Frame C I)

open Classical in
/-- The piece of the partition at stage `ξ` containing `x` (the whole space if `x` lies outside
the level of a family request). -/
def piece (ξ : I) (x : C × ℕ) : Set (C × ℕ) :=
  match F.req ξ with
  | .pair S₀ S₁ => if x ∈ F.pairPiece ξ S₀ S₁ then F.pairPiece ξ S₀ S₁ else (F.pairPiece ξ S₀ S₁)ᶜ
  | .seq n S =>
    match F.seqIndex ξ n S x with
    | some ρ => F.seqPiece ξ n S ρ
    | none => univ

open Classical in
/-- The member of the request at stage `ξ` that the piece containing `x` refines (the whole space
if `x` lies outside the level of a family request). -/
def target (ξ : I) (x : C × ℕ) : Set (C × ℕ) :=
  match F.req ξ with
  | .pair S₀ S₁ => if x ∈ F.pairPiece ξ S₀ S₁ then S₁ else S₀
  | .seq n S =>
    match F.seqIndex ξ n S x with
    | some ρ => S ρ
    | none => univ

/-- The side of `x` at a binary stage: `true` if `x` lies in the second piece. -/
def side (ξ : I) (x : C × ℕ) : Prop :=
  match F.req ξ with
  | .pair S₀ S₁ => x ∈ F.pairPiece ξ S₀ S₁
  | .seq _ _ => False

theorem mem_piece (ξ : I) (x : C × ℕ) : x ∈ F.piece ξ x := by
  unfold piece
  split
  · rename_i S₀ S₁ _
    by_cases h : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [h, ite_true]
    · simp only [h, ite_false]
      exact h
  · split
    · rename_i h
      exact h
    · exact mem_univ x

theorem piece_subset_target (ξ : I) (hv : (F.req ξ).Valid) (x : C × ℕ) :
    F.piece ξ x ⊆ F.target ξ x := by
  unfold piece target
  split
  · rename_i S₀ S₁ hreq
    rw [hreq] at hv
    by_cases h : x ∈ F.pairPiece ξ S₀ S₁
    · simp only [h, ite_true]
      exact F.pairPiece_subset hv ξ
    · simp only [h, ite_false]
      exact F.compl_pairPiece_subset ξ S₀ S₁
  · split
    · exact fun y hy ↦ (F.seqPiece_subset _ _ _ _ hy).1
    · exact Subset.rfl

/-- The basic neighbourhood of `x` given by a finite set `t` of stages and a finite set `K` of
excluded points. -/
def nbhd (t : Finset I) (K : Finset (C × ℕ)) (x : C × ℕ) : Set (C × ℕ) :=
  (⋂ ξ ∈ t, F.piece ξ x) ∩ (W (x.2 + 1) \ (K : Set (C × ℕ)))

theorem mem_nbhd {t : Finset I} {K : Finset (C × ℕ)} {x : C × ℕ} (hx : x ∉ K) :
    x ∈ F.nbhd t K x := by
  refine ⟨mem_iInter₂.2 fun ξ _ ↦ F.mem_piece ξ x, ?_, hx⟩
  exact Nat.lt_succ_self x.2

theorem nbhd_anti {t t' : Finset I} {K K' : Finset (C × ℕ)} (ht : t ⊆ t') (hK : K ⊆ K')
    (x : C × ℕ) : F.nbhd t' K' x ⊆ F.nbhd t K x := by
  rintro y ⟨hy, hW, hK'⟩
  refine ⟨mem_iInter₂.2 fun ξ hξ ↦ mem_iInter₂.1 hy ξ (ht hξ), hW, fun h ↦ hK' (hK h)⟩

variable [LinearOrder I]

/-- A basic neighbourhood is *complete* if, for each of its stages `ξ`, the neighbourhood given by
the earlier stages is contained in the target at `ξ`. -/
def IsComplete (t : Finset I) (K : Finset (C × ℕ)) (x : C × ℕ) : Prop :=
  ∀ ξ ∈ t, F.nbhd (t.filter (· < ξ)) K x ⊆ F.target ξ x

end Frame

end TopologyByExample.ScreenableDowker
