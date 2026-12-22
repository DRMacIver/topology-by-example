/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInitialChains
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
import TopologyByExample.Theorems.ArtinianMarkedInfinite
import Mathlib.Tactic.TypeStar

/-!
# Extending each minimal point to a finite chain

Adjoin a chain of the same finite length below each isolated point.
In an Artinian T₀ space every original point is above a whole added
chain. The added points have strictly fewer predecessors, so every
homeomorphism preserves the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MinChains

open ChainAttachment

/-- Indices of the new chains, the minimal points in an Alexandrov space. -/
abbrev Marks (X : Type*) [TopologicalSpace X] := {x : X // IsOpen ({x} : Set X)}

/-- Put a chain of length $k+1$ below each isolated point. -/
abbrev Extension (X : Type*) [TopologicalSpace X] (k : ℕ) :=
  ChainAttachment (Subtype.val : Marks X → X) (⊤ : Fin (k + 1))

variable {X : Type*} [TopologicalSpace X] {k : ℕ}

/-- The marks form an antichain. -/
theorem incomparable (i j : Marks X) (h : i.val ⤳ j.val) : i = j :=
  Subtype.ext (h.mem_open j.property (mem_singleton _))

/-- Every symmetry permutes the marks. -/
theorem permuted (e : X ≃ₜ X) : ∃ s : Equiv.Perm (Marks X), ∀ i, e i.val = (s i).val := by
  let f (d : X ≃ₜ X) (i : Marks X) : Marks X :=
    ⟨d i.val, by rw [← image_singleton]; exact d.isOpenMap _ i.property⟩
  exact ⟨⟨f e, f e.symm, fun i ↦ Subtype.ext (e.symm_apply_apply i.val),
    fun i ↦ Subtype.ext (e.apply_symm_apply i.val)⟩, fun _ ↦ rfl⟩

/-- Enumerate each chain, including the original mark as last point. -/
@[expose] def position (i : Marks X) (j : Fin (k + 2)) : Extension X k :=
  Fin.lastCases (old i.val) (arm i) j

@[simp] theorem position_last (i : Marks X) :
    position i (Fin.last (k + 1)) = old i.val := by simp [position]

@[simp] theorem position_castSucc (i : Marks X) (j : Fin (k + 1)) :
    position i j.castSucc = arm i j := by simp [position]

/-- The positions along a chain form a copy of the indicated finite order. -/
theorem position_le (i : Marks X) (j l : Fin (k + 2)) :
    position i j ⤳ position i l ↔ j ≤ l := by
  induction j using Fin.lastCases with
  | last =>
    induction l using Fin.lastCases with
    | last => simp [specializes_rfl]
    | cast l => simp [no_spec, not_le.mpr (Fin.castSucc_lt_last l)]
  | cast j =>
    induction l using Fin.lastCases with
    | last => simp [specializes_rfl, (Fin.castSucc_lt_last j).le]
    | cast l => simp

private theorem position_prior (i : Marks X) (j : Fin (k + 2)) (z : Extension X k)
    (hz : z ⤳ position i j) : ∃ l, position i l = z := by
  have h := hz.trans ((position_le i _ (Fin.last _)).mpr (Fin.le_last _))
  rw [position_last] at h
  cases z with
  | old x =>
    have he : x = i.val := (old_spec.mp h).mem_open i.property (mem_singleton _)
    exact ⟨Fin.last _, by rw [position_last, he]⟩
  | arm r t =>
    have he := incomparable r i (across.mp h).2
    exact ⟨t.castSucc, by rw [position_castSucc, he]⟩

variable [ArtinianSpace X]

/-- Only finitely many chains are needed. -/
theorem finite_marks : Finite (Marks X) :=
  ((MarkedFibres.InfiniteBase.finite_ends X).subset
    (show {x : X | IsOpen ({x} : Set X)} ⊆ _ from fun _ h ↦ Or.inl h)).to_subtype

variable [T0Space X]

/-- Every original point lies above at least one whole added chain. -/
theorem below_old (x : X) : ∃ i : Marks X, ∀ t : Fin (k + 1),
    (arm i t : Extension X k) ⤳ old x := by
  obtain ⟨y, hy, hs⟩ := MarkedFibres.InfiniteBase.isolated x
  exact ⟨⟨y, hy⟩, fun _ ↦ across.mpr ⟨le_top, hs⟩⟩

/-- The extension has the prescribed initial chains. -/
theorem initial : InitialChains (Extension X k) k := by
  rintro (x | ⟨i, j⟩) h
  · obtain ⟨i, hi⟩ := below_old (k := k) x
    cases h _ (hi 0)
  have he : 0 = j := (arm.inj (h (arm i 0) (arm_spec.mpr ⟨rfl, Fin.zero_le _⟩))).2
  subst j
  refine ⟨position i, position_castSucc i 0, position_le i, ?_, position_prior i⟩
  rintro (x | ⟨r, t⟩) hz
  · right
    intro l
    have hs := (position_le i l (Fin.last _)).mpr (Fin.le_last _)
    rw [position_last] at hs
    exact hs.trans (old_spec.mpr (across.mp hz).2)
  obtain ⟨rfl, _⟩ := arm_spec.mp hz
  exact Or.inl ⟨t.castSucc, position_castSucc _ _⟩

end TopologyByExample.MinChains
