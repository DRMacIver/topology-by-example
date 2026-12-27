/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Cylinder
public import Mathlib.Algebra.Ring.BooleanRing
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.MetricSpace.Completion

/-!
# The Boolean group of cylinder events

Symmetric difference is addition. An event is identified metrically with
its indicator cylinder. Translation preserves this distance exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

open UniformSpace

/-- The finite-prefix subgroup of the power of the two-element group. -/
def events (B : Base) : AddSubgroup (B.X × Stream → Bool) where
  carrier := {f | ∃ n, ∀ u, Prefix n (fun v ↦ f (u, v))}
  zero_mem' := ⟨0, fun _ _ _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨m, hm⟩ ⟨n, hn⟩
    exact ⟨max m n, fun u ↦ ((hm u).mono (le_max_left _ _)).map₂
      ((hn u).mono (le_max_right _ _)) (· + ·)⟩
  neg_mem' := by
    rintro f ⟨m, hm⟩
    exact ⟨m, fun u ↦ (hm u).map (-·)⟩

/-- Events with their own mean metric. -/
def Event (B : Base) : Type := events B

namespace Event

variable {B : Base}

instance : AddCommGroup (Event B) := inferInstanceAs (AddCommGroup (events B))

/-- Construct an event from a finite-prefix test. -/
def ofTest (f : B.X × Stream → Bool) (n : ℕ)
    (hp : ∀ u, Prefix n (fun v ↦ f (u, v))) : Event B := (⟨f, n, hp⟩ : events B)

/-- Read the Boolean value of an event. -/
def bit (e : Event B) : B.X × Stream → Bool := (show events B from e).val

theorem finite (e : Event B) : ∃ n, ∀ u, Prefix n (fun v ↦ e.bit (u, v)) :=
  (show events B from e).property

@[ext]
theorem ext {e f : Event B} (h : ∀ x, e.bit x = f.bit x) : e = f :=
  Subtype.ext (funext h)

theorem bit_add (e f : Event B) (x) : (e + f).bit x = (e.bit x ^^ f.bit x) := rfl

theorem bit_zero (x : B.X × Stream) : (0 : Event B).bit x = false := rfl

theorem neg_eq (e : Event B) : -e = e := rfl

/-- The indicator of an event. -/
def indicator (e : Event B) : Cylinder B where
  val x := if e.bit x then 1 else 0
  length := e.finite.choose
  finite u := (e.finite.choose_spec u).map fun b ↦ if b then 1 else 0
  mem x := by split <;> simp

instance : PseudoMetricSpace (Event B) :=
  PseudoMetricSpace.induced indicator inferInstance

theorem dist_eq (e f : Event B) :
    dist e f = B.total (fun x ↦ if e.bit x = f.bit x then 0 else 1) := by
  change dist e.indicator f.indicator = _
  rw [Cylinder.dist_eq]
  apply B.total.congr
  intro x
  simp only [indicator]
  cases e.bit x <;> cases f.bit x <;> simp

theorem dist_add (e f g : Event B) : dist (e + f) (e + g) = dist f g := by
  rw [dist_eq, dist_eq]
  apply B.total.congr
  intro x
  rw [bit_add, bit_add]
  cases e.bit x <;> cases f.bit x <;> cases g.bit x <;> rfl

instance : IsUniformAddGroup (Event B) where
  uniformContinuous_sub := by
    refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ⟨ε / 2, half_pos hε, ?_⟩
    rintro ⟨a, b⟩ ⟨c, d⟩ h
    rw [Prod.dist_eq, max_lt_iff] at h
    change dist (a - b) (c - d) < ε
    rw [sub_eq_add_neg, sub_eq_add_neg, neg_eq, neg_eq]
    apply (dist_triangle _ (a + d) _).trans_lt
    rw [dist_add, add_comm a d, add_comm c d, dist_add]
    exact (add_lt_add h.2 h.1).trans_eq (add_halves ε)

end Event

/-- The complete metric Boolean group. -/
abbrev EventGroup (B : Base) := Completion (Event B)

end
end TopologyByExample.InjectiveGroup
