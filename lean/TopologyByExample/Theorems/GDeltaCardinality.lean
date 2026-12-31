/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaHeight
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.VectorQuotient
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Counting the strata of the Gδ modification

The height bound for finite-dimensional spaces and the countable spread
bound for spaces with Gδ points together bound the number of distinguishable
points. Representatives of their classes give a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

universe u

namespace TopologyByExample.DeltaHeight

open TopologicalSpace

variable {X : Type u} [TopologicalSpace X]

variable [CountableSpread X] [FiniteDimensionalSpace X]

/-- Count the points by their first stratum with relative Gδ singletons. -/
theorem cardinal [T1Space X] (h : ∀ E : Set X, AlmostHereditarilyLindelof E) :
    #X ≤ 𝔠 := by
  classical
  let A : ℕ → Set X := Nat.rec univ (fun _ S ↦
    {x ∈ S | ∀ G : Set X, IsGδ G → x ∈ G → ∃ y ∈ S, y ∈ G ∧ y ≠ x})
  have step (n : ℕ) : #(A n \ A (n + 1) : Set X) ≤ 𝔠 := by
    let D := A n \ A (n + 1)
    have : CountableSpread D := countableSpread_of_embedding IsEmbedding.subtypeVal
    refine PiBounds.spread (X := D) fun x ↦ ?_
    have hx : ¬∀ G : Set X, IsGδ G → x.val ∈ G → ∃ y ∈ A n, y ∈ G ∧ y ≠ x.val :=
      fun ht ↦ x.property.2 ⟨x.property.1, ht⟩
    push Not at hx
    obtain ⟨G, hg, hxg, hs⟩ := hx
    have he : (Subtype.val : D → X) ⁻¹' G = {x} :=
      Subset.antisymm (fun y hy ↦ Subtype.ext (hs _ y.property.1 hy))
        (singleton_subset_iff.mpr hxg)
    rw [← he]
    exact hg.preimage continuous_subtypeVal
  have count (n : ℕ) : #↥(A n) ≤ 𝔠 → #X ≤ 𝔠 := by
    induction n with
    | zero =>
      change #(univ : Set X) ≤ 𝔠 → _
      rw [mk_univ]
      exact id
    | succ n ih =>
      intro hn
      have hh : A n ⊆ (A n \ A (n + 1)) ∪ A (n + 1) := by
        intro x hx
        by_cases hm : x ∈ A (n + 1)
        · exact Or.inr hm
        exact Or.inl ⟨hx, hm⟩
      exact ih ((mk_le_mk_of_subset hh).trans ((mk_union_le _ _).trans
        (add_le_of_le aleph0_le_continuum (step n) hn)))
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  apply count (d + 1)
  rw [exhaustion h (A := A) (fun _ _ hx ↦ hx.2) hd]
  simp

omit [CountableSpread X] in
/-- Hereditary Lindelöfness suffices in ZFC. -/
theorem cardinal_lindelof [T1Space X] [HereditarilyLindelofSpace X] : #X ≤ 𝔠 := by
  have : CountableSpread X := countableSpread_of_hereditarilyLindelof
  exact cardinal fun _ ↦ AlmostHereditarilyLindelof.of_hereditarilyLindelof

/-- Under PFA, finite dimension and countable spread bound the cardinality
of a T₁ space. -/
theorem cardinal_pfa [T1Space X] (hp : SetTheory.PFA) : #X ≤ 𝔠 := by
  apply cardinal
  intro E
  have : CountableSpread E := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact NoS.pfa_almostHereditarilyLindelof hp

/-- The density bound under PFA only requires R₀. -/
theorem density_pfa [R0Space X] (hp : SetTheory.PFA) : Cardinals.density X ≤ 𝔠 := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : CountableSpread (SeparationQuotient X) :=
    countableSpread_of_embedding KolmogorovQuotient.isEmbedding_mkSection
  have : FiniteDimensionalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.finiteDimensional_iff.mpr inferInstance
  have hd : Dense (range (KolmogorovQuotient.mkSection (X := X))) := by
    intro x
    refine mem_closure_iff.mpr fun U ho hx ↦ ?_
    have hi := SeparationQuotient.mk_eq_mk.mp
      (KolmogorovQuotient.mk_mkSection (SeparationQuotient.mk x))
    exact ⟨_, (hi.mem_open_iff ho).mpr hx, mem_range_self _⟩
  exact (Cardinals.density_le_of_dense hd).trans
    (max_le aleph0_le_continuum (mk_range_le.trans (cardinal_pfa hp)))

end TopologyByExample.DeltaHeight
