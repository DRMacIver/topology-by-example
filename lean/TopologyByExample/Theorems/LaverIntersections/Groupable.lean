/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.LaverIntersections
public import TopologyByExample.Theorems.LaverIntersections.Rothberger
import all TopologyByExample.Theorems.CoverGames

/-!
# Groupable subcovers from selection for finite intersections

For each point of the space take the set of indices covering it.
The Hurewicz property supplies bounds for the failures of containment
in any prescribed sequence of sets of indices. Selection for finite intersections
therefore gives one schedule of finite blocks for all finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section


namespace TopologyByExample.LaverMasks

open Set Filter CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- The sets of indices covering individual points admit finite witnesses
to noncontainment in the sense of selection for finite intersections. -/
theorem bounded_of_hurewicz (hh : Hurewicz X) (v : ℕ → Set X) (ho : ∀ i, IsOpen (v i)) :
    Bounded (range fun x ↦ {i | x ∈ v i}) := by
  classical
  intro A
  let P (n : ℕ) := ∃ x : X, {i | x ∈ v i} ⊆ A n
  let U (n j : ℕ) : Set X := if P n then univ else if j ∈ A n then ∅ else v j
  have hu (n j) : IsOpen (U n j) := by
    unfold U
    split_ifs
    · exact isOpen_univ
    · exact isOpen_empty
    exact ho _
  have hc (n x) : ∃ j, x ∈ U n j := by
    by_cases h : P n
    · exact ⟨0, by simp [U, h]⟩
    obtain ⟨j, hj, hj'⟩ := not_subset.mp (show ¬ {i | x ∈ v i} ⊆ A n from fun e ↦ h ⟨x, e⟩)
    exact ⟨j, by simpa only [U, ite_eq_right h, ite_eq_right hj', mem_ofPred_eq] using hj⟩
  obtain ⟨b, hb⟩ := hh.exists_bound U hu hc
  refine ⟨fun i ↦ if P i then 0 else b i + 1, fun i hi ↦ ?_, ?_⟩
  · have hp : P i := by simpa using hi
    obtain ⟨x, hx⟩ := hp
    exact ⟨_, mem_range_self x, hx⟩
  rintro _ ⟨x, rfl⟩
  filter_upwards [hb x] with i hi
  obtain ⟨j, hj, hx⟩ := hi
  by_cases h : P i
  · exact .inl (ite_eq_left h)
  have hj' : j ∉ A i := fun hj' ↦ by simp [U, h, hj'] at hx
  exact .inr ⟨j, by simpa only [ite_eq_right h] using Nat.lt_succ_of_le hj,
    by simpa only [U, ite_eq_right h, ite_eq_right hj', mem_ofPred_eq] using hx, hj'⟩

/-- Selection for finite intersections gives groupable ω-subcovers in every ω-Lindelöf
Hurewicz space. -/
theorem Intersections.groupable (hp : Intersections) (hh : Hurewicz X)
    (hl : CountableSubcover .omega X) : OmegaChooseGroupable X := by
  classical
  intro U hU
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U (by
    refine ⟨hU.1.nonempty, hU.1.isOpen, fun _ ↦ hU.1.not_univ, fun s hs ↦ ?_⟩
    have hs' : s.Finite := hs
    simpa only [hs'.coe_toFinset] using hU.2.finite_subset hs'.toFinset)
  have hw : V ∈ omegaCovers X := mem_omegaCovers_of_forall_finset_subset
    (fun v h ↦ hU.1.isOpen v (hv h)) (fun h ↦ hU.1.not_univ (hv h))
    fun s ↦ hcov s s.finite_toSet
  have hi : V.Infinite := by
    intro hf
    obtain ⟨_, ⟨h, hn⟩, -⟩ := hw.2.finite_subset_avoid ∅ hf
    exact hn h
  have := hi.to_subtype
  have := hc.to_subtype
  obtain ⟨_⟩ := nonempty_denumerable V
  let v (i : ℕ) : Set X := (Denumerable.eqv V).symm i
  have hvU (i) : v i ∈ U := hv ((Denumerable.eqv V).symm i).property
  have hinj : Function.Injective v :=
    Subtype.val_injective.comp (Denumerable.eqv V).symm.injective
  let a (x : X) := {i | x ∈ v i}
  have hctr : Meets (range a) (fun n ↦ Ioi n) := by
    intro E he hf n
    obtain ⟨x, -⟩ := nonempty_compl.mpr (show v 0 ≠ univ from fun h ↦
      hU.1.not_univ (h ▸ hvU 0))
    have : Nonempty X := ⟨x⟩
    choose! p hp using fun y (hy : y ∈ E) ↦ he hy
    let s := (hf.image p).toFinset
    obtain ⟨u, ⟨hu, hn⟩, hs⟩ := hw.2.finite_subset_avoid s ((finite_Iic n).image v)
    let j := Denumerable.eqv V ⟨u, hu⟩
    have hj : v j = u := by simp [v, j]
    refine ⟨j, mem_Ioi.mpr (lt_of_not_ge fun h ↦ hn ⟨j, h, hj⟩), fun y hy ↦ ?_⟩
    rw [← hp y hy]
    exact show p y ∈ v j from hj.symm ▸ hs ((hf.image p).mem_toFinset.mpr
      (mem_image_of_mem p hy))
  obtain ⟨d, hd⟩ := hp _ _ hctr (bounded_of_hurewicz hh v fun i ↦ hU.1.isOpen _ (hvU i))
  let t : ℕ → ℕ := Nat.rec 0 fun _ k ↦ max (k + 1) (d k)
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun i ↦
    le_max_left (t i + 1) (d (t i))
  let B (n : ℕ) := v '' Ico (t n) (t (n + 1))
  have hdis {i j : ℕ} (h : i < j) : Disjoint (B i) (B j) :=
    (disjoint_image_iff hinj).mpr (Set.disjoint_left.mpr fun _ hx hy ↦
      hx.2.not_ge ((hm.monotone (Nat.succ_le_of_lt h)).trans hy.1))
  refine omegaGroupable_of_blocks hU B (fun n ↦ ⟨(finite_Ico _ _).image v,
    ⟨_, t n, ⟨le_rfl, hm (Nat.lt_succ_self _)⟩, rfl⟩, image_subset_iff.mpr fun i _ ↦ hvU i⟩)
    (fun i j h ↦ (lt_or_gt_of_ne h).elim hdis fun he ↦ (hdis he).symm) fun s ↦ ?_
  have he := hd _ (image_subset_range a (s : Set X)) (s.finite_toSet.image a)
  filter_upwards [hm.tendsto_atTop.eventually he] with n hn
  obtain ⟨j, hj, hjd, hh'⟩ := hn
  exact ⟨_, mem_image_of_mem v (show j ∈ Ico (t n) (t (n + 1)) from
    ⟨(mem_Ioi.mp hj).le, hjd.trans_le (le_max_right ..)⟩), fun _ hx ↦ hh' _ (mem_image_of_mem a hx)⟩

/-- The joint principles give groupable ω-subcovers in every
ω-Lindelöf Hurewicz space. -/
theorem Principles.groupable_of_hurewicz (hp : Principles) (hh : Hurewicz X)
    (hl : CountableSubcover .omega X) : OmegaChooseGroupable X :=
  hp.2.groupable hh hl

/-- Under both principles every ω-Lindelöf Rothberger space has
groupable ω-subcovers. -/
theorem Principles.groupable (hp : Principles) (hr : Wins .point .one .sequence X)
    (hl : CountableSubcover .omega X) : OmegaChooseGroupable X :=
  hp.2.groupable (hp.1.hurewicz hr) hl

end TopologyByExample.LaverMasks
