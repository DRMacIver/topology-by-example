/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Labels
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Distinct chain lengths on a dense set force rigidity

The level is the largest number of strict specialization steps from
a point. Thus every homeomorphism preserves both the level and the
length of the chain containing the point. Assigning distinct positive
lengths on a dense subset of a Hausdorff space suffices for rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

namespace Labelled

variable {X : Type*} {r : X → ℕ}

/-- Equal positive chain lengths occur only over the same point. -/
def Distinct (r : X → ℕ) : Prop := ∀ x y, 0 < r x → r x = r y → x = y

/-- Distinguishing chains add at most countably many new points. -/
theorem countable_tags (h : Distinct r) : (tags r).Countable := by
  let c (p : tags r) := (r p.val.root, p.val.level)
  have hi : Injective c := by
    intro p q he
    have hp : 0 < r p.val.root := lt_of_lt_of_le p.property p.val.bound
    exact Subtype.ext (Labelled.ext (h _ _ hp (congrArg Prod.fst he)) (congrArg Prod.snd he))
  exact hi.countable

variable [TopologicalSpace X]

/-- A separable space admits a dense family of distinct labels. -/
theorem exists_labels (X : Type*) [TopologicalSpace X] [SeparableSpace X] :
    ∃ r : X → ℕ, Distinct r ∧ Dense {x | 0 < r x} := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc
  obtain ⟨c, hi⟩ := Countable.exists_injective_nat D
  let r (x : X) := if h : x ∈ D then c ⟨x, h⟩ + 1 else 0
  refine ⟨r, ?_, hd.mono fun x hx ↦ show 0 < r x by simp [r, hx]⟩
  intro x y hxy he
  have hx : x ∈ D := by_contra fun h ↦ by simp [r, h] at hxy
  have hy : y ∈ D := by_contra fun h ↦ by simp [r, h, hx] at he
  have he' : c ⟨x, hx⟩ = c ⟨y, hy⟩ := by simpa [r, hx, hy] using he
  exact congrArg Subtype.val (hi he')

section

variable [T1Space X]

private theorem level_le (e : Labelled r ≃ₜ Labelled r) (n : ℕ)
    (p : Labelled r) (h : n ≤ p.level) : n ≤ (e p).level := by
  induction n generalizing p with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    let q : Labelled r := ⟨p.root, n, (Nat.le_succ n).trans (h.trans p.bound)⟩
    have hs : p ⤳ q := spec.mpr ⟨rfl, (Nat.le_succ n).trans h⟩
    have hn : p ≠ q := fun he ↦ Nat.ne_of_lt h (congrArg level he).symm
    exact lt_of_le_of_lt (ih q le_rfl) (level_lt (hs.map e.continuous) (e.injective.ne hn))

/-- A homeomorphism preserves each point's level. -/
theorem level_eq (e : Labelled r ≃ₜ Labelled r) (p : Labelled r) : (e p).level = p.level := by
  refine le_antisymm ?_ (level_le e _ p le_rfl)
  simpa using level_le e.symm _ (e p) le_rfl

private theorem height_le (e : Labelled r ≃ₜ Labelled r) (p : Labelled r) :
    r p.root ≤ r (e p).root := by
  let q : Labelled r := ⟨p.root, r p.root, le_rfl⟩
  have hs : q ⤳ p := spec.mpr ⟨rfl, p.bound⟩
  have he := (spec.mp (hs.map e.continuous)).1
  exact show q.level ≤ r (e p).root by rw [← level_eq e q, ← he]; exact (e q).bound

/-- A homeomorphism matches chains of equal lengths. -/
theorem height_eq (e : Labelled r ≃ₜ Labelled r) (p : Labelled r) : r (e p).root = r p.root := by
  refine le_antisymm ?_ (height_le e p)
  simpa using height_le e.symm (e p)

end

/-- Labelling a dense subset of a Hausdorff space by distinct positive
chain lengths gives a rigid space. -/
theorem rigid [T2Space X] (h : Distinct r) (hd : Dense {x | 0 < r x}) :
    RigidSpace (Labelled r) := by
  constructor
  intro e
  have he : root ∘ e ∘ base r = id :=
    Continuous.ext_on hd ((continuous_root r).comp (e.continuous.comp (continuous_base r)))
      continuous_id (fun x hx ↦ (h x _ hx (height_eq e (base r x)).symm).symm)
  ext p
  · have hs : p ⤳ base r p.root := spec.mpr ⟨rfl, Nat.zero_le _⟩
    exact ((spec.mp (hs.map e.continuous)).1).trans (congrFun he p.root)
  · exact level_eq e p

end Labelled

end TopologyByExample.CoreFeatures
