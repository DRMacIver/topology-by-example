/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Dense subgroups of a product with finite vertical supports

A nonempty open part of a dense subspace admits arbitrarily large
values in every vertical coordinate except possibly finitely many.
If each point has finite support, Baire category fails. A countable
subset also misses entire coordinate directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace

variable {I X : Type} [TopologicalSpace X]

/-- The real vector subspace of finitely supported functions. -/
def small (I : Type) : Submodule ℝ (I → ℝ) where
  carrier := {y | {i | y i ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    refine (Set.Finite.union hx hy).subset ?_
    intro i hi
    by_contra h
    have hx' : x i = 0 := by_contra fun he ↦ h (Or.inl he)
    have hy' : y i = 0 := by_contra fun he ↦ h (Or.inr he)
    exact hi (by rw [Pi.add_apply,hx',hy',add_zero])
  smul_mem' := by
    intro a x hx
    exact Set.Finite.subset hx fun i hi he ↦ hi (by rw [Pi.smul_apply,he,smul_zero])

theorem small_dense : Dense (small I : Set (I → ℝ)) := by
  classical
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨x,hx⟩ := hu
  obtain ⟨J,W,hw,hs⟩ := isOpen_pi_iff.mp ho x hx
  let y := (↑J : Set I).indicator x
  exact ⟨y,hs fun i hi ↦ by simpa only [y,Set.indicator_of_mem (show i ∈ (J : Set I) from hi)]
    using (hw i hi).2,J.finite_toSet.subset fun i hi ↦ by_contra fun he ↦
      hi (Set.indicator_of_notMem he _)⟩

variable {A : Set (X × (I → ℝ))}

/-- Only finitely many coordinates can be bounded on a relatively open subset. -/
theorem outside (ha : Dense A) {U : Set A} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ J : Finset I, ∀ i ∉ J, ∀ r : ℝ, ∃ x ∈ U, r < x.val.2 i := by
  classical
  obtain ⟨V,hv,rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x,hx⟩ := hu
  have hm : V ∈ 𝓝 x.val := hv.mem_nhds hx
  rw [← Prod.eta x.val,nhds_prod_eq] at hm
  obtain ⟨P,hp,Q,hq,hpq⟩ := mem_prod_iff.mp hm
  obtain ⟨J,W,hw,hs⟩ := isOpen_pi_iff.mp isOpen_interior _ (mem_interior_iff_mem_nhds.mpr hq)
  refine ⟨J,fun i hi r ↦ ?_⟩
  let y := update x.val.2 i (r + 1)
  have hy : y ∈ Q := interior_subset (hs fun j hj ↦ by
    simpa only [y,update_of_ne (show j ≠ i by rintro rfl; contradiction)] using (hw j hj).2)
  have hc : Continuous (fun p : X × (I → ℝ) ↦ p.2 i) := (continuous_apply i).comp continuous_snd
  obtain ⟨z,hz,hv',hi'⟩ := ha.exists_mem_open (hv.inter (isOpen_lt continuous_const hc))
    ⟨(x.val.1,y),hpq (mk_mem_prod (mem_of_mem_nhds hp) hy),by
      change r < y i
      rw [show y i = r + 1 from update_self ..]
      exact lt_add_one _⟩
  exact ⟨⟨z,hz⟩,hv',hi'⟩

theorem not_separable [Uncountable I] [Nonempty X] (ha : Dense A)
    (hfin : ∀ x ∈ A, {i | x.2 i ≠ 0}.Finite) : ¬ SeparableSpace A := by
  intro h
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense A
  have hu : (⋃ x ∈ D, {i | x.val.2 i ≠ 0}).Countable :=
    hd.biUnion fun x _ ↦ (hfin _ x.property).countable
  obtain ⟨i,hi⟩ := not_subset.mp (show ¬ (univ : Set I) ⊆ _ from
    fun h ↦ not_countable_univ (hu.mono h))
  replace hi := hi.2
  have hv : Continuous (fun x : A ↦ x.val.2 i) :=
    (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)
  have hz : ∀ x : A, x.val.2 i = 0 := by
    have hsub : D ⊆ {x : A | x.val.2 i = 0} := fun x hx ↦ by_contra
      fun he ↦ hi (mem_biUnion hx he)
    exact fun x ↦ closure_minimal hsub (isClosed_eq hv continuous_const) (hd' x)
  have hc : Continuous (fun p : X × (I → ℝ) ↦ p.2 i) := (continuous_apply i).comp continuous_snd
  obtain ⟨z,hz',hg⟩ := ha.exists_mem_open (isOpen_ne_fun hc (continuous_const (y := (0 : ℝ))))
    ⟨(Classical.arbitrary X,fun _ ↦ 1),one_ne_zero⟩
  exact hg (hz ⟨z,hz'⟩)

theorem not_baire [Infinite I] [Nonempty X] (ha : Dense A)
    (hfin : ∀ x ∈ A, {i | x.2 i ≠ 0}.Finite) : ¬ BaireSpace A := by
  intro h
  let U (n : ℕ) := ⋃ i : I, {x : A | (n : ℝ) < x.val.2 i}
  have ho (n) : IsOpen (U n) := isOpen_iUnion fun i ↦ isOpen_lt continuous_const
    ((continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal))
  have hd (n) : Dense (U n) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨J,hJ⟩ := outside ha hv hn
    obtain ⟨i,hi⟩ := J.exists_notMem
    obtain ⟨x,hx,he⟩ := hJ i hi n
    exact ⟨x,hx,mem_iUnion.mpr ⟨i,he⟩⟩
  have : Nonempty A := ha.nonempty.to_subtype
  obtain ⟨x,hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨r,hr⟩ := ((hfin _ x.property).image x.val.2).bddAbove
  obtain ⟨n,hn⟩ := exists_nat_gt r
  obtain ⟨i,hi⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  have hi' : (n : ℝ) < x.val.2 i := hi
  exact hn.not_ge (hi'.le.trans (hr ⟨i,((Nat.cast_nonneg n).trans_lt hi').ne',rfl⟩))

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
