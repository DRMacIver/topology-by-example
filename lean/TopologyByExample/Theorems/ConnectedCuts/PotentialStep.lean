/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.AdjoinPotential
public import TopologyByExample.Theorems.ConnectedCuts.FreeParameters
import Mathlib.Tactic.Ring

/-!
# One step in the lifting construction

Prescribing a cut leaves one free bit at each pair of endpoints.
A separation requirement at two different labels gives a nonempty
open condition on the free bits. All other requirements are dense by
the simultaneous avoidance lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

/-- The fixed contribution to a prospective potential at an endpoint. -/
def offset (h : Bits) (x : Point) : Scalar := if x.2 then h x.1 else 0

/-- Realize a given cut using an arbitrary value at each first endpoint. -/
def realize (h t : Bits) (x : Point) : Scalar := t x.1 + offset h x

theorem cut_realize (h t : Bits) : cut (realize h t) = h := by
  funext i
  simp [cut_apply, realize, offset, ← add_assoc, ZModModule.add_self]

theorem cut_affine (h t : Bits) (a b : Potential) :
    cut (a + realize h t * b) =
      (cut a + h * fun i ↦ b (i, true)) + t * cut b := by
  funext i
  simp [cut_apply, realize, offset]
  ring

/-- Separate two endpoints provided their labels are different. -/
def separates (h : Bits) (x y : Point) : Set Bits :=
  {t | x.1 ≠ y.1 → realize h t x ≠ realize h t y}

theorem separates_open (h : Bits) (x y : Point) : IsOpen (separates h x y) := by
  by_cases he : x.1 = y.1
  · have hu : separates h x y = univ := eq_univ_of_forall fun _ hn ↦ (hn he).elim
    rw [hu]
    exact isOpen_univ
  have hc (z : Point) : Continuous (fun t : Bits ↦ realize h t z) := by
    have ha : Continuous (fun c : Scalar ↦ c + offset h z) := continuous_of_discreteTopology
    exact ha.comp (continuous_apply z.1)
  simp only [separates, he, ne_eq, not_false_eq_true, true_implies]
  exact isOpen_ne_fun (hc x) (hc y)

theorem separates_nonempty (h : Bits) (x y : Point) : (separates h x y).Nonempty := by
  classical
  refine ⟨fun i ↦ if i = x.1 then offset h x else 1 + offset h y, fun hn ↦ ?_⟩
  simp [realize, hn.symm, add_assoc, ZModModule.add_self]

variable {B : Set Potential}

theorem dense_free (hB : Good B) (hc : B.Countable) (h : Bits) :
    Dense {t | FreeOver B (realize h t)} := by
  have := hc.to_subtype
  let J := B × {b : B // cut b.val ≠ 0}
  let a (i : J) := cut i.1.val + h * fun j ↦ i.2.val.val (j, true)
  let v (i : J) := cut i.2.val.val
  have hv (i : J) : (support (v i)).Infinite :=
    hB.infinite_support i.2.val.property i.2.property
  refine (simultaneous a v hv).mono ?_
  intro t ht p hp q hq he
  rw [cut_affine]
  exact ht (⟨p, hp⟩, ⟨⟨q, hq⟩, he⟩)

/-- Adjoin a missing cut and separate two differently labelled points. -/
theorem exists_free (hB : Good B) (hc : B.Countable) (h : Bits) (x y : Point) :
    ∃ f, FreeOver B f ∧ cut f = h ∧ (x.1 ≠ y.1 → f x ≠ f y) := by
  obtain ⟨t, hs, ht⟩ := (dense_free hB hc h).inter_open_nonempty (separates h x y)
    (separates_open h x y) (separates_nonempty h x y)
  exact ⟨realize h t, ht, cut_realize h t, hs⟩

end Lift

end TopologyByExample.ConnectedCuts.Boolean
