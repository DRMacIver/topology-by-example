/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullNormalCountableParacompact
import Mathlib.SetTheory.Cardinal.Order

/-!
# Paracompactness from point-star refinements

Iterate point-star refinements. Colour each point by the least original cover member
which contains some star about it. Group sufficiently small stars of the same colour
at each level, then apply countable paracompactness to the level unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.FullyT4Space

universe u
variable {X : Type u} [TopologicalSpace X]

private def Cov (X : Type u) [TopologicalSpace X] :=
  {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}

private def star (V : Cov X) (x : X) : Set X :=
  ⋃₀ {v ∈ V.val | x ∈ v}

private theorem open_star (V : Cov X) (x : X) : IsOpen (star V x) :=
  isOpen_sUnion fun v hv ↦ V.property.1 v hv.1

private theorem self_star (V : Cov X) (x : X) : x ∈ star V x := by
  obtain ⟨v,hv,hx⟩ := mem_sUnion.mp (V.property.2.symm ▸ mem_univ x : x ∈ ⋃₀ V.val)
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hx⟩

private theorem symm_star {V : Cov X} {x y : X} (h : x ∈ star V y) : y ∈ star V x := by
  obtain ⟨v,⟨hv,hy⟩,hx⟩ := mem_sUnion.mp h
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hy⟩

variable [FullyT4Space X]

private theorem levels (U : Cov X) :
    ∃ V : ℕ → Cov X, (∀ x, ∃ v ∈ U.val, star (V 1) x ⊆ v) ∧ ∀ n x y z, y ∈ star (V (n+1)) x →
      z ∈ star (V (n+1)) y → z ∈ star (V n) x := by
  have step (W : Cov X) : ∃ T : Cov X, ∀ x, ∃ v ∈ W.val, star T x ⊆ v := by
    obtain ⟨T,ho,hc,hs⟩ := pointStar_refinement W.val W.property.1 W.property.2
    refine ⟨⟨T,ho,hc⟩, fun x ↦ ?_⟩
    obtain ⟨v,hv,h⟩ := hs x
    exact ⟨v,hv,sUnion_subset fun w hw ↦ h w hw.1 hw.2⟩
  choose f hf using step
  let V : ℕ → Cov X := Nat.rec U (fun _ ↦ f)
  refine ⟨V,hf U,fun n x y z hy hz ↦ ?_⟩
  obtain ⟨v,hv,h⟩ := hf (V n) y
  exact mem_sUnion.mpr ⟨v,⟨hv,h (symm_star hy)⟩,h hz⟩

