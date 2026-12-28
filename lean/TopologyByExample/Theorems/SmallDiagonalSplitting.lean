/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Splitting uncountable subsets of a compact space with small diagonal

Apply the small diagonal condition to a matching of pairs. Compactness
gives a finite open cover separating each selected pair. A common
membership pattern on first coordinates separates two uncountable sets
even after taking closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem matching (h : SmallDiagonal X) {A : Set X} (hu : ¬ A.Countable) :
    ∃ f g : A → X, Injective f ∧ Injective g ∧ (∀ i, f i ∈ A) ∧ (∀ i, g i ∈ A) ∧
      ∃ S : Set A, ¬ S.Countable ∧ closure ((fun i ↦ (f i, g i)) '' S) ⊆ (diagonal X)ᶜ := by
  have : Uncountable A := not_countable_iff.mp (fun hc ↦ hu (countable_coe_iff.mp hc))
  have he : #(A × A) = #A := by rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk A)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  obtain ⟨a, b, hab⟩ := exists_pair_ne A
  let f (i : A) : X := e (i, a)
  let g (i : A) : X := e (i, b)
  have hf : Injective f := fun _ _ h ↦ (Prod.mk.inj (e.injective (Subtype.ext h))).1
  have hg : Injective g := fun _ _ h ↦ (Prod.mk.inj (e.injective (Subtype.ext h))).1
  let p (i : A) := (f i, g i)
  have hp : Injective p := fun _ _ h ↦ hf (congrArg Prod.fst h)
  have hc : ¬(range p).Countable := by
    intro hc
    apply not_countable_univ (α := A)
    refine (hc.preimage hp).mono ?_
    exact fun i _ ↦ ⟨i, rfl⟩
  obtain ⟨T, ht, hT, ho⟩ := h (range p) hc (by
    rintro _ ⟨i, rfl⟩ heq
    exact hab (Prod.mk.inj (e.injective (Subtype.ext heq))).2)
  refine ⟨f, g, hf, hg, fun i ↦ (e _).property, fun i ↦ (e _).property, p ⁻¹' T, ?_, ?_⟩
  · exact fun hs ↦ hT ((image_preimage_eq_of_subset ht) ▸ hs.image p)
  exact (closure_mono (image_preimage_subset p T)).trans ho

variable [CompactSpace X]

/-- Two uncountable subsets with disjoint closures can be found inside any uncountable set. -/
theorem split_uncountable (h : SmallDiagonal X) {A : Set X} (hu : ¬ A.Countable) :
    ∃ B ⊆ A, ∃ C ⊆ A, ¬ B.Countable ∧ ¬ C.Countable ∧ Disjoint (closure B) (closure C) := by
  classical
  obtain ⟨f, g, hf, hg, hfa, hga, S, hs, ho⟩ := matching h hu
  let T := (fun i ↦ (f i, g i)) '' S
  have sep (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ i ∈ S, f i ∈ U → g i ∉ U := by
    have hn : (x, x) ∈ (closure T)ᶜ := fun hc ↦ ho hc rfl
    obtain ⟨U, V, hu, hv, hx, hy, he⟩ :=
      isOpen_prod_iff.mp isClosed_closure.isOpen_compl x x hn
    exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩, fun i hi h₁ h₂ ↦
      he (show (f i, g i) ∈ U ×ˢ V from ⟨h₁.1, h₂.2⟩) (subset_closure ⟨i, hi, rfl⟩)⟩
  choose U hU hx hsep using sep
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover U hU
    fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  let pat (i : A) : Set s := {j | f i ∈ U j}
  have hbig : ∃ P, ¬ {i ∈ S | pat i = P}.Countable := by
    by_contra! hc
    have hh : (⋃ P : Set s, {i ∈ S | pat i = P}).Countable := countable_iUnion hc
    refine hs (hh.mono ?_)
    intro i hi
    exact mem_iUnion_of_mem (pat i) (show i ∈ {j ∈ S | pat j = pat i} from ⟨hi, rfl⟩)
  obtain ⟨P, hp⟩ := hbig
  let R := {i ∈ S | pat i = P}
  refine ⟨f '' R, image_subset_iff.mpr fun i _ ↦ hfa i, g '' R,
    image_subset_iff.mpr fun i _ ↦ hga i,
    fun hc ↦ hp (countable_of_injective_of_countable_image hf.injOn hc),
    fun hc ↦ hp (countable_of_injective_of_countable_image hg.injOn hc), ?_⟩
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  obtain ⟨x, hxs, hzx⟩ := mem_iUnion₂.mp (hcov (mem_univ z))
  obtain ⟨_, hi, i, hir, rfl⟩ := mem_closure_iff.mp hz _ (hU x) hzx
  obtain ⟨_, hj, j, hjr, rfl⟩ := mem_closure_iff.mp hz' _ (hU x) hzx
  have hm : (⟨x, hxs⟩ : s) ∈ pat i := hi
  exact hsep x j hjr.1 ((hir.2.trans hjr.2.symm) ▸ hm : (⟨x, hxs⟩ : s) ∈ pat j) hj

end TopologyByExample.SmallDiagonal
