/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Resolved.FanLargeCofinality
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Cardinals.Basic
import Mathlib.Data.ZMod.Basic

/-!
# An ω-bounded group of size continuum with larger weight

Under constructibility, use a tree of height ω₁ with countable levels and
more than continuum many branches. In the power of a compact metric group
indexed by the branches, take the subgroup of all functions factoring
through some level of the tree. Every countable set of functions lies in
one compact level group. On the other hand every neighbourhood base of
the identity needs to involve all branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchGroup

private abbrev I := Set OmegaOne

private structure Tree where
  f : I → OmegaOne → ℕ
  mono : ∀ a b i, f a i = f b i → ∀ j ≤ i, f a j = f b j
  sep : ∀ a b, a ≠ b → ∃ i, f a i ≠ f b i

namespace Tree

variable (T : Tree) (K : Type) [Group K]

private def group : Subgroup (I → K) where
  carrier := {g | ∃ i, g.FactorsThrough (fun a ↦ T.f a i)}
  one_mem' := ⟨⊥, fun _ _ _ ↦ rfl⟩
  mul_mem' := by
    rintro g h ⟨i, hi⟩ ⟨j, hj⟩
    refine ⟨max i j, fun a b h ↦ ?_⟩
    exact congrArg₂ (· * ·) (hi (T.mono _ _ _ h _ (le_max_left _ _)))
      (hj (T.mono _ _ _ h _ (le_max_right _ _)))
  inv_mem' := by
    rintro g ⟨i, hi⟩
    exact ⟨i, fun _ _ h ↦ congrArg Inv.inv (hi h)⟩

private def level (i : OmegaOne) (u : ℕ → K) : T.group K :=
  ⟨fun a ↦ u (T.f a i), i, fun _ _ h ↦ congrArg u h⟩

private theorem contains (g : T.group K) :
    ∃ i, ∀ j ≥ i, g ∈ range (T.level K j) := by
  obtain ⟨i, hi⟩ := g.property
  refine ⟨i, fun j hj ↦ ?_⟩
  have hm : g.val.FactorsThrough (fun a ↦ T.f a j) :=
    fun _ _ h ↦ hi (T.mono _ _ _ h _ hj)
  exact ⟨extend (fun a ↦ T.f a j) g.val 1, Subtype.ext (funext (hm.extend_apply 1))⟩

