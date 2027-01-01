/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Levels
public import TopologyByExample.Theorems.Transversal.Levels.Tagged
public import TopologyByExample.Theorems.Transversal.Embedding
public import TopologyByExample.Theorems.FrechetSequentialSets
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Two realizations of the same transversal obstruction

The countable orthogonal topology and the compactified Ψ-space induce
the same convergence test on the integers. In each, the levels on one
copy obstruct the full transversal dichotomy and the columns on the
other obstruct α₂. Both spaces are strongly Fréchet and satisfy α₃.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels

open CardinalCharacteristics PsiPartitions Orthogonal PrefixIntervals

variable {I : Type} {T : Set Bits} (e : I ↪ T) {f : I → ℕ → ℕ}

/-- The two tagged copies give simultaneous local failures whenever they
carry the indicated convergence test. -/
theorem obstructions (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : DifferentSelections f) {X : Type*} [TopologicalSpace X] {x : X}
    {u : ℕ → X} (hi : Injective u)
    (hc : ∀ B, Converges x (u '' B) ↔ Avoids (range (paths e f).trace) B) :
    ¬FullAt x ∧ ¬Selects .two x := by
  have test (b : Fin 2) (B : Set ℕ) :
      Converges x ((u ∘ tag b) '' B) ↔
        @Converges ℕ (topology (range (PrefixIntervals.trace e f (lower b)))) 0 B := by
    rw [image_comp, hc, converges_iff]
    exact avoids_tag (fun c ↦ family e f (lower_le c)) b B
  constructor
  · let _ := topology (range (PrefixIntervals.trace e f id))
    exact fun h ↦ not_full e hf hu hd (h.restrict (hi.comp (injective_tag 0)) (test 0))
  let _ := topology (range (PrefixIntervals.trace e f (lower 1)))
  intro h
  have hb : BddAbove (range (lower 1)) := ⟨0, by rintro _ ⟨k, rfl⟩; exact le_rfl⟩
  apply PrefixIntervals.not_two e f (lower_le 1) hu hb
  exact (Psi.space_iff_selects (family e f (lower_le 1)).almostDisjoint
    (converges_iff _)).mpr (h.restrict (hi.comp (injective_tag 1)) (test 1))

/-- The compactification realizes both local failures at infinity. -/
theorem compact_obstructions (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : DifferentSelections f) :
    ¬FullAt (∞ : (paths e f).compactum) ∧ ¬Selects .two (∞ : (paths e f).compactum) := by
  let A := paths e f
  apply obstructions e hf hu hd (Psi.injective (range A.trace))
  intro B
  rw [Psi.converges A.almostDisjoint, preimage_image_eq _ (Psi.injective _)]

/-- Only the origin of the countable space is nonisolated, and this is
where the two obstructions occur. -/
theorem countable_obstructions (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : DifferentSelections f) :
    let _ := topology (range (paths e f).trace)
    ¬FullAt (0 : ℕ) ∧ ¬Selects .two (0 : ℕ) := by
  let _ := topology (range (paths e f).trace)
  apply obstructions e hf hu hd injective_id
  intro B
  rw [image_id]
  exact converges_iff _ _

/-- Compactification gives α₃ at no cost in the labels or heights. -/
theorem compact_profile (f : I → ℕ → ℕ) :
    let X := (paths e f).compactum
    CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X :=
  profile_of_injection _ (continuous_injection e f)

/-- For unbounded heights the first derivative has the cardinality of
the family and the second consists just of infinity. -/
theorem compact_size (hu : IsUnbounded (range f)) :
    let X := (paths e f).compactum
    #X = #I ∧ #(cbDerivedSet (univ : Set X)) = #I ∧
      cbDerivedSetIter 2 (univ : Set X) = {∞} := by
  have : Infinite I := aleph0_le_mk_iff.mp
    (aleph0_lt_boundingNumber.le.trans (hu.boundingNumber_le.trans mk_range_le))
  let A := paths e f
  refine ⟨?_, A.first_cardinality, A.second_derivative⟩
  change #(Option A.Space) = #I
  rw [mk_option, A.cardinality_infinite]
  exact add_eq_left (aleph0_le_mk I) (one_le_aleph0.trans (aleph0_le_mk I))

/-- The countable realization is Hausdorff and strongly Fréchet for all
choices of labels and heights. -/
theorem countable_profile (f : I → ℕ → ℕ) :
    let _ := topology (range (paths e f).trace)
    T2Space ℕ ∧ AlmostDiscreteSpace ℕ ∧ StronglyFrechetUrysohn ℕ ∧ Space .three ℕ := by
  let A := paths e f
  let _ := topology (range A.trace)
  have ht : T1Space ℕ := by
    refine ⟨fun {p} ↦ isOpen_compl_iff.mp ?_⟩
    intro _ B _
    exact (finite_singleton p).subset fun _ h ↦ not_not.mp h.2
  have ha : AlmostDiscreteSpace ℕ := by
    refine ⟨0, fun ho ↦ ?_, fun n hn h ↦ (hn (Eq.symm h)).elim⟩
    have hm : Avoids (range A.trace) (tag 0 '' level 0) :=
      (avoids_tag (fun b ↦ family e f (lower_le b)) 0 _).mpr (avoids_level e f 0)
    exact ((infinite_level 0).image (injective_tag 0).injOn)
      ((ho rfl _ hm).of_sdiff (finite_singleton 0))
  have : FrechetUrysohnSpace ℕ :=
    frechet_of_converging_sets 0 (Avoids (range A.trace)) fun _ ↦ Iff.rfl
  have h₃ : Space .three ℕ :=
    (Psi.space_iff A.almostDisjoint).mp (compact_profile e f).2.2.2.2.2.2
  have := three_four h₃
  exact ⟨inferInstance, ha, StronglyFrechetUrysohn.of_alphaFour, h₃⟩

end TopologyByExample.Alpha.TransversalLevels
