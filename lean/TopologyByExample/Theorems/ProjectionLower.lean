/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBook
public import TopologyByExample.Theorems.ProjectionBottomBlockGroup
public import TopologyByExample.Theorems.ProjectionBottomSphere
public import TopologyByExample.Theorems.ProjectionBottomStar
public import TopologyByExample.Theorems.ProjectionComb
public import TopologyByExample.Theorems.ProjectionCone
public import TopologyByExample.Theorems.ProjectionCorrection
public import TopologyByExample.Theorems.ProjectionCubes
public import TopologyByExample.Theorems.ProjectionFanCompact
public import TopologyByExample.Theorems.ProjectionFanCylinder
public import TopologyByExample.Theorems.ProjectionFanUniform
public import TopologyByExample.Theorems.ProjectionFilter
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionHomology
public import TopologyByExample.Theorems.ProjectionLong
public import TopologyByExample.Theorems.ProjectionLoop
public import TopologyByExample.Theorems.ProjectionMeagre
public import TopologyByExample.Theorems.ProjectionMeagreProfiles
public import TopologyByExample.Theorems.ProjectionMetricStar
public import TopologyByExample.Theorems.ProjectionMissing
public import TopologyByExample.Theorems.ProjectionOrderFinite
public import TopologyByExample.Theorems.ProjectionOrderInfinite
public import TopologyByExample.Theorems.ProjectionPolyhedra
public import TopologyByExample.Theorems.ProjectionStarInputs
public import TopologyByExample.Theorems.ProjectionUpper
public import TopologyByExample.Theorems.ProjectionWarsaw

/-!
# Lower bounds from a list of example spaces

This is a reduction to explicit topological hypotheses. It accounts for
coincidences between different unions, the signs of all 32 coordinates,
and the requirements on the summands before the final component is added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Finset

namespace TopologyByExample.IndependentProjection.Generators

attribute [local irreducible] codes pairs

open Classical in
/-- The requested answers, in their original signs. -/
@[expose] noncomputable def answers (p : Pattern) (i : Fin 32) : Bool :=
  decide (if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i)

private theorem answers_injective : Function.Injective answers := by
  intro _ _ e
  funext i
  have hi := Bool.eq_iff_iff.mp (congrFun e i)
  by_cases h : i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32))
  · simpa only [answers, ite_eq_left h, decide_eq_true_eq, eq_iff_iff] using hi
  · simpa only [answers, ite_eq_right h, decide_eq_true_eq, not_iff_not, eq_iff_iff] using hi

private theorem occurs_answers {p : Pattern} (h : Inputs p)
    (hf : ¬ p 10 ∧ ¬ p 17 ∧ ¬ p 23) : Occurs (answers p) := by
  obtain ⟨X, tx, hx⟩ := h.realise hf.1 hf.2.1 hf.2.2
  refine ⟨X, tx, fun i ↦ ?_⟩
  simpa only [answers, decide_eq_true_eq] using (hx i).symm

private theorem final_choice {k : ℕ} (hk : k = 13 ∨ k = 28) : Inputs (changes [k]) := by
  obtain ⟨X, tx, fx, ex, hx⟩ := Inputs.empty
  refine ⟨X, tx, fx, fun _ ↦ ex not_false, fun i hi ↦ ?_⟩
  have hn : i.val + 1 ≠ k := by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
    omega
  simpa only [changes, List.mem_singleton, hn] using hx i hi

private theorem singleton_change (i : Fin 32) :
    changes [i.val + 1] = fun j ↦ j = i := by
  funext j
  simp [changes, Fin.ext_iff]

/-- Seven changes have explicit witnesses. The other two in
this list are choices deferred to the final step. -/
@[expose] def supplied : List (List ℕ) :=
  [[9], [14], [22], [25], [13], [28], [4], [2, 31], [6, 7, 26]]

/-- These nine terms need no further input. -/
theorem supplied_inputs : ∀ t ∈ supplied, Inputs (changes t) := by
  have h (i : Fin 32) (hi : Inputs (fun j ↦ j = i)) : Inputs (changes [i.val + 1]) := by
    rwa [singleton_change]
  simp only [supplied, List.forall_mem_cons]
  exact ⟨h 8 inputs_nonabelian, h 13 inputs_h, h 21 inputs_first, h 24 inputs_torsion,
    final_choice (.inl rfl), final_choice (.inr rfl), inputs_comb, inputs_hilbertCube,
    inputs_long, List.forall_mem_nil _⟩

/-- The one-based labels changed by the selected term. -/
@[expose] def term (j : Fin 9) : List ℕ := supplied.get j

