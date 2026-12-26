/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Projection
public import TopologyByExample.Forcing.Cichon.Thinning.Size
public import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Tail tests preserved under projection

A family is strongly unbounded if each bound can succeed, even on a positive
Boolean value, for fewer than the prescribed number of members. The two
examples below use projection of slaloms and of clopen-avoidance witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

/-- A relation on real names tested coordinate by coordinate on a tail, with
a rule projecting simultaneous successes along a complete homomorphism. -/
structure Pattern where
  /-- The parameter describing a bound. -/
  Target : (B : Type u) → [CompleteBooleanAlgebra B] → Type u
  /-- Boolean value of the test at each coordinate. -/
  test : ∀ {B : Type u} [CompleteBooleanAlgebra B], RealName B → Target B → ℕ → B
  /-- Whether all members of a finite family must be retained together. -/
  strict : Bool
  /-- A common tail bound upstairs projects to one downstairs. -/
  project : ∀ {B C ι : Type u} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
    (e : CompleteLatticeHom B C) (b : ι → B) (c : ι → C) (k : ℕ),
    (strict = true → k = 1) → Fraction e b c k →
    ∀ (x : ι → RealName B) (y : Target C) (N : ℕ),
    (∀ i, ∀ n ≥ N, c i ≤ test (mapReal e (x i)) y n) →
    ∃ z : Target B, ∀ i, ∀ n ≥ N, b i ≤ test (x i) z n

namespace Pattern

/-- Localization, allowing any constant multiple of the basic width. -/
def loc : Pattern.{u} where
  Target B _ := {φ : ℕ → ℕ → B // ∃ m, Narrow φ m}
  test x y := caught x y.val
  strict := false
  project e b c k _ h x y N hv := by
    obtain ⟨m, hm⟩ := y.property
    obtain ⟨ψ, hψ, hi⟩ := project_loc e b c k m h x y.val hm N hv
    exact ⟨⟨ψ, k * m, hψ⟩, hi⟩

/-- Avoiding a limsup of small clopen sets. -/
def cn : Pattern.{u} where
  Target B _ := RealName B
  test x y n := (hit x y n)ᶜ
  strict := true
  project e b c k hk h x y N hv := by
    rw [hk rfl] at h
    exact project_cn e b c h x y N hv

/-- Only a small part of the family can ever be caught by any fixed bound. -/
def Strong {B ι : Type u} [CompleteBooleanAlgebra B] (P : Pattern.{u})
    (κ : Cardinal.{u}) (x : ι → RealName B) : Prop :=
  ∀ y : P.Target B, #({i | tailValue (P.test (x i) y) ≠ ⊥} : Set ι) < κ

end Pattern

variable {B ι : Type u} [CompleteBooleanAlgebra B] {κ : Cardinal.{u}}

/-- A uniform tail threshold for many successful tests. -/
theorem uniform_tail (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (v : ι → ℕ → B)
    (h : κ ≤ #({i | tailValue (v i) ≠ ⊥} : Set ι)) :
    ∃ (N : ℕ) (J : Set ι), κ ≤ #J ∧ ∀ i ∈ J, (⨅ n ≥ N, v i n) ≠ ⊥ := by
  let a := {i | tailValue (v i) ≠ ⊥}
  have hn (i : a) : ∃ N : ℕ, (⨅ n ≥ N, v i n) ≠ ⊥ := by
    by_contra! he
    exact i.property (bot_unique (iSup_le fun N => (he N).le))
  choose k hk using hn
  let f : a → ULift.{u} ℕ := fun i => ⟨k i⟩
  obtain ⟨N, J, hJ, hsize, he⟩ := infinite_pigeonhole_set f κ h hu.le
    (mk_le_aleph0.trans_lt (hu.trans_le hκ.le_cof_ord))
  refine ⟨N.down, J, hsize, fun i hi => ?_⟩
  rw [← congrArg ULift.down (he hi)]
  exact hk ⟨i, hJ hi⟩

/-- A strong unboundedness estimate yields a linearly ordered escape sequence. -/
theorem escape_of_few (hκ : κ.IsRegular) (j : Fin 4)
    (f : κ.ord.ToType → RealName B)
    (h : ∀ y, #({i | rel j (f i) y ≠ ⊥} : Set κ.ord.ToType) < κ) :
    Thinning.Escape (escape j) κ (Set.univ : Set (RealName B)) := by
  refine ⟨f, fun _ => trivial, fun y _ => ?_⟩
  obtain ⟨i, hi⟩ := Thinning.Size.upper hκ (h y) Subtype.val
  exact ⟨i, fun k hk => not_ne_iff.mp fun hbad => (hi ⟨k, hbad⟩).not_ge hk⟩

theorem Pattern.escape_loc (hκ : κ.IsRegular) {x : κ.ord.ToType → RealName B}
    (hx : Pattern.loc.Strong κ x) :
    Thinning.Escape (escape 0) κ (Set.univ : Set (RealName B)) := by
  refine escape_of_few hκ 0 x fun y => ?_
  obtain ⟨φ, hφ, hy⟩ := loc_narrow y
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) (hx ⟨φ, 1, hφ⟩)
  intro i hi
  exact fun he => hi (bot_unique ((hy _).trans he.le))

theorem Pattern.escape_cn (hκ : κ.IsRegular) {x : κ.ord.ToType → RealName B}
    (hx : Pattern.cn.Strong κ x) :
    Thinning.Escape (escape 1) κ (Set.univ : Set (RealName B)) :=
  escape_of_few hκ 1 x hx

end TopologyByExample.Forcing.Preparation
