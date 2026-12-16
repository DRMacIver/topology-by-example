/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotone
public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Reduction to increasing well-ordered open covers

The reduction uses the cardinal induction in John Mack, Directed covers and
paracompact spaces, Theorem 5, with the shrinking lemma in normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem combine {ι : Type*} {J : ι → Type*} {V : ι → Set X}
    (hv : LocallyFinite V) {U : ∀ i, J i → Set X} (hu : ∀ i, LocallyFinite (U i)) :
    LocallyFinite (fun p : Sigma J ↦ V p.1 ∩ U p.1 p.2) := by
  intro x
  obtain ⟨N, hn, hf⟩ := hv x
  let s := {i | (V i ∩ N).Nonempty}
  choose W hw hg using fun i ↦ hu i x
  refine ⟨N ∩ ⋂ i ∈ s, W i, inter_mem hn ((biInter_mem hf).mpr (fun i _ ↦ hw i)), ?_⟩
  refine (hf.biUnion fun i _ ↦ (hg i).image (Sigma.mk i)).subset ?_
  rintro ⟨i,j⟩ ⟨y, ⟨hy, hy'⟩, hN, hW⟩
  have hi : i ∈ s := ⟨y, hy, hN⟩
  exact mem_biUnion hi ⟨j, ⟨y, hy', mem_iInter₂.mp hW i hi⟩, rfl⟩

/-- In a normal space it suffices to refine increasing well-ordered open covers. -/
theorem paracompact_of_increasing [NormalSpace X]
    (h : ∀ (ι : Type u) [LinearOrder ι] [WellFoundedLT ι], ∀ U : ι → Set X,
      Monotone U → (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
      ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, x ∈ V i) ∧
        LocallyFinite V ∧ ∀ i, V i ⊆ U i) : ParacompactSpace X := by
  classical
  suffices aux : ∀ κ : Cardinal.{u}, ∀ (ι : Type u), #ι = κ → ∀ U : ι → Set X,
      (∀ i, IsOpen (U i)) → ∀ F : Set X, IsClosed F → (∀ x ∈ F, ∃ i, x ∈ U i) →
      ∃ (J : Type u) (V : J → Set X), (∀ j, IsOpen (V j)) ∧ (∀ x ∈ F, ∃ j, x ∈ V j) ∧
        LocallyFinite V ∧ ∀ j, ∃ i, V j ⊆ U i by
    constructor
    intro ι U ho hc
    obtain ⟨J, V, hv, hv', hf, hr⟩ := aux _ ι rfl U ho univ isClosed_univ
      (fun x _ ↦ iUnion_eq_univ_iff.mp hc x)
    exact ⟨J, V, hv, iUnion_eq_univ_iff.mpr fun x ↦ hv' x trivial, hf, hr⟩
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro ι he U ho F hF hc
    subst κ
    cases finite_or_infinite ι with
    | inl hfin => exact ⟨ι, U, ho, hc, locallyFinite_of_finite U, fun i ↦ ⟨i, Subset.rfl⟩⟩
    | inr hinf =>
    obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt ι
    let A (i : ι) := Fᶜ ∪ ⋃ j ≤ i, U j
    have ha : Monotone A := fun _ _ hij ↦ union_subset_union_right _ <|
      iUnion₂_subset fun k hk ↦ subset_iUnion₂ (s := fun i (_ : i ≤ _) ↦ U i) k (hk.trans hij)
    have hao (i) : IsOpen (A i) :=
      hF.isOpen_compl.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j)
    have hac (x) : ∃ i, x ∈ A i := by
      by_cases hx : x ∈ F
      · obtain ⟨i, hi⟩ := hc x hx
        exact ⟨i, .inr (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)⟩
      exact ⟨Classical.arbitrary ι, .inl hx⟩
    obtain ⟨V, hv, hvc, hvf, hva⟩ := h ι A ha hao hac
    obtain ⟨W, hwc, hw, hwv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
      (iUnion_eq_univ_iff.mpr hvc)
    let B (i : ι) := F ∩ closure (W i)
    have hb (i : ι) (x) (hx : x ∈ B i) : ∃ j : Iic i, x ∈ U j := by
      obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp
        ((hva i (hwv i hx.2)).resolve_left fun h' ↦ h' hx.1)
      exact ⟨⟨j,hj⟩, hx'⟩
    choose J T ht htc htf htr using fun i ↦
      ih _ (mk_Iic_lt i he (aleph0_le_mk ι)) _ rfl (fun j : Iic i ↦ U j)
        (fun _ ↦ ho _) (B i) (hF.inter isClosed_closure) (hb i)
    refine ⟨Sigma J, fun p ↦ W p.1 ∩ T p.1 p.2,
      fun p ↦ (hw _).inter (ht _ _), ?_,
      combine (hvf.subset fun i ↦ subset_closure.trans (hwv i)) htf, ?_⟩
    · intro x hx
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hwc x
      obtain ⟨j, hj⟩ := htc i x ⟨hx, subset_closure hi⟩
      exact ⟨⟨i,j⟩, hi, hj⟩
    · rintro ⟨i,j⟩
      obtain ⟨k,hk⟩ := htr i j
      exact ⟨k, inter_subset_right.trans hk⟩

