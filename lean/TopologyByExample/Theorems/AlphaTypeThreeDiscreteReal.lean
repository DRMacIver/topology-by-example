/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeDeltaReal
public import TopologyByExample.Theorems.DiscreteCovers
import all TopologyByExample.Theorems.AlphaTypeThreeDeltaCover
import all TopologyByExample.Theorems.AlphaTypeThreeDeltaReal

/-!
# Realcompactness of normal countably metacompact σ-discrete spaces

The auxiliary ultrafilter extending the family of closed sets near a
real-convergent ultrafilter must concentrate on a closed discrete set.
Countable metacompactness then gives countable completeness on that set.
Thus it suffices that every closed discrete set have cardinality below
every measurable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaDiscreteSpace

open DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

/-- Transferring the closed members also transfers limits of continuous
real functions, as the real line has closed neighbourhood bases. -/
private theorem real_near {p q : Ultrafilter X}
    (hp : RealConvergent (p : Filter X)) (hq : ∀ F, Near p F → F ∈ q) :
    RealConvergent (q : Filter X) := by
  intro f
  obtain ⟨z, hz⟩ := hp f
  refine ⟨z, fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  have hm : f ⁻¹' V ∈ p := hz hv
  have hn : f ⁻¹' V ∈ q := hq _ ⟨hc.preimage f.continuous, fun _ _ h ↦ mem_of_superset hm h⟩
  exact mem_of_superset hn (preimage_mono hs)

/-- An open member of the auxiliary ultrafilter contains a closed member. -/
private theorem refine_open {p q : Ultrafilter X} (hq : ∀ F, Near p F → F ∈ q)
    {U : Set X} (hu : IsOpen U) (hm : U ∈ q) : ∃ F, IsClosed F ∧ F ∈ q ∧ F ⊆ U := by
  have ha : ∃ V, IsOpen V ∧ Uᶜ ⊆ V ∧ V ∉ p := by
    by_contra! h
    have hn := hq _ ⟨hu.isClosed_compl, h⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp hn hm
  obtain ⟨V, hv, hs, hp⟩ := ha
  have hn : Vᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hp
  exact ⟨_, hv.isClosed_compl, hq _ ⟨hv.isClosed_compl, fun _ _ h ↦ mem_of_superset hn h⟩,
    compl_subset_comm.mp hs⟩

variable [NormalSpace X] [CountablyMetacompactSpace X]

/-- Countable families of closed members of the auxiliary ultrafilter
have a common point. -/
private theorem closed_inter {q : Ultrafilter X} (hq : RealConvergent (q : Filter X))
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hm : ∀ n, F n ∈ q) :
    ∃ x, ∀ n, x ∈ F n := by
  by_contra! h
  refine meets_cover hq ⟨fun n ↦ (F n)ᶜ, fun n ↦ ⟨(hc n).isOpen_compl, ?_⟩,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (h x)⟩
  exact fun h' ↦ Ultrafilter.compl_mem_iff_notMem.mp h' (hm n)

variable [T1Space X] [SigmaDiscreteSpace X]

/-- One discrete layer belongs to the auxiliary ultrafilter.
Since the layer is locally closed, we can refine it to a closed member. -/
private theorem closed_layer {p q : Ultrafilter X} (hp : RealConvergent (q : Filter X))
    (hq : ∀ F, Near p F → F ∈ q) : ∃ D, IsClosed D ∧ IsDiscrete D ∧ D ∈ q := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have hm : ∃ n, D n ∈ q := by
    by_contra! h
    have ha (n : ℕ) : ∃ F, IsClosed F ∧ F ∈ q ∧ F ⊆ (D n)ᶜ := by
      by_cases hc : closure (D n) ∈ q
      · have ho := (hd n).isLocallyClosed.isOpen_coborder
        have hb : (coborder (D n))ᶜ ∈ q := by
          refine Ultrafilter.compl_mem_iff_notMem.mpr fun hb ↦ h n ?_
          rw [← closure_inter_coborder (s := D n)]
          exact inter_mem hc hb
        exact ⟨_, ho.isClosed_compl, hb, compl_subset_compl.mpr subset_coborder⟩
      obtain ⟨F, hf, hfq, hs⟩ := refine_open hq isClosed_closure.isOpen_compl
        (Ultrafilter.compl_mem_iff_notMem.mpr hc)
      exact ⟨F, hf, hfq, hs.trans (compl_subset_compl.mpr subset_closure)⟩
    choose F hf hfq hs using ha
    obtain ⟨x, hx⟩ := closed_inter hp hf hfq
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact hs n (hx n) hn
  obtain ⟨n, hn⟩ := hm
  obtain ⟨F, hf, hfq, hs⟩ := refine_open hq (hd n).isLocallyClosed.isOpen_coborder
    (mem_of_superset hn subset_coborder)
  have hsub : F ∩ closure (D n) ⊆ D n :=
    (inter_subset_inter hs Subset.rfl).trans coborder_inter_closure.subset
  exact ⟨_, hf.inter isClosed_closure, (hd n).mono hsub,
    inter_mem hfq (mem_of_superset hn subset_closure)⟩

/-- A normal countably metacompact σ-discrete T₁ space is realcompact if
none of its closed discrete subsets reaches a measurable cardinal. -/
theorem realcompact_of_closed_discrete
    (h : ∀ D : Set X, IsClosed D → IsDiscrete D → BelowMeasurable D) :
    RealcompactSpace X := by
  classical
  have : T4Space X := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun p hp ↦ ?_
  obtain ⟨q, hq⟩ := extend_near p
  have hr := real_near hp hq
  obtain ⟨D, hc, hd, hm⟩ := closed_layer hr hq
  have hcc : CountableInterFilter (q : Filter X) := by
    refine complete_of_sequences fun S hs ↦ ?_
    by_contra hn
    let F (n : ℕ) := (D ∩ S n) \ ⋂ i, S i
    have hf (n) : IsClosed (F n) := isClosed_of_subset_discrete_closed
      (sdiff_subset.trans inter_subset_left) hd hc
    have hfq (n) : F n ∈ q := inter_mem (inter_mem hm (hs n))
      (Ultrafilter.compl_mem_iff_notMem.mpr hn)
    obtain ⟨x, hx⟩ := closed_inter hr hf hfq
    exact (hx 0).2 (mem_iInter.mpr fun i ↦ (hx i).1.2)
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show D ∈ (q : Filter X) from hm)
  let f (y : X) : D := if hy : y ∈ D then ⟨y, hy⟩ else ⟨x, hx⟩
  obtain ⟨z, hz⟩ := BelowMeasurable.fiber q hcc (h D hc hd) f
  refine ⟨z.val, limit_of_near hq (mem_of_superset (inter_mem hm hz) fun y hy ↦ ?_)⟩
  have he : f y = z := hy.2
  rw [show f y = ⟨y, hy.1⟩ from dite_eq_left hy.1] at he
  exact congrArg Subtype.val he

/-- In particular a cardinal bound on the space suffices. -/
theorem realcompact [hb : BelowMeasurable X] : RealcompactSpace X :=
  realcompact_of_closed_discrete fun _ _ _ ↦ BelowMeasurable.of_injective Subtype.val_injective hb

/-- It also suffices to rule out closed discrete sets of size continuum. -/
theorem realcompact_of_no_closed_discrete
    (h : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : RealcompactSpace X := by
  refine realcompact_of_closed_discrete fun D hc hd ↦ BelowMeasurable.two_continuum ?_
  exact (not_le.mp fun he ↦ h ⟨D, hc, hd, he⟩).le.trans (cantor _).le

end TopologyByExample.SigmaDiscreteSpace
