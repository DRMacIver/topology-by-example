/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Bases
public import Mathlib.Data.Set.Finite.Basic

/-!
# Labelling points by finite specialization chains

Replace each point x by a chain of length r(x) + 1. An open set is
upward closed in each chain and has open trace on the original space.
The resulting specialization chains are finite over any T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

/-- A point in a space labelled by finite chains. -/
@[ext] structure Labelled {X : Type*} (r : X → ℕ) where
  /-- Original point. -/
  root : X
  /-- Level in the chain, with zero for the original point. -/
  level : ℕ
  /-- Each chain is finite. -/
  bound : level ≤ r root

namespace Labelled

variable {X : Type*} {r : X → ℕ}

/-- The original point in its own chain. -/
def base (r : X → ℕ) (x : X) : Labelled r := ⟨x, 0, Nat.zero_le _⟩

instance [Nonempty X] : Nonempty (Labelled r) :=
  ‹Nonempty X›.map (base r)

/-- The projection retracts onto the original space. -/
theorem inverse (r : X → ℕ) : LeftInverse root (base r) := fun _ ↦ rfl

/-- A tag is a point of positive level. -/
def tags (r : X → ℕ) := {z : Labelled r | 0 < z.level}

/-- The tags at each point form a finite set. -/
theorem finite_fibre (r : X → ℕ) (x : X) : {z : Labelled r | z.root = x}.Finite := by
  have hi : InjOn level {z : Labelled r | z.root = x} :=
    fun _ hz _ hw h ↦ Labelled.ext (hz.trans hw.symm) h
  apply (finite_Iic (r x)).of_injOn (f := level) _ hi
  intro z hz
  exact show z.level ≤ r x by rw [← show z.root = x from hz]; exact z.bound

variable [TopologicalSpace X]

instance : TopologicalSpace (Labelled r) where
  IsOpen U := IsOpen (base r ⁻¹' U) ∧
    ∀ p ∈ U, ∀ q : Labelled r, q.root = p.root → p.level ≤ q.level → q ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun p hp q h k ↦ ⟨hu.2 p hp.1 q h k, hv.2 p hp.2 q h k⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1
    · rintro p ⟨U, hu, hp⟩ q h k
      exact ⟨U, hu, (hs U hu).2 p hp q h k⟩

/-- The topology is tested on the ground points and along each finite chain. -/
theorem open_iff {U : Set (Labelled r)} : IsOpen U ↔ IsOpen (base r ⁻¹' U) ∧
    ∀ p ∈ U, ∀ q : Labelled r, q.root = p.root → p.level ≤ q.level → q ∈ U :=
  Iff.rfl

/-- The ground inclusion is continuous. -/
theorem continuous_base (r : X → ℕ) : Continuous (base r) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

/-- The projection onto the ground space is continuous. -/
theorem continuous_root (r : X → ℕ) : Continuous (root : Labelled r → X) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr ⟨hu, ?_⟩
  intro p hp q h _
  exact show q.root ∈ U by rw [h]; exact hp

/-- Upper levels form open sets. -/
theorem open_above (r : X → ℕ) (n : ℕ) : IsOpen {p : Labelled r | n ≤ p.level} := by
  refine open_iff.mpr ⟨?_, fun _ h _ _ k ↦ le_trans h k⟩
  cases n <;> simp [base]

/-- All tags over one point form an open set. -/
theorem open_tags (r : X → ℕ) (x : X) :
    IsOpen {p : Labelled r | 0 < p.level ∧ p.root = x} := by
  refine open_iff.mpr ⟨by simp [base], ?_⟩
  exact fun _ h _ he hl ↦ ⟨lt_of_lt_of_le h.1 hl, he.trans h.2⟩

/-- The original space is a closed subspace. -/
theorem closed_base (r : X → ℕ) : IsClosedEmbedding (base r) := by
  refine ⟨(inverse r).isEmbedding (continuous_root r) (continuous_base r), ?_⟩
  have he : (range (base r))ᶜ = {p : Labelled r | 1 ≤ p.level} := by
    ext p
    constructor
    · exact fun h ↦ Nat.one_le_iff_ne_zero.mpr fun hz ↦ h ⟨p.root, Labelled.ext rfl hz.symm⟩
    · rintro h ⟨x, rfl⟩
      exact Nat.not_succ_le_zero 0 h
  exact isOpen_compl_iff.mp (he.symm ▸ open_above r 1)

variable [T1Space X]

/-- The specialization relation is the reverse of the level order within a chain. -/
theorem spec {p q : Labelled r} :
    p ⤳ q ↔ p.root = q.root ∧ q.level ≤ p.level := by
  constructor
  · exact fun h ↦ ⟨specializes_iff_eq.mp (h.map (continuous_root r)),
      h.mem_open (open_above r q.level) (le_refl q.level)⟩
  · exact fun h ↦ specializes_iff_forall_open.mpr fun _ hu hq ↦
      (open_iff.mp hu).2 q hq p h.1 h.2

instance : T0Space (Labelled r) where
  t0 _ _ h := Labelled.ext (spec.mp h.specializes).1
    (le_antisymm (spec.mp h.specializes').2 (spec.mp h.specializes).2)

/-- Proper specialization decreases the level. -/
theorem level_lt {p q : Labelled r} (h : p ⤳ q) (hne : p ≠ q) : q.level < p.level := by
  obtain ⟨he, hl⟩ := spec.mp h
  exact hl.lt_of_ne fun h ↦ hne (Labelled.ext he h.symm)

/-- No infinite sequence of proper specializations exists. -/
theorem no_chain (r : X → ℕ) :
    ¬ ∃ y : ℕ → Labelled r, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1) := by
  rintro ⟨y, h⟩
  have hl (i) := level_lt (h i).1 (h i).2
  have hb (i) : (y i).level + i ≤ (y 0).level := by
    induction i with
    | zero => simp
    | succ i ih => have := hl i; omega
  have := hb ((y 0).level + 1)
  omega

end Labelled

end TopologyByExample.CoreFeatures
