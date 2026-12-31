/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmetaCover
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Countable covers avoiding a nonconvergent ultrafilter

Countable paracompactness forces a countably complete ultrafilter on the
index set of any discrete obstruction to the existence of a countable cover.
Smallness of the support of the original ultrafilter already suffices to rule
this out, even when the index set is large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SubmetaCover

universe u

variable {X : Type u} [TopologicalSpace X] {p : Ultrafilter X}

/-- Cover a set by countably many open sets outside an ultrafilter. -/
@[expose] def Avoids (p : Ultrafilter X) (S : Set X) : Prop := Covered (· ∉ p) S

variable [CountablyParacompactSpace X]

private theorem avoids_some {E : ℕ → Set X} (hc : ∀ n, IsClosed (E n))
    (hm : Antitone E) (he : ⋂ n, E n = ∅) (p : Ultrafilter X) :
    ∃ n, Avoids p (E n) := by
  obtain ⟨G, ho, hs, hi⟩ :=
    countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp
      (inferInstance : CountablyParacompactSpace X) E hc hm he
  by_cases h : ∀ n, G n ∈ p
  · have hz : Covered (· ∉ p) (⋃ n, (closure (G n))ᶜ) := by
      refine Covered.iUnion fun n ↦ Covered.single isClosed_closure.isOpen_compl ?_
      exact fun hn ↦ Ultrafilter.compl_mem_iff_notMem.mp hn (mem_of_superset (h n) subset_closure)
    rw [← compl_iInter, hi, compl_empty] at hz
    exact ⟨0, hz.mono (subset_univ _)⟩
  obtain ⟨n, hn⟩ := not_forall.mp h
  exact ⟨n, (Covered.single (P := (· ∉ p)) (ho n) hn).mono (hs n)⟩

section Indices

variable {I : Type u} {C : I → Set X}

/-- A discrete family which cannot be covered concentrates along a
countably complete ultrafilter on its indices. -/
private theorem index_filter (hc : ∀ i, IsClosed (C i))
    (hd : DiamondMetaLindelof.IsDiscreteFamily C) {J : Set I}
    (hJ : ¬ Avoids p (⋃ i ∈ J, C i)) :
    ∃ q : Ultrafilter I, CountableInterFilter (q : Filter I) ∧
      ∀ A ∈ q, ¬ Avoids p (⋃ i ∈ J ∩ A, C i) := by
  let f : Filter I := {
    sets := {A | Avoids p (⋃ i ∈ J \ A, C i)}
    univ_sets := by
      simp only [mem_ofPred_eq, sdiff_univ, biUnion_empty]
      exact Covered.single isOpen_empty (empty_notMem _)
    sets_of_superset := fun h hs ↦ Covered.mono h (biUnion_mono (sdiff_subset_sdiff_right hs)
      fun _ _ ↦ subset_rfl)
    inter_sets := fun {A B} ha hb ↦ by
      simp only [mem_ofPred_eq, sdiff_inter, biUnion_union]
      exact Covered.union ha hb }
  have hf : f.NeBot := by
    refine ⟨fun h ↦ hJ ?_⟩
    have he : Avoids p (⋃ i ∈ J \ ∅, C i) := empty_mem_iff_bot.mpr h
    simpa using he
  let q := Ultrafilter.of f
  have hq : (q : Filter I) ≤ f := Ultrafilter.of_le _
  have large (A : Set I) (hA : A ∈ q) : ¬ Avoids p (⋃ i ∈ J ∩ A, C i) := by
    intro h
    suffices hc : Aᶜ ∈ q from Ultrafilter.compl_mem_iff_notMem.mp hc hA
    apply hq
    change Avoids p (⋃ i ∈ J \ Aᶜ, C i)
    rwa [sdiff_compl]
  refine ⟨q, ⟨fun S hs hsq ↦ ?_⟩, large⟩
  rcases S.eq_empty_or_nonempty with rfl | hn
  · simp
  obtain ⟨s, rfl⟩ := hs.exists_eq_range hn
  rw [sInter_range]
  by_contra h
  let B (n : ℕ) := (⋂ j ≤ n, s j) ∩ (⋂ j, s j)ᶜ
  have hb (n) : B n ∈ q := inter_mem ((biInter_mem (finite_Iic n)).mpr
    fun j _ ↦ hsq _ (mem_range_self j)) (Ultrafilter.compl_mem_iff_notMem.mpr h)
  let E (n : ℕ) := ⋃ i ∈ J ∩ B n, C i
  have hm : Antitone E := by
    intro m n hmn
    refine biUnion_mono (inter_subset_inter Subset.rfl
      (inter_subset_inter ?_ Subset.rfl)) fun _ _ ↦ subset_rfl
    exact biInter_mono (Iic_subset_Iic.mpr hmn) fun _ _ ↦ subset_rfl
  have he : ⋂ n, E n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
    apply hi.2.2
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
    rw [unique_index hd hxi hxj]
    exact mem_iInter₂.mp hj.2.1 n le_rfl
  obtain ⟨n, hn⟩ := avoids_some (fun n ↦ closed_union hc hd _) hm he p
  exact large _ (hb n) hn

