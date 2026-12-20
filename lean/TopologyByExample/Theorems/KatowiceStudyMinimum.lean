/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Katowice

/-!
# The least cardinality of a member of a free ultrafilter

There are free ultrafilters whose members all have the size of the underlying
set, including at singular cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Cardinal PaperOmegaStar

namespace TopologyByExample.DiscreteRemainder

universe u

variable {X : Type u}

/-- The minimum cardinality of a member of a free ultrafilter. -/
public noncomputable def minMember (p : FreeUltrafilters X) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ A ∈ p.val, #A = κ}

/-- The minimum is attained. -/
public theorem exists_minMember (p : FreeUltrafilters X) :
    ∃ A ∈ p.val, #A = minMember p :=
  csInf_mem (s := {κ : Cardinal.{u} | ∃ A ∈ p.val, #A = κ})
    ⟨_, univ, univ_mem, rfl⟩

/-- Every member has cardinality at least the minimum. -/
public theorem minMember_le {p : FreeUltrafilters X} {A : Set X} (ha : A ∈ p.val) :
    minMember p ≤ #A :=
  csInf_le' (s := {κ : Cardinal.{u} | ∃ B ∈ p.val, #B = κ}) ⟨A, ha, rfl⟩

/-- The underlying set bounds the minimum. -/
public theorem minMember_le_total (p : FreeUltrafilters X) : minMember p ≤ #X := by
  simpa only [mk_univ] using minMember_le (p := p) (A := univ) univ_mem

/-- Uniformity is equivalent to the minimum taking its largest possible value. -/
public theorem uniform_iff (p : FreeUltrafilters X) :
    (∀ A ∈ p.val, #A = #X) ↔ minMember p = #X := by
  constructor
  · intro h
    obtain ⟨A, ha, e⟩ := exists_minMember p
    exact e.symm.trans (h A ha)
  · exact fun h A ha ↦ le_antisymm (mk_set_le A) (h ▸ minMember_le ha)

private def smallCompl (X : Type u) [Infinite X] : Filter X where
  sets := {A : Set X | #(Aᶜ : Set X) < #X}
  univ_sets := by
    change #((univ : Set X)ᶜ : Set X) < #X
    rw [compl_univ]
    exact mk_lt_aleph0.trans_le (aleph0_le_mk X)
  sets_of_superset := fun hs h ↦ (mk_le_mk_of_subset (compl_subset_compl.mpr h)).trans_lt hs
  inter_sets := by
    intro A B ha hb
    change #((A ∩ B)ᶜ : Set X) < #X
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) ha hb)

/-- Every infinite set has a uniform ultrafilter. -/
public theorem exists_uniform (X : Type u) [Infinite X] :
    ∃ p : FreeUltrafilters X, minMember p = #X := by
  have : (smallCompl X).NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    change ¬ #((∅ : Set X)ᶜ : Set X) < #X
    rw [compl_empty, mk_univ]
    exact lt_irrefl _
  obtain ⟨q, hq⟩ := Ultrafilter.exists_le (smallCompl X)
  have hfree : (q : Filter X) ≤ cofinite := by
    intro A ha
    apply hq
    have : Finite (Aᶜ : Set X) := mem_cofinite.mp ha
    change #(Aᶜ : Set X) < #X
    exact mk_lt_aleph0.trans_le (aleph0_le_mk X)
  refine ⟨⟨q, hfree⟩, (uniform_iff _).mp ?_⟩
  intro A ha
  refine le_antisymm (mk_set_le A) (le_of_not_gt fun h ↦ ?_)
  have ht : Aᶜ ∈ smallCompl X := by
    change #((Aᶜ : Set X)ᶜ : Set X) < #X
    rwa [compl_compl]
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hq ht : Aᶜ ∈ q)) ha

end TopologyByExample.DiscreteRemainder
