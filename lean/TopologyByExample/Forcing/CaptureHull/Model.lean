/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSymmetry.Interface
public import TopologyByExample.Forcing.CaptureContext.Sources

/-!
# Elementary submodels containing every countable ordinal

We use elementary submodels of a sufficiently large H(θ). In contrast
to a usual properness argument these models include every element
of every member of size at most the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHull

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CaptureSymmetry ZFFormula

variable {M' : CTM.{u}} {Λ : Layout M} {κ : ZFSet.{u}}

/-- The ambient structure for elementarity. -/
abbrev space (V : Set ZFSet.{u}) [TransitiveModel V] (θ : ZFSet.{u}) : Set ZFSet.{u} :=
  {z | z ∈ heredCardLtIn V θ}

/-- Bounds on the cardinal controlling the size of names. -/
structure Size (V : Set ZFSet.{u}) [TransitiveModel V] (θ : ZFSet.{u}) : Prop where
  mem : θ ∈ V
  regular : IsRegularCardinalIn V θ
  large : aleph1In V ∈ θ

namespace Size

variable (s₀ : Size V θ)
include s₀

/-- The ambient cardinal is uncountable. -/
theorem omega : ZFSet.omega.{u} ∈ θ :=
  s₀.regular.1.1.mem_trans omega_mem_aleph1In s₀.large

/-- The ambient structure is transitive. -/
theorem down (hy : y ∈ space V θ) (hx : x ∈ y) : x ∈ space V θ :=
  heredCardLtIn_isTransitive s₀.mem s₀.regular.1 y hy hx

/-- The ambient structure lies inside the universe. -/
theorem sub : space V θ ⊆ V :=
  fun _ h ↦ ((mem_heredCardLtIn s₀.mem s₀.regular.1).mp h).1

/-- Internal subsets stay in the ambient structure. -/
theorem subset (hx : x ∈ V) (hy : y ∈ space V θ) (hs : x ⊆ y) : x ∈ space V θ :=
  subset_mem_heredCardLtIn_of_mem s₀.mem s₀.regular.1 hx hy hs

/-- Products stay in the ambient structure. -/
theorem prod (hx : x ∈ space V θ) (hy : y ∈ space V θ) : ZFSet.prod x y ∈ space V θ :=
  prod_mem_heredCardLtIn s₀.mem s₀.regular s₀.omega hx hy

end Size

/-- A model containing all countable ordinals. -/
structure Pane (V : Set ZFSet.{u}) [TransitiveModel V] (θ K : ZFSet.{u}) : Prop
    extends Size V θ where
  internal : K ∈ V
  elem : IsElemSubmodel (heredCardLtIn V θ) K
  all : aleph1In V ⊆ K

/-- Surjectivity is bounded. -/
theorem pure_surj (a b f : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsSurjection (ρ a) (ρ b) (ρ f) :=
  (PureDelta0.isFunc a b f).and
    (PureDelta0.ball b (PureDelta0.bex (a + 1) (PureDelta0.pair_mem 0 1 (f + 2))))

namespace Pane

variable (h₀ : Pane V θ K)
include h₀

/-- Every model parameter is available in the ambient structure. -/
theorem member (hx : x ∈ K) : x ∈ space V θ := h₀.elem.1 hx

/-- Every model parameter is available in the universe. -/
theorem inside (hx : x ∈ K) : x ∈ V := trans h₀.internal hx

/-- The first uncountable ordinal is itself a parameter. -/
theorem first : aleph1In V ∈ K :=
  elemSubmodel_aleph1In_mem h₀.mem h₀.regular h₀.large h₀.elem ⟨_, h₀.all omega_mem_aleph1In⟩

/-- Closure under ordered pairs. -/
theorem pair (hx : x ∈ K) (hy : y ∈ K) : ZFSet.pair x y ∈ K :=
  elemSubmodel_pair_mem h₀.mem h₀.regular h₀.omega h₀.elem hx hy

/-- Closure under projections from pairs. -/
theorem unpair (h : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
  elemSubmodel_pair_proj_mem h₀.mem h₀.regular h₀.elem h

/-- The empty set belongs to the model. -/
theorem empty : (∅ : ZFSet.{u}) ∈ K :=
  elemSubmodel_empty_mem h₀.mem h₀.regular h₀.omega h₀.elem ⟨_, h₀.first⟩

/-- A finite list gives parameters in the model, including the padding. -/
theorem listed {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ K) (j : ℕ) : envOfList l j ∈ K := by
  unfold envOfList
  by_cases hj : j < l.length
  · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
  simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
    using h₀.empty

/-- Find a witness in the model for a bounded statement with listed parameters. -/
theorem find {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    {P : ZFSet.{u} → Prop} (he : ∀ x ∈ space V θ, R (envCons x (envOfList l)) ↔ P x)
    (hw : ∃ x ∈ space V θ, P x) : ∃ x ∈ K, P x := by
  obtain ⟨φ, -, hφ⟩ := hr
  have hv (x) (hx : x ∈ space V θ) :
      Realize (space V θ) φ (envCons x (envOfList l)) ↔ P x :=
    (hφ _ (fun _ _ hy hz ↦ h₀.down hy hz) _ (fun i ↦ by
      cases i <;> [exact hx; exact h₀.member (h₀.listed hl _)])).trans (he x hx)
  obtain ⟨x, hx, hp⟩ := hw
  obtain ⟨y, hy, h⟩ := elemSubmodel_witness h₀.elem (h₀.listed hl)
    (φ := φ) ⟨_, hx, (hv _ hx).mpr hp⟩
  exact ⟨_, hy, (hv _ (h₀.member hy)).mp h⟩

/-- Reading a value of an internal function. -/
theorem entry (hf : f ∈ K) (hn : IsFunction f) (hx : x ∈ K) (hy : ZFSet.pair x y ∈ f) :
    y ∈ K := by
  have hh := h₀.down (h₀.member hf) hy
  have hv := h₀.down (h₀.down hh (show ({x, y} : ZFSet) ∈ ZFSet.pair x y by
    simp [ZFSet.pair])) (show y ∈ ({x, y} : ZFSet) by simp)
  obtain ⟨z, hz, he⟩ := h₀.find (PureDelta0.pair_mem 1 0 2) [x, f] (by simp [hx, hf])
    (P := fun z ↦ ZFSet.pair x z ∈ f) (fun _ _ ↦ Iff.rfl) ⟨_, hv, hy⟩
  exact hn.2 _ _ _ he hy ▸ hz

/-- Enumerate a small nonempty set by an element of the model. -/
theorem list (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) (hx : x ∈ A) :
    ∃ f ∈ K, IsSurjection (aleph1In V) A f := by
  obtain ⟨f, hf, he⟩ := hasSurjectionIn_of_hasInjectionIn (h₀.inside ha) aleph1In_mem hx hs
  have hh := h₀.subset hf (h₀.prod (h₀.member h₀.first) (h₀.member ha)) he.1.1
  exact h₀.find (pure_surj 1 2 0) [aleph1In V, A] (by simp [ha, h₀.first])
    (fun _ _ ↦ Iff.rfl) ⟨_, hh, he⟩

/-- Every element of a small set in the model lies in the model. -/
theorem small (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) : A ⊆ K := by
  intro x hx
  obtain ⟨f, hf, he⟩ := h₀.list ha hs hx
  obtain ⟨j, hj, hh⟩ := he.2 _ hx
  exact h₀.entry hf (isFunction_of_isFunc he.1) (h₀.all hj) hh

end Pane

end TopologyByExample.Forcing.CaptureHull