/-- If the support or the index set is below the first measurable,
a large subfamily of the assigned open sets has a common trace or
is concentrated on a single member. -/
private theorem of_trace (hc : ∀ i, IsClosed (C i))
    (hd : DiamondMetaLindelof.IsDiscreteFamily C)
    (h : BelowMeasurable I ∨ ∃ D ∈ p, BelowMeasurable D)
    (J : Set I) (ho : ∀ i ∈ J, ∃ U, IsOpen U ∧ U ∉ p ∧ C i ⊆ U) :
    Avoids p (⋃ i ∈ J, C i) := by
  classical
  by_contra hJ
  obtain ⟨q, hq, large⟩ := index_filter hc hd hJ
  have ex (i : I) : ∃ U, IsOpen U ∧ U ∉ p ∧ (i ∈ J → C i ⊆ U) := by
    by_cases hi : i ∈ J
    · obtain ⟨U, hU, hUp, hs⟩ := ho i hi
      exact ⟨U, hU, hUp, fun _ ↦ hs⟩
    exact ⟨∅, isOpen_empty, empty_notMem _, fun h ↦ (hi h).elim⟩
  choose U hu hp hs using ex
  rcases h with hi | ⟨D, hD, hd⟩
  · obtain ⟨i, hi⟩ := hi.out q hq
    refine large _ hi ((Covered.single (P := (· ∉ p)) (hu i) (hp i)).mono ?_)
    exact iUnion₂_subset fun j hj ↦ (show j = i from hj.2) ▸ hs j hj.1
  obtain ⟨T, ht⟩ := BelowMeasurable.fiber q hq (BelowMeasurable.powerset hd)
    (fun i ↦ (Subtype.val : D → X) ⁻¹' U i)
  let A := {i | (Subtype.val : D → X) ⁻¹' U i = T}
  have hm : A ∈ q := ht
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem hm
  have hn : (⋃ i ∈ A, U i) ∉ p := by
    intro hw
    refine hp a (mem_of_superset (inter_mem hD hw) fun x hx ↦ ?_)
    obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp hx.2
    change (⟨x, hx.1⟩ : D) ∈ (Subtype.val : D → X) ⁻¹' U a
    rw [show (Subtype.val : D → X) ⁻¹' U a = T from ha,
      ← show (Subtype.val : D → X) ⁻¹' U i = T from hi]
    exact hix
  refine large A hm ((Covered.single (P := (· ∉ p))
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i) hn).mono ?_)
  exact iUnion₂_subset fun i hi ↦ subset_iUnion₂_of_subset i hi.2 (hs i hi.1)

end Indices

/-- Cover the space by countably many open sets outside a nonconvergent
ultrafilter. It suffices that it have small support, or that the space
be T₁ with small closed discrete subspaces. -/
theorem of_nonlimit [SubmetacompactSpace X] (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x)
    (h : (∃ D ∈ p, BelowMeasurable D) ∨
      (T1Space X ∧ ∀ D : Set X, IsClosed D → IsDiscrete D → BelowMeasurable D)) :
    Avoids p univ := by
  refine of_discrete (P := (· ∉ p)) (fun hs hv hu ↦ hv (mem_of_superset hu hs)) ?_
    isClosed_univ ?_
  · intro I C hc he hd
    refine of_trace hc hd (Or.symm (h.imp_right fun ht ↦ ?_))
    have := ht.1
    obtain ⟨f, hi, hfc, hfd⟩ := representatives he hd
    exact BelowMeasurable.of_injective
      (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg Subtype.val h))
      (ht.2 _ hfc hfd)
  intro x _
  have hx := hn x
  rw [le_nhds_iff] at hx
  push Not at hx
  obtain ⟨U, hU, ho, hp⟩ := hx
  exact ⟨U, ho, hp, hU⟩

end TopologyByExample.SubmetaCover
