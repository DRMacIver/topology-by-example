/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Spaces.DomainTheorySpaces
import all TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.NoetherianMAD
import all TopologyByExample.Spaces.NoetherianMAD
import TopologyByExample.Crosswalk.AssertDecl

/-!
# π-weight of almost-disjoint Noetherian spaces

Each nonempty open can miss only finitely many blocks. On the other
hand the complement of every single block is a nonempty open set.
Thus a π-base has at least as many members as there are blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

theorem mk_le_of_countable_cover {I A : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (ha : #A ≤ κ) (V : A → Set I) (hc : ∀ a, (V a).Countable)
    (hh : ∀ i, ∃ a, i ∈ V a) : #I ≤ κ := by
  have hsub : Set.univ ⊆ ⋃ a, V a := fun i _ ↦ mem_iUnion.mpr (hh i)
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hsub).trans ((mk_iUnion_le _).trans ((mul_le_mul' ha
    (ciSup_le' fun a ↦ (le_aleph0_iff_set_countable.mpr (hc a)).trans hk)).trans_eq
      (mul_eq_self hk)))

theorem mk_le_piWeight_of_omitted {X I : Type} [TopologicalSpace X] (D : I → Set X)
    (ho : ∀ i, IsClosed (D i) ∧ (D i)ᶜ.Nonempty)
    (hf : ∀ V, IsOpen V → V.Nonempty → {i | D i ⊆ Vᶜ}.Countable) :
    #I ≤ piWeight X := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := exists_piBase_mk_le_piWeight X
  refine mk_le_of_countable_cover (aleph0_le_piWeight _) hc
    (fun b ↦ {i | D i ⊆ b.valᶜ}) (fun b ↦ hf _ (hb _ b.property).1 (hb _ b.property).2) ?_
  intro i
  obtain ⟨V, hv, hs⟩ := hr _ (ho i).1.isOpen_compl (ho i).2
  exact ⟨⟨V, hv⟩, fun _ hm hu ↦ hs hu hm⟩

open AlmostDisjointNoetherianNat in
theorem almostDisjoint_piWeight : 𝔠 ≤ piWeight AlmostDisjointNoetherianNat := by
  classical
  rw [← show #(ℕ → Bool) = 𝔠 by simp [two_power_aleph0]]
  refine mk_le_piWeight_of_omitted branch ?_ ?_
  · intro i
    refine ⟨isClosed_iff.2 (Or.inr ⟨∅, {i}, finite_empty, by simp⟩), ?_⟩
    obtain ⟨j, hj⟩ := exists_ne i
    have h := not_branch_subset_of_not_mem (F := ∅) finite_empty
      (S := {i}) (g := j) (by simpa using hj)
    have hn : ¬branch j ⊆ branch i := by simpa using h
    obtain ⟨x, -, hx⟩ := not_subset.mp hn
    exact ⟨x, hx⟩
  rintro V hv ⟨x, hx⟩
  rcases isClosed_iff.1 hv.isClosed_compl with he | ⟨F, S, hF, he⟩
  · exact absurd hx (show x ∈ Vᶜ from he.symm ▸ mem_univ x)
  rw [he]
  exact S.countable_toSet.mono fun i hi ↦ by_contra fun hn ↦
    not_branch_subset_of_not_mem hF hn hi

open NoetherianMAD in
theorem noetherianMAD_piWeight : 𝔠 ≤ piWeight Space := by
  have hm : 𝔠 ≤ #infiniteMADFamily := by
    have h := (mk_le_mk_of_subset binaryBranchFamily_subset_infiniteMADFamily)
    have he := mk_range_eq_of_injective injective_binaryBranch
    simp only [lift_id] at he
    rw [binaryBranchFamily, he] at h
    simpa [two_power_aleph0] using h
  refine hm.trans (mk_le_piWeight_of_omitted (fun A ↦ piece (.inl A)) ?_ ?_)
  · intro A
    refine ⟨isClosed_piece _, point, ?_⟩
    rintro ⟨n, -, he⟩
    cases he
  rintro V hv ⟨x, hx⟩
  obtain ⟨F, hf, -, hF⟩ := hv x hx
  refine (hf.preimage Sum.inl_injective.injOn).countable.mono ?_
  intro A hA
  let i : ↥infiniteMADFamily ⊕ Space := .inl A
  by_contra hn
  have hi : (piece i).Infinite :=
    (maximal_infiniteMADFamily.infinite_members _ A.property).image injective_nat.injOn
  refine hi ((hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j)
    (fun he ↦ hn (show i ∈ F from he.symm ▸ hj))).subset ?_)
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF (hA hy))
  exact mem_iUnion₂.mpr ⟨j, hj, hy, hyj⟩

assert_standard_axioms almostDisjoint_piWeight
assert_standard_axioms noetherianMAD_piWeight

end TopologyByExample.Cardinals.Standard
