/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# A semispectral space with no goldspectral reflection

This module refutes TBE-OP-4643. The counterexample is `ℕ ∪ {∞}` whose open sets are the empty
set and the tails containing `∞`. Every subset is compact, so every open set is intersection
compact open and every continuous map out of the space which lands in open sets is spectral.
Factoring the indicators of the tails through a reflection `p` shows that `p ∞` cannot be locally
closed, so the codomain of `p` is not goldspectral.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4643

/-- The set `ℕ ∪ {∞}`, to be topologised by its tails. -/
def Tails : Type := WithTop ℕ

instance : LinearOrder Tails := inferInstanceAs (LinearOrder (WithTop ℕ))

instance : WellFoundedLT Tails := inferInstanceAs (WellFoundedLT (WithTop ℕ))

/-- The finite point `n`. -/
def fin (n : ℕ) : Tails := (n : WithTop ℕ)

/-- The point at infinity. -/
def inf : Tails := (⊤ : WithTop ℕ)

lemma fin_le_inf (n : ℕ) : fin n ≤ inf := le_top (α := WithTop ℕ)

lemma fin_le_fin {m n : ℕ} : fin m ≤ fin n ↔ m ≤ n := WithTop.coe_le_coe

/-- The open sets are the upper sets which, if nonempty, contain a finite point. -/
instance : TopologicalSpace Tails where
  IsOpen U := IsUpperSet U ∧ (U.Nonempty → ∃ n, fin n ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ => ⟨0, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨x, hxU, hxV⟩ => ?_⟩
    obtain ⟨m, hm⟩ := hU.2 ⟨x, hxU⟩
    obtain ⟨n, hn⟩ := hV.2 ⟨x, hxV⟩
    exact ⟨max m n, hU.1 (fin_le_fin.2 (le_max_left m n)) hm,
      hV.1 (fin_le_fin.2 (le_max_right m n)) hn⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion fun U hU => (hS U hU).1, fun ⟨x, U, hU, hxU⟩ => ?_⟩
    obtain ⟨n, hn⟩ := (hS U hU).2 ⟨x, hxU⟩
    exact ⟨n, U, hU, hn⟩

/-- Every subset is compact, because it has a least element. -/
lemma isCompact_all (S : Set Tails) : IsCompact S := by
  refine isCompact_of_finite_subcover fun U hU hS => ?_
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min S hne
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hS ha)
  refine ⟨{i}, fun x hx => ?_⟩
  simpa using (hU i).1 (le_of_not_gt (hmin x hx)) hi

lemma isOpen_tail (n : ℕ) : IsOpen {x : Tails | fin n ≤ x} :=
  ⟨fun _ _ hab ha => le_trans ha hab, fun _ => ⟨n, le_refl (fin n)⟩⟩

lemma isSpectralMap_tail (n : ℕ) :
    TopologyByExample.OpenProblems.Opit2Ch57To70.IsSpectralMap fun x : Tails => fin n ≤ x := by
  have hc : Continuous fun x : Tails => fin n ≤ x := continuous_Prop.2 (isOpen_tail n)
  exact ⟨hc, fun U hU => ⟨hU.1.preimage hc, fun _ _ _ => isCompact_all _⟩⟩

/-- The Sierpiński space is goldspectral. -/
lemma isGoldSpectralSpace_prop : IsGoldSpectralSpace Prop := by
  refine ⟨⟨finite_univ.isCompact⟩, fun x => ?_, {U | IsOpen U}, isTopologicalBasis_opens,
    fun U hU => ⟨hU, U.toFinite.isCompact⟩,
    fun U hU V hV => show IsOpen (U ∩ V) from IsOpen.inter hU hV⟩
  by_cases hx : x
  · obtain rfl : x = True := eq_true hx
    exact ⟨{True}, isOpen_singleton_true, inter_eq_right.2 subset_closure⟩
  · obtain rfl : x = False := eq_false hx
    have hcl : IsClosed ({False} : Set Prop) := by
      have h : ({False} : Set Prop) = {True}ᶜ := by
        ext q
        by_cases hq : q <;> simp [hq]
      rw [h]
      exact isOpen_singleton_true.isClosed_compl
    exact ⟨univ, isOpen_univ, by rw [hcl.closure_eq, inter_univ]⟩

/-- Not every semispectral space has a reflection into goldspectral spaces. -/
theorem disproved : ¬ BstSemispectralGoldspectralifiableIsHSpectralifiable := by
  intro H
  obtain ⟨Y, _, p, hY, hp, huniv⟩ := H Tails fun _ _ _ _ _ _ => isCompact_all _
  obtain ⟨U, hU, hpU⟩ := hY.2.1 (p inf)
  have hmem : p inf ∈ U := (hpU.symm.subset (mem_singleton _)).2
  have hW : IsOpen (p ⁻¹' U) := hU.preimage hp.1
  obtain ⟨n, hn⟩ := hW.2 ⟨inf, hmem⟩
  have hcl : fin n ∈ closure ({inf} : Set Tails) :=
    mem_closure_iff.2 fun V hV hnV => ⟨inf, hV.1 (fin_le_inf n) hnV, rfl⟩
  have himg : p (fin n) ∈ closure ({p inf} : Set Y) := by
    simpa only [image_singleton] using
      image_closure_subset_closure_image hp.1 (mem_image_of_mem p hcl)
  have heq : p (fin n) = p inf := hpU.subset ⟨himg, hn⟩
  obtain ⟨g, ⟨-, hg⟩, -⟩ :=
    huniv Prop isGoldSpectralSpace_prop _ (isSpectralMap_tail (n + 1))
  have h : (fin (n + 1) ≤ fin n) = (fin (n + 1) ≤ inf) :=
    (hg (fin n)).symm.trans ((congrArg g heq).trans (hg inf))
  exact Nat.not_succ_le_self n (fin_le_fin.1 (h.symm ▸ fin_le_inf (n + 1)))

end TopologyByExample.OpenProblems.Resolved.TbeOp4643
