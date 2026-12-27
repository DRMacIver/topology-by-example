/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.ThomData
public import TopologyByExample.Theorems.MaltsevCompact.K.ThomGroup

/-!
# Iterating the line Bott theorem

A Thom correspondence in dimension n gives one in dimension n + 1 by
pullback along the collapse of the axes. A choice of correspondences
for the standard coordinate spaces is fixed once and for all.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace ThomData

variable {n : ℕ} {V W U : Type}
  [NormedAddCommGroup U] [NormedSpace ℂ U] [FiniteDimensional ℂ U]
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]

/-- Add a character line and use the direct sum coordinates. -/
def succ (I : ThomData n V) (e : (V × U) ≃L[ℂ] W) (j : U ≃L[ℂ] ℂ) :
    ThomData n.succ W where
  rel {_} _ {X} χ a b := ∃ c, I.rel χ a c ∧ pull (step X χ e) b = bottCap χ j c
  zero _ _ := ⟨0, I.zero _ _, by rw [map_zero, map_zero]⟩
  sub := by
    rintro G _ X χ a a' b b' ⟨c,hc,he⟩ ⟨d,hd,hf⟩
    exact ⟨c - d, I.sub hc hd, by rw [map_sub, he, hf, map_sub]⟩
  unique := by
    rintro G _ X χ a b b' ⟨c,hc,he⟩ ⟨d,hd,hf⟩
    exact Step.unique e (he.trans ((congrArg (bottCap χ j) (I.unique hc hd)).trans hf.symm))
  injective := by
    rintro G _ X χ a a' b ⟨c,hc,he⟩ ⟨d,hd,hf⟩
    obtain rfl := bottCap_injective χ j _ (he.symm.trans hf)
    exact I.injective hc hd
  at_infinity := by
    rintro G _ X χ a b ⟨c,-,he⟩
    exact Step.at_infinity e j he
  at_origin := by
    rintro G _ X χ a b ⟨c,hc,he⟩
    rw [Step.at_origin e j he, I.at_origin hc, pow_succ']
    rfl
  exists_class := by
    intro G _ _ X χ a
    obtain ⟨c,hc⟩ := I.exists_class χ a
    obtain ⟨b,he⟩ := Step.exists_class e j (I.at_infinity hc)
    exact ⟨b,c,hc,he⟩
  range := by
    intro G _ X χ b hb
    obtain ⟨c,hc,hi⟩ := Step.range e j hb
    obtain ⟨a,h⟩ := I.range hi
    exact ⟨a,c,h,hc⟩
  pull_base := by
    rintro G _ X Y χ a b ⟨c,hc,he⟩ f
    exact ⟨_,I.pull_base hc f,Step.pull_base e j he f⟩
  change_group := by
    rintro G D _ _ X χ a b ⟨c,hc,he⟩ s
    have h := congrArg (change s) he
    rw [change_pull, change_bottCap] at h
    exact ⟨_,I.change_group hc s,h⟩

end ThomData

/-- The standard n-dimensional complex coordinate space. -/
abbrev Vec (n : ℕ) := Fin n → ℂ

/-- The compactified scalar representation, with a compact base. -/
abbrev susp (X : Base G) (χ : G →* Circle) (n : ℕ) := X.prod (cap χ (Vec n))

/-- A fixed splitting off of the last complex dimension. -/
def combine (n : ℕ) : (Vec n × ℂ) ≃L[ℂ] Vec n.succ :=
  (LinearEquiv.ofFinrankEq _ _ (by simp [Vec, Module.finrank_prod])).toContinuousLinearEquiv

/-- The successive choices of Thom correspondences for coordinate spaces. -/
def scalarData : (n : ℕ) → ThomData n (Vec n) :=
  Nat.rec (ThomData.point _) (fun n I ↦ I.succ (combine n) (.refl ℂ ℂ))

end TopologyByExample.MaltsevCompact.K
