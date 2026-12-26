/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConnectedMatrix
public import TopologyByExample.Theorems.ClosedRetracts
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# The matrix of interval-valued rows is hereditarily Lindelöf

As in Deklan Webster's solution to TBE-OP-2585, a right-separated
sequence would supply a family of basic neighbourhoods with supports
forming a Δ-system. Thin it further to make the names of the basic
open sets on the root constant. The remaining constraints have disjoint
supports, so some later point belongs to an earlier neighbourhood.

The earlier proof was written by Codex under the direction of Deklan Webster.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ConnectedRows

open OpenProblems.Solutions.MooreLSpace

variable {f : OmegaOne → Point}

/-- The Δ-system argument for hereditary Lindelöfness uses just the
requirement that every sufficiently late row meets one of the boxes. -/
theorem Matrix.hereditarilyLindelof (h : Matrix f) : HereditarilyLindelofSpace (range f) := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hx, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  have hinj := injective_of_rightSeparated hx hs
  choose a ha using fun b ↦ (x b).prop
  have hai : Function.Injective a := by
    intro b c he
    apply hinj
    exact Subtype.ext ((ha b).symm.trans ((congrArg f he).trans (ha c)))
  have cells (b : OmegaOne) : ∃ (F : Finset Index) (n : Index → ℕ),
      (∀ i ∈ F, (x b).val i ∈ basic (n i)) ∧
        ∀ y : range f, (∀ i ∈ F, y.val i ∈ basic (n i)) → y ∈ U b := by
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho b)
    have hm := hx b
    rw [← he] at hm ⊢
    obtain ⟨F, n, hn, hs'⟩ := basic_neighbourhood hv hm
    exact ⟨F, n, hn, fun y hy ↦ hs' y.val hy⟩
  choose F n hn hF using cells
  obtain ⟨A, R, _, hA, hr⟩ := CompactHausdorff.delta_system_uncountable
    univ (not_countable_univ (α := OmegaOne)) F
  have hex : ∃ v : R → ℕ, ¬ {b ∈ A | ∀ i : R, n b i = v i}.Countable := by
    by_contra! h
    apply hA
    have hc : (⋃ v : R → ℕ, {b ∈ A | ∀ i : R, n b i = v i}).Countable :=
      countable_iUnion h
    refine hc.mono ?_
    intro b hb
    apply mem_iUnion.mpr
    exact ⟨fun i ↦ n b i, hb, fun _ ↦ rfl⟩
  obtain ⟨v, hv⟩ := hex
  let B := {b ∈ A | ∀ i : R, n b i = v i}
  have : Infinite B := by
    by_contra! h
    exact hv (toFinite B).countable
  let d := Infinite.natEmbedding B
  let k (m : ℕ) := (d m).val
  let p : Code := fun m ↦ (F (k m) \ R).image (fun i ↦ (i, n (k m) i))
  have hdom (m) : dom (p m) = F (k m) \ R := by
    simp only [dom, p, Finset.image_image]
    exact Finset.image_id
  have hp : Pairwise fun m l ↦ Disjoint (dom (p m)) (dom (p l)) := by
    intro m l hne
    have hkm : k m ≠ k l := fun h ↦ hne (d.injective (Subtype.ext h))
    rw [hdom, hdom]
    apply Finset.disjoint_left.mpr
    intro i hi hj
    have hu := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hi).1, (Finset.mem_sdiff.mp hj).1⟩
    exact (Finset.mem_sdiff.mp hi).2 (hr _ (d m).prop.1 _ (d l).prop.1 hkm ▸ hu)
  have hne (m) : (box (p m)).Nonempty := by
    refine ⟨(x (k m)).val, fun u hu ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hu
    exact hn _ i (Finset.mem_sdiff.mp hi).1
  obtain ⟨b, hb⟩ := h.meets ⟨p, hp, hne⟩
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range k)
  have hsmall := (OmegaOne.countable_Iic c).union ((OmegaOne.countable_Iic b).preimage hai)
  obtain ⟨j, hj, hje⟩ := not_subset.mp (show ¬ B ⊆ Iic c ∪ a ⁻¹' Iic b from
    fun h ↦ hv (hsmall.mono h))
  have hjc : c < j := lt_of_not_ge fun h ↦ hje (Or.inl h)
  have hjb : b < a j := lt_of_not_ge fun h ↦ hje (Or.inr h)
  obtain ⟨m, hbox⟩ := mem_iUnion.mp (hb _ hjb)
  have hlt := (hc (mem_range_self m)).trans_lt hjc
  apply hs (k m) j hlt
  apply hF
  intro i hi
  by_cases hir : i ∈ R
  · have he : n j i = n (k m) i :=
      (hj.2 ⟨i, hir⟩).trans ((d m).prop.2 ⟨i, hir⟩).symm
    rw [← he]
    have hu : i ∈ F j ∩ F (k m) := by
      rw [hr _ hj.1 _ (d m).prop.1 hlt.ne']
      exact hir
    exact hn j i (Finset.mem_inter.mp hu).1
  · have hh : f (a j) i ∈ basic (n (k m) i) :=
      hbox (i, n (k m) i) (Finset.mem_image.mpr ⟨i, Finset.mem_sdiff.mpr ⟨hi, hir⟩, rfl⟩)
    rw [← ha]
    exact hh

/-- The prescribed tail distinguishes any two rows. -/
theorem Matrix.injective (h : Matrix f) : Function.Injective f := by
  intro a b he
  by_contra hne
  have hv := h.tail a (max a b) a (le_max_left _ _)
  rw [he, h.tail _ _ _ (le_max_right _ _)] at hv
  simp [Ne.symm hne] at hv

/-- Each countable set of rows can be separated from a point outside it
by looking at a single column. -/
theorem Matrix.countableSetsClosed (h : Matrix f) : CountableSetsClosed (range f) := by
  let r : range f → OmegaOne := fun x ↦ x.prop.choose
  have hr (x : range f) : f (r x) = x.val := x.prop.choose_spec
  constructor
  intro C hc
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image r)
  let i : Index := (max b (r x), r x)
  refine ⟨{y | y.val i ≠ 0}, ?_,
    (isClosed_singleton (x := (0 : unitInterval))).isOpen_compl.preimage
    (show Continuous (fun y : range f ↦ y.val i) from
      (continuous_apply i).comp continuous_subtypeVal), ?_⟩
  · intro y hy hyC
    change y.val i ≠ 0 at hy
    rw [← hr y, show i = (max b (r x), r x) from rfl,
      h.tail (r y) _ _ ((hb (mem_image_of_mem _ hyC)).trans (le_max_left _ _))] at hy
    have he : r y = r x := of_not_not fun hn ↦ hy (ite_eq_right hn)
    exact hx ((show y = x from Subtype.ext ((hr y).symm.trans
      ((congrArg f he).trans (hr x)))) ▸ hyC)
  · change x.val (max b (r x), r x) ≠ 0
    rw [← hr x, h.tail _ _ _ (le_max_right _ _)]
    simp

end TopologyByExample.ConnectedRows
