/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LinkedPress
public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# A compact cover argument for a ternary operation

For each index i suppose m(xᵢ,y,y) and m(y,y,xᵢ) lie in Uᵢ for every y
in a common compact set K containing all the xᵢ. For each last index k
cover K by finitely many pieces whose points u,v satisfy m(u,v,xₖ) ∈ Uₖ.
Keep an earlier index from each piece containing one. Pressing down
makes this finite set constant on an uncountable subfamily.

Another finite cover at all the retained indices produces j < k with
m(xᵢ,xⱼ,xₖ) ∈ Uᵢ for each retained i. Now take i from the piece for k
containing xⱼ. This gives the required common point of Uᵢ and Uₖ.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Cardinal Order TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TernaryCover

open WeakPrecaliber

variable {X : Type} [TopologicalSpace X]

private theorem pieces {K : Set X} (hc : IsCompact K) {W : Set (X × X)}
    (ho : IsOpen W) (hw : ∀ x ∈ K, (x, x) ∈ W) :
    ∃ F : Finset K, ∃ D : K → Set X,
      (∀ a : K, D a ×ˢ D a ⊆ W) ∧ ∀ x ∈ K, ∃ a ∈ F, x ∈ D a := by
  choose D hd hx hsub using fun a : K => exists_nhds_square (ho.mem_nhds (hw a a.property))
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover D hd
    (fun x h => mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  refine ⟨F, D, hsub, fun x h => ?_⟩
  obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp (hf h)
  exact ⟨a, ha, h⟩

variable {I : Type} [LinearOrder I] {B : Set I} {K : Set X}

private theorem representatives (hc : IsCompact K) (x : I → X) (hx : ∀ i ∈ B, x i ∈ K)
    (k : I) {W : Set (X × X)} (ho : IsOpen W) (hw : ∀ y ∈ K, (y, y) ∈ W) :
    ∃ R : Finset I, (∀ i ∈ R, i ∈ B ∧ i < k) ∧
      ∀ j ∈ B, j < k → ∃ i ∈ R, (x i, x j) ∈ W := by
  classical
  obtain ⟨F, D, hD, hf⟩ := pieces hc ho hw
  let A := {a : F | ∃ i ∈ B, i < k ∧ x i ∈ D a.val}
  choose f hB hlt hm using fun a : A => a.property
  have hfin := Set.finite_range f
  refine ⟨hfin.toFinset, ?_, fun j hj hjk => ?_⟩
  · intro i hi
    obtain ⟨a, rfl⟩ := hfin.mem_toFinset.mp hi
    exact ⟨hB a, hlt a⟩
  obtain ⟨a, ha, hja⟩ := hf _ (hx j hj)
  let b : A := ⟨⟨a, ha⟩, j, hj, hjk, hja⟩
  exact ⟨f b, hfin.mem_toFinset.mpr (mem_range_self b), hD a ⟨hm b, hja⟩⟩

variable [WellFoundedLT I] [IsRegularCardinalOrder I]

private theorem meet (h : ℵ₀ < #I) (hb : #B = #I) (hc : IsCompact K)
    (x : I → X) (hx : ∀ i ∈ B, x i ∈ K) (U : I → Set X) (hu : ∀ i, IsOpen (U i))
    (m : X → X → X → X)
    (hr : ∀ z, Continuous (fun p : X × X => m p.1 p.2 z))
    (hl : ∀ z, Continuous (fun p : X × X => m z p.1 p.2))
    (hm : ∀ i ∈ B, ∀ y ∈ K, m (x i) y y ∈ U i ∧ m y y (x i) ∈ U i) :
    ∃ i k, i < k ∧ (U i ∩ U k).Nonempty := by
  classical
  choose! R hR hrep using fun k (hk : k ∈ B) => representatives hc x hx k
    ((hu k).preimage (hr (x k))) (fun y hy => (hm k hk y hy).2)
  obtain ⟨C, hcB, hC, P, hp⟩ := pressFinite h hb R hR
  obtain ⟨a, ha⟩ := (aleph0_le_mk_set.mp (h.le.trans hC.ge)).nonempty
  have ht (i : I) (hi : i ∈ P) : i ∈ B :=
    (hR a (hcB ha) i ((hp a ha).symm ▸ hi)).1
  let W := ⋂ i ∈ P, {p : X × X | m (x i) p.1 p.2 ∈ U i}
  have ho : IsOpen W := isOpen_biInter_finset fun i _ => (hu i).preimage (hl (x i))
  have hw : ∀ y ∈ K, (y, y) ∈ W :=
    fun y hy => mem_iInter₂.mpr fun i hi => (hm i (ht i hi) y hy).1
  obtain ⟨F, D, hd, hf⟩ := pieces hc ho hw
  obtain ⟨T, ht, hT, b, hb⟩ := thin h ((lt_aleph0_of_finite (↥F)).trans h) hC
    (fun j b => x j ∈ D b.val) (by
      intro j hj
      obtain ⟨b, hb, hbj⟩ := hf _ (hx j (hcB hj))
      exact ⟨⟨b, hb⟩, hbj⟩)
  obtain ⟨j, hj⟩ := (aleph0_le_mk_set.mp (h.le.trans hT.ge)).nonempty
  have hbig : ¬ T ⊆ Iic j :=
    fun hs => (mk_Iic_lt j ord_cardinalMk h.le).not_ge (hT.ge.trans (mk_le_mk_of_subset hs))
  obtain ⟨k, hk, hkj⟩ := not_subset.mp hbig
  obtain ⟨i, hi, hmem⟩ := hrep k (hcB (ht hk)) j (hcB (ht hj)) (lt_of_not_ge hkj)
  have hW : (x j, x k) ∈ W := hd b ⟨hb j hj, hb k hk⟩
  exact ⟨i, k, (hR k (hcB (ht hk)) i hi).2, m (x i) (x j) (x k),
    mem_iInter₂.mp hW i ((hp k (ht hk)) ▸ hi), hmem⟩

/-- The countable family need control the ternary operation only at points
on the two partial diagonals (x,y,y) and (y,y,x). -/
public theorem countableCellularity (m : X → X → X → X)
    (hr : ∀ z, Continuous (fun p : X × X => m p.1 p.2 z))
    (hl : ∀ z, Continuous (fun p : X × X => m z p.1 p.2))
    (C : Set (Set X)) (hc : C.Countable) (hK : ∀ D ∈ C, IsCompact D)
    (hm : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ D ∈ C, x ∈ D ∧ ∀ y ∈ D, m x y y ∈ U ∧ m y y x ∈ U) :
    topCellularity X ≤ ℵ₀ := by
  classical
  refine csSup_le' ?_
  rintro _ ⟨A, ho, hd, rfl⟩
  by_contra! hu
  let J := (ℵ₁ : Cardinal.{0}).out
  have he : #J = ℵ₁ := mk_out _
  obtain ⟨f⟩ : Nonempty (J ↪ A) := he.le.trans (aleph_one_le_iff.mpr hu)
  have h : ℵ₀ < #J := by rw [he]; exact aleph0_lt_aleph_one
  have hreg : (#J).IsRegular := by rw [he]; exact isRegular_aleph_one
  obtain ⟨lo, wf, ht⟩ := exists_ord_eq_type_lt J
  have : IsRegularCardinalOrder J :=
    ⟨by rw [← Ordinal.cof_type, ← ht, hreg.cof_ord]⟩
  let U (i : J) := (f i).val
  have hU (i : J) : IsOpen (U i) ∧ (U i).Nonempty := ho _ (f i).property
  choose x hx using fun i => (hU i).2
  obtain ⟨B, _, hb, D, hD⟩ := thin h ((le_aleph0_iff_set_countable.mpr hc).trans_lt h)
    mk_univ (fun i D => x i ∈ D.val ∧ ∀ y ∈ D.val, m (x i) y y ∈ U i ∧ m y y (x i) ∈ U i)
    (by
      intro i _
      obtain ⟨E, hE, hxe, he⟩ := hm _ _ (hU i).1 (hx i)
      exact ⟨⟨E, hE⟩, hxe, he⟩)
  obtain ⟨i, k, hik, z, hzi, hzk⟩ := meet h hb (hK _ D.property) x
    (fun i hi => (hD i hi).1) U (fun i => (hU i).1) m hr hl (fun i hi => (hD i hi).2)
  have hne : (f i).val ≠ (f k).val := fun he => hik.ne (f.injective (Subtype.ext he))
  exact Set.disjoint_left.mp (hd (f i).property (f k).property hne) hzi hzk

end TopologyByExample.OpenProblems.Resolved.TernaryCover
