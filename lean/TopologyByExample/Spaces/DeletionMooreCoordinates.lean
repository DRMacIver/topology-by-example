/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces

/-!
# Coordinate images of uncountable subsets of Moore's L-space

Only countably many coordinates of an uncountable subset can have
nondense projection. The uniform Kronecker theorem gives a common
finite bound on an unbounded set of putative exceptions. The
oscillation theorem then produces a forbidden string of rotations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion.Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- The circle coordinate at the ordinal α. -/
noncomputable def coordinate (α : OmegaOne) (x : MooreZfcLSpace) : UnitAddCircle :=
  embed mooreZ (osc OmegaOne.coherentSeq lowerTrace) x α

/-- Each coordinate projection on the L-space is continuous. -/
theorem continuous_coordinate (α : OmegaOne) : Continuous (coordinate α) :=
  (continuous_apply α).comp (isInducing_embed _ _).continuous

/-- The negative generator never occurs among the values of its coordinate. -/
theorem coordinate_misses (α : OmegaOne) (x : MooreZfcLSpace) :
    coordinate α x ≠ -mooreZ α := by
  have h (n : ℕ) : n • mooreZ α ≠ -mooreZ α := by
    intro he
    apply nsmul_ne_zero_of_linearIndependent mooreZ_linearIndependent α (Nat.succ_ne_zero n)
    rw [succ_nsmul, he, neg_add_cancel]
  unfold coordinate embed point
  split
  · exact h _
  simpa only [zero_nsmul] using h 0

private theorem finite_rotations (α : OmegaOne) (S : Set UnitAddCircle) (hs : ¬Dense S) :
    ∃ n : ℕ, ∀ u : UnitAddCircle, ∃ m ≤ n, u + m • mooreZ α ∉ S := by
  obtain ⟨p, hp⟩ := not_forall.mp hs
  let a : Fin 1 → OmegaOne := fun _ ↦ α
  obtain ⟨n, hn⟩ := uniformKronecker 1 (mooreZ ∘ a)
    (mooreZ_linearIndependent.comp a (Function.injective_of_subsingleton a))
    _ (isClosed_closure.isOpen_compl.preimage (continuous_apply (0 : Fin 1)))
    ⟨fun _ ↦ p, hp⟩
  refine ⟨n, fun u ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hn fun _ ↦ u
  exact ⟨m, hm, fun hs ↦ h (_root_.subset_closure hs)⟩

/-- An uncountable set projects densely to all but countably many coordinates. -/
theorem countable_bad {B : Set MooreZfcLSpace} (hb : ¬B.Countable) :
    {α | ¬Dense (coordinate α '' B)}.Countable := by
  classical
  let E : Set OmegaOne := {α | ¬Dense (coordinate α '' B)}
  by_contra h
  have hu : ¬BddAbove E := not_bddAbove_iff_not_countable.mpr h
  choose! N hN using fun α (ha : α ∈ E) ↦ finite_rotations α _ ha
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber hu N
  let A : Set (Fin 1 → OmegaOne) := {a | a 0 ∈ E ∧ N (a 0) = n}
  have ha (γ : OmegaOne) : ∃ a ∈ A, ∀ i, γ < a i := by
    obtain ⟨α, hα, hg⟩ := not_bddAbove_iff.mp hn γ
    exact ⟨fun _ ↦ α, hα, fun _ ↦ hg⟩
  let J := {β : OmegaOne | (⟨β⟩ : MooreZfcLSpace) ∈ B}
  have hj : ¬BddAbove J := by
    apply not_bddAbove_iff_not_countable.mpr
    intro hc
    apply hb
    apply (hc.image fun β ↦ (⟨β⟩ : MooreZfcLSpace)).mono
    rintro ⟨β⟩ hβ
    exact ⟨β, hβ, rfl⟩
  have hosc := oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms
  obtain ⟨a, ⟨he, hα⟩, b, hB, hab, hstep⟩ :=
    hosc 1 A J ha (not_bddAbove_iff.mp hj) n
  let c := osc OmegaOne.coherentSeq lowerTrace
  obtain ⟨m, hm, hmiss⟩ := hN (a 0) he ((c (a 0) (b 0) + 1) • mooreZ (a 0))
  rw [hα] at hm
  let i : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  apply hmiss
  refine ⟨⟨b i⟩, hB i, ?_⟩
  simp only [coordinate, embed, point, ite_eq_left (hab 0 i), hstep 0 i]
  rw [add_right_comm, add_nsmul]

/-- Every compact subspace of Moore's L-space is countable. -/
theorem countable_of_compact {K : Set MooreZfcLSpace} (hk : IsCompact K) : K.Countable := by
  by_contra h
  have hc := countable_bad h
  apply not_bddAbove_univ (α := OmegaOne) (OmegaOne.bddAbove_of_countable (hc.mono ?_))
  intro α _
  change ¬Dense (coordinate α '' K)
  intro hd
  have he := (hk.image (continuous_coordinate α)).isClosed.closure_eq
  obtain ⟨x, _, hx⟩ := he ▸ hd (-mooreZ α)
  exact coordinate_misses α x hx

end TopologyByExample.CountableDeletion.Moore
