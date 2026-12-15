/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube
public import TopologyByExample.Cardinals.SpacesGchSuccessors

/-!
# A binary cube with ranked neighbourhoods

Keep ordinary cube neighbourhoods at every finite-support point. Adjoin dense
layers of points with infinite support, intersecting their cube neighbourhoods
with the tail starting at their own layer. The support condition in `Scheme`
will allow us to cover the points missed by a countable cover of the bottom
layer inside a single countable subcube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The data for adding dense layers to the finite-support subspace of a binary cube. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Coordinates of the cube. -/
  J : Type
  /-- Indices of the additional points. -/
  Z : Type
  /-- The layer of each additional point. -/
  stage : Z → SuccOrdIdx κ
  /-- The coordinates of each additional point. -/
  code : Z → J → Bool
  /-- Distinct indices represent distinct points. -/
  inj : Function.Injective code
  /-- No additional point belongs to the bottom layer. -/
  infinite : ∀ z, {j | code z j = true}.Infinite
  /-- Each layer meets every nonempty cube open. -/
  hits : ∀ V : Set (J → Bool), IsOpen V → V.Nonempty →
    ∀ α, ∃ z, stage z = α ∧ code z ∈ V
  /-- Points whose supports meet a countable set infinitely often together use
  only countably many coordinates. -/
  reflect : ∀ C : Set J, C.Countable → ∃ S : Set J, S.Countable ∧
    ∀ z, ({j | code z j = true} ∩ C).Infinite → {j | code z j = true} ⊆ S
  /-- The number of coordinates. -/
  mk_j : #J = κ
  /-- The number of additional points. -/
  mk_z : #Z = Order.succ κ

variable {κ : Cardinal.{0}}

/-- The bottom layer and all the additional layers, with the ranked topology. -/
structure Point (s : Scheme κ) where
  /-- An ordinary finite-support point or an index for an additional point. -/
  val : BranchCube.finSupp s.J ⊕ s.Z

variable {s : Scheme κ}

/-- The underlying point of the binary cube. -/
def eval (x : Point s) : s.J → Bool :=
  x.val.elim Subtype.val s.code

/-- All finite-support points have rank below every additional layer. -/
def rank (x : Point s) : WithBot (SuccOrdIdx κ) :=
  x.val.elim (fun _ ↦ ⊥) fun z ↦ ↑(s.stage z)

@[simp]
theorem eval_inl (y : BranchCube.finSupp s.J) :
    eval (⟨.inl y⟩ : Point s) = y.val := rfl

@[simp]
theorem eval_inr (z : s.Z) : eval (⟨.inr z⟩ : Point s) = s.code z := rfl

@[simp]
theorem rank_inl (y : BranchCube.finSupp s.J) :
    rank (⟨.inl y⟩ : Point s) = ⊥ := rfl

@[simp]
theorem rank_inr (z : s.Z) : rank (⟨.inr z⟩ : Point s) = ↑(s.stage z) := rfl

/-- The projection to the cube distinguishes points even across the layers. -/
theorem eval_injective : Function.Injective (eval (s := s)) := by
  have hne (y : BranchCube.finSupp s.J) (z : s.Z) : y.val ≠ s.code z := by
    intro h
    exact s.infinite z (h ▸ show {j | y.val j = true}.Finite from y.property)
  rintro ⟨y | z⟩ ⟨y' | z'⟩ h
  · exact congrArg (fun a ↦ (⟨.inl a⟩ : Point s)) (Subtype.ext h)
  · exact (hne y z' h).elim
  · exact (hne y' z h.symm).elim
  · exact congrArg (fun a ↦ (⟨.inr a⟩ : Point s)) (s.inj h)

instance : TopologicalSpace (Point s) where
  IsOpen U :=
    ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

/-- Basic neighbourhoods are the traces of cube opens on tails of layers. -/
theorem isOpen_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U := Iff.rfl

/-- Cutting any cube open by a tail of layers gives a ranked open set. -/
theorem isOpen_tail_inter (α : WithBot (SuccOrdIdx κ)) {V : Set (s.J → Bool)}
    (hV : IsOpen V) : IsOpen {y : Point s | α ≤ rank y ∧ eval y ∈ V} :=
  isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx.2, fun _ hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

/-- The projection onto cube coordinates is continuous. -/
theorem continuous_eval : Continuous (eval (s := s)) :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

instance : T2Space (Point s) where
  t2 a b hne := by
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation (eval_injective.ne hne)
    exact ⟨eval ⁻¹' U, eval ⁻¹' V, hU.preimage continuous_eval, hV.preimage continuous_eval,
      ha, hb, hdisj.preimage _⟩

end TopologyByExample.Cardinals.RankedCube