/-- A union of the nine changes with unconditional proofs. -/
@[expose] def request (s : Finset (Fin 9)) : Pattern :=
  fun i ↦ ∃ j ∈ s, changes (term j) i

/-- Even the fifteen coordinates outside the independent projection are
specified in these 512 examples. -/
theorem occurs_request (s : Finset (Fin 9)) : Occurs (answers (request s)) := by
  apply occurs_answers
  · induction s using Finset.induction_on with
    | empty =>
      unfold request
      simpa using Inputs.empty
    | @insert k s _ ih =>
      have h : Inputs (changes (term k)) := supplied_inputs _ (List.get_mem supplied k)
      unfold request at ih ⊢
      simpa only [mem_insert, or_and_right, exists_or, exists_eq_left] using h.union ih
  · have avoid : ∀ j : Fin 9, 11 ∉ term j ∧ 18 ∉ term j ∧ 24 ∉ term j := by decide +kernel
    exact ⟨fun ⟨j, _, h⟩ ↦ (avoid j).1 h, fun ⟨j, _, h⟩ ↦ (avoid j).2.1 h,
      fun ⟨j, _, h⟩ ↦ (avoid j).2.2 h⟩

/-- Each of the nine choices can be recovered from a different answer. -/
theorem request_injective : Function.Injective (answers ∘ request) := by
  have readout : ∀ j : Fin 9, ∃ i : Fin 32, ∀ k : Fin 9, i.val + 1 ∈ term k ↔
      k = j := by decide +kernel
  intro s t e
  ext j
  obtain ⟨i, hi⟩ := readout j
  simpa only [request, changes, hi, exists_eq_right, eq_iff_iff] using
    congrFun (answers_injective e) i

/-- Number of distinct complete profiles from the proved changes alone. -/
theorem card_requests : (univ.image (answers ∘ request)).card = 512 := by
  rw [card_image_of_injective _ request_injective, card_univ, Fintype.card_finset,
    Fintype.card_fin]
  decide

/-- Further terms whose changes may overlap the nine independent choices. -/
@[expose] def additional : List (List ℕ) :=
  [[13, 30], [25, 30], [12], [12, 16, 17, 26], [2], [4, 20], [19],
   [5], [5, 7], [5, 15], [5, 27], [5, 7, 10], [5, 31], [5, 6, 7, 10, 31],
   [1, 2, 5, 6, 10, 16, 27], [5, 14, 17], [5, 17, 23], [4, 5, 14, 21], [4, 5, 21, 23],
   [5, 12, 14, 17], [5, 12, 17, 23], [5, 14, 15, 17], [5, 15, 17, 23], [32],
   [16, 26], [15, 16, 17, 26],
   [8], [8, 19, 21],
   [1, 10, 27], [1, 10, 16, 23, 27],
   [3, 9], [3, 22],
   [23], [15, 17, 23],
   [23, 27], [23, 29], [8, 29],
   [3, 4, 20, 21], [4, 8, 21, 27]]

/-- The corresponding witnesses are available without additional hypotheses. -/
theorem additional_inputs : ∀ t ∈ additional, Inputs (changes t) := by
  simp only [additional, List.forall_mem_cons]
  exact ⟨inputs_free_homology, inputs_torsion_homology, inputs_countableStar, inputs_realStar,
    inputs_cubes, inputs_warsaw, inputs_meagre, inputs_order_point, inputs_order_indiscrete,
    inputs_order_large, inputs_order_diamond, inputs_order_reverse_nat, inputs_order_ordinal,
    inputs_order_reverse_ordinal, inputs_order_antichain,
    inputs_bottomBlock, inputs_bottomBlockSphere, inputs_bottomOrdinal, inputs_bottomOrdinalSphere,
    inputs_bottomStar, inputs_bottomStarSphere, inputs_bottomLines, inputs_bottomLinesSphere,
    inputs_metricStar,
    inputs_realMetric, inputs_largeMetric,
    inputs_weak_spine, inputs_weak_tree,
    inputs_countableMissing, inputs_realMissing,
    inputs_book_nonabelian, inputs_book_first,
    inputs_compactStar, inputs_largeCompactStar,
    inputs_compactProduct, inputs_cocountableFilter, inputs_ultrafilter,
    inputs_loop_ends, inputs_ordinal_cone,
    List.forall_mem_nil _⟩

/-- The remaining requests for individual example spaces. -/
@[expose] def remaining (ts : List (List ℕ)) : List (List ℕ) :=
  (ts ++ side).filter fun t ↦ t ∉ supplied ++ additional

/-- Count the outstanding requirements in each version. -/
theorem remaining_length :
    (remaining basic).length = 1 ∧ (remaining extended).length = 3 := by decide +kernel

