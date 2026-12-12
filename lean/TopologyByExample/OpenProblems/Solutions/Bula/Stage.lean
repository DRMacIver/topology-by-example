/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.Split
public import TopologyByExample.OpenProblems.Solutions.Bula.Layer
import Mathlib.Data.Finset.Powerset

/-!
# Constructing one layer for disjoint closed sections

Only finitely many earlier base sets meet a given point, even after taking closures.
Each admissible combination of earlier sets therefore gives one of finitely many
requirements on the new pair of open sets. The finite splitting lemma meets them all.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def Fits (L : ℕ → Layer X Y) (n : ℕ) (y : Y) (T : Finset (ℕ × Y)) : Prop :=
  (∀ p ∈ T, p.1 < n) ∧ InjOn Prod.fst (↑T : Set (ℕ × Y)) ∧
    ∀ p ∈ T, y ∈ closure ((L p.1).base p.2)

private theorem finite_patterns (L : ℕ → Layer X Y) (n : ℕ) (y : Y) :
    {T | Fits L n y T}.Finite := by
  classical
  let S (k : ℕ) := ((L k).loc.closure.point_finite y).toFinset
  let D := (Finset.range n).biUnion fun k ↦ (S k).image (fun t ↦ (k,t))
  apply (D.powerset.finite_toSet).subset
  intro T h
  apply Finset.mem_powerset.mpr
  rintro ⟨k,t⟩ hp
  refine Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (h.1 _ hp), ?_⟩
  exact Finset.mem_image.mpr ⟨t, (by simpa [S] using h.2.2 (k,t) hp), rfl⟩

private theorem stable_patterns (L : ℕ → Layer X Y) (n : ℕ) (y : Y) :
    ∀ᶠ z in 𝓝 y, ∀ T, Fits L n z T → Fits L n y T := by
  have h (k : ℕ) : ∀ᶠ z in 𝓝 y, ∀ i, z ∈ closure ((L k).base i) →
      y ∈ closure ((L k).base i) := by
    filter_upwards [(L k).loc.closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) y]
      with z hz
    intro i hi
    by_contra hy
    exact mem_iInter₂.mp hz i hy hi
  have hh := (eventually_all_finset (Finset.range n)).mpr (fun k _ ↦ h k)
  filter_upwards [hh] with z hz
  intro T ht
  exact ⟨ht.1,ht.2.1,fun p hp ↦ hz p.1 (Finset.mem_range.mpr (ht.1 p hp)) p.2 (ht.2.2 p hp)⟩

private def slice (L : ℕ → Layer X Y) (T : Finset (ℕ × Y)) (c : Bool) : Set X :=
  ⋂ p ∈ T, (L p.1).side p.2 c

/-- Given the old layers, choose two open sets that meet every earlier requirement
at all points of a neighborhood of the specified base point. -/
private theorem at_point [T4Space X] [RegularSpace Y] (hf : IsOpenMap f)
    (hc : CrowdedFibers f) (L : ℕ → Layer X Y) (n : ℕ) (hg : Good f L n) (y : Y) :
    ∃ (W : Set Y) (U : Bool → Set X), IsOpen W ∧ y ∈ W ∧
      (∀ c, IsOpen (U c)) ∧ Disjoint (closure (U false)) (closure (U true)) ∧
      ∀ z ∈ closure W, ∀ T, Fits L n z T → ∀ c, z ∈ f '' (slice L T c ∩ U c) := by
  classical
  let P := {T | Fits L n y T}
  have : Finite P := (finite_patterns L n y).to_subtype
  let A (i : P × Bool) := slice L i.1.val i.2
  have ho (i : P × Bool) : IsOpen (A i) :=
    isOpen_biInter_finset fun p _ ↦ (L p.1).side_open p.2 i.2
  have ha (i : P × Bool) : y ∈ f '' A i := by
    obtain ⟨x,hx,hs⟩ := hg i.1.val i.1.property.1 i.1.property.2.1 y i.1.property.2.2 i.2
    exact ⟨x,mem_iInter₂.mpr hs,hx⟩
  obtain ⟨U,V,hU,hV,hd,O,hO,hy,hm⟩ := split hf hc y A ho ha
  let side : Bool → Set X := fun c ↦ if c then V else U
  let E := {z | ∀ T, Fits L n z T → Fits L n y T}
  have hN : O ∩ E ∈ 𝓝 y := inter_mem (hO.mem_nhds hy) (stable_patterns L n y)
  obtain ⟨W,hW,hyW,hcl⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (show O ∩ E ∈ 𝓝ˢ ({y} : Set Y) by simpa using hN)
  refine ⟨W,side,hW,hyW (mem_singleton _),fun c ↦ ?_,hd,?_⟩
  · cases c <;> assumption
  · intro z hz T ht c
    have hmz := hcl hz
    let i : P := ⟨T,hmz.2 T ht⟩
    cases c
    · exact (hm (i,false)).1 hmz.1
    · exact (hm (i,true)).2 hmz.1

