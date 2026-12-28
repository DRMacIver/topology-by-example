/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.HurewiczPowers

/-!
# Hurewicz selection with countable deletions in a product factor

Ordinary rectangles cover all but countably many exceptional fibres.
Include finitely many of the fibre selections in each inning, eventually
including each one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.CocountableRefinement

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable deletions in a factor preserve Hurewicz selection. -/
theorem hurewicz_prod (h : Hurewicz (X × Y)) : Hurewicz (CocountableRefinement X × Y) := by
  classical
  apply Hurewicz.of_select
  intro U hu
  choose W hw hm using fun n ↦ (hu n).covers
  let i (n) (p) : U n := ⟨W n p, hw n p⟩
  choose A V ha hv hza hzv hs using fun n z ↦
    isOpen_prod_iff.mp ((hu n).isOpen _ (hw n z)) z.1 z.2 (hm n z)
  choose B hb C hc hzb ht using fun n z ↦ isOpen_iff.mp (ha n z) _ (hza n z)
  let R (n : ℕ) z := B n z ×ˢ V n z
  obtain ⟨F, hf⟩ := h.select R (fun n z ↦ (hb n z).prod (hv n z))
    (fun n p ↦ ⟨(ofOrig p.1, p.2), (hzb _ _).1, hzv _ _⟩)
  let D := ⋃ n, ⋃ p ∈ F n, C n p
  have hd : D.Countable := countable_iUnion fun n ↦
    (F n).countable_toSet.biUnion fun p _ ↦ hc n p
  have : Countable D := hd.to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat D
  let E (n) := ((finite_Iic n).preimage hi.injOn).toFinset
  let q (x : D) (p : X × Y) := (ofOrig x.val, p.2)
  have hq (x) : Continuous (q x) := continuous_const.prodMk continuous_snd
  choose G hg using fun x ↦ h.select (fun n (j : U n) ↦ q x ⁻¹' j.val)
    (fun n j ↦ ((hu n).isOpen _ j.property).preimage (hq x))
    (fun n p ↦ ⟨i n (q x p), hm _ _⟩)
  refine ⟨fun n ↦ (F n).image (i n) ∪ (E n).biUnion fun x ↦ G x n, fun z ↦ ?_⟩
  let p := (toOrig z.1, z.2)
  by_cases hx : toOrig z.1 ∈ D
  · let x : D := ⟨_, hx⟩
    filter_upwards [eventually_ge_atTop (e x), hg x p] with n hn h
    obtain ⟨j, hj, hz⟩ := h
    have he : x ∈ E n := Set.Finite.mem_toFinset _ |>.mpr hn
    exact ⟨j, Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨x, he, hj⟩), hz⟩
  filter_upwards [hf p] with n hn
  obtain ⟨r, hr, hz⟩ := hn
  have hc' : toOrig z.1 ∉ C n r := fun h ↦ hx
    (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨r, hr, h⟩⟩)
  exact ⟨i n r, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hr),
    hs n r ⟨ht n r z.1 ⟨hz.1, hc'⟩, hz.2⟩⟩

/-- The Hurewicz property is invariant under cocountable refinement. -/
theorem hurewicz_iff : Hurewicz (CocountableRefinement X) ↔ Hurewicz X := by
  refine ⟨fun h ↦ h.image continuous_toOrig toOrig_surjective, fun h ↦ ?_⟩
  have hu := h.image (f := fun x ↦ (x, ()))
    (continuous_id.prodMk continuous_const) (fun z ↦ ⟨z.1, rfl⟩)
  exact (hurewicz_prod hu).image continuous_fst fun x ↦ ⟨(x, ()), rfl⟩

universe u

/-- Refine a finite number of copies of one factor in a Hurewicz product. -/
theorem hurewicz_fin_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (h : Hurewicz ((Fin n → X) × Y)) :
    Hurewicz ((Fin n → CocountableRefinement X) × Y) := by
  induction n generalizing Y with
  | zero =>
    refine h.image
      (f := fun p ↦ ((Fin.elim0 : Fin 0 → CocountableRefinement X), p.2))
      (continuous_const.prodMk continuous_snd) ?_
    exact fun p ↦ ⟨(Fin.elim0, p.2), Prod.ext (Subsingleton.elim _ _) rfl⟩
  | succ n ih =>
    have hx : Hurewicz ((Fin n → X) × (X × Y)) := by
      refine h.image (f := fun p ↦ ((fun i : Fin n ↦ p.1 i.succ), p.1 0, p.2)) ?_ ?_
      · exact (continuous_pi fun i ↦ (continuous_apply i.succ).comp continuous_fst).prodMk
          (((continuous_apply 0).comp continuous_fst).prodMk continuous_snd)
      exact fun p ↦ ⟨(Fin.cons p.2.1 p.1, p.2.2), by simp⟩
    have hm : Hurewicz (X × ((Fin n → CocountableRefinement X) × Y)) :=
      (ih hx).image (f := fun p ↦ (p.2.1, p.1, p.2.2))
        (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
        fun p ↦ ⟨(p.2.1, p.1, p.2.2), rfl⟩
    refine (hurewicz_prod hm).image (f := fun p ↦ (Fin.cons p.1 p.2.1, p.2.2)) ?_ ?_
    · exact (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ CocountableRefinement X)
        continuous_fst continuous_snd.fst).prodMk continuous_snd.snd
    exact fun p ↦ ⟨(p.1 0, Fin.tail p.1, p.2), Prod.ext (Fin.cons_self_tail p.1) rfl⟩

/-- Hurewicz selection in all finite powers is invariant under cocountable refinement. -/
theorem omega_hurewicz_iff {X : Type u} [TopologicalSpace X] :
    OmegaHurewicz (CocountableRefinement X) ↔ OmegaHurewicz X := by
  refine ⟨fun h ↦ h.image continuous_toOrig toOrig_surjective, fun h n ↦ ?_⟩
  have hu : Hurewicz ((Fin n → X) × PUnit.{u+1}) :=
    (h n).image (f := fun z ↦ (z, PUnit.unit))
      (continuous_id.prodMk continuous_const) fun z ↦ ⟨z.1, rfl⟩
  exact (hurewicz_fin_prod _ hu).image continuous_fst fun z ↦ ⟨(z, PUnit.unit), rfl⟩

end TopologyByExample.CocountableRefinement
