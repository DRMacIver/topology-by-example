/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Convex.Contractible

/-!
# Lifting circle-valued maps on products

A circle-valued map lifts on a set when it is there the exponential of a continuous real function.
For a space `X` we say that two points are *linked* when, for any neighbourhoods of them, some
circle-valued map on `X` is not a product of two maps that lift on the one and on the other
neighbourhood. Homeomorphisms preserve linked pairs.

We prove that a circle-valued map on a product of path connected and locally path connected spaces
lifts if it is trivial on both axes, and use this to show that two points of a product are not
linked if both pairs of coordinates can be split. In the other direction, a closed loop along which
a map has no closed lift keeps this property when the other coordinate moves along a path.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CircleLifts

variable {X Y A C : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace A]
  [TopologicalSpace C]

/-- The map `f` is the exponential of a continuous real function on `S`. -/
@[expose] public def Lifts (f : C(X, Circle)) (S : Set X) : Prop :=
  ∃ θ : C(S, ℝ), ∀ s : S, Circle.exp (θ s) = f s

/-- For any neighbourhoods of the two points, some circle-valued map is not a product of two maps
that lift on the respective neighbourhoods. -/
@[expose] public def Linked (p q : X) : Prop :=
  ∀ V W : Set X, IsOpen V → p ∈ V → IsOpen W → q ∈ W →
    ∃ f : C(X, Circle), ∀ f₁ f₂ : C(X, Circle), (∀ x, f x = f₁ x * f₂ x) →
      Lifts f₁ V → ¬ Lifts f₂ W

