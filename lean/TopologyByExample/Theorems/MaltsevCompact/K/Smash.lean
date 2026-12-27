/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Cap
public import TopologyByExample.Theorems.MaltsevCompact.K.Vanishing

/-!
# The quotient map for a sum of scalar representations

In a product of two compactified representations one obtains the
compactification of their direct sum by collapsing the axes. The two
retractions onto the axes commute. Hence pullback on K is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

variable {V W U : Type}
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]
  [NormedAddCommGroup U] [NormedSpace ℂ U] [FiniteDimensional ℂ U]

namespace Smash

variable (X) (χ : G →* Circle)

/-- The collapse of the axes, with an arbitrary compact parameter. -/
def collapse (e : (V × W) ≃L[ℂ] U) :
    Base.Map ((X.prod (cap χ V)).prod (cap χ W)) (X.prod (cap χ U)) where
  toFun p := (p.1.1, join e.toHomeomorph (p.1.2,p.2))
  cont := by
    have := FiniteDimensional.proper ℂ V
    have := FiniteDimensional.proper ℂ W
    exact continuous_fst.fst.prodMk ((continuous_join e.toHomeomorph).comp
      (continuous_fst.snd.prodMk continuous_snd))
  equiv := by
    rintro g ⟨⟨x,v⟩,w⟩
    refine Prod.ext rfl ?_
    induction (show OnePoint V from v) using OnePoint.rec with
    | infty => rfl
    | coe v =>
      induction (show OnePoint W from w) using OnePoint.rec with
      | infty => rfl
      | coe w => exact congrArg OnePoint.some (map_smul e (χ g : ℂ) (v,w))

theorem collapse_apply (e : (V × W) ≃L[ℂ] U) (x : X) (v : OnePoint V) (w : OnePoint W) :
    collapse X χ e ((x,v),w) = (x,join e.toHomeomorph (v,w)) := rfl

theorem onto (e : (V × W) ≃L[ℂ] U) : Surjective (collapse X χ e) := by
  rintro ⟨x,u⟩
  obtain ⟨⟨v,w⟩, hw⟩ := join_onto e.toHomeomorph u
  exact ⟨((x,v),w), Prod.ext rfl hw⟩

/-- The axis with the first vector infinite. -/
abbrev left (V W : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W] :=
  (infinity X χ V).across (cap χ W)

/-- The axis with the second vector infinite. -/
abbrev right (V W : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W] :=
  infinity (X.prod (cap χ V)) χ W

/-- Set the first vector to infinity. -/
abbrev setLeft (V W : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W] :=
  (left X χ V W).comp ((X.fst (cap χ V)).across (cap χ W))

/-- Set the second vector to infinity. -/
abbrev setRight (V W : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W] :=
  (right X χ V W).comp ((X.prod (cap χ V)).fst (cap χ W))

theorem axes (e : (V × W) ≃L[ℂ] U) :
    Axes (collapse X χ e) (setLeft X χ V W) (setRight X χ V W) where
  onto := onto X χ e
  fst _ := rfl
  snd p := Prod.ext rfl (join_snd e.toHomeomorph p.1.2).symm
  commute _ := rfl
  fibres := by
    rintro ⟨⟨x,v⟩,w⟩ ⟨⟨y,u⟩,t⟩ h
    obtain rfl : x = y := congrArg Prod.fst h
    have he : join e.toHomeomorph (v,w) = join e.toHomeomorph (u,t) := congrArg Prod.snd h
    rcases join_eq _ _ _ he with h | h
    · exact .inl (congrArg (fun q ↦ ((x,q.1),q.2)) h)
    · refine .inr ⟨?_, ?_, rfl⟩
      · rcases (join_infty _ _).mp h with hv | hw
        · exact .inl (congrArg (fun a ↦ ((x,a),w)) hv.symm)
        · exact .inr (congrArg (fun a ↦ ((x,v),a)) hw.symm)
      · rcases (join_infty _ _).mp (he.symm.trans h) with hu | ht
        · exact .inl (congrArg (fun a ↦ ((x,a),t)) hu.symm)
        · exact .inr (congrArg (fun a ↦ ((x,u),a)) ht.symm)

end Smash

end TopologyByExample.MaltsevCompact.K
