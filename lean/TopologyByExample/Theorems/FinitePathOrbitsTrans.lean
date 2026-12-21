/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitePathOrbits
import Mathlib.Tactic.Linarith

/-!
# Changes of time under concatenation

Two changes of time above a common homeomorphism of the space can be
pasted at the midpoint. This preserves finiteness of the parameter orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set unitInterval

namespace TopologyByExample.FinitePathOrbits

private noncomputable def leftHalf (t : I) : I :=
  ⟨t.val / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩

private noncomputable def rightHalf (t : I) : I :=
  ⟨(t.val + 1) / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩

private theorem halves (t : I) :
    (∃ u, t = leftHalf u) ∨ (∃ u, t = rightHalf u) := by
  rcases le_total t.val (1 / 2) with h | h
  · left
    exact ⟨⟨2 * t.val, by constructor <;> linarith [t.property.1]⟩,
      Subtype.ext (by dsimp [leftHalf]; linarith)⟩
  · right
    exact ⟨⟨2 * t.val - 1, by constructor <;> linarith [t.property.2]⟩,
      Subtype.ext (by dsimp [rightHalf]; linarith)⟩

variable {X : Type} [TopologicalSpace X] {x y z : X}

private theorem trans_left (p : Path x y) (q : Path y z) (t : I) :
    (p.trans q) (leftHalf t) = p t := by
  have h : (leftHalf t).val ≤ 1 / 2 := by dsimp [leftHalf]; linarith [t.property.2]
  rw [← Path.extend_extends', Path.extend_trans_of_le_half p q h,
    show 2 * (leftHalf t).val = t.val by dsimp [leftHalf]; linarith, Path.extend_extends']

private theorem trans_right (p : Path x y) (q : Path y z) (t : I) :
    (p.trans q) (rightHalf t) = q t := by
  have h : 1 / 2 ≤ (rightHalf t).val := by dsimp [rightHalf]; linarith [t.property.1]
  rw [← Path.extend_extends', Path.extend_trans_of_half_le p q h,
    show 2 * (rightHalf t).val - 1 = t.val by dsimp [rightHalf]; linarith, Path.extend_extends']

private theorem paste {a b : I ≃ₜ I} (ha : a 1 = 1) (hb : b 0 = 0) :
    ∃ f : I → I, Continuous f ∧ (∀ u, f (leftHalf u) = leftHalf (a u)) ∧
      ∀ u, f (rightHalf u) = rightHalf (b u) := by
  let l : Path (leftHalf (a 0)) (leftHalf (a 1)) :=
    { toFun := fun u ↦ leftHalf (a u)
      continuous_toFun := by unfold leftHalf; fun_prop
      source' := rfl
      target' := rfl }
  let r : Path (leftHalf (a 1)) (rightHalf (b 1)) :=
    { toFun := fun u ↦ rightHalf (b u)
      continuous_toFun := by unfold rightHalf; fun_prop
      source' := by rw [ha, hb]; exact Subtype.ext (by simp [leftHalf, rightHalf])
      target' := rfl }
  exact ⟨l.trans r, (l.trans r).continuous, trans_left l r, trans_right l r⟩

variable {p : Path x y} {q : Path y z}

private theorem paste_change {g : X ≃ₜ X} {a b : I ≃ₜ I}
    (ha : PathChange p g a) (hb : PathChange q g b) :
    ∃ e, PathChange (p.trans q) g e ∧ (∀ u, e (leftHalf u) = leftHalf (a u)) ∧
      ∀ u, e (rightHalf u) = rightHalf (b u) := by
  obtain ⟨f, hf, fl, fr⟩ := paste ha.2.1 hb.1
  obtain ⟨k, hk, kl, kr⟩ :=
    paste (a.symm_apply_eq.mpr ha.2.1.symm) (b.symm_apply_eq.mpr hb.1.symm)
  let e : I ≃ₜ I :=
    { toFun := f
      invFun := k
      left_inv := by
        intro t
        rcases halves t with ⟨u, rfl⟩ | ⟨u, rfl⟩
        · rw [fl, kl, a.symm_apply_apply]
        · rw [fr, kr, b.symm_apply_apply]
      right_inv := by
        intro t
        rcases halves t with ⟨u, rfl⟩ | ⟨u, rfl⟩
        · rw [kl, fl, a.apply_symm_apply]
        · rw [kr, fr, b.apply_symm_apply]
      continuous_toFun := hf
      continuous_invFun := hk }
  refine ⟨e, ⟨?_, ?_, ?_⟩, fl, fr⟩
  · have hl : leftHalf 0 = 0 := Subtype.ext (by simp [leftHalf])
    change f 0 = 0
    simpa only [hl, ha.1] using fl 0
  · have hr : rightHalf 1 = 1 := Subtype.ext (by norm_num [rightHalf])
    change f 1 = 1
    simpa only [hr, hb.2.1] using fr 1
  intro t
  change (p.trans q) (f t) = g ((p.trans q) t)
  rcases halves t with ⟨u, rfl⟩ | ⟨u, rfl⟩
  · rw [fl, trans_left, trans_left, ha.2.2]
  · rw [fr, trans_right, trans_right, hb.2.2]

/-- Path concatenation preserves finiteness of parameter orbits when each
allowed homeomorphism lifts on both paths. -/
theorem trans {G : (X ≃ₜ X) → Prop} (hp : FinitePathOrbits G p) (hq : FinitePathOrbits G q) :
    FinitePathOrbits G (p.trans q) := by
  constructor
  · intro g hg
    obtain ⟨a, ha⟩ := hp.lift g hg
    obtain ⟨b, hb⟩ := hq.lift g hg
    obtain ⟨e, he, _⟩ := paste_change ha hb
    exact ⟨e, he⟩
  obtain ⟨S, hs, ps⟩ := hp.reps
  obtain ⟨T, ht, qt⟩ := hq.reps
  refine ⟨leftHalf '' S ∪ rightHalf '' T, (hs.image _).union (ht.image _), fun t ↦ ?_⟩
  rcases halves t with ⟨u, rfl⟩ | ⟨u, rfl⟩
  · obtain ⟨g, hg, a, ha, hm⟩ := ps u
    obtain ⟨b, hb⟩ := hq.lift g hg
    obtain ⟨e, he, hl, _⟩ := paste_change ha hb
    exact ⟨g, hg, e, he, Or.inl ⟨_, hm, (hl u).symm⟩⟩
  · obtain ⟨g, hg, b, hb, hm⟩ := qt u
    obtain ⟨a, ha⟩ := hp.lift g hg
    obtain ⟨e, he, _, hr⟩ := paste_change ha hb
    exact ⟨g, hg, e, he, Or.inr ⟨_, hm, (hr u).symm⟩⟩

end TopologyByExample.FinitePathOrbits
