/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Cardinals.Inequalities
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Countable spread on small-weight regular pieces under PFA

A free sequence is discrete. Thus the Dow–Juhász theorem on free sets
bounds the size of each regular Hausdorff piece of weight at most the
continuum in a space of countable spread. The pieces need not be open
or closed. Countable dimension supplies such a cover under T₀ and the
ambient weight bound.

We use the forcing and hull lemmas of CompactHausdorffBatch14PFA, as
in LindelofTightPFA, to work in arbitrary universes.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.SetTheory TopologyByExample.OrdinalCombinatorics
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] [CountableSpread X]

/-- A free sequence indexed by the first uncountable ordinal would give
an uncountable discrete subspace. -/
theorem not_isFreeSeq_of_countableSpread (x : OrdinalCombinatorics.OmegaOne → X) :
    ¬IsFreeSeq x := by
  intro hx
  let U (α : OrdinalCombinatorics.OmegaOne) :=
    (closure (x '' Iio α))ᶜ ∩ (closure (x '' Ici (Order.succ α)))ᶜ
  have hU (α) : IsOpen (U α) :=
    isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  have hsep (α β) : x β ∈ U α ↔ α = β := by
    constructor
    · intro h
      rcases lt_trichotomy α β with hlt | heq | hgt
      · exact (h.2 (subset_closure ⟨β, Order.succ_le_of_lt hlt, rfl⟩)).elim
      · exact heq
      · exact (h.1 (subset_closure ⟨β, hgt, rfl⟩)).elim
    · intro heq
      subst β
      exact ⟨fun h ↦ disjoint_left.mp (hx α) h (subset_closure ⟨α, mem_Ici.mpr (le_refl α), rfl⟩),
        fun h ↦ disjoint_left.mp (hx (Order.succ α))
          (subset_closure ⟨α, Order.lt_succ α, rfl⟩) h⟩
  have : Countable OrdinalCombinatorics.OmegaOne := CountableSpread.countable_index x U hU hsep
  obtain ⟨β, hβ⟩ := exists_bound_of_countable
    (countable_univ : (univ : Set OrdinalCombinatorics.OmegaOne).Countable)
  exact lt_irrefl β (hβ (mem_univ β))

/-- Under PFA, countable spread and weight at most the continuum bound
the cardinality of a regular T₀ space by the continuum. -/
theorem pfa_regular_spread_weight (hPFA : PFA) [RegularSpace X] [T0Space X]
    [hw : WeightAtMostContinuum X] : CardinalityAtMostContinuum X := by
  obtain ⟨B, hB, hBcard⟩ := hw.out
  obtain ⟨Y, hYcard, hB_inter, hA_inter⟩ :=
    exists_omega_closed_hull aleph0_le_continuum hBcard
  have hc : (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) = 𝔠 := by
    rw [← two_power_aleph0, ← power_mul, aleph0_mul_aleph0]
  rw [hc] at hYcard
  have : Small.{0} Y := small_of_lift_mk_le_lift (c := (𝔠 : Cardinal.{0})) (by
    simpa only [lift_uzero, lift_continuum] using hYcard)
  have hY : Y = univ := by
    apply eq_univ_iff_forall.mpr
    intro z
    by_contra hz
    obtain ⟨x, hx⟩ := exists_freeSeq_of_hull_pfa hPFA hB hz hB_inter hA_inter
    exact not_isFreeSeq_of_countableSpread x hx
  change #X ≤ 𝔠
  simpa only [hY, mk_univ] using hYcard

/-- A cover by at most continuum many regular T₀ subspaces suffices.
The weight bound is only needed on the individual pieces. -/
theorem pfa_spread_regular_cover (hPFA : PFA) {ι : Type} (hi : #ι ≤ 𝔠)
    (A : ι → Set X) (hA : (⋃ i, A i) = univ) (ht : ∀ i, T0Space (A i))
    (hr : ∀ i, RegularSpace (A i)) (hw : ∀ i, WeightAtMostContinuum (A i)) :
    CardinalityAtMostContinuum X := by
  have hcard (i : ι) : #(A i) ≤ 𝔠 := by
    have := ht i
    have := hr i
    have := hw i
    have : CountableSpread (A i) := countableSpread_of_embedding IsEmbedding.subtypeVal
    exact pfa_regular_spread_weight hPFA (X := A i)
  have h := mk_iUnion_le_lift A
  simp only [hA, mk_univ, lift_uzero] at h
  have hι : lift.{u} #ι ≤ 𝔠 := lift_le_continuum.mpr hi
  exact h.trans (mul_le_of_le aleph0_le_continuum hι (ciSup_le' hcard))

/-- A clopen base makes each T₀ piece regular Hausdorff. -/
theorem pfa_dimensional_spread_weight (hPFA : PFA) [T0Space X]
    [CountableDimensionalSpace X] [WeightAtMostContinuum X] : CardinalityAtMostContinuum X := by
  obtain ⟨A, hA, hd⟩ := CountableDimensionalSpace.out (X := X)
  refine pfa_spread_regular_cover hPFA (by rw [mk_nat]; exact aleph0_le_continuum)
    A hA (fun _ ↦ inferInstance) ?_ ?_
  · intro n
    have := hd n
    infer_instance
  · intro n
    exact Cardinals.weight_le_continuum_iff.mp ((Cardinals.weight_subtype_le (A n)).trans
      (Cardinals.weight_le_continuum_iff.mpr inferInstance))

end TopologyByExample.CompactHausdorff
