/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.BiconnectedBridgeParacompact
import TopologyByExample.Theorems.MillerPlaneContinuum

/-!
# Paracompactness of Knaster–Kuratowski bouquets

Separate the base collars from the apex and group the interiors of the
petals by a countable basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

private theorem collars {V : D → Set D} (hv : LocallyFinite V)
    {r : D → ℝ} (hr : ∀ i, r i ≤ d0 / 3) :
    LocallyFinite fun i ↦ baseNbhd (V i) (r i) := by
  intro x
  have aux (d : D) : ∃ W : Set D, IsOpen W ∧ d ∈ W ∧
      {i | (baseNbhd (V i) (r i) ∩ strip W).Nonempty}.Finite := by
    obtain ⟨s, hs, hf⟩ := hv d
    obtain ⟨W, hw, ho, hd⟩ := mem_nhds_iff.mp hs
    refine ⟨W, ho, hd, hf.subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    cases y with
    | apex => exact False.elim hy
    | base e => exact ⟨e, hy, hw hy'⟩
    | petal e _ => exact ⟨e, hy.1, hw hy'⟩
  cases x with
  | apex =>
    refine ⟨apexBall (d0 / 3), (isOpen_apexBall (by linarith [d0_pos])).mem_nhds trivial,
      Set.finite_empty.subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    cases y with
    | apex => exact False.elim hy
    | base _ => exact False.elim hy'
    | petal _ z =>
      have ht : d0 ≤ dist z.val kBase + dist z.val kApex := dist_triangle_left _ _ _
      have h₁ : dist z.val kBase < r i := hy.2
      have h₂ : dist z.val kApex < d0 / 3 := hy'
      exact False.elim (by linarith [hr i, d0_pos])
  | base d =>
    obtain ⟨W, ho, hd, hf⟩ := aux d
    exact ⟨_, (isOpen_strip ho).mem_nhds hd, hf⟩
  | petal d z =>
    obtain ⟨W, ho, hd, hf⟩ := aux d
    exact ⟨_, (isOpen_strip ho).mem_nhds hd, hf⟩

private def Away (B : Set KInner) := ∃ r : ℝ, 0 < r ∧
  ∀ z ∈ B, r ≤ dist z.val kBase ∧ r ≤ dist z.val kApex

private theorem inners {B : Set KInner} (h : Away B) :
    LocallyFinite fun d : D ↦ petal d '' B := by
  obtain ⟨r, hr, hh⟩ := h
  intro x
  cases x with
  | apex =>
    refine ⟨apexBall r, (isOpen_apexBall hr).mem_nhds trivial, Set.finite_empty.subset ?_⟩
    rintro d ⟨_, ⟨z, hz, rfl⟩, hy⟩
    exact ((hh z hz).2.not_gt hy).elim
  | base d =>
    refine ⟨baseNbhd univ r, (isOpen_baseNbhd isOpen_univ hr).mem_nhds (mem_univ d),
      Set.finite_empty.subset ?_⟩
    rintro e ⟨_, ⟨z, hz, rfl⟩, hy⟩
    exact ((hh z hz).1.not_gt hy.2).elim
  | petal d z =>
    refine ⟨petal d '' univ, ((isOpenEmbedding_petal d).isOpenMap _ isOpen_univ).mem_nhds
      (mem_image_of_mem _ (mem_univ z)), (Set.finite_singleton d).subset ?_⟩
    rintro e ⟨_, ⟨w, _, rfl⟩, v, _, he⟩
    exact (petal.inj he).1.symm

