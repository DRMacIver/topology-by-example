/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.RecursionRuns

/-!
# Transfinite recursion in membership models

The step sees its index and the actual graph on all smaller indices.
Both interfaces return a unique solution in the model. A fixed target
allows recursion without Replacement. Neither interface needs the
ambient membership relation to be well-founded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open RecursionRun

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {A B f i x : M.Domain} {R : M.Domain → M.Domain → M.Domain → Prop}

namespace RecursionRun

/-- Present the stage and the earlier graph together as a single ordered pair. -/
abbrev pack (R : M.Domain → M.Domain → M.Domain → Prop) (p y : M.Domain) : Prop :=
  ∃ i f, M.Ordered i f p ∧ R i f y

omit [M.Has .union] [M.Has .powerset] [M.Has .separation] in
theorem pack_iff : pack R (M.pair i f) x ↔ R i f x := by
  constructor
  · rintro ⟨j, g, e, h⟩
    obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp e)
    exact h
  exact fun h => ⟨_, _, ordered_iff.mpr rfl, h⟩

end RecursionRun

/-- A graph on A satisfying the step rule at each stage. -/
abbrev Recurses (M : MembershipModel.{u}) [M.Has .pairing] [M.Has .extensionality]
    [M.Has .separation] (A : M.Domain) (R : M.Domain → M.Domain → M.Domain → Prop)
    (f : M.Domain) : Prop :=
  (∃ B, M.Maps A B f) ∧ ∀ i ∈ A, ∀ x, M.Edge f i x → R i (M.restrictTo f i) x

omit [M.Has .union] [M.Has .powerset] in
theorem recurses_iff : Run (pack R) A f ↔ M.Recurses A R f := by
  simp only [Run, Recurses, pack_iff]

/-- Unbounded recursion. The step only needs to be defined on partial solutions. -/
theorem Ordinal.recursion [M.Has .replacement] (ho : M.Ordinal A)
    (R : M.Domain → M.Domain → M.Domain → Prop)
    (ht : ∀ i ∈ A, ∀ f, M.Recurses i R f → ∃ x, R i f x)
    (hu : ∀ i ∈ A, ∀ f, M.Recurses i R f → ∀ x y, R i f x → R i f y → x = y)
    (hd : M.TernaryDef R := by set_definable) :
    ∃ f, M.Recurses A R f ∧ ∀ g, M.Recurses A R g → g = f := by
  simp only [← recurses_iff]
  apply solution ho (R := pack R) hd
  · simp only [recurses_iff, pack_iff]
    exact ht
  · simp only [recurses_iff, pack_iff]
    exact hu
  · intro D _ hf
    obtain ⟨X, e⟩ := replace D hf.definable (by
      intro i hi
      obtain ⟨x, hx⟩ := hf.total _ hi
      exact ⟨x, hx, fun _ hy => hf.unique hi hy hx⟩)
    exact ⟨X, fun i hi x hx => (e x).mpr ⟨i, hi, hx⟩⟩

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
    [M.Has .separation] in
theorem RelDef.inTarget {D : M.Domain → M.Domain → Prop} (hd : M.RelDef D) (B : M.Domain) :
    M.RelDef fun p x => x ∈ B ∧ D p x := by set_definable

/-- Bounded recursion. For a fixed set B of possible values, Separation
suffices to assemble the graph in A × B. -/
theorem Ordinal.recursionIn (ho : M.Ordinal A) (B : M.Domain)
    (R : M.Domain → M.Domain → M.Domain → Prop)
    (ht : ∀ i ∈ A, ∀ f, M.Maps i B f → ∃ x ∈ B, R i f x)
    (hu : ∀ i ∈ A, ∀ f, M.Maps i B f → ∀ x ∈ B, ∀ y ∈ B, R i f x → R i f y → x = y)
    (hd : M.TernaryDef R := by set_definable) :
    ∃ f, M.Maps A B f ∧ M.Recurses A R f ∧
      ∀ g, M.Maps A B g → M.Recurses A R g → g = f := by
  let D := pack R
  have hd' : M.RelDef D := hd
  let Q := fun (p x : M.Domain) => x ∈ B ∧ D p x
  have hq : M.RelDef Q := hd'.inTarget B
  have hpair (i f x) : Q (M.pair i f) x ↔ x ∈ B ∧ R i f x := and_congr_right fun _ => pack_iff
  have target {i f} (h : Run Q i f) : M.Maps i B f := by
    obtain ⟨_, hf⟩ := h.1
    exact hf.retarget fun j x e => (h.2 j (hf.source e) x e).1
  obtain ⟨f, hf, uniq⟩ := solution ho hq (by
    intro i hi g hg
    obtain ⟨x, hx⟩ := ht _ hi _ (target hg)
    exact ⟨x, (hpair i g x).mpr hx⟩) (by
    intro i hi g hg x y hx hy
    obtain ⟨ax, rx⟩ := (hpair _ _ _).mp hx
    obtain ⟨ay, ry⟩ := (hpair _ _ _).mp hy
    exact hu i hi g (target hg) x ax y ay rx ry)
    (by
      intro _ _ _
      refine ⟨B, ?_⟩
      rintro _ _ _ ⟨_, _, h⟩
      exact h.1)
  refine ⟨f, target hf, ⟨hf.1, fun i hi x e => ((hpair _ _ _).mp (hf.2 i hi x e)).2⟩, ?_⟩
  intro g hg hr
  exact uniq g ⟨hr.1, fun i hi x e => (hpair _ _ _).mpr ⟨hg.target e, hr.2 i hi x e⟩⟩

end TopologyByExample.Forcing.MembershipModel
