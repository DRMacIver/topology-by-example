/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTails
public import TopologyByExample.Theorems.ArtinianMarked

/-!
# Recognising the original points after adding upper tails

Choose a rigid tail with no closed point, with incomparable points but
no incomparable pair above any one point. Original points have either
a closed specialisation or two incomparable specialisations. This makes
the original space invariant under all homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.UpperTails

universe u

variable {X ι T : Type u} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- A tail with a pair of incomparable points and linear specialisation cones. -/
structure Shape (T : Type u) [TopologicalSpace T] : Prop where
  /-- The tail has no closed point. -/
  noClosed : ¬HasClosedPoint T
  /-- A pair witnessing branching above every attachment. -/
  pair : ∃ s t : T, ¬s ⤳ t ∧ ¬t ⤳ s
  /-- No further branching within the tail. -/
  cone : ∀ s t v : T, s ⤳ t → s ⤳ v → t ⤳ v ∨ v ⤳ t

variable [Finite X] [T0Space X]

private theorem preserves (h : Shape T) (e : UpperTails a T ≃ₜ UpperTails a T) (x : X) :
    ∃ y, e (old x) = old y := by
  obtain ⟨s, t, hs, ht⟩ := h.pair
  have : Nonempty T := ⟨s⟩
  obtain ⟨y, hxy, hy⟩ := MarkedFibres.closed_above x
  cases he : e (old x) with
  | old z => exact ⟨z, rfl⟩
  | tip i u =>
    have him (w : UpperTails a T) (hw : old y ⤳ w) : ∃ v, tip i v = e w := by
      have r := ((old_spec.mpr hxy).trans hw).map e.continuous
      rw [he] at r
      exact r.mem_closed (tip_closed i).isClosed_range (mem_range_self u)
    by_cases hi : y ∈ range a
    · obtain ⟨j, rfl⟩ := hi
      obtain ⟨v, hv⟩ := him _ (across j s)
      obtain ⟨w, hw⟩ := him _ (across j t)
      have hv' : (tip i u : UpperTails a T) ⤳ tip i v := by
        rw [hv, ← he]
        exact ((old_spec.mpr hxy).trans (across j s)).map e.continuous
      have hw' : (tip i u : UpperTails a T) ⤳ tip i w := by
        rw [hw, ← he]
        exact ((old_spec.mpr hxy).trans (across j t)).map e.continuous
      rcases h.cone u v w (tip_spec.mp hv') (tip_spec.mp hw') with hr | hr
      · have hz : (tip i v : UpperTails a T) ⤳ tip i w := tip_spec.mpr hr
        rw [hv, hw] at hz
        exact (hs (tip_spec.mp (e.isInducing.specializes_iff.mp hz))).elim
      have hz : (tip i w : UpperTails a T) ⤳ tip i v := tip_spec.mpr hr
      rw [hv, hw] at hz
      exact (ht (tip_spec.mp (e.isInducing.specializes_iff.mp hz))).elim
    obtain ⟨v, hv⟩ := him _ specializes_rfl
    have hc : IsClosed ({old y} : Set (UpperTails a T)) := old_closed.mpr ⟨hy, hi⟩
    apply (h.noClosed ⟨v, ?_⟩).elim
    rw [(tip_closed (a := a) i).isClosed_iff_image_isClosed, image_singleton, hv,
      ← image_singleton]
    exact e.isClosedMap _ hc

/-- Every symmetry restricts to one of the original space. -/
theorem restrict (h : Shape T) (e : UpperTails a T ≃ₜ UpperTails a T) :
    ∃ f : X ≃ₜ X, ∀ x, e (old x) = old (f x) := by
  choose g hg using preserves (a := a) h
  have hg' (d : UpperTails a T ≃ₜ UpperTails a T) : Continuous (g d) := by
    rw [(old_open (a := a) (T := T)).isEmbedding.continuous_iff,
      show old ∘ g d = d ∘ old from funext fun x ↦ (hg d x).symm]
    exact d.continuous.comp old_open.continuous
  exact ⟨{
    toFun := g e
    invFun := g e.symm
    left_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.symm_apply_apply])
    right_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.apply_symm_apply])
    continuous_toFun := hg' _
    continuous_invFun := hg' _ }, hg _⟩

private theorem moves_tip (h : Shape T) (e : UpperTails a T ≃ₜ UpperTails a T)
    {i j : ι} (hij : e (old (a i)) = old (a j))
    (ha : ∀ i j, a i ⤳ a j → i = j) (s : T) :
    ∃ t, e (tip i s) = tip j t := by
  have he := (across i s).map e.continuous
  rw [hij] at he
  cases hv : e (tip i s) with
  | old x =>
    obtain ⟨y, hy⟩ := preserves h e.symm x
    rw [← hv, e.symm_apply_apply] at hy
    contradiction
  | tip k t =>
    rw [hv] at he
    exact ⟨t, by rw [ha j k (he.map continuous_project)]⟩

private theorem fixed_tip [RigidSpace T] (h : Shape T)
    (e : UpperTails a T ≃ₜ UpperTails a T) {i : ι}
    (hi : e (old (a i)) = old (a i)) (ha : ∀ i j, a i ⤳ a j → i = j) (s : T) :
    e (tip i s) = tip i s := by
  choose f hf using moves_tip h e hi ha
  choose g hg using moves_tip h e.symm (e.symm_apply_eq.mpr hi.symm) ha
  have hc (d : UpperTails a T ≃ₜ UpperTails a T) (v : T → T)
      (hv : ∀ t, d (tip i t) = tip i (v t)) : Continuous v := by
    rw [(tip_closed (a := a) i).isEmbedding.continuous_iff,
      show tip i ∘ v = d ∘ tip i from funext fun t ↦ (hv t).symm]
    exact d.continuous.comp (tip_closed i).continuous
  let k : T ≃ₜ T := {
    toFun := f
    invFun := g
    left_inv := fun t ↦ (tip_closed (a := a) i).injective
      (by rw [← hg, ← hf, e.symm_apply_apply])
    right_inv := fun t ↦ (tip_closed (a := a) i).injective
      (by rw [← hf, ← hg, e.apply_symm_apply])
    continuous_toFun := hc _ _ hf
    continuous_invFun := hc _ _ hg }
  rw [hf]
  exact congrArg (tip i) (congrArg (fun p : T ≃ₜ T ↦ p s) (RigidSpace.out k))

/-- An action fixing the old part acts trivially on every tail. -/
theorem ext_old [RigidSpace T] (h : Shape T) (ha : ∀ i j, a i ⤳ a j → i = j)
    {e d : UpperTails a T ≃ₜ UpperTails a T} (he : ∀ x, e (old x) = d (old x)) :
    e = d := by
  apply Homeomorph.ext
  rintro (x | ⟨i, t⟩)
  · exact he x
  exact d.symm_apply_eq.mp (fixed_tip h (e.trans d.symm)
    (show d.symm (e (old (a i))) = old (a i) by rw [he, d.symm_apply_apply]) ha t)

/-- Only finitely many symmetries can act on the extension. -/
theorem finite_actions [RigidSpace T] (h : Shape T) (ha : ∀ i j, a i ⤳ a j → i = j) :
    FiniteHomeomorphismGroup (UpperTails a T) := by
  choose f hf using restrict (a := a) h
  refine ⟨Finite.of_injective (fun e x ↦ f e x) fun e d he ↦ ext_old h ha ?_⟩
  intro x
  rw [hf, hf]
  exact congrArg old (congrFun he x)

end TopologyByExample.UpperTails
