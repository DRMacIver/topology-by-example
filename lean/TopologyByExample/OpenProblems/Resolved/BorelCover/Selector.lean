/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelCover.Codes

/-!
# Borel selection from dense open sets with a parameter

At each step choose the first cylinder refining the previous choice,
deciding the next coordinate and lying inside a cylinder certified
by the next code. The chosen indices and hence the resulting point
depend measurably on the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set TopologicalSpace

local notation "B" => (ℕ → ℕ)

private abbrev Index := {p : B → ℕ // Measurable p}

private def good (W : Code) (n : ℕ) (p : Index) (x : B) (k : ℕ) : Prop :=
  box k ⊆ box (p.val x) ∧ n < (stem k).length ∧
    ∃ i, x ∈ W.atBox i ∧ box k ⊆ box i

private theorem measurable_good (W : Code) (n : ℕ) (p : Index) (k : ℕ) :
    MeasurableSet {x | good W n p x k} := by
  have h1 : MeasurableSet {x | box k ⊆ box (p.val x)} :=
    p.property ((to_countable {i | box k ⊆ box i}).measurableSet)
  have h2 : MeasurableSet {x : B | n < (stem k).length} := .const _
  have h3 : MeasurableSet {x | ∃ i, x ∈ W.atBox i ∧ box k ⊆ box i} := by
    rw [ofPred_exists]
    exact MeasurableSet.iUnion fun i ↦ (W.measurable i).inter (.const _)
  exact h1.inter (h2.inter h3)

private theorem next_box (W : Code) (hd : ∀ x, Dense (W.read x)) (n : ℕ) (p : Index) :
    ∃ q : Index, ∀ x, good W n p x (q.val x) := by
  classical
  have ex (x : B) : ∃ k, good W n p x k := by
    obtain ⟨y, hy, hW⟩ := dense_iff_inter_open.mp (hd x) (box (p.val x))
      (box_open _) ⟨_, pt_mem _⟩
    obtain ⟨i, hi, hyi⟩ := Code.mem.mp hW
    obtain ⟨k, _, hs, hl⟩ := box_basis ((box_open _).inter (box_open _)) ⟨hy, hyi⟩ n
    exact ⟨k, hs.trans inter_subset_left, hl, i, hi, hs.trans inter_subset_right⟩
  exact ⟨⟨fun x ↦ Nat.find (ex x), measurable_find ex (measurable_good W n p)⟩,
    fun x ↦ Nat.find_spec (ex x)⟩

/-- Select in the intersection of a sequence of dense open sections. -/
theorem selector (D : ℕ → Code) (hd : ∀ n x, Dense ((D n).read x)) :
    ∃ g : B → B, Measurable g ∧ ∀ x n, g x ∈ (D n).read x := by
  choose step hs using fun n p ↦ next_box (D n) (hd n) n p
  let a : ℕ → Index := Nat.rec ⟨fun _ ↦ 0, measurable_const⟩ step
  let p (x : B) (n : ℕ) := (a (n + 1)).val x
  have hp (x : B) (n : ℕ) : good (D n) n (a n) x (p x n) := hs n (a n) x
  have hsub (x : B) : Antitone (fun n ↦ box (p x n)) :=
    antitone_nat_of_succ_le fun n ↦ (hp x (n + 1)).1
  let g (x : B) (n : ℕ) := pt (p x n) n
  refine ⟨g, Measurable.of_eval (fun n ↦
    (measurable_of_countable fun k ↦ pt k n).comp (a (n + 1)).property), fun x n ↦ ?_⟩
  have hmem : g x ∈ box (p x n) := by
    refine in_box.mpr fun i hi ↦ ?_
    let k := max n i
    have hni : pt (p x k) ∈ box (p x n) := hsub x (le_max_left n i) (pt_mem _)
    have hii : pt (p x k) ∈ box (p x i) := hsub x (le_max_right n i) (pt_mem _)
    exact (in_box.mp hii i (hp x i).2.1).symm.trans (in_box.mp hni i hi)
  obtain ⟨i, hi, h⟩ := (hp x n).2.2
  exact Code.mem.mpr ⟨i, hi, h hmem⟩

end TopologyByExample.OpenProblems.Resolved.BorelCover