open scoped Function

/-- Countably many disjoint open layers suffice to obtain a precise locally
finite open refinement in a monotonically normal space. -/
theorem refine_disjoint [MonotonicallyNormalSpace X] {ι : Type*} {U : ι → Set X}
    (V : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (V n i))
    (hc : ∀ x, ∃ n i, x ∈ V n i) (hd : ∀ n, Pairwise (Disjoint on V n))
    (hr : ∀ n i, V n i ⊆ U i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have : CountablyParacompactSpace X := countablyParacompact
  let L (n : ℕ) := ⋃ i, V n i
  have hl : ⋃ n, L n = Set.univ := by
    simpa only [L, iUnion_eq_univ_iff, mem_iUnion] using hc
  obtain ⟨T, hto, htc, htf, ht⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range L) (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (ho n))
    (by rwa [sUnion_range])
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_, ⟨n,rfl⟩, hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  obtain ⟨B, hbc, hbo, hb⟩ := exists_iUnion_eq_closure_subset
    (fun t : T ↦ hto _ t.property) htf.point_finite
    (by rwa [iUnion_subtype, sUnion_eq_biUnion.symm])
  let A (t : T) (i : ι) := B t ∩ V (n t) i
  have ha (t : T) : LocallyFinite (A t) := by
    intro x
    by_cases h : x ∈ closure (B t)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t h))
      refine ⟨V (n t) i, (ho _ _).mem_nhds hi, (finite_singleton i).subset ?_⟩
      rintro j ⟨y, hy, hy'⟩
      exact show j = i from by_contra fun hji ↦
        disjoint_left.mp (hd _ hji) hy.2 hy'
    refine ⟨(closure (B t))ᶜ, isClosed_closure.isOpen_compl.mem_nhds h,
      (finite_empty (α := ι)).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact (hy' (subset_closure hy.1)).elim
  refine ⟨fun i ↦ ⋃ t, A t i, fun i ↦ isOpen_iUnion fun t ↦ (hbo t).inter (ho _ _),
    ?_, ?_, fun i ↦ iUnion_subset fun t ↦ inter_subset_right.trans (hr _ i)⟩
  · intro x
    obtain ⟨t, hx⟩ := iUnion_eq_univ_iff.mp hbc x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t (subset_closure hx)))
    exact ⟨i, mem_iUnion.mpr ⟨t, hx, hi⟩⟩
  · have hf : LocallyFinite B := htf.subset fun t ↦ subset_closure.trans (hb t)
    intro x
    obtain ⟨N, hN, hfin⟩ := combine hf ha x
    refine ⟨N, hN, (hfin.image (fun p ↦ p.2)).subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    obtain ⟨t, ht'⟩ := mem_iUnion.mp hy
    exact ⟨⟨t,i⟩, ⟨y, ⟨ht'.1, ht'⟩, hy'⟩, rfl⟩

end TopologyByExample.MonotoneCover