/-- A paracompact Hausdorff index space gives a paracompact bouquet. -/
theorem paracompact [ParacompactSpace D] [T2Space D] :
    ParacompactSpace (KnasterDowkerBouquet D) := by
  classical
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hc
  obtain ⟨A, ha, hA⟩ := mem_sUnion.mp (hc ▸ mem_univ (apex : KnasterDowkerBouquet D))
  have charts (d : D) : ∃ V : Set D, IsOpen V ∧ d ∈ V ∧ ∃ r : ℝ, 0 < r ∧ r ≤ d0 / 3 ∧
      ∃ u ∈ U, baseNbhd V r ⊆ u := by
    obtain ⟨u, hu, hdu⟩ := mem_sUnion.mp (hc ▸ mem_univ (base d))
    obtain ⟨V, hv, hd, r, hr, hb, hp⟩ := (ho u hu).2.1 d hdu
    refine ⟨V, hv, hd, min r (d0 / 3), lt_min hr (by linarith [d0_pos]),
      min_le_right _ _, u, hu, ?_⟩
    intro y hy
    cases y with
    | apex => exact False.elim hy
    | base e => exact hb e hy
    | petal e z => exact hp e hy.1 z (lt_of_lt_of_le hy.2 (min_le_left _ _))
  choose V hv hd r hr hr' hsub using charts
  obtain ⟨W, hw, hwc, hwf, hwv⟩ := precise_refinement V hv
    (iUnion_eq_univ_iff.mpr fun d ↦ ⟨d, hd d⟩)
  obtain ⟨B, hb⟩ := exists_seq_basis KInner
  let F (n : ℕ) := {v : Set (KnasterDowkerBouquet D) | Away (B n) ∧
    v ∈ range (fun d : D ↦ petal d '' B n) ∧ ∃ u ∈ U, v ⊆ u}
  let G := range fun d ↦ baseNbhd (W d) (r d)
  let H : ℕ → Set (Set (KnasterDowkerBouquet D))
    | 0 => {A}
    | 1 => G
    | n + 2 => F n
  refine ⟨H, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro (_ | _ | n) v h
    · exact (show v = A from h) ▸ ho A ha
    · obtain ⟨d, rfl⟩ := (show v ∈ G from h)
      exact isOpen_baseNbhd (hw d) (hr d)
    · obtain ⟨_, ⟨d, rfl⟩, _⟩ := (show v ∈ F n from h)
      exact (isOpenEmbedding_petal d).isOpenMap _ (hb.isOpen (mem_range_self n))
  · intro y
    apply mem_iUnion.mpr
    cases y with
    | apex => exact ⟨0, mem_sUnion.mpr ⟨A, rfl, hA⟩⟩
    | base d =>
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hwc d
      exact ⟨1, mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩⟩
    | petal d z =>
      obtain ⟨u, hu, hzu⟩ := mem_sUnion.mp (hc ▸ mem_univ (petal d z))
      let a := min (dist z.val kBase) (dist z.val kApex) / 2
      have hp := lt_min (dist_kBase_pos z) (dist_kApex_pos z)
      have hb' : a < dist z.val kBase := (half_lt_self hp).trans_le (min_le_left _ _)
      have ha' : a < dist z.val kApex := (half_lt_self hp).trans_le (min_le_right _ _)
      obtain ⟨b, ⟨n, rfl⟩, hz, hbu⟩ := hb.exists_subset_of_mem_open
        (show z ∈ (petal d ⁻¹' u) ∩ {t : KInner | a < dist t.val kBase} ∩
          {t | a < dist t.val kApex} from ⟨⟨hzu, hb'⟩, ha'⟩)
        ((((ho u hu).2.2 d).inter (isOpen_lt continuous_const
          (continuous_subtypeVal.dist continuous_const))).inter
          (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)))
      refine ⟨n + 2, mem_sUnion.mpr ⟨petal d '' B n, ?_, mem_image_of_mem _ hz⟩⟩
      exact ⟨⟨a, half_pos hp, fun t ht ↦ ⟨(hbu ht).1.2.le, (hbu ht).2.le⟩⟩,
        mem_range_self d, u, hu, image_subset_iff.mpr (fun _ ht ↦ (hbu ht).1.1)⟩
  · rintro (_ | _ | n)
    · exact locallyFinite_of_finite (fun v : ({A} : Set (Set _)) ↦ v.val)
    · exact (collars hwf hr').on_range
    · intro x
      by_cases hh : Away (B n)
      · obtain ⟨s, hs, hf⟩ := (inners (D := D) hh).on_range x
        refine ⟨s, hs, ?_⟩
        exact (hf.image Subtype.val).preimage (f := fun v : F n ↦ v.val)
          Subtype.val_injective.injOn |>.subset fun v h ↦ ⟨⟨v.val, v.property.2.1⟩, h, rfl⟩
      · exact ⟨univ, univ_mem, Set.finite_empty.subset fun v _ ↦ (hh v.property.1).elim⟩
  · rintro (_ | _ | n) v h
    · exact ⟨A, ha, (show v = A from h).subset⟩
    · obtain ⟨d, rfl⟩ := (show v ∈ G from h)
      obtain ⟨u, hu, hs⟩ := hsub d
      refine ⟨u, hu, fun y hy ↦ hs ?_⟩
      cases y with
      | apex => exact False.elim hy
      | base e => exact hwv d hy
      | petal e z => exact ⟨hwv d hy.1, hy.2⟩
    · exact (show v ∈ F n from h).2.2

private def projects (S : Set (KnasterDowkerBouquet D)) (r : ℝ) : Set D :=
  {d | ∃ y ∈ S, y ∈ baseNbhd {d} r}

omit [TopologicalSpace D] in
private lemma collar_mono {d : D} {V : Set D} (hd : d ∈ V) {r s : ℝ} (hr : r ≤ s) :
    baseNbhd {d} r ⊆ baseNbhd V s := by
  intro x hx
  cases x with
  | apex => exact False.elim hx
  | base e => exact (show e = d from hx) ▸ hd
  | petal e z => exact ⟨(show e = d from hx.1) ▸ hd, lt_of_lt_of_le hx.2 hr⟩

private lemma projected {S : Set (KnasterDowkerBouquet D)} {d : D}
    (hd : base d ∈ closure S) {r : ℝ} (hr : 0 < r) : d ∈ closure (projects S r) := by
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hd _ (isOpen_baseNbhd ho hr) hu
  cases y with
  | apex => exact False.elim hy
  | base e => exact ⟨e, hy, base e, hy', rfl⟩
  | petal e z => exact ⟨e, hy.1, petal e z, hy', rfl, hy.2⟩

/-- Countable tightness of the index space passes to the bouquet. -/
theorem tight [h : CountablyTightSpace D] : CountablyTightSpace (KnasterDowkerBouquet D) := by
  classical
  constructor
  intro S x hx
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  cases x with
  | apex =>
    choose y hy hy' using fun n ↦
      mem_closure_iff.mp hx _ (isOpen_apexBall (hr n)) trivial
    refine ⟨range y, range_subset_iff.mpr hy', countable_range _, mem_closure_iff.mpr ?_⟩
    intro U ho hu
    obtain ⟨a, ha, hb⟩ := ho.1 hu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt ha
    refine ⟨y n, ?_, mem_range_self n⟩
    have hm := hy n
    generalize y n = w at hm ⊢
    cases w with
    | apex => exact hu
    | base d => exact False.elim hm
    | petal d z => exact hb d z (lt_trans hm hn)
  | base d =>
    choose C hc hcnt hd using fun n ↦ h.out _ _ (projected hx (hr n))
    choose y hy hy' using fun n (c : C n) ↦ hc n c.property
    have hcount (n) : Countable (C n) := (hcnt n).to_subtype
    refine ⟨⋃ n, range (y n), iUnion_subset fun n ↦ range_subset_iff.mpr (hy n),
      countable_iUnion fun n ↦ countable_range _, mem_closure_iff.mpr ?_⟩
    intro U ho hu
    obtain ⟨V, hv, hdv, a, ha, hb, hp⟩ := ho.2.1 d hu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt ha
    obtain ⟨e, he, he'⟩ := mem_closure_iff.mp (hd n) V hv hdv
    let c : C n := ⟨e, he'⟩
    refine ⟨y n c, ?_, mem_iUnion.mpr ⟨n, mem_range_self c⟩⟩
    have hm := collar_mono he hn.le (hy' n c)
    generalize y n c = w at hm ⊢
    cases w with
    | apex => exact False.elim hm
    | base b => exact hb b hm
    | petal b z => exact hp b hm.1 z hm.2
  | petal d z =>
    have hz : z ∈ closure (petal d ⁻¹' S) := by
      apply mem_closure_iff.mpr
      intro V hv hm
      obtain ⟨_, ⟨w, hw, rfl⟩, hs⟩ := mem_closure_iff.mp hx _
        ((isOpenEmbedding_petal d).isOpenMap _ hv) (mem_image_of_mem _ hm)
      exact ⟨w, hw, hs⟩
    obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hz
    refine ⟨range (petal d ∘ f), range_subset_iff.mpr hf, countable_range _, ?_⟩
    exact mem_closure_of_tendsto ((continuous_petal d).continuousAt.tendsto.comp ht)
      (Eventually.of_forall fun n ↦ mem_range_self n)

end TopologyByExample.KnasterDowkerBouquet
