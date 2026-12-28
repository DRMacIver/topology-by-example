/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaClosedFamilies
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Bounds from the least size of an empty intersection

Enumerate a smallest subfamily of a maximal closed family with empty
intersection. An ultrafilter extending the family takes any map into
a proper initial segment to a constant on some member. This gives
bounds even for functions of countably many small indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.DeltaSetSpace

universe u

/-- A well-ordered family with no common point, large enough that even
functions on sequences in an initial segment have bounded range. -/
structure LongFamily (X I : Type u) [TopologicalSpace X] [LinearOrder I] where
  /-- A closed family. -/
  C : I → Set X
  /-- Closedness of the members. -/
  closed : ∀ i, IsClosed (C i)
  /-- Points witnessing the intersection of each initial segment. -/
  x : I → X
  /-- Each chosen point belongs to all the earlier sets. -/
  mem : ∀ i j, i ≤ j → x j ∈ C i
  /-- An index witnessing omission of a point. -/
  r : X → I
  /-- Every point is omitted by its assigned member. -/
  miss : ∀ y, y ∉ C (r y)
  /-- Strict bounds on all sequences. -/
  bound : ∀ f : ℕ → I, ∃ j, ∀ n, f n < j
  /-- Strict bounds on maps from sequences in an initial segment. -/
  boundSeq : ∀ i : I, ∀ f : (ℕ → Iic i) → I, ∃ j, ∀ s, f s < j

namespace FreeFamily

variable {X : Type u} [TopologicalSpace X] [CountablyCompactSpace X] (M : FreeFamily X)