/-- Extend a valid sequence by one layer, without changing any of its earlier layers. -/
theorem extend [T4Space X] [RegularSpace Y] [ParacompactSpace Y] (hf : IsOpenMap f)
    (hc : CrowdedFibers f) (L : ℕ → Layer X Y) (n : ℕ) (hg : Good f L n) :
    ∃ M : ℕ → Layer X Y, (∀ k < n, M k = L k) ∧ Good f M (n+1) := by
  classical
  choose W U hW hy ho hd hreq using at_point hf hc L n hg
  obtain ⟨V,hV,hcov,hfin,hsub⟩ := precise_refinement W hW
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,hy y⟩)
  let lev : Layer X Y := ⟨V,U,hV,hcov,hfin,ho,hd⟩
  let M := Function.update L n lev
  have hM (k : ℕ) (hk : k < n) : M k = L k := Function.update_of_ne hk.ne _ _
  have he : M n = lev := Function.update_self ..
  refine ⟨M,hM,?_⟩
  intro T hlt hinj z hz c
  let S := T.filter fun p ↦ p.1 < n
  have sm (p) (hp : p ∈ S) : p ∈ T ∧ p.1 < n := Finset.mem_filter.mp hp
  have fit : Fits L n z S :=
    ⟨fun p hp ↦ (sm p hp).2, hinj.mono (Finset.filter_subset _ _),
      fun p hp ↦ hM p.1 (sm p hp).2 ▸ hz p (sm p hp).1⟩
  by_cases h : ∃ t, (n,t) ∈ T
  · obtain ⟨t,ht⟩ := h
    have hzt : z ∈ closure (V t) := by simpa only [he,lev] using hz (n,t) ht
    obtain ⟨x,⟨hx,hxt⟩,rfl⟩ := hreq t z (closure_mono (hsub t) hzt) S fit c
    refine ⟨x,rfl,?_⟩
    intro p hp
    by_cases hk : p.1 < n
    · rw [hM _ hk]
      exact mem_iInter₂.mp hx p (Finset.mem_filter.mpr ⟨hp,hk⟩)
    · have hn : p.1 = n := by have := hlt p hp; omega
      have eqp : p = (n,t) := hinj hp ht hn
      simpa only [eqp,he,lev] using hxt
  · have hs (p) (hp : p ∈ T) : p.1 < n := by
      have := hlt p hp
      by_contra! hn
      have eqn : p.1 = n := by omega
      exact h ⟨p.2,eqn ▸ hp⟩
    obtain ⟨x,hx,hsx⟩ := hg T hs hinj z (fun p hp ↦ hM p.1 (hs p hp) ▸ hz p hp) c
    exact ⟨x,hx,fun p hp ↦ (hM p.1 (hs p hp)).symm ▸ hsx p hp⟩

end TopologyByExample.OpenProblems.Solutions.Bula
