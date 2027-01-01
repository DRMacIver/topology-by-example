/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Three
public import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Tactic.Choose

/-!
# Diagonal selection for moving countable sets

Nonmeagreness in a binary cube of arbitrary weight allows a continuous choice
avoiding the distinguished positions, up to finitely many exceptions. The cube
of all colourings need not even be metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity
namespace Variable

variable {ι : Type*} {d : ℕ → (ℕ → ℕ) → ι} {b : Bool}

private theorem chain_limit (a : ℕ → Node d b) (ha : ∀ n, Refines n (a n) (a (n + 1)))
    (z : ℕ → (ℕ → ℕ)) (hz : ∀ k, z k ∈ (a k).params) (n : ℕ) :
    (fun j ↦ z (j + 1) j) ∈ closure (a n).params := by
  have hsub : Antitone fun k ↦ (a k).params := antitone_nat_of_succ_le fun k ↦ (ha k).1
  apply mem_closure_iff.mpr
  intro U hu hU
  obtain ⟨_, ⟨x, k, rfl⟩, hx, hxu⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open hU hu
  let l := max k n
  refine ⟨z l, hxu (mem_cylinder_iff.mpr fun i hi ↦ ?_), hsub (le_max_right k n) (hz l)⟩
  obtain ⟨t, ht⟩ := (ha i).2
  have hil : i + 1 ≤ l := hi.trans_le (le_max_left k n)
  have hie := mem_cylinder_iff.mp (ht (hsub hil (hz l))) i (Nat.lt_succ_self _)
  have hie' := mem_cylinder_iff.mp (ht (hz _)) i (Nat.lt_succ_self _)
  exact (hie.trans hie'.symm).trans (mem_cylinder_iff.mp hx i hi)

/-- The chosen list never contains the position where it is used, except possibly
at finitely many positions. Only those positions need to be distinguishable by clopens. -/
theorem continuous_choice {Y : Type*} [TopologicalSpace Y] [T1Space Y] {e : ι → Y}
    (he : Distinguishes e) (hd : ∀ n, Continuous (e ∘ d n))
    (hp : ¬IsMeagre (masks d b univ)) :
    ∃ f : Y → (ℕ → ℕ), Continuous f ∧ ∃ F : Set ι, F.Finite ∧
      ∀ i n, d n (f (e i)) = i → i ∈ F := by
  obtain ⟨a, -, -⟩ := node_of_positive hp
  choose next hl hr hi hk using fun n ↦ step he n (hd n)
  let branch (y : Y) : ℕ → Node d b := Nat.rec a (fun n p ↦ next n p y)
  have hc (n : ℕ) : IsLocallyConstant (fun y ↦ branch y n) := by
    induction n with
    | zero => exact IsLocallyConstant.const _
    | succ n ih =>
      apply (IsLocallyConstant.iff_eventually_eq _).mpr
      intro y
      filter_upwards [ih.eventually_eq y, (hl n (branch y n)).eventually_eq y] with w hw hw'
      change next n (branch w n) w = next n (branch y n) y
      rw [show branch w n = branch y n from hw, hw']
  choose z hz using fun p : Node d b ↦ p.nonempty
  let f (y : Y) (j : ℕ) := z (branch y (j + 1)) j
  refine ⟨f, continuous_pi fun j ↦ ?_, a.pins, a.finite, fun i n h ↦ ?_⟩
  · exact ((hc (j + 1)).comp (fun p ↦ z p j)).continuous
  · have ht (k : ℕ) : i ∈ (branch (e i) k).pins → i ∈ a.pins := by
      induction k with
      | zero => exact id
      | succ k ih => exact fun hh ↦ ih (hi k _ i hh)
    apply ht n
    apply hk n _ (f (e i)) i _ h
    exact chain_limit (branch (e i)) (fun k ↦ hr k _ _) (fun k ↦ z (branch (e i) k))
      (fun k ↦ hz _) (n + 1)

/-- A colour restriction has continuous local sections through every colouring. -/
theorem restriction_open (E : Set ι) :
    IsOpenMap (fun c : ι → Bool ↦ fun i : E ↦ c i.val) := by
  classical
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨c, hc, rfl⟩
  let fill (p : E → Bool) (i : ι) := if h : i ∈ E then p ⟨i, h⟩ else c i
  have hf : Continuous fill := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ E
    · simp only [fill, dite_true, hi]
      exact continuous_apply _
    · simp only [fill, dite_false, hi]
      exact continuous_const
  have hfe : fill (fun i : E ↦ c i.val) = c := by
    funext i
    simp [fill]
  refine ⟨fill ⁻¹' U, fun p hp ↦ ⟨fill p, hp, ?_⟩, hu.preimage hf, ?_⟩
  · funext i
    simp [fill, i.property]
  · rwa [mem_preimage, hfe]

end Variable
end TopologyByExample.LiphamComplexity