set_option maxRecDepth 4096 in
open Classical in
/-- All requests realised after the final adjustments are counted without multiplicity. -/
theorem lower {ts : List (List ℕ)} (ht : ∀ t ∈ ts, ∀ i ∈ t, i ∈ mainAxes)
    (hw : ∀ t ∈ remaining ts, Inputs (changes t)) :
    (pairs ts).card ≤ #{p : Fin 32 → Bool | Occurs p} := by
  have all (t) (h : t ∈ ts ++ side) : Inputs (changes t) := by
    by_cases hs : t ∈ supplied ++ additional
    · exact (List.mem_append.mp hs).elim (supplied_inputs t) (additional_inputs t)
    exact hw t (List.mem_filter.mpr ⟨h, decide_eq_true hs⟩)
  refine card_le_card_of_injOn (answers ∘ deviations) ?_
    (fun _ hx _ hy e ↦ deviations_injOn (ts := ts) hx hy (answers_injective e))
  intro z hz
  have h := generate_pairs (P := Inputs) Inputs.empty Inputs.union ht
    (fun t h ↦ all t (List.mem_append_left _ h)) (fun t h ↦ all t (List.mem_append_right _ h))
    (z := z) hz
  exact mem_filter.mpr ⟨mem_univ _, occurs_answers h (fixed z)⟩

/-- Main-block terms with complete proofs in ZFC. -/
@[expose] def proved : List (List ℕ) :=
  basic.filter fun t ↦ t ∈ supplied ++ additional

set_option maxRecDepth 8192 in
set_option shiftLeft.threshold 16777216 in
private theorem card_proved : (codes mainAxes proved).card = 1068176 := by
  rw [codes, show 2 ^ mainAxes.length = 32 * 2 ^ 19 by decide, ← Table.count_eq (by decide)]
  decide +kernel

set_option maxRecDepth 8192 in
open Classical in
/-- The number of full assignments witnessed without any additional assumptions. -/
theorem lower_proved : 29908928 ≤ #{p : Fin 32 → Bool | Occurs p} := by
  have h : (pairs proved).card = 29908928 := by
    rw [pairs, card_product, card_proved, card_side]
  rw [← h]
  apply lower (by decide +kernel)
  rw [show remaining proved = [] by decide +kernel]
  exact List.forall_mem_nil _

set_option maxRecDepth 8192 in
set_option shiftLeft.threshold 16777216 in
private theorem card_nonCH : (codes mainAxes ([26] :: proved)).card = 1330744 := by
  rw [codes, show 2 ^ mainAxes.length = 32 * 2 ^ 19 by decide, ← Table.count_eq (by decide)]
  decide +kernel

set_option maxRecDepth 8192 in
open Classical in
/-- Under failure of CH, a star with fewer than continuum many arms supplies
the extra change in weak Lindelöfness. -/
theorem lower_nonCH (h : Cardinal.aleph.{0} 1 < Cardinal.continuum) :
    37260832 ≤ #{p : Fin 32 → Bool | Occurs p} := by
  have hc : (pairs ([26] :: proved)).card = 37260832 := by
    rw [pairs, card_product, card_nonCH, card_side]
  rw [← hc]
  apply lower (by decide +kernel)
  rw [show remaining ([26] :: proved) = [[26]] by decide +kernel]
  simp only [List.forall_mem_cons]
  exact ⟨inputs_smallMetric h, List.forall_mem_nil _⟩

open Classical in
/-- Numerical lower bound conditional on one input. -/
theorem lower_basic (hw : ∀ t ∈ remaining basic, Inputs (changes t)) :
    33857152 ≤ #{p : Fin 32 → Bool | Occurs p} :=
  card_pairs.2 ▸ lower (ts := basic) (by decide +kernel) hw

open Classical in
/-- Numerical lower bound conditional on 3 inputs. -/
theorem lower_extended (hw : ∀ t ∈ remaining extended, Inputs (changes t)) :
    45227056 ≤ #{p : Fin 32 → Bool | Occurs p} :=
  card_pairs.1 ▸ lower (ts := extended) (by decide +kernel) hw

open Classical in
/-- With those inputs, more than one percent of the cube is realised. -/
theorem over_one_percent (hw : ∀ t ∈ remaining extended, Inputs (changes t)) :
    2 ^ 32 < 100 * #{p : Fin 32 → Bool | Occurs p} := by
  exact lt_of_lt_of_le (by decide : 2 ^ 32 < 100 * 45227056)
    (Nat.mul_le_mul_left _ (lower_extended hw))

end TopologyByExample.IndependentProjection.Generators