public theorem Lifts.comp {f : C(Y, Circle)} {S : Set Y} (h : Lifts f S) (e : C(X, Y)) :
    Lifts (f.comp e) (e ⁻¹' S) := by
  obtain ⟨θ, hθ⟩ := h
  exact ⟨⟨fun s ↦ θ ⟨e s, s.property⟩, by fun_prop⟩, fun s ↦ hθ ⟨e s, s.property⟩⟩

public theorem Linked.map {p q : X} (h : Linked p q) (e : X ≃ₜ Y) : Linked (e p) (e q) := by
  intro V W hV hp hW hq
  obtain ⟨f, hf⟩ := h (e ⁻¹' V) (e ⁻¹' W) (hV.preimage e.continuous) hp
    (hW.preimage e.continuous) hq
  refine ⟨f.comp ⟨e.symm, e.symm.continuous⟩, fun f₁ f₂ h12 h1 h2 ↦ ?_⟩
  refine hf (f₁.comp ⟨e, e.continuous⟩) (f₂.comp ⟨e, e.continuous⟩)
    (fun x ↦ ?_) (h1.comp _) (h2.comp _)
  have := h12 (e x)
  simpa using this

/-- Two lifts of the same map that agree at one point are equal. -/
public theorem lift_eq [PreconnectedSpace A] {u v : A → ℝ} (hu : Continuous u)
    (hv : Continuous v) (h : ∀ a, Circle.exp (u a) = Circle.exp (v a)) (a : A) (ha : u a = v a)
    (b : A) : u b = v b :=
  congrFun (Circle.isCoveringMap_exp.eq_of_comp_eq hu hv (funext h) a ha) b

private instance : ContractibleSpace I :=
  (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩

private instance : LocallyPathConnectedSpace I :=
  (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private theorem exists_lift [SimplyConnectedSpace A] [LocallyPathConnectedSpace A]
    (f : C(A, Circle)) (a : A) (e : ℝ) (he : Circle.exp e = f a) :
    ∃ θ : C(A, ℝ), θ a = e ∧ ∀ b, Circle.exp (θ b) = f b := by
  obtain ⟨θ, ⟨h1, h2⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts f a e he
  exact ⟨θ, h1, fun b ↦ congrFun h2 b⟩

private theorem exists_lift_square (f : C(I × I, Circle)) (e : ℝ)
    (he : Circle.exp e = f (0, 0)) :
    ∃ θ : C(I × I, ℝ), θ (0, 0) = e ∧ ∀ b, Circle.exp (θ b) = f b :=
  exists_lift f (0, 0) e he

/-- Loops in one factor along which `f` has a closed lift: the property does not change when the
other coordinate moves along a path. -/
public theorem closed_lift_move (f : C(A × C, Circle)) (c : C(I, A)) (hc : c 0 = c 1) {y y' : C}
    (β : Path y y') (h : ∃ u : C(I, ℝ), (∀ s, Circle.exp (u s) = f (c s, y')) ∧ u 0 = u 1) :
    ∃ u : C(I, ℝ), (∀ s, Circle.exp (u s) = f (c s, y)) ∧ u 0 = u 1 := by
  obtain ⟨v, hv, hv01⟩ := h
  obtain ⟨e, he⟩ := Circle.exp_surjective (f (c 0, β 0))
  obtain ⟨G, -, hG⟩ := exists_lift_square ⟨fun z ↦ f (c z.1, β z.2), by fun_prop⟩ e he
  simp only [ContinuousMap.coe_mk] at hG
  have h1 : ∀ s, G (s, 1) = v s + (G (0, 1) - v 0) := by
    refine lift_eq (by fun_prop) (by fun_prop) (fun s ↦ ?_) 0 (by ring)
    have h2 : Circle.exp (G (0, 1) - v 0) = 1 := by
      rw [sub_eq_add_neg, Circle.exp_add, Circle.exp_neg, hG, hv, β.target, mul_inv_cancel]
    rw [Circle.exp_add, h2, mul_one, hG, hv, β.target]
  have h3 : ∀ t, G (0, t) = G (1, t) := by
    refine lift_eq (by fun_prop) (by fun_prop) (fun t ↦ ?_) 1 ?_
    · rw [hG, hG, hc]
    · rw [h1 0, h1 1, hv01]
  exact ⟨⟨fun s ↦ G (s, 0), by fun_prop⟩, fun s ↦ by simpa using hG (s, 0), h3 0⟩

/-- A circle-valued map on a product of path connected, locally path connected spaces that is
trivial on both axes lifts to the real line. -/
public theorem exists_lift_of_axes [PathConnectedSpace A] [LocallyPathConnectedSpace A]
    [PathConnectedSpace C] [LocallyPathConnectedSpace C] (f : C(A × C, Circle)) (a : A) (c : C)
    (ha : ∀ y, f (a, y) = 1) (hc : ∀ x, f (x, c) = 1) :
    ∃ θ : C(A × C, ℝ), ∀ z, Circle.exp (θ z) = f z := by
  have key : ∀ (α : C(I, A)) (β : C(I, C)), α 0 = a → β 0 = c → ∃ G : C(I × I, ℝ),
      (∀ z, Circle.exp (G z) = f (α z.1, β z.2)) ∧ (∀ t, G (0, t) = 0) ∧ ∀ s, G (s, 0) = 0 := by
    intro α β hα hβ
    obtain ⟨G, h0, hG⟩ := exists_lift_square ⟨fun z ↦ f (α z.1, β z.2), by fun_prop⟩ 0
      (by simp [hα, ha])
    refine ⟨G, hG, ?_, ?_⟩
    · exact lift_eq (by fun_prop) continuous_const (fun t ↦ by simp [hG, hα, ha]) 0 h0
    · exact lift_eq (by fun_prop) continuous_const (fun t ↦ by simp [hG, hβ, hc]) 0 h0
  have hex : ∀ γ : C(I, A × C), γ 0 = (a, c) →
      ∃ Γ : C(I, ℝ), Γ 0 = 0 ∧ Circle.exp ∘ Γ = f.comp γ := by
    intro γ h0
    obtain ⟨Γ, h1, h2⟩ := exists_lift (f.comp γ) 0 0 (by simp [h0, ha])
    exact ⟨Γ, h1, funext h2⟩
  have huq : ∀ γ γ' : C(I, A × C), ∀ Γ Γ' : C(I, ℝ), γ 0 = (a, c) → γ' 0 = (a, c) → Γ 0 = 0 →
      Γ' 0 = 0 → Circle.exp ∘ Γ = f.comp γ → Circle.exp ∘ Γ' = f.comp γ' → γ 1 = γ' 1 →
      Γ 1 = Γ' 1 := by
    intro γ γ' Γ Γ' h0 h0' hΓ hΓ' h h' h1
    have hd : ∀ (γ : C(I, A × C)) (Γ : C(I, ℝ)) (G : C(I × I, ℝ)), Γ 0 = 0 →
        Circle.exp ∘ Γ = f.comp γ → (∀ z, Circle.exp (G z) = f ((γ z.1).1, (γ z.2).2)) →
        (∀ t, G (0, t) = 0) → Γ 1 = G (1, 1) := by
      intro γ Γ G h1 h2 h3 h4
      refine lift_eq (v := fun t ↦ G (t, t)) Γ.continuous (by fun_prop) (fun t ↦ ?_) 0
        (by rw [h1, h4]) 1
      rw [h3]
      exact congrFun h2 t
    let α : C(I, A) := ⟨fun t ↦ (γ t).1, by fun_prop⟩
    let α' : C(I, A) := ⟨fun t ↦ (γ' t).1, by fun_prop⟩
    let β : C(I, C) := ⟨fun t ↦ (γ t).2, by fun_prop⟩
    let β' : C(I, C) := ⟨fun t ↦ (γ' t).2, by fun_prop⟩
    have hα : α 0 = a := congrArg Prod.fst h0
    have hα' : α' 0 = a := congrArg Prod.fst h0'
    have hβ : β 0 = c := congrArg Prod.snd h0
    have hβ' : β' 0 = c := congrArg Prod.snd h0'
    have hα1 : α 1 = α' 1 := congrArg Prod.fst h1
    have hβ1 : β 1 = β' 1 := congrArg Prod.snd h1
    obtain ⟨G₁, e₁, l₁, b₁⟩ := key α β hα hβ
    obtain ⟨G₂, e₂, l₂, b₂⟩ := key α' β' hα' hβ'
    obtain ⟨G₃, e₃, l₃, b₃⟩ := key α β' hα hβ'
    rw [hd γ Γ G₁ hΓ h e₁ l₁, hd γ' Γ' G₂ hΓ' h' e₂ l₂]
    trans G₃ (1, 1)
    · refine lift_eq (u := fun s ↦ G₁ (s, 1)) (v := fun s ↦ G₃ (s, 1)) (by fun_prop) (by fun_prop)
        (fun s ↦ ?_) 0 ?_ 1
      · rw [e₁, e₃, hβ1]
      · simp only [l₁, l₃]
    · refine lift_eq (u := fun s ↦ G₃ (1, s)) (v := fun s ↦ G₂ (1, s)) (by fun_prop) (by fun_prop)
        (fun s ↦ ?_) 0 ?_ 1
      · rw [e₂, e₃, hα1]
      · simp only [b₂, b₃]
  obtain ⟨θ, ⟨-, h⟩, -⟩ :=
    Circle.isCoveringMap_exp.isLocalHomeomorph.existsUnique_continuousMap_lifts
      f (a, c) 0 (by simp [ha]) hex huq
  exact ⟨θ, fun z ↦ congrFun h z⟩

