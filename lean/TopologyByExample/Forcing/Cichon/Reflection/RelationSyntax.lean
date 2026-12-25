/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Charts
public import TopologyByExample.Forcing.Cichon.Reflection.Transfer

/-!
# First-order definitions of the four test relations

Localization is determined at each position by the two entries there.
Membership in a coded clopen depends only on one entry and a finite
prefix. The two corresponding countable charts therefore suffice for
all the relations and their duals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Chart Preparation Preparation.Random Cichon

namespace Chart

/-- A finite list of values witnessing a test. -/
def segment (x : ℕ → ℕ) (m : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.range m).image (fun i => (i, x i))

theorem segment_fits (x : ℕ → ℕ) (m : ℕ) : Fits (segment x m) x := by
  intro p hp
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
  rfl

theorem Fits.get {x y : ℕ → ℕ} {m : ℕ} (h : Fits (segment x m) y) {i : ℕ}
    (hi : i < m) : y i = x i :=
  h (i, x i) (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩)

/-- At one position the slalom admits the value of the first real. -/
def admitted (n : ℕ) (x y : ℕ → ℕ) : Prop :=
  x n ∈ (slalom n (y n)).val

theorem open_admitted : OpenTest admitted := by
  intro n x y h
  refine ⟨_, _, segment_fits x (n + 1), segment_fits y (n + 1), fun u v hu hv => ?_⟩
  unfold admitted
  rw [hu.get (Nat.lt_succ_self n), hv.get (Nat.lt_succ_self n)]
  exact h

/-- At one position the Cantor point avoids the indicated clopen. -/
def avoided (n : ℕ) (x y : ℕ → ℕ) : Prop :=
  bits y ∉ region (piece n (x n)).val

theorem open_avoided : OpenTest avoided := by
  intro n x y h
  let c := (piece n (x n)).val
  refine ⟨_, _, segment_fits x (n + 1), segment_fits y c.1, fun u v hu hv => ?_⟩
  unfold avoided
  rw [hu.get (Nat.lt_succ_self n)]
  change (fun i : Fin c.1 => bits v i) ∉ c.2
  have he : (fun i : Fin c.1 => bits v i) = (fun i : Fin c.1 => bits y i) := by
    funext i
    unfold bits
    rw [hv.get i.isLt]
  rw [he]
  exact h

end Chart

theorem reifies_loc : Reifies.{u} (fun _ => relation 0) (· = Chart.code admitted) :=
  open_admitted.reifies

theorem reifies_avoid : Reifies.{u} (fun _ => relation 1) (· = Chart.code avoided) := by
  refine open_avoided.reifies.of_iff ?_
  intro _ x y
  change (∃ m, ∀ n ≥ m, avoided n x y) ↔ ¬ Visits x (bits y)
  simp only [Visits, not_forall, not_exists, not_and, avoided]

theorem reifies_visits :
    Reifies.{u} (fun _ x y => Visits x (bits y)) (· = Chart.code avoided) :=
  reifies_avoid.neg.of_iff fun _ _ _ => not_not

theorem reifies_subNull : Reifies.{u} SubNullIn (· = Chart.code avoided) :=
  reifies_visits.inclusion

/-- A chart is required for precisely the tests indexed by zero and one. -/
def chartFor (i : Fin 4) : ZFSet.{u} → Prop :=
  match i with
  | 0 => (· = Chart.code admitted)
  | 1 => (· = Chart.code avoided)
  | 2 => fun _ => True
  | 3 => fun _ => True

theorem reifies_rel (i : Fin 4) : Reifies.{u} (fun _ => relation i) (chartFor i) := by
  match i with
  | 0 => exact reifies_loc
  | 1 => exact reifies_avoid
  | 2 => exact reifies_dom
  | 3 => exact reifies_different

end TopologyByExample.Forcing.Reflection
