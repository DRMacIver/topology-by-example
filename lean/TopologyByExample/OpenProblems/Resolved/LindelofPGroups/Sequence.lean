/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Refine
import TopologyByExample.Theorems.TinyBundle071

/-!
# A nonopen subgroup with large intersections of conjugates

Enumerate a group of size `ℵ₁` and choose generators in decreasing open normal
subgroups. Adjoin the conjugates of each generator by the group elements already
listed. A second sequence witnesses uncountably many cosets. At its stage the
witness is separated from the countably many earlier products by an open normal
subgroup containing all current and future generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open Solutions.TbeOp2343
open DowkerAlephTwo (Omega1 mk_omega1 countable_Iio_omega1)
open Topology

variable {G : Type} [Group G] [t : TopologicalSpace G]

private structure Data (G : Type) [Group G] [TopologicalSpace G] where
  N : Subgroup G
  ho : IsOpen (N : Set G)
  hn : N.Normal
  x : G
  hx : x ∈ N
  ne : x ≠ 1
  y : G

private def old (g : Omega1 → G) (i : Omega1) (s : ∀ j < i, Data G) : Subgroup G :=
  Subgroup.closure (g '' Iio i ∪ range fun j : Iio i ↦ (s j.val j.property).x)

variable [IsTopologicalGroup G] [T1Space G] [LindelofSpace G]