/-- Two points can be split if they have neighbourhoods, the second one path connected, such that
every circle-valued map can be changed to one that lifts on the first neighbourhood without
changing it on the second. -/
@[expose] public def Split (x x' : A) : Prop :=
  ∃ U U' : Set A, IsOpen U ∧ IsOpen U' ∧ x ∈ U ∧ x' ∈ U' ∧ PathConnectedSpace U' ∧
    ∀ g : C(A, Circle), ∃ g₁ : C(A, Circle), (∀ z ∈ U', g₁ z = g z) ∧ Lifts g₁ U

/-- Points on the two sides of a closed simply connected set can be split. -/
public theorem split_of_side [NormalSpace A] {u : A → ℝ} (hu : Continuous u) {L : Set A}
    (hL : ∀ z, z ∈ L ↔ u z = 0) [SimplyConnectedSpace L] [LocallyPathConnectedSpace L]
    [PathConnectedSpace {z | 0 < u z}] {x x' : A} (hx : u x < 0) (hx' : 0 < u x') :
    Split x x' := by
  refine ⟨{z | u z < 0}, {z | 0 < u z}, isOpen_lt hu continuous_const,
    isOpen_lt continuous_const hu, hx, hx', inferInstance, fun g ↦ ?_⟩
  obtain ⟨l⟩ : Nonempty L := inferInstance
  obtain ⟨e, he⟩ := Circle.exp_surjective (g l)
  obtain ⟨θ, -, hθ⟩ := exists_lift ⟨fun z : L ↦ g z, by fun_prop⟩ l e he
  have hLc : IsClosed L := by
    have : L = u ⁻¹' {0} := by ext z; simp [hL]
    rw [this]; exact isClosed_singleton.preimage hu
  obtain ⟨Θ, hΘ⟩ := ContinuousMap.exists_restrict_eq hLc θ
  classical
  refine ⟨⟨fun z ↦ if 0 ≤ u z then g z else Circle.exp (Θ z), ?_⟩, fun z hz ↦ ?_, ?_⟩
  · refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_const hu fun z hz ↦ ?_
    have h1 : Θ z = θ ⟨z, (hL z).2 hz.symm⟩ := congrArg (fun k ↦ k ⟨z, (hL z).2 hz.symm⟩) hΘ
    rw [h1, hθ]
    rfl
  · exact ite_eq_left (le_of_lt hz)
  · refine ⟨⟨fun z ↦ Θ z, by fun_prop⟩, fun z ↦ ?_⟩
    exact (ite_eq_right (not_le.2 z.property)).symm

/-- Points of a product both of whose coordinates can be split are not linked. -/
public theorem not_linked_of_split [LocallyPathConnectedSpace A] [LocallyPathConnectedSpace C]
    {p q : A × C} (h1 : Split p.1 q.1) (h2 : Split p.2 q.2) : ¬ Linked p q := by
  obtain ⟨U, U', hU, hU', hp, hq, hc, h⟩ := h1
  obtain ⟨V, V', hV, hV', hp', hq', hc', h'⟩ := h2
  intro hl
  obtain ⟨f, hf⟩ := hl (U ×ˢ V) (U' ×ˢ V') (hU.prod hV) ⟨hp, hp'⟩ (hU'.prod hV') ⟨hq, hq'⟩
  obtain ⟨g₁, hg, θ, hθ⟩ := h ⟨fun x ↦ f (x, q.2), by fun_prop⟩
  obtain ⟨h₁, hh, φ, hφ⟩ := h' ⟨fun y ↦ f (q.1, y), by fun_prop⟩
  simp only [ContinuousMap.coe_mk] at hg hh
  have := hU'.locallyPathConnectedSpace
  have := hV'.locallyPathConnectedSpace
  obtain ⟨ψ, hψ⟩ := exists_lift_of_axes
    (⟨fun z : U' × V' ↦ f (z.1, z.2) * (f (z.1, q.2))⁻¹ * (f (q.1, z.2))⁻¹ * f q, by fun_prop⟩ :
      C(U' × V', Circle)) ⟨q.1, hq⟩ ⟨q.2, hq'⟩ (fun y ↦ by simp [mul_comm]) (fun x ↦ by simp)
  obtain ⟨e, he⟩ := Circle.exp_surjective (f q)
  refine hf ⟨fun z ↦ g₁ z.1 * h₁ z.2, by fun_prop⟩
    ⟨fun z ↦ f z * (g₁ z.1 * h₁ z.2)⁻¹, by fun_prop⟩ (fun x ↦ ?_) ?_ ?_
  · simp only [ContinuousMap.coe_mk]
    rw [mul_comm (f x), mul_inv_cancel_left]
  · refine ⟨⟨fun z ↦ θ ⟨z.val.1, z.property.1⟩ + φ ⟨z.val.2, z.property.2⟩, by fun_prop⟩,
      fun z ↦ ?_⟩
    simp only [ContinuousMap.coe_mk, Circle.exp_add, hθ, hφ]
  · refine ⟨⟨fun z ↦ ψ (⟨z.val.1, z.property.1⟩, ⟨z.val.2, z.property.2⟩) - e, by fun_prop⟩,
      fun z ↦ ?_⟩
    have h3 := hψ (⟨z.val.1, z.property.1⟩, ⟨z.val.2, z.property.2⟩)
    simp only [ContinuousMap.coe_mk] at h3
    simp only [ContinuousMap.coe_mk, sub_eq_add_neg, Circle.exp_add, Circle.exp_neg, h3, he]
    rw [hg _ z.property.1, hh _ z.property.2, mul_inv_cancel_right, mul_inv, mul_assoc]

end TopologyByExample.OpenProblems.Resolved.CircleLifts
