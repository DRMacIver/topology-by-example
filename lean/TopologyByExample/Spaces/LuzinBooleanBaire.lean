/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanGeneric
public import TopologyByExample.Spaces.LuzinBooleanPivot
public import TopologyByExample.Spaces.LuzinBooleanAvoidance
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Baire finite powers

In every open box the earlier tuple can be chosen to avoid countably many
exceptional sets of parameters, and the last generator can be chosen beyond
all their bounds. Thus the subgroup power meets every residual set densely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {q : OmegaOne → Code} {r : OmegaOne → Cube} {n : ℕ}

private theorem meets_box (hr : Fits q r) (hq : Repeats q) (hg : GoodSections r)
    (h : ∀ M ∈ residual (Power n), Dense (tuples r n ∩ M))
    {U : Set (Power n)} {V : Set Cube} (hu : IsOpen U) (hv : IsOpen V)
    (hn : U.Nonempty) (hn' : V.Nonempty)
    {I : Type} [Countable I] (D : I → Set (Power n × Cube))
    (ho : ∀ i, IsOpen (D i)) (hd : ∀ i, Dense (D i)) :
    ∃ y ∈ U ∩ tuples r n, ∃ t ∈ V ∩ (subgroup r : Set Cube), ∀ i, (y, t) ∈ D i := by
  choose b E hm hp using fun i ↦ hg n (D i) (ho i) (hd i)
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨y, ⟨hy, he⟩, hyu⟩ := (h _ (isMeagre_iUnion hm)).exists_mem_open hu hn
  choose s hs using fun j ↦ (show y j ∈ range (total r) from hy j)
  obtain ⟨d, hd'⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun j ↦ (s j).countable_toSet)
  obtain ⟨a, ha, htv⟩ := hr.cofinal_hit hq hv hn' (max c d)
  have hy' (j) : y j ∈ sums r (Iio a) := by
    refine ⟨s j, fun k hk ↦ ?_, hs j⟩
    exact (hd' (mem_iUnion.mpr ⟨j, hk⟩)).trans_lt ((le_max_right _ _).trans_lt ha)
  refine ⟨y, ⟨hyu, hy⟩, r a, ⟨htv, row_mem r _⟩, fun i ↦ ?_⟩
  have hb := (hc (mem_range_self i)).trans_lt ((le_max_left _ _).trans_lt ha)
  have havoid : y ∉ E i := fun hi ↦ he (mem_iUnion.mpr ⟨i, hi⟩)
  simpa only [total, Finset.sum_empty, add_zero] using hp i a hb y hy' havoid ∅ (by simp)

/-- Every residual subset of a finite power of the ambient cube meets
the corresponding subgroup power densely. -/
theorem GoodSections.dense_inter (hg : GoodSections r) (hr : Fits q r) (hq : Repeats q)
    (n : ℕ) (M : Set (Power n)) (hm : M ∈ residual (Power n)) :
    Dense (tuples r n ∩ M) := by
  induction n with
  | zero =>
    exact (dense_of_mem_residual hm).mono fun _ hx ↦ ⟨fun i ↦ Fin.elim0 i, hx⟩
  | succ n ih =>
    obtain ⟨S, ho, hd, hc, hs⟩ := mem_residual_iff.mp hm
    have : Countable S := hc.to_subtype
    let p : Pivot n := (0, fun _ ↦ false)
    refine dense_iff_inter_open.mpr ?_
    rintro W hw ⟨x, hx⟩
    obtain ⟨⟨z, t⟩, rfl⟩ := (pivot p).surjective x
    obtain ⟨U, V, hu, hv, hz, ht, hsub⟩ :=
      isOpen_prod_iff.mp (hw.preimage (pivot p).continuous) z t hx
    obtain ⟨y, ⟨hyu, hy⟩, w, ⟨hwv, hwg⟩, hmeet⟩ := meets_box hr hq hg ih hu hv ⟨_, hz⟩ ⟨_, ht⟩
      (fun A : S ↦ pivot p ⁻¹' A.val)
      (fun A ↦ (ho A A.property).preimage (pivot p).continuous)
      (fun A ↦ (hd A A.property).preimage (pivot p).isOpenMap)
    refine ⟨pivot p (y, w), hsub ⟨hyu, hwv⟩, ?_, hs fun A ha ↦ hmeet ⟨A, ha⟩⟩
    intro j
    change assemble p (y, w) j ∈ subgroup r
    rcases p.1.eq_self_or_eq_succAbove j with rfl | ⟨i, rfl⟩
    · rw [assemble, Fin.insertNth_apply_same]
      exact hwg
    simpa only [assemble, Fin.insertNth_apply_succAbove, p, Bool.false_eq_true, ↓reduceIte]
      using hy i

/-- Meeting residual sets densely suffices for the Baire property of a subspace. -/
theorem baire_of_dense_inter {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {e : Y → X} (he : IsEmbedding e) {S : Set X} (hs : S ⊆ range e)
    (h : ∀ M ∈ residual X, Dense (S ∩ M)) : BaireSpace Y := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun f _ hn ↦ ?_
  let U := ⋃ n, f n
  have hm : IsMeagre (e '' U) :=
    he.isInducing.isMeagre_image (isMeagre_iUnion fun n ↦ (hn n).isMeagre)
  obtain ⟨W, hw, hW⟩ := he.isInducing.isOpen_iff.mp (isOpen_interior (s := U))
  apply eq_empty_of_forall_notMem
  intro y hy
  have hyw : e y ∈ W := by
    rw [← hW] at hy
    exact hy
  obtain ⟨x, ⟨hx, hxm⟩, hxw⟩ := (h _ hm).exists_mem_open hw ⟨_, hyw⟩
  obtain ⟨z, rfl⟩ := hs hx
  exact hxm ⟨z, interior_subset (hW ▸ (show z ∈ e ⁻¹' W from hxw)), rfl⟩

/-- All finite powers of the group are Baire. -/
theorem GoodSections.baire (hg : GoodSections r) (hr : Fits q r) (hq : Repeats q) (n : ℕ) :
    BaireSpace (Fin n → Group r) := by
  have he : IsEmbedding (fun x : Fin n → Group r ↦ fun i ↦ (x i).val) :=
    IsEmbedding.piMap (fun _ : Fin n ↦ IsEmbedding.subtypeVal)
  exact baire_of_dense_inter (S := tuples r n) he
    (fun x hx ↦ ⟨fun i ↦ ⟨x i, hx i⟩, rfl⟩) (hg.dense_inter hr hq n)

end TopologyByExample.LuzinBoolean