/-- A least cardinal witness to the empty intersection. -/
theorem least : ∃ κ : Cardinal.{u}, ℵ₀ < κ ∧
    (∃ S ⊆ M.sets, #S = κ ∧ ⋂₀ S = ∅) ∧
    ∀ S ⊆ M.sets, #S < κ → ⋂₀ S ∈ M.sets := by
  let K := {κ : Cardinal.{u} | ∃ S ⊆ M.sets, #S = κ ∧ ⋂₀ S = ∅}
  have hk : K.Nonempty := by
    refine ⟨_, M.sets, Subset.rfl, rfl, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    obtain ⟨C, hc, hn⟩ := M.free x
    exact hn (mem_sInter.mp hx C hc)
  obtain ⟨S, hs, he, hh⟩ := (csInf_mem hk : sInf K ∈ K)
  have hlt : ℵ₀ < sInf K := by
    by_contra! h
    have : Countable S := mk_le_aleph0_iff.mp (he.le.trans h)
    have hn := M.countable_inter (fun C : S ↦ C.val) fun C ↦ hs C.property
    rw [sInter_eq_iInter] at hh
    exact hn.ne_empty hh
  refine ⟨_, hlt, csInf_mem hk, fun A ha h ↦ ?_⟩
  by_contra hn
  obtain ⟨C, hc, hd⟩ := M.maximal _ (isClosed_sInter fun _ h ↦ M.closed _ (ha h)) hn
  have hr : #(insert C A : Set (Set X)) < sInf K :=
    mk_insert_le.trans_lt (add_lt_of_lt hlt.le h (one_lt_aleph0.trans hlt))
  exact hr.not_ge (csInf_le' (show #(insert C A : Set (Set X)) ∈ K from
    ⟨_, insert_subset hc ha, rfl, by rw [sInter_insert, inter_comm, hd.inter_eq]⟩))

omit [CountablyCompactSpace X] in
private theorem small_inter {κ : Cardinal.{u}}
    (hk : ∀ S ⊆ M.sets, #S < κ → ⋂₀ S ∈ M.sets)
    {I : Type u} (hi : #I < κ) (C : I → Set X) (hc : ∀ i, C i ∈ M.sets) :
    (⋂ i, C i) ∈ M.sets := by
  rw [← sInter_range]
  exact hk _ (range_subset_iff.mpr hc) (mk_range_le.trans_lt hi)

private theorem concentrate (hd : DeltaSetSpace X) {u : Ultrafilter X}
    (hu : M.sets ⊆ u.sets) {κ : Cardinal.{u}}
    (hk : ∀ S ⊆ M.sets, #S < κ → ⋂₀ S ∈ M.sets)
    {I : Type u} (hi : #I < κ) (f : X → I) : ∃ i, {x | f x = i} ∈ u := by
  classical
  let P := {i | ∀ C ∈ M.sets, ∃ x ∈ C, f x = i}
  have hn (i : I) : ∃ C ∈ M.sets, ∀ x ∈ C, f x = i → i ∈ P := by
    by_cases h : i ∈ P
    · exact ⟨_, M.univ_mem, fun _ _ _ ↦ h⟩
    change ¬∀ C ∈ M.sets, ∃ x ∈ C, f x = i at h
    push Not at h
    obtain ⟨C, hc, hh⟩ := h
    exact ⟨C, hc, fun x hx h ↦ (hh x hx h).elim⟩
  choose C hc hm using hn
  have h : (⋂ i, C i) ∈ (u : Filter X) := hu (M.small_inter hk hi C hc)
  have h' : (⋃ i ∈ P, {x | f x = i}) ∈ u :=
    mem_of_superset h fun x hx ↦ mem_iUnion₂.mpr ⟨f x, hm _ x (mem_iInter.mp hx _) rfl, rfl⟩
  obtain ⟨i, -, hi⟩ := (Ultrafilter.finite_biUnion_mem_iff (M.finite_fibres hd f)).mp h'
  exact ⟨i, hi⟩

omit [TopologicalSpace X] [CountablyCompactSpace X] in
private theorem bound_by_concentration {I Y : Type*} [LinearOrder I] (r : X → I)
    (u : Ultrafilter X) (hr : ∀ i, {x | i < r x} ∈ u)
    (h : ∀ f : X → Y, ∃ y, {x | f x = y} ∈ u) (g : Y → I) : ∃ i, ∀ y, g y < i := by
  by_contra! hn
  choose f hf using fun x ↦ hn (r x)
  obtain ⟨y, hy⟩ := h f
  obtain ⟨x, hx, he⟩ := Filter.nonempty_of_mem
    (inter_mem (show {x | g y < r x} ∈ (u : Filter X) from hr (g y)) hy)
  exact (show g y < r x from hx).not_ge ((hf x).trans_eq (congrArg g he))

include M in
/-- A least subfamily with empty intersection gives a long family in a Δ-space. -/
theorem longFamily (hd : DeltaSetSpace X) :
    ∃ (I : Type u) (_ : LinearOrder I) (_ : WellFoundedLT I), Nonempty (LongFamily X I) := by
  classical
  obtain ⟨κ, hκ, ⟨S, hs, he, hn⟩, hk⟩ := M.least
  let I := κ.ord.ToType
  have hi : #I = κ := mk_ord_toType κ
  obtain ⟨e⟩ : Nonempty (I ≃ S) := Cardinal.eq.mp (hi.trans he.symm)
  have hlt (i : I) : #(Iic i) < κ := by
    refine (Cardinal.mk_Iic_lt i ?_ (hi.symm ▸ hκ.le)).trans_eq hi
    exact (congrArg Cardinal.ord hi).trans (Ordinal.type_toType _).symm
  let C (i : I) := (e i).val
  have hc (i : I) : C i ∈ M.sets := hs (e i).property
  have hn' (x : X) : ∃ i, x ∉ C i := by
    by_contra! h
    have hm : x ∈ ⋂₀ S := by
      apply mem_sInter.mpr
      intro D hD
      obtain ⟨i, he⟩ := e.surjective ⟨D, hD⟩
      simpa only [C, he] using h i
    exact hn.subset hm
  choose r hr using hn'
  have hle (i : I) : (⋂ j : Iic i, C j.val) ∈ M.sets :=
    M.small_inter hk (hlt i) _ fun _ ↦ hc _
  choose x hx using fun i ↦ M.nonempty _ (hle i)
  obtain ⟨u, hu⟩ := M.extension
  have : CountableInterFilter (u : Filter X) := M.countable_complete hd hu
  have hru (i : I) : {x | i < r x} ∈ u := by
    refine mem_of_superset (show (⋂ j : Iic i, C j.val) ∈ (u : Filter X) from hu (hle i))
      fun y hy ↦ show i < r y from lt_of_not_ge fun he ↦ hr y ?_
    exact mem_iInter.mp hy ⟨r y, he⟩
  refine ⟨I, inferInstance, inferInstance, ⟨C, fun i ↦ M.closed _ (hc i), x,
    fun i j hij ↦ mem_iInter.mp (hx j) ⟨i, hij⟩, r, hr,
    bound_by_concentration r u hru ?_, fun i ↦ bound_by_concentration r u hru ?_⟩⟩
  · intro f
    by_contra! h
    have h' : (⋂ n, {x | f x = n}ᶜ) ∈ (u : Filter X) :=
      countable_iInter_mem.mpr fun n ↦ Ultrafilter.compl_mem_iff_notMem.mpr (h n)
    obtain ⟨y, hy⟩ := Filter.nonempty_of_mem h'
    exact mem_iInter.mp hy (f y) rfl
  intro f
  choose a ha using fun n ↦ M.concentrate hd hu hk (hlt i) fun x ↦ f x n
  have h' : (⋂ n, {x | f x n = a n}) ∈ (u : Filter X) :=
    countable_iInter_mem.mpr ha
  exact ⟨a, mem_of_superset h' fun _ hx ↦ funext (mem_iInter.mp hx)⟩

end FreeFamily

end TopologyByExample.DeltaSetSpace