private theorem refine_levels {ι : Type u} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ W : ℕ → ι → Set X, (∀ n i, IsOpen (W n i)) ∧ (∀ n i, W n i ⊆ U i) ∧
      (⋃ n, ⋃ i, W n i) = univ ∧ ∀ n, LocallyFinite (W n) := by
  classical
  let _ : LinearOrder ι := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : ι → ι → Prop) :=
    IsWellOrder.wf (r := WellOrderingRel)
  obtain ⟨V,h₀,step⟩ := levels (X := X)
    ⟨range U,forall_mem_range.mpr ho,by rw [sUnion_range,hc]⟩
  let A (x : X) : Set ι := {i | ∃ n, star (V n) x ⊆ U i}
  have ha (x : X) : (A x).Nonempty := by
    obtain ⟨_,⟨i,rfl⟩,hs⟩ := h₀ x
    exact ⟨i,1,hs⟩
  let col (x : X) := wf.min (A x) (ha x)
  let W (n : ℕ) (i : ι) := ⋃ x : X, ⋃ (_ : col x = i), ⋃ (_ : star (V n) x ⊆ U i),
    star (V (n+3)) x
  refine ⟨W,fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ open_star _ _, ?_, ?_, ?_⟩
  · intro n i y hy
    obtain ⟨x,_,h⟩ := mem_iUnion₂.mp hy
    obtain ⟨hs,hy⟩ := mem_iUnion.mp h
    exact hs (step n x x y (self_star _ _)
      (step (n+1) x x y (self_star _ _) (step (n+2) x x y (self_star _ _) hy)))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n,hn⟩ := (show col x ∈ A x from wf.min_mem _ _)
    exact mem_iUnion₂.mpr ⟨n,col x,mem_iUnion₂.mpr ⟨x,rfl,mem_iUnion.mpr ⟨hn,self_star _ _⟩⟩⟩
  · intro n x
    refine ⟨star (V (n+3)) x,(open_star _ _).mem_nhds (self_star _ _),
      Set.Subsingleton.finite ?_⟩
    have key (i j : ι) (hi : (W n i ∩ star (V (n+3)) x).Nonempty)
        (hj : (W n j ∩ star (V (n+3)) x).Nonempty) : i ≤ j := by
      obtain ⟨a,ha',hxa⟩ := hi
      obtain ⟨b,hb,hxb⟩ := hj
      obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp ha'
      obtain ⟨_,hya⟩ := mem_iUnion.mp h
      obtain ⟨z,_,h⟩ := mem_iUnion₂.mp hb
      obtain ⟨hz,hzb⟩ := mem_iUnion.mp h
      have hyx := step (n+2) y a x hya (symm_star hxa)
      have hxz := step (n+2) x b z hxb (symm_star hzb)
      have hzy := symm_star (step (n+1) y x z hyx hxz)
      rw [← hy]
      exact le_of_not_gt (wf.not_lt_min (A y)
        ⟨n+1, fun t ht ↦ hz (step n z y t hzy ht)⟩)
    exact fun i hi j hj ↦ le_antisymm (key i j hi hj) (key j i hj hi)

/-- Every fully T₄ space is paracompact, without a separation hypothesis. -/
public theorem paracompactSpace : ParacompactSpace X := by
  classical
  constructor
  intro ι U ho hc
  obtain ⟨W,hwo,hw,hwc,hwf⟩ := refine_levels U ho hc
  let L (n : ℕ) := ⋃ i, W n i
  have := countablyParacompactSpace (X := X)
  obtain ⟨T,hto,htc,htf,ht⟩ := CountablyParacompactSpace.locallyFinite_refinement (range L)
    (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (hwo n))
    (by rw [sUnion_range]; exact hwc)
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_,⟨n,rfl⟩,hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  let G (p : T × ι) := p.1.val ∩ W (n p.1) p.2
  refine ⟨T × ι,G,fun p ↦ (hto _ p.1.property).inter (hwo _ _), ?_, ?_,
    fun p ↦ ⟨p.2,inter_subset_right.trans (hw _ _)⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t,ht,hx⟩ := mem_sUnion.mp (htc.symm ▸ mem_univ x : x ∈ ⋃₀ T)
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hn ⟨t,ht⟩ hx)
    exact mem_iUnion.mpr ⟨(⟨t,ht⟩,i),hx,hi⟩
  · intro x
    obtain ⟨A,hA,hf⟩ := htf x
    let F := {t : T | (t.val ∩ A).Nonempty}
    choose B hB hfin using fun t : T ↦ hwf (n t) x
    let I := ⋃ t ∈ F, {i | (W (n t) i ∩ B t).Nonempty}
    have hi : I.Finite := hf.biUnion fun t _ ↦ hfin t
    refine ⟨A ∩ ⋂ t ∈ F, B t, Filter.inter_mem hA
      ((Filter.biInter_mem hf).mpr fun t _ ↦ hB t), (hf.prod hi).subset ?_⟩
    rintro ⟨t,i⟩ ⟨y,⟨hyt,hyi⟩,hyA,hyB⟩
    have ht : t ∈ F := ⟨y,hyt,hyA⟩
    exact ⟨ht,mem_iUnion₂.mpr ⟨t,ht,y,hyi,mem_iInter₂.mp hyB t ht⟩⟩

end TopologyByExample.FullyT4Space
