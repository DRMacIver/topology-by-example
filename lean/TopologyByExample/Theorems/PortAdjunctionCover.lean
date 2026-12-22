/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FleissnerAronszajnNormal
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.TinyBundle038
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle018
public import Mathlib.Topology.Separation.PerfectlyNormal

/-!
# Open refinements for adjunctions along closed discrete sets

A discrete expansion of the ports lets us extend a locally finite family
on the spine. A second family covers the rest of the copies independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
namespace TopologyByExample.PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}
  [TopologicalSpace Z] [TopologicalSpace Y]

local notation "W" => PortAdjunction B Z P attach

private theorem expansion [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) :
    ∃ D : P → Set Y, (∀ p, IsOpen (D p)) ∧ (∀ p, p.val ∈ D p) ∧ IsDiscreteFamily D := by
  let := collectionwiseNormalSpace_of_paracompactSpace (X := Y)
  let H (p : P) := ({p.val} : Set Y)
  have hd : IsDiscreteFamily H := by
    apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
    · exact fun _ _ h ↦ disjoint_singleton.mpr (mt Subtype.ext h)
    intro J
    apply hP
    rintro y hy
    obtain ⟨i, _, rfl⟩ := mem_iUnion₂.mp hy
    exact i.property
  obtain ⟨D,hd₁,hd₂,_,hd₃⟩ := CollectionwiseNormalSpace.discrete_open_expansion H
    (fun _ ↦ univ) (fun _ ↦ isClosed_singleton) hd (fun _ ↦ isOpen_univ)
    (fun _ ↦ subset_univ _)
  exact ⟨D,hd₁,fun p ↦ hd₂ p rfl,hd₃⟩

private def extend (D : P → Set Y) (s : Set Z) : Set W :=
  glueSet s fun b ↦ ⋃ p : P, ⋃ (_ : attach b p ∈ s), D p

/-- An open set in one copy which avoids the ports is open in the adjunction. -/
theorem open_copy (b : B) {s : Set Y} (ho : IsOpen s) (hs : ∀ y ∈ s, y ∉ P) :
    IsOpen (copy (attach := attach) b '' s) := by
  classical
  have he (y : Y) (hy : y ∈ s) : copy (attach := attach) b y = bulk b ⟨y, hs y hy⟩ :=
    copy_nonport b ⟨y, hs y hy⟩
  apply isOpen_iff.mpr
  constructor
  · rw [show spine ⁻¹' (copy b '' s : Set W) = ∅ from eq_empty_iff_forall_notMem.mpr (by
      rintro z ⟨y,hy,h⟩; rw [he y hy] at h; cases h)]
    exact isOpen_empty
  intro d
  have hm {y : Y} (hy : copy (attach := attach) d y ∈ copy b '' s) : b = d ∧ y ∈ s := by
    obtain ⟨a,ha,h⟩ := hy
    rw [he a ha] at h
    by_cases hp : y ∈ P
    · rw [copy_port d (⟨y,hp⟩ : P)] at h; cases h
    rw [copy_nonport d (⟨y,hp⟩ : ↥Pᶜ)] at h
    exact ⟨(bulk.inj h).1, (show a = y from congrArg Subtype.val (bulk.inj h).2) ▸ ha⟩
  by_cases h : b = d
  · subst d
    rwa [show copy b ⁻¹' (copy b '' s : Set W) = s from
      Subset.antisymm (fun _ hy ↦ (hm hy).2) (subset_preimage_image _ _)]
  rw [show copy d ⁻¹' (copy b '' s : Set W) = ∅ from
    eq_empty_iff_forall_notMem.mpr fun _ hy ↦ h (hm hy).1]
  exact isOpen_empty

