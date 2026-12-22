/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTipPaths
import all TopologyByExample.Theorems.PathPieces
import Mathlib.Topology.Subpath

/-!
# Fundamental groups after adjoining a cocountable point

A loop and all its homotopies stay in the path component of its basepoint.
Each old point therefore retains its fundamental group, and the new point
has trivial fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PathPieces

/-- The inclusion of a union of path components induces an isomorphism
of fundamental groups at each of its points. -/
noncomputable def fundamentalGroupEquiv {Y : Type} [TopologicalSpace Y] {S : Set Y}
    (h : ∀ a b, Joined a b → (a ∈ S ↔ b ∈ S)) (x : S) :
    FundamentalGroup S x ≃* FundamentalGroup Y x.val := by
  refine MulEquiv.ofBijective (FundamentalGroup.map (ContinuousMap.subtypeVal S) x)
    ⟨injective_on_piOne h x, ?_⟩
  rintro ⟨q⟩
  refine Quotient.inductionOn q fun p ↦ ?_
  have hm (t : unitInterval) : p t ∈ S := by
    have hj : Joined x.val (p t) := ⟨(p.subpath 0 t).cast p.source.symm rfl⟩
    exact (h _ _ hj).mp x.property
  let l : Path x x := ⟨⟨fun t ↦ ⟨p t, hm t⟩, p.continuous.subtype_mk _⟩,
    Subtype.ext p.source, Subtype.ext p.target⟩
  exact ⟨FundamentalGroup.fromPath ⟦l⟧, rfl⟩

end TopologyByExample.PathPieces

namespace TopologyByExample.CountableTip

variable {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X]

/-- The fundamental group at an old point is unchanged. -/
noncomputable def oldFundamentalGroupEquiv (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (Space X) (old x) :=
  (Homeomorph.fundamentalGroupMulEquiv old_embedding.isEmbedding.toHomeomorph x).trans
    (PathPieces.fundamentalGroupEquiv (fun _ _ ↦ path_mem) _)

/-- Every loop at the new point is constant. -/
theorem subsingleton_tip : Subsingleton (FundamentalGroup (Space X) tip) := by
  let S : Set (Space X) := (range old)ᶜ
  have : ContractibleSpace S := contractible
  have ht : tip ∈ S := by rintro ⟨x, hx⟩; exact old_ne_tip x hx
  let e := PathPieces.fundamentalGroupEquiv (S := S) (fun _ _ h ↦ not_congr (path_mem h)) ⟨tip, ht⟩
  exact e.symm.injective.subsingleton

/-- Adjoining a cocountable point preserves finite generation of fundamental groups. -/
theorem fgFundamentalGroup [h : FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace (Space X) := by
  constructor
  intro z
  cases z with
  | none =>
    have := subsingleton_tip (X := X)
    exact inferInstanceAs (Group.FG (FundamentalGroup (Space X) tip))
  | some x =>
    have := h.out x
    let e := oldFundamentalGroupEquiv x
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Adjoining a cocountable point introduces no torsion into fundamental groups. -/
theorem torsionFreeFundamentalGroup [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (Space X) := by
  constructor
  intro z
  cases z with
  | none => exact fun _ _ _ _ ↦ (subsingleton_tip (X := X)).elim _ _
  | some x =>
    change ∀ (g : FundamentalGroup (Space X) (old x)) (n : ℕ), n ≠ 0 → g ^ n = 1 → g = 1
    intro g n hn hg
    let e := (oldFundamentalGroupEquiv x).symm
    apply e.injective
    rw [map_one]
    exact h.out _ _ n hn (by rw [← map_pow, hg, map_one])

end TopologyByExample.CountableTip
