/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMooreCoordinates
import TopologyByExample.Spaces.LeafBundle010

/-!
# Finite rows of Moore's L-space

The coordinates at finite ordinals have only finitely many values.
This gives a countably infinite open set in the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Order

namespace TopologyByExample.CountableDeletion

namespace Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

private theorem length_bound (s t : OmegaOne → ℕ) (l : List OmegaOne) :
    oscList s t l ≤ l.length := by
  induction l with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    cases xs with
    | nil => exact Nat.zero_le _
    | cons y ys =>
      rw [oscList, List.length_cons]
      split <;> omega

/-- At a nonzero finite ordinal, only finitely many nonzero coordinate
values can occur. -/
private theorem open_segment {α : OmegaOne} (ha : ⊥ < α) (hf : (Iic α).Finite) :
    IsOpen {x : MooreZfcLSpace | x.toΩ ≤ α} := by
  let T := (fun n : ℕ ↦ (n + 1) • mooreZ α) '' Iic hf.toFinset.card
  have ho : IsOpen Tᶜ := ((finite_Iic _).image _).isClosed.isOpen_compl
  convert ho.preimage (continuous_coordinate α) using 1
  ext x
  change x.toΩ ≤ α ↔ coordinate α x ∉ T
  constructor
  · intro h
    rintro ⟨n, _, hn⟩
    refine nsmul_ne_zero_of_linearIndependent mooreZ_linearIndependent α
      (Nat.succ_ne_zero n) (hn.trans ?_)
    exact ite_eq_right (not_lt.mpr h)
  intro h
  by_contra! hx
  apply h
  refine ⟨osc OmegaOne.coherentSeq lowerTrace α x.toΩ, ?_, (ite_eq_left hx).symm⟩
  have hc : lowerTrace α x.toΩ ⊆ hf.toFinset := by
    intro ξ hξ
    exact hf.mem_toFinset.mpr (lowerTraceAxioms.lt α _ ha ξ hξ).le
  exact (length_bound _ _ _).trans (by rw [Finset.length_sort]; exact Finset.card_le_card hc)

private noncomputable def step (n : ℕ) : OmegaOne := succ^[n] ⊥

private theorem step_finite (n : ℕ) : (Iic (step n)).Finite := by
  induction n with
  | zero => simp [step]
  | succ n ih =>
    apply (ih.insert (step (n + 1))).subset
    intro x hx
    rcases (show x ≤ step (n + 1) from hx).eq_or_lt with h | h
    · exact Or.inl h
    exact Or.inr (lt_succ_iff.mp (show x < succ (step n) by
      simpa [step, iterate_succ_apply'] using h))

/-- The points indexed by the finite ordinals form a countably infinite
open subspace of Moore's L-space. -/
theorem countable_open : ∃ S : Set MooreZfcLSpace,
    IsOpen S ∧ S.Countable ∧ S.Infinite ∧ ∀ x ∈ S, IsOpen ({x} : Set MooreZfcLSpace) := by
  have h (n : ℕ) : step n < step (n + 1) := by
    simp [step, iterate_succ_apply']
  let S (n : ℕ) := {x : MooreZfcLSpace | x.toΩ ≤ step (n + 1)}
  have ho (n : ℕ) : IsOpen (S n) :=
    open_segment (bot_le.trans_lt (h n)) (step_finite _)
  have hf (n : ℕ) : (S n).Finite := by
    apply ((step_finite (n + 1)).image (fun α ↦ (MooreSpace.mk α : MooreZfcLSpace))).subset
    exact fun x hx ↦ ⟨x.toΩ, hx, rfl⟩
  refine ⟨⋃ n, S n, isOpen_iUnion ho, countable_iUnion fun n ↦ (hf n).countable, ?_, ?_⟩
  · let f (n : ℕ) : MooreZfcLSpace := MooreSpace.mk (step n)
    have hi : Injective f := fun _ _ he ↦
      (strictMono_nat_of_lt_succ h).injective (congrArg MooreSpace.toΩ he)
    exact (infinite_range_of_injective hi).mono (range_subset_iff.mpr fun n ↦
      mem_iUnion.mpr ⟨n, (h n).le⟩)
  intro x hx
  have : T2Space MooreZfcLSpace := BasicSeparation.mooreZfcLSpace_t2
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  have he : S n \ (S n \ {x}) = {x} := by rw [sdiff_sdiff_right_self, inter_singleton_of_mem hn]
  rw [← he]
  exact (ho n).sdiff ((hf n).subset sdiff_subset).isClosed

end Moore

end TopologyByExample.CountableDeletion
