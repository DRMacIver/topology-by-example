/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Shorter
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Descending an odd sphere through a double cover

Minimise the number of intersection components with the sheet
interchange. A remaining seam yields a contradiction by cutting
and capping, so projection is injective on a suitable sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q V W : Set X} {j : X → X} {σ τ : Signs} {i : Axis}
  {u : Dir → Prop} {w : X → Pt}

/-- An orthogonal wall of Euler characteristic two whose projection
meets the test ray an odd number of times. -/
def OddWall (π : X → Pt) (a : Pt) : Prop :=
  ∃ S, Sphere π S ∧ parity π a S ≠ 0

theorem Mirror.step (h : Mirror π j) (hp : Sheet π) (ha : Fresh a)
    (hs : Sphere π S) (ho : parity π a S ≠ 0) (hn : (S ∩ j '' S).Nonempty) :
    ∃ Q, Sphere π Q ∧ parity π a Q ≠ 0 ∧
      (parts (Q ∩ j '' Q)).ncard < (parts (S ∩ j '' S)).ncard := by
  obtain ⟨C, D, E, hk, he⟩ := innermost hp (h.sphere hp hs) hs
    (h.trans hp hs).symm (by rwa [inter_comm])
  obtain ⟨τ, W, hw, hd⟩ := hk.positive
  have hv := h.side hp hw
  obtain ⟨A, B, hc, hb, hb'⟩ := hk.crossing.swap.cut_with hp hv
  rcases hc.alternative hk hp ha he ho with h₁ | h₂
  · exact h.shorten hp ha hc hk he hw hd hv hb
      (fun hh ↦ (h.forced hp ha hc hk he hb hd h₁ hh).elim) h₁
  exact h.shorten hp ha hc.swap hk he hw hd hv.other hb' (fun _ ↦ rfl) h₂

theorem Mirror.disjoin (h : Mirror π j) (hp : Sheet π) (ha : Fresh a) (hw : OddWall π a) :
    ∃ S, Sphere π S ∧ parity π a S ≠ 0 ∧ Disjoint S (j '' S) := by
  classical
  obtain ⟨Q, hq, ho⟩ := hw
  have he : ∃ n : ℕ, ∃ S, Sphere π S ∧ parity π a S ≠ 0 ∧
      (parts (S ∩ j '' S)).ncard = n := ⟨_, _, hq, ho, rfl⟩
  obtain ⟨S, hs, hs', ht⟩ := Nat.find_spec he
  refine ⟨_, hs, hs', disjoint_left.mpr fun x hx hy ↦ ?_⟩
  obtain ⟨T, hn, hv, hh⟩ := h.step hp ha hs hs' ⟨x, hx, hy⟩
  rw [ht] at hh
  exact Nat.find_min he hh ⟨_, hn, hv, rfl⟩

theorem Mirror.descend (h : Mirror π j) (hp : Sheet π) (ha : Fresh a)
    {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {f : X → Y} (hq : Sheet ρ)
    (hf : Over π ρ f) (he : ∀ x y, f x = f y → x = y ∨ x = j y) (hw : OddWall π a) :
    OddWall ρ a := by
  obtain ⟨S, hs, ho, hd⟩ := h.disjoin hp ha hw
  have hi : InjOn f S := by
    intro x hx y hy hxy
    exact (he _ _ hxy).resolve_right (fun h' ↦ disjoint_left.mp hd hx ⟨_, hy, h'.symm⟩)
  exact ⟨_, hf.sphere hp hq hi hs, (hf.parity hi a).trans_ne ho⟩

assert_standard_axioms Mirror.descend

end TopologyByExample.FixedPointIndex.Cubical
