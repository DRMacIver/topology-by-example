/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Algebra.Group.Defs
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne

/-!
# Coherent selection and pointwise group operations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace LexicographicIntegerOmegaOne

/-- The order topology supports coordinatewise addition. -/
theorem admitsGroup : AdmitsTopologicalGroupStructure LexicographicIntegerOmegaOne := by
  let : Group LexicographicIntegerOmegaOne :=
    inferInstanceAs (Group (Multiplicative (OmegaOne → ℤ)))
  refine ⟨⟨inferInstance, ?_⟩⟩
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis (x.1 * x.2)).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x.1 a).prod (isOpen_cylinder x.2 a) |>.mem_nhds
      (x := x) ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩] with y hy i hi
    change y.1 i + y.2 i = x.1 i + x.2 i
    rw [hy.1 i hi, hy.2 i hi]
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis x⁻¹).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x a).mem_nhds (x := x) (fun _ _ ↦ rfl)] with y hy i hi
    exact congrArg Neg.neg (hy i hi)

end LexicographicIntegerOmegaOne

namespace ClosedExtension

/-- Extending a nontrivial indiscrete space does not create a closed point. -/
theorem noClosedPoint {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] [Nontrivial X] :
    ¬ HasClosedPoint (ClosedExtension X) := by
  rintro ⟨x, hx⟩
  cases x with
  | point =>
    obtain ⟨y⟩ := (inferInstance : Nonempty X)
    exact point_mem_of_isOpen hx.isOpen_compl ⟨some y, some_ne_point _⟩ rfl
  | coe x =>
    have h := hx.preimage continuous_some
    rcases (IndiscreteTopology.isClosed_iff _).1 h with h | h
    · exact (show (some ⁻¹' ({some x} : Set (ClosedExtension X))).Nonempty from ⟨x, rfl⟩).ne_empty h
    · obtain ⟨y, hy⟩ := exists_ne x
      exact hy (some_injective ((Set.eq_univ_iff_forall.mp h) y))

/-- Neither of the original points nor the new point is closed. -/
theorem pair_noClosedPoint : ¬ HasClosedPoint (ClosedExtension (WithTopology Bool ⊤)) :=
  noClosedPoint

end ClosedExtension

namespace Fortissimo

open CoverGames OmegaOne

private def extras (a b : OmegaOne) (n : ℕ) :=
  {i | i < a ∧ coherentSeq a i ≤ n} ∪
    {i | i < a ∧ i < b ∧ coherentSeq a i ≠ coherentSeq b i}

private theorem finite_extras (a b : OmegaOne) (n : ℕ) : (extras a b n).Finite := by
  apply (finite_coherentSeq_le a n).union
  rcases lt_trichotomy a b with h | rfl | h
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ ⟨hi.1, Ne.symm hi.2.2⟩
  · simp
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ hi.2

/-- Remembering just the last cover suffices to stabilize the coherent ranks
of points missed so far. -/
theorem twoMarkov : Wins .point .fin .two (Fortissimo OmegaOne) := by
  classical
  have hsel (u : Set (Set (Fortissimo OmegaOne))) (x : Fortissimo OmegaOne) :
      ∃ s, Legal .point u → s ∈ u ∧ x ∈ s := by
    by_cases h : Legal .point u
    · obtain ⟨s, hs, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨s, fun _ ↦ ⟨hs, hx rfl⟩⟩
    · exact ⟨∅, fun hu ↦ (h hu).elim⟩
  choose f hf using hsel
  have hb (u : Set (Set (Fortissimo OmegaOne))) :
      ∃ a : OmegaOne, Legal .point u → ∀ i, some i ∉ f u point → i < a := by
    by_cases h : Legal .point u
    · obtain ⟨hs, hp⟩ := hf u point h
      obtain ⟨a, ha⟩ := bddAbove_of_countable (isOpen_iff.mp (h.2.1 _ hs) hp)
      obtain ⟨b, hab⟩ := exists_gt a
      exact ⟨b, fun _ _ hx ↦ (ha hx).trans_lt hab⟩
    · exact ⟨⊥, fun hu ↦ (h hu).elim⟩
  choose a ha using hb
  let F := fun (U : ℕ → Set (Set (Fortissimo OmegaOne))) (n : ℕ) ↦
    insert (f (U n) point) ((fun i ↦ f (U n) (some i)) ''
      extras (a (U n)) (a (U (n - 1))) n)
  refine ⟨F, ?_, fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · intro U V n h
    have e := h (n - 1) (by change n - 1 = n ∨ n - 1 + 1 = n; omega)
    unfold F
    rw [h n (Or.inl rfl), e]
  · refine ⟨?_, ((finite_extras _ _ _).image _).insert _⟩
    rintro s (rfl | ⟨i, _, rfl⟩)
    · exact (hf _ _ (hU n)).1
    · exact (hf _ _ (hU n)).1
  · rintro s ⟨x, rfl⟩
    by_contra! h
    have miss (n : ℕ) : x ∉ f (U n) point :=
      fun hx ↦ h _ (mem_iUnion.mpr ⟨n, Or.inl rfl⟩) (singleton_subset_iff.mpr hx)
    cases x with
    | point => exact miss 0 (hf _ _ (hU 0)).2
    | coe i =>
      have hi n := ha _ (hU n) i (miss n)
      have out (n : ℕ) : i ∉ extras (a (U n)) (a (U (n - 1))) n :=
        fun he ↦ h _ (mem_iUnion.mpr ⟨n, Or.inr ⟨i, he, rfl⟩⟩)
          (singleton_subset_iff.mpr (hf _ (some i) (hU n)).2)
      have eq (n : ℕ) : coherentSeq (a (U n)) i = coherentSeq (a (U 0)) i := by
        induction n with
        | zero => rfl
        | succ n ih =>
          exact Eq.trans (not_ne_iff.mp fun hn ↦ out (n + 1) (Or.inr ⟨hi _, hi n, hn⟩)) ih
      exact out _ (Or.inl ⟨hi _, (eq _).le⟩)

end Fortissimo

end TopologyByExample
