/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeCharacter
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Large character of an embedded copy of the first uncountable ordinal

Under constructibility the branch family provided by FanCofinalities has a
branch for every subset of the first uncountable ordinal. A neighbourhood of
the zero section can exclude marked nodes on only finitely many branches.
Indeed, any countable family of distinct branches eventually separates, and
the single-node markers on that level converge to the unmarked point.

The no-Kurepa-tree hypothesis of TBE-OP-11179 is absent from TBE-OP-2951.
Only the latter is addressed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeCharacter

variable {G : Set OmegaOne → OmegaOne → ℕ}

theorem finite_exclusions
    (hG : ∀ D E μ, G D μ = G E μ → ∀ a ≤ μ, G D a = G E a)
    (hne : ∀ D E, D ≠ E → ∃ a, G D a ≠ G E a)
    {U : Set (Space G)} (ho : IsOpen U) (hu : range (base G) ⊆ U) :
    {D | U ⊆ omitBranch G D}.Finite := by
  classical
  by_contra h
  let e := Set.Infinite.natEmbedding _ h
  let D (n : ℕ) := (e n).val
  have hD : Injective D := Subtype.val_injective.comp e.injective
  have hm (n : ℕ) : U ⊆ omitBranch G (D n) := (e n).property
  have hdiff (n m : ℕ) : ∃ a, G (D n) a = G (D m) a → n = m := by
    by_cases he : n = m
    · exact ⟨⊥, fun _ ↦ he⟩
    obtain ⟨a, ha⟩ := hne _ _ (hD.ne he)
    exact ⟨a, fun e ↦ (ha e).elim⟩
  choose a ha using hdiff
  obtain ⟨μ, hμ⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun p : ℕ × ℕ ↦ a p.1 p.2)
  have hi : Injective (fun n ↦ G (D n) μ) :=
    fun n m eq ↦ ha n m (hG _ _ _ eq _ (hμ ⟨(n, m), rfl⟩))
  obtain ⟨n, hn⟩ := ((node_tendsto G D hi).eventually
    (ho.mem_nhds (hu (mem_range_self μ)))).exists
  exact node_notMem G μ (D n) (hm n hn)

/-- Constructibility gives a counterexample to the unconditional statement TBE-OP-2951. -/
theorem op2951_of_axL (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ¬ EncyclopediaAndHandbook.NotKhImpliesCharacterOmegaOneFirstCountable := by
  obtain ⟨G, hg, hne⟩ := FanCofinalities.exists_tree_functions hL
  intro h
  obtain ⟨B, hB, hU, hsmall⟩ := h (Space G) (base G) inferInstance inferInstance
    (first_countable G hg) (base_embedding G)
  let T (u : B) := {D | u.val ⊆ omitBranch G D}
  have hcov : ⋃ u, T u = univ := by
    refine eq_univ_of_forall fun D ↦ ?_
    obtain ⟨U, hu, hus⟩ := hsmall _ (open_omitBranch G D) (by rintro _ ⟨_, rfl⟩; rfl)
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hus⟩
  have hcard : #(⋃ u, T u) ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans (mul_le_of_le aleph0_lt_aleph_one.le hB
      (ciSup_le' fun u ↦ ?_))
    exact (finite_exclusions hg hne (hU _ u.property).1 (hU _ u.property).2).lt_aleph0.le.trans
      aleph0_lt_aleph_one.le
  have he : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [hcov, mk_univ, mk_set, he] at hcard
  exact (cantor _).not_ge hcard

end TopologyByExample.OpenProblems.Resolved.TreeCharacter