private theorem extended [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) {α : Type*} (v : α → Set Z)
    (ho : ∀ i, IsOpen (v i)) (hl : LocallyFinite v) :
    ∃ t : α → Set W, (∀ i, IsOpen (t i)) ∧ LocallyFinite t ∧
      ∀ i, spine ⁻¹' t i = v i := by
  obtain ⟨D,hD,hp,hd⟩ := expansion hP
  have he (s : Set Z) (hs : IsOpen s) : IsOpen (extend (attach := attach) D s) := by
    apply isOpen_glueSet hs (fun _ ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦ hD p)
    intro b p
    refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion₂.mpr ⟨p,h,hp p⟩⟩
    obtain ⟨q,hq,hpq⟩ := mem_iUnion₂.mp h
    have : p = q := by_contra fun hn ↦ disjoint_left.mp (hd.pairwiseDisjoint hn) (hp p) hpq
    exact this.symm ▸ hq
  refine ⟨fun i ↦ extend D (v i), fun i ↦ he _ (ho i), ?_, fun _ ↦ rfl⟩
  rintro (z | ⟨b,y⟩)
  · obtain ⟨s,hs,hf⟩ := hl z
    obtain ⟨u,hu,hou,hz⟩ := mem_nhds_iff.mp hs
    refine ⟨_, (he u hou).mem_nhds hz, hf.subset ?_⟩
    rintro i ⟨(x | ⟨b,y⟩), hi, hx⟩
    · exact ⟨x, hi, hu hx⟩
    obtain ⟨p, hp', h₁⟩ := mem_iUnion₂.mp
      (show y.val ∈ ⋃ p : P, ⋃ (_ : attach b p ∈ v i), D p from hi)
    obtain ⟨q, hq, h₂⟩ := mem_iUnion₂.mp
      (show y.val ∈ ⋃ q : P, ⋃ (_ : attach b q ∈ u), D q from hx)
    have : p = q := by_contra fun hn ↦ disjoint_left.mp (hd.pairwiseDisjoint hn) h₁ h₂
    exact ⟨attach b p, hp', hu (this.symm ▸ hq)⟩
  · obtain ⟨U,hoU,hy,hU⟩ := hd y.val
    have hs := open_copy (attach := attach) b (hoU.sdiff (hP P Subset.rfl)) (fun _ h ↦ h.2)
    refine ⟨_, hs.mem_nhds ⟨y.val,⟨hy,y.property⟩,copy_nonport b y⟩, ?_⟩
    by_cases h : ∃ p, (U ∩ D p).Nonempty
    · obtain ⟨p,hp'⟩ := h
      obtain ⟨t,ht,hf⟩ := hl (attach b p)
      refine hf.subset ?_
      rintro i ⟨_, hi, a, ⟨ha,hn⟩, rfl⟩
      rw [copy_nonport b (⟨a,hn⟩ : ↥Pᶜ)] at hi
      obtain ⟨q,hq,h₂⟩ := mem_iUnion₂.mp
        (show a ∈ ⋃ q : P, ⋃ (_ : attach b q ∈ v i), D q from hi)
      exact ⟨_, (hU p q hp' ⟨a,ha,h₂⟩).symm ▸ hq, mem_of_mem_nhds ht⟩
    refine finite_empty.subset ?_
    rintro i ⟨_, hi, a, ⟨ha,hn⟩, rfl⟩
    rw [copy_nonport b (⟨a,hn⟩ : ↥Pᶜ)] at hi
    obtain ⟨q,_,h₂⟩ := mem_iUnion₂.mp
      (show a ∈ ⋃ q : P, ⋃ (_ : attach b q ∈ v i), D q from hi)
    exact (h ⟨q,a,ha,h₂⟩).elim

/-- Paracompact spines and completely normal paracompact Hausdorff arms
give paracompact adjunctions along closed discrete ports. -/
theorem paracompactSpace [ParacompactSpace Z] [NormalSpace Z]
    [CompletelyNormalSpace Y] [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) : ParacompactSpace W where
  locallyFinite_refinement α u ho hc := by
    let := normalSpace (attach := attach) hP
    obtain ⟨v,vo,vc,vl,vs⟩ := precise_refinement (fun i ↦ spine ⁻¹' u i)
      (fun i ↦ (ho i).preimage continuous_spine) (by rw [← preimage_iUnion,hc,preimage_univ])
    obtain ⟨t,to',tl,te⟩ := extended (attach := attach) hP v vo vl
    let V i := t i ∩ u i
    have hV i : IsOpen (V i) := (to' i).inter (ho i)
    have hv : range spine ⊆ ⋃ i, V i := by
      rintro _ ⟨z,rfl⟩
      obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp vc z
      exact mem_iUnion.mpr ⟨i, show z ∈ spine ⁻¹' t i by rwa [te], vs i hi⟩
    obtain ⟨A,ha,hs,hk⟩ := normal_exists_closure_subset
      (isClosedEmbedding_spine hP).isClosed_range (isOpen_iUnion hV) hv
    have hw (b : B) := precise_refinement (fun i ↦ copy b ⁻¹' u i)
      (fun i ↦ (ho i).preimage (continuous_copy b)) (by rw [← preimage_iUnion,hc,preimage_univ])
    choose w wo wc wl ws using hw
    let D (b : B) (i : α) := w b i \ (copy b ⁻¹' closure A)
    have hD b i : IsOpen (D b i) := (wo b i).sdiff (isClosed_closure.preimage (continuous_copy b))
    have hP' b i y (hy : y ∈ D b i) : y ∉ P := by
      intro hp
      apply hy.2
      rw [mem_preimage,copy_port b (⟨y,hp⟩ : P)]
      exact subset_closure (hs (mem_range_self _))
    let R i : Set W := ⋃ b, copy b '' D b i
    have hr : LocallyFinite R := by
      rintro (z | ⟨b,y⟩)
      · refine ⟨A,ha.mem_nhds (hs (mem_range_self z)),finite_empty.subset ?_⟩
        rintro i ⟨a,hi,ha'⟩
        obtain ⟨b,y,hy,rfl⟩ := mem_iUnion.mp hi
        exact (hy.2 (subset_closure ha')).elim
      obtain ⟨s,hs',hf⟩ := wl b y.val
      obtain ⟨r,hr',hro,hyr⟩ := mem_nhds_iff.mp hs'
      have ho' := open_copy (attach := attach) b (hro.sdiff (hP P Subset.rfl)) (fun _ h ↦ h.2)
      refine ⟨_,ho'.mem_nhds ⟨y.val,⟨hyr,y.property⟩,copy_nonport b y⟩,hf.subset ?_⟩
      rintro i ⟨_,hi,a,⟨ha',hp⟩,rfl⟩
      obtain ⟨d,c,hc',e⟩ := mem_iUnion.mp hi
      rw [copy_nonport d (⟨c,hP' d i c hc'⟩ : ↥Pᶜ),copy_nonport b (⟨a,hp⟩ : ↥Pᶜ)] at e
      obtain ⟨rfl,he⟩ := bulk.inj e
      exact ⟨c,hc'.1, hr' ((show a = c from (congrArg Subtype.val he).symm) ▸ ha')⟩
    have hl : LocallyFinite fun i ↦ V i ∪ R i := by
      intro x
      obtain ⟨s,hs,hf⟩ := tl x
      obtain ⟨r,hr',hg⟩ := hr x
      refine ⟨s ∩ r, inter_mem hs hr', (hf.union hg).subset ?_⟩
      rintro i ⟨a,h | h,ha',hb⟩
      · exact Or.inl ⟨a,h.1,ha'⟩
      · exact Or.inr ⟨a,h,hb⟩
    refine ⟨α,fun i ↦ V i ∪ R i,fun i ↦ (hV i).union
      (isOpen_iUnion fun b ↦ open_copy b (hD b i) (hP' b i)),?_,
      hl, fun i ↦ ⟨i,union_subset inter_subset_right
        (iUnion_subset fun b ↦ image_subset_iff.mpr (sdiff_subset.trans (ws b i)))⟩⟩
    apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x ∈ closure A
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hk hx)
      exact ⟨i,Or.inl hi⟩
    cases x with
    | spine z => exact (hx (subset_closure (hs (mem_range_self _)))).elim
    | bulk b y =>
      obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp (wc b) y.val
      exact ⟨i,Or.inr (mem_iUnion.mpr ⟨b,y.val,⟨hi,by rwa [mem_preimage,copy_nonport]⟩,
        copy_nonport b y⟩)⟩

/-- In each copy first add all ports to the closed set, then remove just
the ports omitted by the corresponding open neighbourhood on the spine. -/
theorem perfectlyNormalSpace [PerfectlyNormalSpace Z] [PerfectlyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : PerfectlyNormalSpace W where
  toNormalSpace := normalSpace hP
  closed_gdelta S hs := by
    obtain ⟨u,hu,eu⟩ := ((isClosed_iff.mp hs).1).isGδ.eq_iInter_nat
    have hv (b : B) := (((isClosed_iff.mp hs).2 b).union
      (hP P Subset.rfl)).isGδ.eq_iInter_nat
    choose v ho ev using hv
    let M (n : ℕ) (b : B) := Subtype.val '' (attach b ⁻¹' (u n)ᶜ)
    let V (n : ℕ) (b : B) := v b n \ M n b
    have ht (n : ℕ) : IsOpen (glueSet (attach := attach) (u n) (V n)) := by
      apply isOpen_glueSet (hu n) (fun b ↦ (ho b n).sdiff
        (hP (M n b) (fun _ ⟨p,_,he⟩ ↦ he ▸ p.property)))
      intro b p
      have hm : p.val ∈ M n b ↔ attach b p ∉ u n := by simp [M]
      have hp : p.val ∈ v b n := mem_iInter.mp
        (show p.val ∈ ⋂ k, v b k by rw [← ev]; exact Or.inr p.property) n
      simp only [Set.mem_sdiff,hp,hm,not_not,true_and]
    refine isGδ_iff_eq_iInter_nat.mpr ⟨_,ht,?_⟩
    ext x
    rw [mem_iInter]
    cases x with
    | spine z => exact (show z ∈ spine ⁻¹' S ↔ ∀ n, z ∈ u n by rw [eu,mem_iInter])
    | bulk b y =>
      have h : y.val ∈ copy b ⁻¹' S ∪ P ↔ ∀ n, y.val ∈ v b n := by rw [ev, mem_iInter]
      have hm (n : ℕ) : y.val ∉ M n b := by
        rintro ⟨p,_,hp⟩
        exact y.property (hp ▸ p.property)
      change bulk b y ∈ S ↔ ∀ n, y.val ∈ V n b
      simpa only [V, Set.mem_sdiff, hm, not_false_eq_true, and_true, mem_union, mem_preimage,
        copy_nonport, show y.val ∉ P from y.property, or_false] using h

end TopologyByExample.PortAdjunction