private theorem size (hK : #K = 𝔠) (hCH : continuum.{0} = ℵ₁) : #(T.group K) = 𝔠 := by
  apply le_antisymm
  · have hs : Surjective (fun p : OmegaOne × (ℕ → K) ↦ T.level K p.1 p.2) := by
      intro g
      obtain ⟨i, hi⟩ := T.contains K g
      obtain ⟨u, hu⟩ := hi i le_rfl
      exact ⟨(i, u), hu⟩
    refine (mk_le_of_surjective hs).trans ?_
    have hi : #OmegaOne = 𝔠 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [mk_toType, Ordinal.card_omega, hCH]
    simp only [mk_prod, mk_arrow, lift_id, hi, hK, mk_nat, continuum_power_aleph0,
      mul_eq_self aleph0_le_continuum, le_refl]
  · rw [← hK]
    exact mk_le_of_injective (f := fun k : K ↦ T.level K ⊥ (fun _ ↦ k))
      fun _ _ h ↦ congrArg (fun g : T.group K ↦ g.val ∅) h

variable [TopologicalSpace K]

private theorem bounded [CompactSpace K] [T2Space K] :
    ArhangelskiiTkachenkoGroups2.IsOmegaBoundedSpace (T.group K) := by
  intro C hc
  choose i hi using T.contains K
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (hc.image i)
  have hm : C ⊆ range (T.level K j) := fun g hg ↦ hi g j (hj (mem_image_of_mem _ hg))
  have ht : Continuous (T.level K j) :=
    (continuous_pi fun a ↦ continuous_apply (T.f a j)).subtype_mk _
  exact (isCompact_range ht).of_isClosed_subset isClosed_closure
    (closure_minimal hm (isCompact_range ht).isClosed)

private theorem local_base (U : Set (T.group K)) (ho : IsOpen U) :
    ∃ S : Finset I, 1 ∈ U → ∀ g : T.group K, (∀ a ∈ S, g.val a = 1) → g ∈ U := by
  by_cases h : 1 ∈ U
  · obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨S, W, hw, hs⟩ := isOpen_pi_iff.mp hv _ h
    refine ⟨S, fun _ g hg ↦ hs ?_⟩
    intro a ha
    rw [hg a ha]
    exact (hw a ha).2
  exact ⟨∅, fun he ↦ (h he).elim⟩

private theorem large [T2Space K] [Nontrivial K] (hCH : continuum.{0} = ℵ₁) :
    𝔠 < topWeight (T.group K) := by
  classical
  by_contra! h
  obtain ⟨B, hb, hc⟩ := Cardinals.exists_basis_mk_le_weight (T.group K)
  have hb' : #B ≤ 𝔠 := hc.trans (max_le aleph0_le_continuum h)
  choose S hs using fun U : B ↦ T.local_base K U (hb.isOpen U.property)
  have hsmall : #(⋃ U : B, (S U : Set I)) ≤ 𝔠 := by
    refine (mk_iUnion_le _).trans
      ((mul_le_mul' hb' (ciSup_le' fun U ↦ ?_)).trans (mul_eq_self aleph0_le_continuum).le)
    exact (S U).finite_toSet.countable.le_aleph0.trans aleph0_le_continuum
  have hbig : 𝔠 < #I := by
    rw [hCH]
    change _ < #(Set (Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [mk_set, mk_toType, Ordinal.card_omega]
    exact cantor _
  obtain ⟨a, ha⟩ : ∃ a : I, a ∉ ⋃ U : B, (S U : Set I) := by
    by_contra! h
    rw [eq_univ_of_forall h, mk_univ] at hsmall
    exact hbig.not_ge hsmall
  obtain ⟨k, hk⟩ := exists_ne (1 : K)
  have ht : Continuous (fun g : T.group K ↦ g.val a) :=
    (continuous_apply a).comp continuous_subtypeVal
  obtain ⟨U, hu, h1, hU⟩ := hb.exists_subset_of_mem_open
    (show (1 : T.group K) ∈ (fun g : T.group K ↦ g.val a) ⁻¹' {k}ᶜ from hk.symm)
    (isOpen_compl_singleton.preimage ht)
  let V : B := ⟨U, hu⟩
  have hsep (b : S V) : ∃ i, T.f b.val i ≠ T.f a i :=
    T.sep _ _ (fun e ↦ ha (mem_iUnion.mpr ⟨V, e ▸ b.property⟩))
  choose i hi using hsep
  obtain ⟨j, hj⟩ := (finite_range i).bddAbove
  let g := T.level K j (fun n ↦ if n = T.f a j then k else 1)
  have hg : g ∈ U := by
    refine hs V h1 g fun b hb ↦ ite_eq_right ?_
    intro he
    exact hi ⟨b, hb⟩ (T.mono _ _ _ he _ (hj (mem_range_self _)))
  exact hU hg (show g.val a = k from ite_eq_left rfl)

end Tree

/-- Positive consistency of TBE-OP-1949 assuming constructibility. -/
public theorem of_L (h : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ArhangelskiiTkachenkoGroups2.OmegaBoundedGroupCardContinuumWeightGtContinuumZFC := by
  have hCH : continuum.{0} = ℵ₁ :=
    Forcing.chIn_univ_iff.mp (Forcing.gchIn_implies_chIn (Forcing.gchIn_of_satisfies_axL h))
  obtain ⟨f, hf, hs⟩ := FanCofinalities.exists_tree_functions h
  let T : Tree := ⟨f, hf, hs⟩
  let K := ℕ → Multiplicative (ZMod 2)
  let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
  have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
  have hk : #K = 𝔠 := by
    unfold K
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_congr Multiplicative.toAdd, mk_fintype,
      ZMod.card, Nat.cast_ofNat]
    rfl
  exact ⟨T.group K, inferInstance, inferInstance, inferInstance, inferInstance,
    T.bounded K, T.size K hk hCH, T.large K hCH⟩

end TopologyByExample.OpenProblems.Resolved.BranchGroup
