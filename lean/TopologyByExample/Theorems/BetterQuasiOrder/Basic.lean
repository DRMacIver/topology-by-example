/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Array
public import Mathlib.Order.WellQuasiOrder

/-!
# Better quasi orders with pointwise restrictions

A bad array avoids the specified relation at every shift. The relative form
allows the set of permitted labels to depend on the argument. This keeps track
of where a smaller obstruction came from during minimal bad array proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

variable {Q S : Type*}

/-- No bad array whose value at X belongs to P X. -/
def Good (r : Q → Q → Prop) (P : Ellentuck → Set Q) : Prop :=
  ∀ (A : Ellentuck) (f : Ellentuck → Q), BorelArray f → (∀ X ≤ A, f X ∈ P X) →
    ∃ X ≤ A, r (f X) (f (shift X))

/-- The unrestricted better quasi order property. The relation need not be
a partial order. -/
def IsBQO (r : Q → Q → Prop) : Prop := Good r (fun _ ↦ univ)

/-- A bad array with its indexing cone. -/
structure Bad (r : Q → Q → Prop) where
  /-- Infinite set on whose cone badness is required. -/
  root : Ellentuck
  /-- The value assigned to an infinite set. -/
  lab : Ellentuck → Q
  arr : BorelArray lab
  bad : ∀ X ≤ root, ¬ r (lab X) (lab (shift X))

variable {r : Q → Q → Prop} {P P' : Ellentuck → Set Q}

/-- To prove the relative property, exclude all bad arrays with permissible values. -/
theorem good_iff : Good r P ↔ ∀ b : Bad r, ¬ ∀ X ≤ b.root, b.lab X ∈ P X := by
  constructor
  · intro h b hb
    obtain ⟨X, hx, hg⟩ := h _ _ b.arr hb
    exact b.bad X hx hg
  · intro h A f hf hp
    by_contra! hb
    exact h ⟨A, f, hf, hb⟩ hp

/-- Make all comparisons along a cone good. -/
theorem Good.thin (h : Good r P) {A : Ellentuck} {f : Ellentuck → Q}
    (hf : BorelArray f) (hp : ∀ X ≤ A, f X ∈ P X) :
    ∃ B ≤ A, ∀ X ≤ B, r (f X) (f (shift X)) := by
  obtain ⟨B, hb, hg | hn⟩ := hf.compare r A
  · exact ⟨B, hb, hg⟩
  obtain ⟨X, hx, h'⟩ := h B f hf (fun X hx ↦ hp X (hx.trans hb))
  exact (hn X hx h').elim

/-- Shrink the permitted sets of labels. -/
theorem Good.subset (h : Good r P) (h' : ∀ X, P' X ⊆ P X) : Good r P' :=
  fun A f hf hp ↦ h A f hf fun X hx ↦ h' X (hp X hx)

/-- A map reflecting comparison transports the relative property. -/
theorem Good.of_map {s : S → S → Prop} {T : Ellentuck → Set S}
    (h : Good r P) (e : S → Q) (he : ∀ X, MapsTo e (T X) (P X))
    (h' : ∀ a b, r (e a) (e b) → s a b) : Good s T := by
  intro A f hf ht
  obtain ⟨X, hx, hg⟩ := h A _ (hf.map e) (fun X hx ↦ he X (ht X hx))
  exact ⟨X, hx, h' _ _ hg⟩

/-- Better quasi ordering implies well quasi ordering. -/
theorem Good.pair {T : Set Q} (h : Good r (fun _ ↦ T))
    (f : ℕ → Q) (hf : ∀ i, f i ∈ T) : ∃ i j, i < j ∧ r (f i) (f j) := by
  obtain ⟨X, -, he⟩ := h full _ (BorelArray.head.map f) (fun X _ ↦ hf _)
  exact ⟨_, _, first_lt X, he⟩

/-- Better quasi orders in the array formulation are well quasi ordered. -/
theorem IsBQO.wellQuasiOrdered (h : IsBQO r) : WellQuasiOrdered r :=
  fun f ↦ Good.pair h f fun _ ↦ mem_univ _

/-- Pointwise binary unions preserve the relative property. Here the choice
of summand must be testable on the array. -/
theorem Good.union (h : Good r P) (h' : Good r P')
    (ht : ∀ f : Ellentuck → Q, BorelArray f → MeasurableSet {X | f X ∈ P X}) :
    Good r (fun X ↦ P X ∪ P' X) := by
  intro A f hf hp
  obtain ⟨B, hb, hg | hg⟩ := homogeneous A (ht _ hf)
  · obtain ⟨X, hx, he⟩ := h B _ hf hg
    exact ⟨X, hx.trans hb, he⟩
  · obtain ⟨X, hx, he⟩ := h' B _ hf fun X hx ↦ (hp X (hx.trans hb)).resolve_left (hg X hx)
    exact ⟨X, hx.trans hb, he⟩

/-- Pointwise products preserve the relative property. -/
theorem Good.prod {s : S → S → Prop} {T : Ellentuck → Set S}
    (h : Good r P) (h' : Good s T) :
    Good (fun a b : Q × S ↦ r a.1 b.1 ∧ s a.2 b.2) (fun X ↦ P X ×ˢ T X) := by
  intro A f hf ht
  obtain ⟨B, hb, hB⟩ := h.thin (A := A) (hf.map Prod.fst) (fun X hx ↦ (ht X hx).1)
  obtain ⟨X, hx, he⟩ := h' B _ (hf.map Prod.snd) (fun X hx ↦ (ht X (hx.trans hb)).2)
  exact ⟨X, hx.trans hb, hB X hx, he⟩

/-- Every element on the left is dominated by some element on the right. -/
def Dominates (r : Q → Q → Prop) (A B : Set Q) : Prop :=
  ∀ a ∈ A, ∃ b ∈ B, r a b

/-- Power sets ordered by domination preserve the relative property. -/
theorem Good.powerset (h : Good r P) : Good (Dominates r) (fun X ↦ 𝒫 (P X)) := by
  intro A f hf ht
  by_contra! hb
  have : Nonempty Q := by
    have := hb A le_rfl
    unfold Dominates at this
    push Not at this
    obtain ⟨q, -⟩ := this
    exact ⟨q⟩
  have fail (p : Set Q × Set Q) (hn : ¬ Dominates r p.1 p.2) :
      ∃ x ∈ p.1, ∀ y ∈ p.2, ¬ r x y := by
    unfold Dominates at hn
    push Not at hn
    exact hn
  choose! g hg hg' using fail
  obtain ⟨X, hx, he⟩ := h A _ ((hf.pair hf.shifted).map g) fun X hx ↦
    ht X hx (hg (f X, f (shift X)) (hb X hx))
  exact hg' (f X, f (shift X)) (hb X hx) _
    (hg (f (shift X), f (shift (shift X))) (hb _ ((shift_le X).trans hx))) he

end TopologyByExample.BetterQuasiOrder
