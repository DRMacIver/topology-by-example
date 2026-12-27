/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Spaces on the countable ordinals and promises

In a transitive model let a topological space on the set `ω₁` belong to each member of a set `X`,
together with a decreasing sequence of length `ω₁` of nonempty closed sets with empty intersection.
The spaces and the closed sets are coded by sets `U` and `A` of triples: the triple `(i, γ, x)` is
in `U` if the point `x` belongs to the basic open set with number `γ` of the space with index `i`,
and it is in `A` if `x` belongs to the closed set with number `γ`. So an isomorphism of countable
submodels which fixes `U` and `A` fixes the points and the numbers of the basic open sets.

A box is a function `b` from a finite set `v` of indices to `ω₁`. It stands for the product of the
basic open sets with numbers `b(i)`. A promise on `v` is a set of pairs `(z, b)` such that `b` is a
box on `v` which meets the closed sets with number `z`, and such that the ordinals `z` which occur
are unbounded in `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {a b c d f g i s t v x y z β γ : ZFSet.{u}}

/-- The point `x` belongs to the set with number `γ` of the index `i` in the table `T`. -/
def At (T i γ x : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair γ x) ∈ T

/-- The pairs of an index and a countable ordinal. -/
abbrev cells (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod X (aleph1In V)

/-- The finite sets of pairs of an index and a countable ordinal. -/
abbrev boxes (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  finSubsetsIn V (cells V X)

/-- Spaces on `ω₁` with a base indexed by `ω₁`, each with a decreasing sequence of nonempty closed
sets whose intersection is empty. -/
structure Spaces (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : Prop where
  index_mem : X ∈ V
  open_mem : U ∈ V
  closed_mem : A ∈ V
  /-- The basic open sets cover the space. -/
  cover : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∃ γ ∈ aleph1In V, At U i γ x
  /-- The basic open sets form a base. -/
  inter : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, At U i γ x → At U i β x →
    ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → At U i γ y ∧ At U i β y
  /-- Points are closed. -/
  separate : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V, x ≠ y →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ¬ At U i γ y
  /-- The closed sets decrease. -/
  anti : ∀ i ∈ X, ∀ z ∈ aleph1In V, ∀ y ∈ z, ∀ x ∈ aleph1In V, At A i z x → At A i y x
  /-- The closed sets are closed. -/
  closed : ∀ i ∈ X, ∀ z ∈ aleph1In V, ∀ x ∈ aleph1In V, ¬ At A i z x →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ∀ y ∈ aleph1In V, At U i γ y → ¬ At A i z y
  /-- The closed sets are not empty. -/
  nonempty : ∀ i ∈ X, ∀ z ∈ aleph1In V, ∃ x ∈ aleph1In V, At A i z x
  /-- The intersection of the closed sets is empty. -/
  avoid : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∃ z ∈ aleph1In V, ¬ At A i z x

/-- The box `b` meets the product of the closed sets with number `z`. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (X U A z b : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → ∃ x ∈ aleph1In V, At A i z x ∧ At U i γ x

/-- All points in `s` but not in `t` belong to the box `b`, at the indices of `b`. -/
def Within (V : Set ZFSet.{u}) [TransitiveModel V] (X U s t b : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ s → ZFSet.pair i x ∉ t →
    ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → At U i γ x

/-- For uncountably many `z` the set `f` contains a pair `(z, b)` with the property `P`. -/
def Often (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (P : ZFSet.{u} → Prop)
    (f : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ z ∈ aleph1In V, ∃ b ∈ boxes V X,
    ZFSet.pair z b ∈ f ∧ P b ∧ γ ∈ z

/-- All members of `f` are pairs `(z, b)` such that `b` is a box on `v` which meets the closed
sets with number `z`. -/
def BoxesOn (V : Set ZFSet.{u}) [TransitiveModel V] (X U A v f : ZFSet.{u}) : Prop :=
  ∀ z ∈ aleph1In V, ∀ b ∈ boxes V X, ZFSet.pair z b ∈ f →
    ZFSet.IsFunc v (aleph1In V) b ∧ Meets V X U A z b

/-- A promise: an uncountable set of boxes on a finite set of indices. -/
def IsPromise (V : Set ZFSet.{u}) [TransitiveModel V] (X U A f : ZFSet.{u}) : Prop :=
  (∃ v ∈ finSubsetsIn V X, BoxesOn V X U A v f) ∧ Often V X (fun _ ↦ True) f

/-- The set of promises. -/
def proms (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsPromise V X U A)
    (powersetIn V (ZFSet.prod (aleph1In V) (boxes V X)))

theorem Often.mono {P Q : ZFSet.{u} → Prop} (h : Often V X P f)
    (hs : ∀ z b, ZFSet.pair z b ∈ f → P b → ZFSet.pair z b ∈ g ∧ Q b) : Often V X Q g :=
  fun γ hγ ↦
    let ⟨z, hz, b, hb, h1, h2, h3⟩ := h γ hγ
    ⟨z, hz, b, hb, (hs z b h1 h2).1, (hs z b h1 h2).2, h3⟩

theorem cells_mem (hX : X ∈ V) : cells V X ∈ V := prod_mem hX aleph1In_mem

theorem boxes_mem (hX : X ∈ V) : boxes V X ∈ V := finSubsetsIn_mem (cells_mem hX)

theorem mem_boxes (hX : X ∈ V) : b ∈ boxes V X ↔ b ⊆ cells V X ∧ {x | x ∈ b}.Finite :=
  mem_finSubsetsIn_iff (cells_mem hX)

theorem pairs_mem (hX : X ∈ V) :
    ZFSet.prod (aleph1In V) (boxes V X) ∈ V := prod_mem aleph1In_mem (boxes_mem hX)

theorem mem_proms (hX : X ∈ V) : f ∈ proms V X U A ↔ f ∈ V ∧
    f ⊆ ZFSet.prod (aleph1In V) (boxes V X) ∧ IsPromise V X U A f := by
  rw [proms, ZFSet.mem_sep, mem_powersetIn (pairs_mem hX), and_assoc]

namespace Spaces

variable (S : Spaces V X U A)

include S

theorem definable_meets : Definable2 V (Meets V X U A) := by
  have h1 := S.index_mem
  have h2 := S.open_mem
  have h3 := S.closed_mem
  have h4 := aleph1In_mem (M := V)
  unfold Meets At
  zfdef

theorem definable_within : Definable3 V (Within V X U) := by
  have h1 := S.index_mem
  have h2 := S.open_mem
  have h4 := aleph1In_mem (M := V)
  unfold Within At
  zfdef

theorem definable_isPromise : Definable1 V (IsPromise V X U A) := by
  have h1 := S.index_mem
  have h4 := aleph1In_mem (M := V)
  have h5 := boxes_mem (V := V) h1
  have h6 := finSubsetsIn_mem (M := V) h1
  unfold IsPromise Often BoxesOn
  zfdef [S.definable_meets]

theorem proms_mem : proms V X U A ∈ V :=
  sep_mem_of_definable S.definable_isPromise (powersetIn_mem (pairs_mem S.index_mem))

theorem closed_le (hi : i ∈ X) (hz : z ∈ aleph1In V) (h : y ⊆ z) (hy : y ∈ aleph1In V)
    (hx : x ∈ aleph1In V) (hA : At A i z x) : At A i y x := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem hy).subset_iff_eq_or_mem (ho.mem hz) |>.mp h with rfl | h
  exacts [hA, S.anti i hi z hz y h x hx hA]

end Spaces

end TopologyByExample.Forcing.SpacePromise
