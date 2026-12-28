/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapDegrees
import Mathlib.Tactic

/-!
# The two signed transgression identities on germs

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A primitive of the square. -/
def Square (a : Two X) (c : Three X) :=
  ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ t ∈ U,
    ∀ u ∈ U, d₃ c x y z t u = a x y z * a z t u

/-- Pull back the triangle values. -/
def pull (f : X → Y) (a : Two Y) : Two X := fun x y z ↦ a (f x) (f y) (f z)

/-- Pull back the tetrahedron values. -/
def pull₃ (f : X → Y) (c : Three Y) : Three X := fun x y z t ↦ c (f x) (f y) (f z) (f t)

/-- A primitive of the square pulls back with the cochain. -/
theorem Square.pre {a : Two Y} {c : Three Y} (h : Square a c)
    {f : X → Y} (hf : Continuous f) : Square (pull f a) (pull₃ f c) := by
  intro p
  obtain ⟨U,hu,he⟩ := (h (f p)).exists_mem_of_smallSets
  filter_upwards [eventually_smallSets_subset.mpr (hf.continuousAt hu)]
    with V hv x hx y hy z hz t ht u hw
  exact he _ (hv hx) _ (hv hy) _ (hv hz) _ (hv ht) _ (hv hw)

/-- The first transgression is closed after subtracting the primitive difference. -/
theorem first_closed {a b : Two X} {c e : Three X} {l : One X}
    (ha : D (q₂ a) = 0) (hb : D (q₂ b) = 0) (hc : Square a c) (he : Square b e)
    (hl : D (q₁ l) = q₂ a - q₂ b) :
    D (q₃ (first l a b) - (q₃ c - q₃ e)) = 0 := by
  rw [D₁,← sub₂] at hl
  rw [← sub₃,map_sub,sub_eq_zero]
  apply D₃eq
  intro p
  filter_upwards [localClosed ha p,localClosed hb p,local₂ hl p,hc p,he p]
    with U hu hv hw h₁ h₂ x hx y hy z hz t ht u hh
  rw [first_boundary hu hv hw x y z t u hx hy hz ht hh,
    ← h₁ x hx y hy z hz t ht u hh, ← h₂ x hx y hy z hz t ht u hh]
  simp only [d₃,Pi.sub_apply]
  abel

/-- Vanishing of the primitive forces both transgression terms to vanish. -/
theorem first_zero {l : One X} (a b : Two X) (h : q₁ l = 0) :
    q₃ (first l a b) = 0 := by
  apply germ_zero.mpr
  intro p
  filter_upwards [local₁ h p] with U hu w hw
  match w with
  | [x,y,z,t] =>
    have h₁ := hu x (hw x (by simp)) y (hw y (by simp))
    have h₂ := hu z (hw z (by simp)) t (hw t (by simp))
    simp [tet,first,h₁,h₂]
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => rfl

/-- After one transgression the second one has derivative equal to the first. -/
theorem second_diff {k : X → F} {l : One X} {b : Two X}
    (hk : D (q₀ k) = q₁ l) (hb : D (q₂ b) = 0) :
    D (q₂ (second k b)) = q₃ (first l b b) := by
  rw [D₂]
  rw [D₀] at hk
  apply agree.mpr
  intro p
  filter_upwards [agree.mp hk p,localClosed hb p] with U hu hv w hw
  match w with
  | [x,y,z,t] =>
    have h₁ : d₀ k x y = l x y := hu [x,y] (fun a ha ↦ hw a (by simp at ha ⊢; tauto))
    have h₂ : d₀ k z t = l z t := hu [z,t] (fun a ha ↦ hw a (by simp at ha ⊢; tauto))
    have hh := hv x (hw x (by simp)) y (hw y (by simp)) z (hw z (by simp)) t (hw t (by simp))
    rw [tet,tet,second_boundary hh]
    simp [first,h₁,h₂]
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => rfl

/-- A closed vertex cochain is constant on a connected space. -/
theorem constant [PreconnectedSpace X] {k : X → F} (hk : D (q₀ k) = 0) (x y : X) :
    k x = k y := by
  rw [D₀] at hk
  have hl : IsLocallyConstant k := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro p
    obtain ⟨U,hu,he⟩ := (local₁ hk p).exists_mem_of_smallSets
    filter_upwards [hu] with z hz
    exact sub_eq_zero.mp (he p (mem_of_mem_nhds hu) z hz)
  exact hl.apply_eq_of_preconnectedSpace x y

/-- Recover an exact triangle cochain from its two cross terms. -/
theorem twice_exact (e : F) (he : e ≠ 0) (b : Two X) {c : Q X}
    (h : D c = q₂ (second (fun _ ↦ e) b)) : ∃ w, D w = q₂ b := by
  have hf : e = 1 ∨ e = -1 := (show ∀ r : F, r ≠ 0 → r = 1 ∨ r = -1 by decide) e he
  have hn : ∀ r : F, r + r = -r := by decide
  rcases hf with rfl|rfl
  · refine ⟨-c, ?_⟩
    rw [map_neg,h,neg_eq_iff_eq_neg]
    unfold q₂
    rw [← map_neg]
    apply congrArg germ
    funext w
    match w with
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [tri,second,hn]
  · refine ⟨c,?_⟩
    rw [h, show second (fun _ ↦ (-1 : F)) b = b by
      funext x y z; simp only [second,neg_mul,one_mul,mul_neg,mul_one,hn,neg_neg]]

end TopologyByExample.OpenProblems.Resolved.GapProduct
