/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Traces of intervals in a tree on countable ordinals

Number the nodes in an order refining the tree order. When a node is added we impose
almost disjointness between each interval ending there and every disjoint old interval.
Two intervals ending at the new node invariably meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel

/-- Strict ancestry in the tree on the indices. -/
def Anc (R i j : ZFSet.{u}) : Prop := ZFSet.pair i j ∈ R

/-- The numbering respects ancestry and each set of strict ancestors is a chain. -/
structure Tree (R : ZFSet.{u}) : Prop where
  lt : ∀ {i j}, Anc R i j → i ∈ j
  comp : ∀ {i j k}, Anc R i j → Anc R j k → Anc R i k
  chain : ∀ {i j k}, Anc R i k → Anc R j k → i ∈ j → Anc R i j

/-- A node on the path from `i` to `j`, excluding `i` and including `j`. -/
def OnPath (R i j x : ZFSet.{u}) : Prop :=
  Anc R i x ∧ (x = j ∨ Anc R x j)

/-- The two paths have no node in common. -/
def Apart (W R i j v w : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, OnPath R i j x → OnPath R v w x → False

/-- Almost disjointness of two traces. The lower endpoint comes first in each pair. -/
def Separate (A B C D : ZFSet.{u}) : Prop :=
  AlmostSubset ((B \ A) ∩ (D \ C)) ∅

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W R U i j k v w β f : ZFSet.{u}}

theorem Apart.symm (h : Apart W R i j v w) : Apart W R v w i j :=
  fun x hx hc hd ↦ h x hx hd hc

theorem Apart.shorten (h : Apart W R i j v w) (ht : Tree R) (hk : Anc R k j) :
    Apart W R i k v w := by
  rintro x hx ⟨hi, h'⟩
  exact h _ hx ⟨hi, .inr (h'.elim (fun e ↦ e.symm ▸ hk) (fun e ↦ ht.comp e hk))⟩

theorem Separate.symm {A B C D : ZFSet.{u}} (h : Separate A B C D) : Separate C D A B := by
  obtain ⟨m, hm, hx⟩ := h
  exact ⟨m, hm, fun n hn ↦ hx n (ZFSet.mem_inter.mpr (ZFSet.mem_inter.mp hn).symm)⟩

/-- At a new node `j`, stay below the available part of the ordinary tower `U`. Extend
the earlier rows on the same path and separate all the required traces from old traces. -/
def Step (W R U j f Y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega Y ∧ Y ⊆ apply U (insert j j) ∧
  ∀ i ∈ j, Anc R i j →
    (AlmostSubset (apply f i) Y ∧ ¬ AlmostSubset Y (apply f i)) ∧
    ∀ v ∈ j, ∀ w ∈ j, Anc R v w → Apart W R i j v w →
      Separate (apply f i) Y (apply f v) (apply f w)

theorem definable_step (hw : W ∈ V) (hr : R ∈ V) (hu : U ∈ V) :
    Definable3 V (Step W R U) := by
  unfold Step Separate Apart OnPath Anc AlmostSubset
  simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, and_imp]
  zfdef [definable1_infiniteSubOmega (M := V)]

/-- An initial part of the construction, possibly the whole tree. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (R U β f : ZFSet.{u}) : Prop where
  sub : β ⊆ aleph1In V
  ord : ZFSet.IsOrdinal β
  func : ZFSet.IsFunc β (powersetIn V ZFSet.omega) f
  steps : ∀ j ∈ β, Step (aleph1In V) R U j (restrict f j) (apply f j)

namespace Run

variable (h : Run V R U β f)
include h

theorem step (hj : j ∈ β) : Step (aleph1In V) R U j f (apply f j) := by
  have eq (x) (hx : x ∈ j) : apply (restrict f j) x = apply f x :=
    apply_restrict (isFunction_of_isFunc h.func)
      ((dom_eq_of_isFunc h.func).symm ▸ h.ord.isTransitive _ hj hx) hx
  obtain ⟨h₁, h₂, h₃⟩ := h.steps j hj
  refine ⟨h₁, h₂, fun i hi he ↦ ?_⟩
  obtain ⟨h₄, h₅⟩ := h₃ i hi he
  rw [eq i hi] at h₄ h₅
  exact ⟨h₄, fun v hv w hw ↦ eq _ hv ▸ eq _ hw ▸ h₅ v hv w hw⟩

theorem inc (ht : Tree R) (hj : j ∈ β) (he : Anc R i j) :
    AlmostSubset (apply f i) (apply f j) ∧ ¬ AlmostSubset (apply f j) (apply f i) :=
  ((h.step hj).2.2 _ (ht.lt he) he).1

theorem sep (ht : Tree R) (hj : j ∈ β) (hw : w ∈ β) (hi : Anc R i j)
    (hv : Anc R v w) (ha : Apart (aleph1In V) R i j v w) :
    Separate (apply f i) (apply f j) (apply f v) (apply f w) := by
  rcases (h.ord.mem hj).mem_trichotomous (h.ord.mem hw) with hlt | rfl | hgt
  · exact (((h.step hw).2.2 _ (ht.lt hv) hv).2 _ ((h.ord.mem hw).mem_trans (ht.lt hi) hlt)
      _ hlt hi ha.symm).symm
  · exact (ha _ (h.sub hj) ⟨hi, .inl rfl⟩ ⟨hv, .inl rfl⟩).elim
  exact ((h.step hj).2.2 _ (ht.lt hi) hi).2 _ ((h.ord.mem hj).mem_trans (ht.lt hv) hgt)
    _ hgt hv ha

end Run

end TopologyByExample.Forcing.OrbitStacks
