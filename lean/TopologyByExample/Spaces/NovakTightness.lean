/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Novak's space does not have countable tightness

Choose a selected point on each row of a partition of the naturals and a further
selected point in the closure of that sequence. It lies in the closure of selected
points supported on sets finite in each row. A diagonal union captures any countably
many such supports modulo finite sets, while remaining finite in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NovakSpace

private def Thin (S : Set ℕ) : Prop :=
  ∀ n, (S ∩ fibreIndex ⁻¹' {n}).Finite

private theorem thin_diagonal (S : ℕ → Set ℕ) (h : ∀ i, Thin (S i)) :
    ∃ T : Set ℕ, Thin T ∧ ∀ i, (S i \ T).Finite := by
  let T := {m | ∃ i ≤ fibreIndex m, m ∈ S i}
  refine ⟨T, fun n ↦ ?_, fun i ↦ ?_⟩
  · have hf := (finite_Iic n).biUnion (t := fun i ↦ S i ∩ fibreIndex ⁻¹' {n})
      fun i _ ↦ h i n
    refine hf.subset ?_
    rintro m ⟨⟨i, hi, hm⟩, hn⟩
    exact mem_iUnion₂.mpr ⟨i, hi.trans_eq (show fibreIndex m = n from hn), hm, hn⟩
  · have hf := (finite_Iio i).biUnion (t := fun n ↦ S i ∩ fibreIndex ⁻¹' {n})
      fun n _ ↦ h i n
    refine hf.subset ?_
    rintro m ⟨hm, hmt⟩
    have hlt : fibreIndex m < i := lt_of_not_ge fun he ↦ hmt ⟨i, he, hm⟩
    exact mem_iUnion₂.mpr ⟨fibreIndex m, hlt, hm, rfl⟩

private theorem exists_thin_subset {E : Set ℕ} (hE : (fibreIndex '' E).Infinite) :
    ∃ T ⊆ E, T.Infinite ∧ Thin T := by
  let I := fibreIndex '' E
  choose x hx he using fun i : I ↦ show ∃ m ∈ E, fibreIndex m = i.val from i.property
  have hi : Function.Injective x := by
    intro i j hij
    exact Subtype.ext ((he i).symm.trans ((congrArg fibreIndex hij).trans (he j)))
  have : Infinite I := hE.to_subtype
  refine ⟨range x, range_subset_iff.mpr hx, infinite_range_of_injective hi, fun n ↦ ?_⟩
  apply Set.Subsingleton.finite
  rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
  have hij : fibreIndex (x i) = fibreIndex (x j) :=
    (show fibreIndex (x i) = n from hi).trans (show fibreIndex (x j) = n from hj).symm
  exact congrArg x (Subtype.ext ((he i).symm.trans (hij.trans (he j))))

private theorem selected_on {T : Set ℕ} (hT : T.Infinite) : ∃ q ∈ selected, T ∈ q := by
  obtain ⟨q, hq, hqc, -⟩ := meets_accumulation
    ⟨(pure : ℕ → Ultrafilter ℕ) '' T, (to_countable T).image _,
      hT.image Ultrafilter.pure_injective.injOn⟩
  refine ⟨q, hq, closure_minimal ?_ (ultrafilter_isClosed_basic T) hqc⟩
  rintro _ ⟨_, hm, rfl⟩
  exact hm

private def witnesses : Set Carrier :=
  {q | q.val ∈ selected ∧ ∃ T ∈ q.val, Thin T}

private theorem mem_closure_witnesses {p : Carrier}
    (hp : ∀ E ∈ p.val, (fibreIndex '' E).Infinite) : p ∈ closure witnesses := by
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  apply mem_closure_iff_nhds.mpr
  intro U hU
  obtain ⟨_, ⟨E, rfl⟩, hE, hEU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  obtain ⟨T, hTE, hTI, hT⟩ := exists_thin_subset (hp E hE)
  obtain ⟨q, hq, hTq⟩ := selected_on hTI
  exact ⟨q, hEU (mem_of_superset hTq hTE),
    ⟨q, Or.inr hq⟩, ⟨hq, T, hTq, hT⟩, rfl⟩

private theorem thin_of_countable_closure {p : Carrier} {C : Set Carrier}
    (hC : C ⊆ witnesses) (hc : C.Countable) (hp : p ∈ closure C) :
    ∃ T ∈ p.val, Thin T := by
  have hne : C.Nonempty := by
    obtain ⟨x, _, hx⟩ := mem_closure_iff.mp hp univ isOpen_univ (mem_univ _)
    exact ⟨x, hx⟩
  obtain ⟨q, he⟩ := hc.exists_eq_range hne
  choose S hS ht using fun n ↦ (hC (he.symm ▸ mem_range_self n : q n ∈ C)).2
  obtain ⟨T, hT, hd⟩ := thin_diagonal S ht
  refine ⟨T, ?_, hT⟩
  refine closure_minimal ?_ ((ultrafilter_isClosed_basic T).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : Carrier → Ultrafilter ℕ))) hp
  intro y hy
  have hys := (hC hy).1
  obtain ⟨n, rfl⟩ := he ▸ hy
  change T ∈ (q n).val
  by_contra hn
  exact selected_notMem_finite hys (hd n)
    (inter_mem (hS n) (Ultrafilter.compl_mem_iff_notMem.mpr hn))

/-- Novak's space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace Carrier := by
  intro h
  choose c hcs hc using exists_selected_fibre
  have hi : Function.Injective c := by
    intro n m he
    have hm := hc m
    rw [← he] at hm
    obtain ⟨_, hn, hm⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hc n) hm)
    exact hn.symm.trans hm
  obtain ⟨p, hp, hpc, hpn⟩ :=
    meets_accumulation ⟨range c, countable_range c, infinite_range_of_injective hi⟩
  have hrows (E : Set ℕ) (hE : E ∈ p) : (fibreIndex '' E).Infinite := by
    intro hf
    have hsub : {u : Ultrafilter ℕ | E ∈ u} ∩ range c ⊆ c '' (fibreIndex '' E) := by
      rintro _ ⟨hu, n, rfl⟩
      obtain ⟨m, hm, hmn⟩ := Ultrafilter.nonempty_of_mem (inter_mem hu (hc n))
      exact ⟨n, ⟨m, hm, hmn⟩, rfl⟩
    have hcl := (ultrafilter_isOpen_basic E).inter_closure ⟨hE, hpc⟩
    exact hpn ((hf.image c).subset hsub |>.isClosed.closure_subset hcl).2
  let x : Carrier := ⟨p, Or.inr hp⟩
  obtain ⟨C, hC, hcC, hx⟩ := h.out witnesses x (mem_closure_witnesses hrows)
  obtain ⟨T, hTp, hT⟩ := thin_of_countable_closure hC hcC hx
  have hcompl : Tᶜ ∈ p := by
    refine closure_minimal ?_ (ultrafilter_isClosed_basic Tᶜ) hpc
    rintro _ ⟨n, rfl⟩
    exact Ultrafilter.compl_mem_iff_notMem.mpr fun ht ↦
      selected_notMem_finite (hcs n) (hT n) (inter_mem ht (hc n))
  exact Ultrafilter.compl_mem_iff_notMem.mp hcompl hTp

end TopologyByExample.NovakSpace
