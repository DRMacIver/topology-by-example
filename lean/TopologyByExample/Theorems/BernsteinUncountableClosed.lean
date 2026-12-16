/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Analysis.Real.Cardinality

/-!
# A Bernstein set for the uncountable closed subsets of the real line

There are exactly continuum many uncountable closed subsets of `ℝ`, each of cardinality continuum,
so the recursion of `TopologyByExample.BernsteinRecursion` gives a set `bern` such that `bern`
and its complement meet every uncountable closed subset of `ℝ`. Here we record that the complement
meets every such set and that `bern` is uncountable.

The declarations are in the namespace `TopologyByExample.BernsteinUncountableClosed`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.BernsteinUncountableClosed

/-- Uncountable closed subsets of the real line. -/
abbrev UClosed := {C : Set ℝ // IsClosed C ∧ ¬ C.Countable}

/-- Every uncountable closed subset of `ℝ` has cardinality continuum. -/
theorem cardinal_member (C : UClosed) : #C.val = continuum := by
  apply le_antisymm
  · exact (mk_set_le C.val).trans mk_real.le
  · obtain ⟨f, hfC, -, hf⟩ := C.property.1.exists_nat_bool_injection_of_not_countable C.property.2
    have h1 : #(ℕ → Bool) ≤ #C.val :=
      mk_le_of_injective (f := fun x ↦ (⟨f x, hfC ⟨x, rfl⟩⟩ : C.val))
        fun x y h ↦ hf (congrArg Subtype.val h)
    have h2 : #(ℕ → Bool) = continuum := by
      rw [← two_power_aleph0, ← mk_bool, ← mk_nat, ← power_def]
    rw [← h2]
    exact h1

/-- There are at most continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family_le : #UClosed ≤ continuum := by
  obtain ⟨Bs, hBc, _, hB⟩ := exists_countable_basis ℝ
  let : Countable Bs := hBc.to_subtype
  let code : UClosed → Set Bs := fun C ↦ {b | (b : Set ℝ) ⊆ C.valᶜ}
  have hi : Function.Injective code := by
    intro C D he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff C.property.1.isOpen_compl D.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #UClosed ≤ #(Set Bs) := mk_le_of_injective hi
    _ = 2 ^ #Bs := mk_set
    _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- Unit intervals as uncountable closed sets. -/
def unitIcc (r : ℝ) : UClosed :=
  ⟨Icc r (r + 1), isClosed_Icc, fun h ↦ by
    have := h.le_aleph0
    rw [mk_Icc_real (by linarith)] at this
    exact (not_le.2 aleph0_lt_continuum) this⟩

/-- There are exactly continuum many uncountable closed subsets of `ℝ`. -/
theorem cardinal_family : #UClosed = continuum := by
  apply le_antisymm cardinal_family_le
  have hi : Function.Injective unitIcc := by
    intro r s h
    have h' : Icc r (r + 1) = Icc s (s + 1) := congrArg Subtype.val h
    have hr : r ∈ Icc s (s + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    have hs : s ∈ Icc r (r + 1) := h' ▸ ⟨le_rfl, by linarith⟩
    exact le_antisymm hs.1 hr.1
  simpa only [mk_real] using mk_le_of_injective hi

/-- An enumeration of the uncountable closed sets by the continuum. -/
def enumeration : BernsteinRecursion.Index ≃ UClosed :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans cardinal_family.symm)).some

/-- The recursively chosen pairs of points. -/
def pairs : BernsteinRecursion.Index → ℝ × ℝ :=
  BernsteinRecursion.pairs (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _)

/-- The Bernstein set: the first points of the chosen pairs. -/
def bern : Set ℝ := range fun a ↦ (pairs a).1

/-- Every uncountable closed set meets the complement of the Bernstein set. -/
theorem meets_compl {C : Set ℝ} (hC : IsClosed C) (hunc : ¬ C.Countable) :
    (C ∩ bernᶜ).Nonempty := by
  obtain ⟨a, ha⟩ := enumeration.surjective ⟨C, hC, hunc⟩
  have hspec := BernsteinRecursion.pairs_spec (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _) a
  refine ⟨(pairs a).2, ?_, ?_⟩
  · have := hspec.2.1
    rw [ha] at this
    exact this
  · intro hx
    exact (BernsteinRecursion.disjoint_ranges (fun a ↦ (enumeration a).val)
      (fun _ ↦ cardinal_member _)).le_bot ⟨hx, mem_range_self a⟩

/-- The Bernstein set is uncountable. -/
theorem not_countable_bern : ¬ bern.Countable := by
  intro h
  have hinj := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  have h1 : #BernsteinRecursion.Index ≤ #bern :=
    mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
      fun a b hab ↦ hinj (congrArg Subtype.val hab)
  rw [BernsteinRecursion.cardinal_index] at h1
  exact (not_le.2 aleph0_lt_continuum) (h1.trans h.le_aleph0)

end TopologyByExample.BernsteinUncountableClosed
