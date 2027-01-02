/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Exceptions
public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Power
public import TopologyByExample.Theorems.Transversal.Groupwise.Product

/-!
# The exponent needed to witness a failure

Below the necessary bounding-number threshold, discard the factors
with cofinite capture on every row before reducing to a power. The
number of remaining coordinates is at least 𝔤 and below 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- A failure below the local bound needs only the coordinates failing
cofinite capture on every row at the prescribed point. -/
theorem power_on_local_exceptions (x : ∀ i, Y i)
    (hb : #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber)
    (h : ∀ i, UnrestrictedFullAt (x i)) (hn : ¬UnrestrictedFullAt x) :
    let J := {i | ¬AllRowsAt (x i)}
    groupwiseDensityNumber ≤ #J ∧ #J < boundingNumber ∧
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (J → ℕ) (@Pi.topologicalSpace J (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  let J := {i | ¬AllRowsAt (x i)}
  have hj : #J < boundingNumber := by
    refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) hb
    exact fun _ hi he ↦ hi (allRowsAt_of_nhds_top he)
  refine ⟨le_of_not_gt fun hg ↦ hn (unrestrictedFullAt_pi_of_groupwise x hb hg h), hj, ?_⟩
  refine Reduction.small_power_of_failure (fun i : J ↦ x i.val) hj (fun i ↦ h i) fun hu ↦ ?_
  exact hn ((unrestrictedFullAt_pi_iff_of_allRowsOn x (fun i ↦ AllRowsAt (x i))
    (fun _ ha ↦ ha)).mpr ⟨hb, hu⟩)

/-- In any mixed product with fewer than 𝔟 non-indiscrete factors,
a failure of unrestricted preservation gives a countable power base
at the exponent given by the exceptional factors. -/
theorem power_on_exceptions (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i))
    (hn : ¬UnrestrictedFullTransversalDichotomy (∀ i, Y i)) :
    let J := {i | ¬∀ y : Y i, AllRowsAt y}
    groupwiseDensityNumber ≤ #J ∧ #J < boundingNumber ∧
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (J → ℕ) (@Pi.topologicalSpace J (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  have : Nonempty (∀ i, Y i) := by
    by_contra he
    exact hn ⟨fun x ↦ (he ⟨x⟩).elim⟩
  let P (i : I) := ∀ y : Y i, AllRowsAt y
  refine ⟨le_of_not_gt fun hg ↦ hn (unrestrictedFull_pi_of_groupwise hb hg h),
    allRows_failures_le.trans_lt hb, ?_⟩
  have hu : ¬UnrestrictedFullTransversalDichotomy (∀ i : {i // ¬P i}, Y i.val) :=
    fun he ↦ hn ((unrestrictedFull_pi_iff_of_allRowsOn (Y := Y) P (fun _ ha ↦ ha)).mpr ⟨hb, he⟩)
  obtain ⟨x, hx⟩ : ∃ x : ∀ i : {i // ¬P i}, Y i.val, ¬UnrestrictedFullAt x :=
    not_forall.mp fun ha ↦ hu ⟨ha⟩
  exact Reduction.small_power_of_failure x (allRows_failures_le.trans_lt hb)
    (fun i ↦ (h i).out _) hx

end TopologyByExample.Alpha