private theorem next (hP : IsPSpace G) (hd : ¬ DiscreteTopology G)
    (g : Omega1 → G) (i : Omega1) (s : ∀ j < i, Data G) :
    ∃ a : Data G, (∀ j hj, a.N ≤ (s j hj).N ∧ a.y ∈ (s j hj).N) ∧
      a.x ∉ old g i s ∧ a.y ∉ old g i s ⊔ a.N := by
  classical
  have : Countable (Iio i) := (countable_Iio_omega1 _).to_subtype
  let D := old g i s
  have hc : (D : Set G).Countable := SatD.countable_closure_subgroup
    (((countable_Iio_omega1 _).image g).union (countable_range _))
  let V := ⋂ j : Iio i, ((s j.val j.property).N : Set G)
  have hv : IsOpen V := by
    rw [show V = ⋂ j ∈ (univ : Set (Iio i)), ((s j.val j.property).N : Set G) by simp [V]]
    exact isOpen_biInter_of_isPSpace hP (countable_univ : (univ : Set (Iio i)).Countable)
      fun j _ ↦ (s _ _).ho
  let W : Set G := ⋂ d ∈ (D : Set G) \ {1}, ({d} : Set G)ᶜ
  have hw : IsOpen W := isOpen_biInter_of_isPSpace hP (hc.mono sdiff_subset)
    fun _ _ ↦ isOpen_compl_singleton
  have hw1 : (1 : G) ∈ W :=
    mem_iInter₂.mpr fun _ h he ↦ h.2 (mem_singleton_iff.mp he).symm
  have hv1 : (1 : G) ∈ V := mem_iInter.mpr fun _ ↦ Subgroup.one_mem _
  obtain ⟨M, hm, hsub⟩ := exists_openSubgroup_subset hP
    ((hv.inter hw).mem_nhds ⟨hv1, hw1⟩)
  have triv (x : G) (hx : x ∈ M) (hD : x ∈ D) : x = 1 := by
    by_contra he
    exact (mem_iInter₂.mp (hsub hx).2 x ⟨hD, he⟩) rfl
  obtain ⟨L, hl, hlt⟩ := exists_openSubgroup_lt hP hd M hm
  obtain ⟨_, y, hym, hyl⟩ := lt_iff_le_and_exists_mem_notMem.mp hlt
  have ho := core_open hP L hl
  obtain ⟨K, _, hk⟩ := exists_openSubgroup_lt hP hd L.normalCore ho
  obtain ⟨_, x, hxl, hxk⟩ := lt_iff_le_and_exists_mem_notMem.mp hk
  have ne : x ≠ 1 := fun h ↦ hxk (h.symm ▸ K.one_mem)
  have le := L.normalCore_le.trans hlt.le
  refine ⟨⟨_, ho, inferInstance, x, hxl, ne, y⟩, fun j hj ↦ ?_,
    fun hx ↦ ne (triv _ (le hxl) hx), ?_⟩
  · exact ⟨fun _ hx ↦ mem_iInter.mp (hsub (le hx)).1 ⟨j, hj⟩,
      mem_iInter.mp (hsub hym).1 ⟨j, hj⟩⟩
  · change y ∉ D ⊔ L.normalCore
    intro hy
    obtain ⟨d, hd', z, hz, hz'⟩ := Subgroup.mem_sup_of_normal_right.mp hy
    have he : d = 1 := triv d (by
      simpa [← hz'] using M.mul_mem hym (M.inv_mem (le hz))) hd'
    apply hyl
    rw [← hz', he, one_mul]
    exact L.normalCore_le hz

private theorem seq (hP : IsPSpace G) (hd : ¬ DiscreteTopology G) (g : Omega1 → G) :
    ∃ s : Omega1 → Data G, ∀ i, (∀ j < i, (s i).N ≤ (s j).N ∧ (s i).y ∈ (s j).N) ∧
      (s i).x ∉ old g i (fun j _ ↦ s j) ∧
      (s i).y ∉ old g i (fun j _ ↦ s j) ⊔ (s i).N := by
  classical
  let step (i : Omega1) (p : ∀ j < i, Data G) := (next hP hd g i p).choose
  let s : Omega1 → Data G := wellFounded_lt.fix step
  refine ⟨s, fun i ↦ ?_⟩
  have he : s i = step i (fun j _ ↦ s j) := wellFounded_lt.fix_eq step i
  rw [he]
  exact (next hP hd g i (fun j _ ↦ s j)).choose_spec

/-- A group of size `ℵ₁` needs no additional set-theoretic hypothesis. -/
theorem small (hP : IsPSpace G) (hd : ¬ DiscreteTopology G)
    (g : Omega1 → G) (hg : Surjective g) :
    ∃ H : Subgroup G, Large H ∧ ¬ IsOpen (H : Set G) := by
  classical
  obtain ⟨s, hs⟩ := seq hP hd g
  let B : Set G := {x | ∃ i j : Omega1, j ≤ i ∧ g j * (s i).x * (g j)⁻¹ = x}
  let H := Subgroup.closure B
  let D (i) := old g i (fun j _ ↦ s j)
  have earlier {i j} (h : j < i) : (s j).x ∈ D i :=
    Subgroup.subset_closure (Or.inr ⟨⟨j, h⟩, rfl⟩)
  have inj : Injective (fun i ↦ (s i).x) := by
    have sep (i j) (h : i < j) : (s i).x ≠ (s j).x :=
      fun he ↦ (hs j).2.1 (he ▸ earlier h)
    exact fun i j he ↦ le_antisymm (le_of_not_gt fun h ↦ sep _ _ h he.symm)
      (le_of_not_gt fun h ↦ sep _ _ h he)
  have le (i) : H ≤ D i ⊔ (s i).N := by
    apply (Subgroup.closure_le _).mpr
    rintro _ ⟨k, j, hj, rfl⟩
    rcases lt_or_ge k i with h | h
    · have hj' : g j ∈ D i :=
        Subgroup.subset_closure (Or.inl ⟨j, hj.trans_lt h, rfl⟩)
      exact Subgroup.mem_sup_left ((D i).mul_mem
        ((D i).mul_mem hj' (earlier h)) ((D i).inv_mem hj'))
    · have hx : (s k).x ∈ (s i).N := by
        rcases h.eq_or_lt with rfl | hk
        · exact (s i).hx
        · exact ((hs k).1 i hk).1 (s k).hx
      exact Subgroup.mem_sup_right ((s i).hn.conj_mem _ hx _)
  refine ⟨H, fun F hF ↦ ?_, fun ho ↦ ?_⟩
  · choose e he using hg
    obtain ⟨k, hk⟩ := bounded _ (hF.countable.image e)
    refine ⟨(fun i ↦ (s i).x) '' Ici k, ?_, ?_⟩
    · intro hc
      have hc' := hc.preimage inj
      rw [preimage_image_eq _ inj] at hc'
      obtain ⟨i, hi⟩ := bounded _ hc'
      exact (hi (max i k) (mem_Ici.mpr (le_max_right i k))).not_ge (le_max_left _ _)
    · rintro _ ⟨i, hi, rfl⟩ x hx
      exact Subgroup.subset_closure
        ⟨i, e x, (hk _ (mem_image_of_mem _ hx)).le.trans hi, by rw [he]⟩
  · obtain ⟨R, hr, hR⟩ := transversal H ho
    choose r hr' hr'' using fun i ↦ hR (s i).y
    have sep (i j) (h : i < j) : r i ≠ r j := by
      intro he
      have eq : coset H (s j).y = coset H (s i).y :=
        (coset_eq.mpr (hr'' j)).symm.trans (by rw [← he]; exact coset_eq.mpr (hr'' i))
      have hm := le i (coset_eq.mp eq)
      have hj : (s j).y ∈ D i ⊔ (s i).N := Subgroup.mem_sup_right ((hs j).1 i h).2
      apply (hs i).2.2
      simpa using (D i ⊔ (s i).N).mul_mem hj hm
    have he : Injective r := fun i j h ↦ le_antisymm (le_of_not_gt fun h' ↦ sep _ _ h' h.symm)
      (le_of_not_gt fun h' ↦ sep _ _ h' h)
    obtain ⟨i, hi⟩ := bounded _ (hr.preimage he)
    exact (hi i (hr' i)).false

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
