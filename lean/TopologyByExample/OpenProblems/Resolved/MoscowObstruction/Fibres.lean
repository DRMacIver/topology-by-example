/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic

/-!
# Matching finite ranges by a change of coordinates

Adjoin countably many copies of each nonempty closed subspace. The added product
absorbs a further copy of any of the fibres of a continuous finite-valued map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

variable (T : Type) [TopologicalSpace T]

/-- Index set of the auxiliary product. -/
abbrev Piece := {A : Set T // IsClosed A ∧ A.Nonempty}

/-- The product absorbing the fibres. -/
abbrev Extra := ∀ A : Piece T, ℕ → ↥A.val

/-- A single coordinate in which we shall act. -/
abbrev Block := T × Extra T

instance piece_compact [CompactSpace T] (A : Piece T) : CompactSpace ↥A.val :=
  isCompact_iff_compactSpace.mp A.property.1.isCompact

instance piece_nonempty (A : Piece T) : Nonempty ↥A.val := A.property.2.to_subtype

private def headTail : (ℕ → T) ≃ₜ T × (ℕ → T) where
  toFun x := (x 0, fun i ↦ x (i + 1))
  invFun x n := Nat.casesOn n x.1 x.2
  left_inv x := by funext n; cases n <;> rfl
  right_inv x := by rfl
  continuous_toFun := (continuous_apply _).prodMk (continuous_pi fun i ↦ continuous_apply _)
  continuous_invFun := by
    refine continuous_pi fun n ↦ ?_
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd

variable {T}

private def absorb (A : Piece T) : Extra T ≃ₜ ↥A.val × Extra T := by
  classical
  let e := Homeomorph.piSplitAt A (fun B : Piece T ↦ ℕ → ↥B.val)
  exact e.trans (((headTail ↥A.val).prodCongr (Homeomorph.refl _)).trans
    ((Homeomorph.prodAssoc _ _ _).trans ((Homeomorph.refl _).prodCongr e.symm)))

private theorem split_fibres [CompactSpace T] [T2Space T]
    (f : C(T, ℝ)) (S : Set ℝ) (hs : S.Finite) (he : range f = S) :
    ∃ e : S × Extra T ≃ₜ Block T, ∀ p, f (e p).1 = p.1.val := by
  let : Finite S := hs
  let A (s : S) : Piece T := ⟨{x | f x = s.val}, isClosed_eq f.continuous continuous_const,
    show s.val ∈ range f from he.symm ▸ s.property⟩
  let e (s : S) := absorb (A s)
  let g : S × Extra T → Block T := fun p ↦
    (((e p.1) p.2).1.val, ((e p.1) p.2).2)
  have hg (p : S × Extra T) : f (g p).1 = p.1.val := ((e p.1) p.2).1.property
  have hc : Continuous g := by
    refine continuous_prod_of_discrete_left.mpr fun s ↦ ?_
    exact (continuous_subtypeVal.comp (e s).continuous.fst).prodMk (e s).continuous.snd
  have hb : Function.Bijective g := by
    constructor
    · rintro ⟨s, x⟩ ⟨t, y⟩ h
      have hst : s = t := Subtype.ext
        ((hg (s, x)).symm.trans ((congrArg (fun z : Block T ↦ f z.1) h).trans (hg (t, y))))
      subst t
      have hxy := (e s).injective (show e s x = e s y from
        Prod.ext (Subtype.ext (congrArg Prod.fst h)) (congrArg (fun b : Block T ↦ b.2) h))
      rw [hxy]
    · rintro ⟨x, y⟩
      let s : S := ⟨f x, he ▸ mem_range_self x⟩
      obtain ⟨a, ha⟩ := (e s).surjective (⟨x, rfl⟩, y)
      exact ⟨(s, a), by simp [g, ha]⟩
  exact ⟨(Equiv.ofBijective g hb).toHomeomorphOfContinuousClosed hc hc.isClosedMap, hg⟩

/-- Finite-valued continuous functions with the same range become conjugate on a block. -/
theorem match_ranges [CompactSpace T] [T2Space T] (f g : C(T, ℝ))
    (hg : (range g).Finite) (he : range f = range g) :
    ∃ e : Block T ≃ₜ Block T, ∀ x, f (e x).1 = g x.1 := by
  obtain ⟨a, ha⟩ := split_fibres f _ hg he
  obtain ⟨b, hb⟩ := split_fibres g _ hg rfl
  refine ⟨b.symm.trans a, fun x ↦ ?_⟩
  exact (ha (b.symm x)).trans (by simpa using (hb (b.symm x)).symm)

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
