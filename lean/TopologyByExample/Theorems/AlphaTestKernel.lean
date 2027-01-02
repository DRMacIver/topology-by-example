/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
import Mathlib.Data.Set.Countable
import Mathlib.Tactic.Choose
import Mathlib.Tactic.TypeStar

/-!
# Two category lemmas for parametrized families of sets

Remove all open sets covered by countably many members of a given
family. Either they cover the space or the closed remainder has no
nonempty relatively open part contained in any member.

A Baire space of finite sets with open membership has a nonempty
open patch on which all the sets together have finite union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha.Tests

variable {X P : Type*}

/-- Covered by a countable subfamily of F. -/
def Small (F : Set (Set P)) (V : Set P) : Prop :=
  ∃ G ⊆ F, G.Countable ∧ V ⊆ ⋃₀ G

variable {F : Set (Set P)}

private theorem countable_union {T : Set (Set P)} (hc : T.Countable)
    (h : ∀ V ∈ T, Small F V) : Small F (⋃₀ T) := by
  choose! G hg hd hsub using h
  refine ⟨⋃ V ∈ T, G V, iUnion₂_subset hg, hc.biUnion hd, ?_⟩
  rintro p ⟨V, hv, hp⟩
  obtain ⟨E, he, hs⟩ := hsub V hv hp
  exact ⟨E, mem_iUnion₂.mpr ⟨V, hv, he⟩, hs⟩

variable [TopologicalSpace P] [SecondCountableTopology P]

/-- A closed remainder witnessing failure of countable cover. -/
theorem remainder (hn : ¬ Small F univ) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧ ∀ V : Set K, IsOpen V → V.Nonempty →
      ∀ W ∈ F, ¬ Subtype.val '' V ⊆ W := by
  let T := {V : Set P | IsOpen V ∧ Small F V}
  let G := ⋃₀ T
  have hg : IsOpen G := isOpen_sUnion fun _ hv ↦ hv.1
  have hc : Small F G := by
    obtain ⟨A, ht, hs, he⟩ := isOpen_sUnion_countable T (fun _ hv ↦ hv.1)
    rw [show G = ⋃₀ A from he.symm]
    exact countable_union ht fun _ hv ↦ (hs hv).2
  refine ⟨Gᶜ, hg.isClosed_compl, nonempty_compl.mpr (fun he ↦ hn (he ▸ hc)), ?_⟩
  intro V ho hv W hw hsub
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  subst V
  obtain ⟨A, hA, ha, hG⟩ := hc
  have hs : Small F U := by
    refine ⟨insert W A, insert_subset hw hA, ha.insert W, fun p hp ↦ ?_⟩
    by_cases hpg : p ∈ G
    · exact sUnion_mono (subset_insert _ _) (hG hpg)
    exact ⟨W, mem_insert _ _, hsub ⟨⟨p, hpg⟩, hp, rfl⟩⟩
  obtain ⟨p, hp⟩ := hv
  exact p.property (show p.val ∈ G from ⟨U, ⟨hu, hs⟩, hp⟩)

/-- A convenient open basis with no empty members. -/
theorem basis (P : Type*) [TopologicalSpace P] [SecondCountableTopology P] [Nonempty P] :
    ∃ v : ℕ → Set P, IsTopologicalBasis (range v) ∧ ∀ n, (v n).Nonempty := by
  obtain ⟨V, hV, -⟩ :=
    (isBasis_countableBasis P).exists_nonempty_subset univ_nonempty isOpen_univ
  obtain ⟨v, hv⟩ := (countable_countableBasis P).exists_eq_range ⟨V, hV⟩
  exact ⟨v, hv ▸ isBasis_countableBasis P, fun n ↦
    nonempty_of_mem_countableBasis (hv.symm ▸ mem_range_self n)⟩

/-- On some open patch there are only finitely many exceptions in total.
The set A can be uncountable. -/
theorem uniform [Nonempty P] [BaireSpace P] {A : Set X} {B : P → Set X}
    (ho : ∀ z ∈ A, IsOpen {p | z ∈ B p}) (hf : ∀ p, (A ∩ B p).Finite) :
    ∃ V : Set P, IsOpen V ∧ V.Nonempty ∧ {z ∈ A | ∃ p ∈ V, z ∈ B p}.Finite := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense P
  let R := ⋃ p ∈ D, A ∩ B p
  have hc : R.Countable := hd.biUnion fun p _ ↦ (hf p).countable
  have hr : R ⊆ A := iUnion₂_subset fun _ _ ↦ inter_subset_left
  have hR {z} (hz : z ∈ A) {p} (hb : z ∈ B p) : z ∈ R := by
    obtain ⟨q, hq, hdq⟩ := hdense.exists_mem_open (ho z hz) ⟨p, hb⟩
    exact mem_iUnion₂.mpr ⟨q, hq, hz, hdq⟩
  let F (S : Finset R) := {p | ∀ z : R, z.val ∈ B p → z ∈ S}
  have hcl (S) : IsClosed (F S) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    change ¬ ∀ z : R, z.val ∈ B p → z ∈ S at hp
    push Not at hp
    obtain ⟨z, hz, hn⟩ := hp
    exact ⟨_, fun q hq h ↦ hn (h z hq), ho _ (hr z.property), hz⟩
  have hcov : ⋃ S, F S = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    have ht := (hf p).preimage (Subtype.val_injective (p := fun z ↦ z ∈ R)).injOn
    exact mem_iUnion.mpr ⟨ht.toFinset, fun z hz ↦ ht.mem_toFinset.mpr ⟨hr z.property, hz⟩⟩
  have : Countable R := hc.to_subtype
  obtain ⟨S, hS⟩ := nonempty_interior_of_iUnion_of_closed hcl hcov
  refine ⟨_, isOpen_interior, hS, (S.finite_toSet.image Subtype.val).subset ?_⟩
  rintro z ⟨hz, p, hp, hb⟩
  exact ⟨⟨z, hR hz hb⟩, interior_subset hp ⟨z, hR hz hb⟩ hb, rfl⟩

end TopologyByExample.Alpha.Tests
