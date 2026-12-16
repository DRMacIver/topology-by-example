/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Monotone.Basic

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.CpPointwiseDimension`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpPointwiseDimension/Families.lean
section _Consolidated_001

/-!
# Simultaneous closure of countable coordinate families

We close four countable sets under the prescribed operations on the original spaces and
their compactifications. At each stage we also insert the coordinates needed to
preserve the covering dimension bound on the input model.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.PairedFamilies0015

/-- A countable collection of functions, kept with its countability witness. -/
abbrev Family (V : Type) := {s : Set V // s.Countable}

private def join {V : Type} (a b : Family V) : Family V := ⟨a.val ∪ b.val, a.prop.union b.prop⟩
private def mapped {V W : Type} (f : V → W) (a : Family V) : Family W :=
  ⟨f '' a.val, a.prop.image f⟩

/-- A countable family of algebra, lattice, and threshold operations. -/
structure Operations (V : Type) where
  /-- The distinguished constants. -/
  c : Family V
  /-- The unary operations. -/
  u : Family (V → V)
  /-- The binary operations. -/
  b : Family (V → V → V)

/-- A set contains the constants and is closed under all the displayed operations. -/
def Stable {V : Type} (o : Operations V) (A : Set V) : Prop :=
  o.c.val ⊆ A ∧ (∀ f ∈ o.u.val, ∀ x ∈ A, f x ∈ A) ∧
    (∀ f ∈ o.b.val, ∀ x ∈ A, ∀ y ∈ A, f x y ∈ A)

/-- Images of a countable family under a countable collection of functions. -/
def maps {V W : Type} (ops : Family (V → W)) (A : Family V) : Family W := by
  let := ops.prop.to_subtype
  exact ⟨⋃ f : ops.val, f.val '' A.val, countable_iUnion fun f ↦ A.prop.image f.val⟩

private def grow {V : Type} (o : Operations V) (A : Family V) : Family V := by
  let := o.b.prop.to_subtype
  exact join (join (join A o.c) (maps o.u A))
    ⟨⋃ f : o.b.val, image2 f.val A.val A.val, countable_iUnion fun f ↦ A.prop.image2 A.prop f.val⟩

private lemma grow_le {V : Type} (o : Operations V) (A : Family V) : A.val ⊆ (grow o A).val :=
  fun _ h ↦ Or.inl (Or.inl (Or.inl h))

private lemma stable_limit {V : Type} (o : Operations V) (A : ℕ → Family V)
    (up : ∀ i, (grow o (A i)).val ⊆ (A (i + 1)).val) :
    Stable o (⋃ i, (A i).val) := by
  have mono : Monotone (fun i ↦ (A i).val) :=
    monotone_nat_of_le_succ fun i ↦ (grow_le _ _).trans (up i)
  refine ⟨fun _ h ↦ mem_iUnion.mpr ⟨1, up 0 (Or.inl (Or.inl (Or.inr h)))⟩, ?_, ?_⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, up i (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩)))⟩
  · intro f hf x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, up _ (Or.inr (mem_iUnion.mpr
      ⟨⟨f, hf⟩, x, mono (le_max_left i j) hi, y, mono (le_max_right i j) hj, rfl⟩))⟩

/-- A simultaneous countable collection on a given space and its compactification. -/
structure Side (V K : Type) where
  /-- The original coordinate family. -/
  base : Family V
  /-- The compactified coordinate family. -/
  comp : Family K

/-- Closure data for a single side, including restriction and every prescribed lift. -/
structure Rules (V K : Type) where
  /-- Operations on original coordinates. -/
  base : Operations V
  /-- Operations on compactified coordinates. -/
  comp : Operations K
  /-- Restrict a compactified coordinate to the original space. -/
  restrict : K → V
  /-- The permitted lifts of original coordinates to the compactification. -/
  lifts : Family (V → K)

/-- Properties of the final two sets on one side. -/
structure ClosedSide {V K : Type} (r : Rules V K) (s : Side V K) : Prop where
  base : Stable r.base s.base.val
  comp : Stable r.comp s.comp.val
  restrict : ∀ z ∈ s.comp.val, r.restrict z ∈ s.base.val
  lift : ∀ f ∈ r.lifts.val, ∀ x ∈ s.base.val, f x ∈ s.comp.val

private def step {V K : Type} (rules : Rules V K) (s : Side V K) (base : Family V)
    (comp : Family K) : Side V K where
  base := join (join (grow rules.base s.base) (mapped rules.restrict s.comp)) base
  comp := join (join (grow rules.comp s.comp) (maps rules.lifts s.base)) comp

private def limitSide {V K : Type} (s : ℕ → Side V K) : Side V K where
  base := ⟨⋃ i, (s i).base.val, countable_iUnion fun i ↦ (s i).base.prop⟩
  comp := ⟨⋃ i, (s i).comp.val, countable_iUnion fun i ↦ (s i).comp.prop⟩

private theorem limit_closed {V K : Type} (r : Rules V K) (s : ℕ → Side V K)
    (b : ℕ → Family V) (c : ℕ → Family K) (hs : ∀ i, s (i + 1) = step r (s i) (b i) (c i)) :
    ClosedSide r (limitSide s) := by
  constructor
  · apply stable_limit r.base (fun i ↦ (s i).base)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · apply stable_limit r.comp (fun i ↦ (s i).comp)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr ⟨z, hi, rfl⟩)⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩))⟩

/-- Two compatible countable systems with arbitrarily many prescribed finitary
operations, together with the limit property enforced by the input refinements. -/
theorem four_families {V W K L : Type} (r : Rules V K) (t : Rules W L) (e : V ≃ W)
    (seed : Family L) (extra : Family K → Family K) (P : Set K → Prop)
    (enforce : ∀ A : ℕ → Family K, Monotone (fun i ↦ (A i).val) →
      (∀ i, (extra (A i)).val ⊆ (A (i + 1)).val) → P (⋃ i, (A i).val)) :
    ∃ (s : Side V K) (u : Side W L), ClosedSide r s ∧ ClosedSide t u ∧
      seed.val ⊆ u.comp.val ∧ e '' s.base.val = u.base.val ∧ P s.comp.val := by
  let empty (Z : Type) : Family Z := ⟨∅, countable_empty⟩
  let stage : ℕ → Side V K × Side W L := Nat.rec
    (⟨empty V, empty K⟩, ⟨empty W, seed⟩) fun _ z ↦
      (step r z.1 (mapped e.symm z.2.base) (extra z.1.comp),
       step t z.2 (mapped e z.1.base) (empty L))
  let S (i : ℕ) := (stage i).1
  let U (i : ℕ) := (stage i).2
  refine ⟨limitSide S, limitSide U,
    limit_closed r S (fun i ↦ mapped e.symm (U i).base) (fun i ↦ extra (S i).comp) (fun _ ↦ rfl),
    limit_closed t U (fun i ↦ mapped e (S i).base) (fun _ ↦ empty L) (fun _ ↦ rfl),
    fun _ hx ↦ mem_iUnion.mpr ⟨0, hx⟩, ?_, ?_⟩
  · apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i + 1, Or.inr ⟨x, hi, rfl⟩⟩
    · intro y hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact ⟨e.symm y, mem_iUnion.mpr ⟨i + 1, Or.inr ⟨y, hi, rfl⟩⟩, e.apply_symm_apply y⟩
  · apply enforce (fun i ↦ (S i).comp)
    · apply monotone_nat_of_le_succ
      intro i x hx
      exact Or.inl (Or.inl (grow_le r.comp (S i).comp hx))
    · exact fun _ _ hx ↦ Or.inr hx
end TopologyByExample.OpenProblems.Solutions.PairedFamilies0015

end
end _Consolidated_001
