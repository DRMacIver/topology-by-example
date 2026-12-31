/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart01

/-!
# Diagonal intersections of clubs control sections of open relations

Suppose each uncountable subset of one level of an ordinal sequence
accumulates at prescribed points over a club in a second, stationary,
level. Any open diagonal relation then has cocountable sections on
the first level, with at most countably many exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ClubDiagonal

open GoodManifold OrdinalCombinatorics Order

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- On a club of cuts in a stationary set, each uncountable subset of
the given level accumulates from the left at the prescribed points.
The club is allowed to depend on the subset. -/
def ClubClosure (A S : Set Index) (a p : Index → X) : Prop :=
  ∀ B ⊆ A, ¬ B.Countable →
    ∃ C : Set Index, IsClub C ∧ ∀ c ∈ S ∩ C, p c ∈ closure (a '' (B ∩ Iio c))

variable {A S : Set Index} {a p : Index → X}

/-- The accumulation hypothesis passes to continuous images. -/
theorem ClubClosure.map (h : ClubClosure A S a p) {f : X → Y} (hf : Continuous f) :
    ClubClosure A S (f ∘ a) (f ∘ p) := by
  intro B hb hu
  obtain ⟨C,hC,hc⟩ := h B hb hu
  refine ⟨C,hC,fun c hm ↦ ?_⟩
  rw [image_comp]
  exact image_closure_subset_closure_image hf ⟨_,hc c hm,rfl⟩

/-- Only countably many sections of an open diagonal neighbourhood
can miss uncountably many points of the indexed level. -/
theorem ClubClosure.rows (h : ClubClosure A S a p) (hs : IsStationary S)
    {U : Set (X × X)} (ho : IsOpen U) (hd : diagonal X ⊆ U) :
    {x ∈ A | ¬ {y ∈ A | (a x,a y) ∉ U}.Countable}.Countable := by
  let B (x : Index) := {y ∈ A | (a x,a y) ∉ U}
  let D := {x ∈ A | ¬ (B x).Countable}
  have aux (x : Index) : ∃ C : Set Index, IsClub C ∧
      (x ∈ D → ∀ c ∈ S ∩ C, p c ∈ closure (a '' (B x ∩ Iio c))) := by
    by_cases hx : x ∈ D
    · obtain ⟨C,hC,hc⟩ := h (B x) (fun _ hy ↦ hy.1) hx.2
      exact ⟨C,hC,fun _ ↦ hc⟩
    exact ⟨univ,IsClub.univ,fun hm ↦ (hx hm).elim⟩
  choose C hC hc using aux
  by_contra hn
  obtain ⟨E,hE,he⟩ := h D (fun _ hx ↦ hx.1) hn
  obtain ⟨c,hcs,hce,hc'⟩ := hs (hE.inter omegaOne_cof_ne_aleph0
    (IsClub.diag omegaOne_cof_ne_aleph0 hC))
  obtain ⟨V,W,hv,hw,hcv,hcw,hvw⟩ := isOpen_prod_iff.mp ho (p c) (p c) (hd rfl)
  obtain ⟨_,hx,⟨x,⟨hxd,hxc⟩,rfl⟩⟩ := mem_closure_iff.mp (he c ⟨hcs,hce⟩) V hv hcv
  obtain ⟨_,hy,⟨y,⟨hyb,_⟩,rfl⟩⟩ := mem_closure_iff.mp
    (hc x hxd c ⟨hcs,hc' x hxc⟩) W hw hcw
  exact hyb.2 (hvw (show (a x,a y) ∈ V ×ˢ W from ⟨hx,hy⟩))

/-- Under a Gδ diagonal, the indexed values on an uncountable level are
constant off a countable set. -/
theorem ClubClosure.constant (h : ClubClosure A S a p) (hs : IsStationary S)
    (ha : ¬ A.Countable) (hd : IsGδ (diagonal X)) :
    ∃ y : X, {x ∈ A | a x ≠ y}.Countable := by
  obtain ⟨U,ho,he⟩ := hd.eq_iInter_nat
  have hr := countable_iUnion fun n ↦ h.rows hs (ho n)
    (he.subset.trans (iInter_subset U n))
  obtain ⟨x,hx,hx'⟩ := not_subset.mp (fun t ↦ ha (hr.mono t))
  have hc (n : ℕ) : {y ∈ A | (a x,a y) ∉ U n}.Countable :=
    by_contra fun hn ↦ hx' (mem_iUnion.mpr ⟨n,hx,hn⟩)
  refine ⟨a x,(countable_iUnion hc).mono fun y hy ↦ ?_⟩
  by_contra hn
  exact hy.2 (show a x = a y from he.symm.subset (mem_iInter.mpr fun n ↦
    by_contra fun hny ↦ hn (mem_iUnion.mpr ⟨n,hy.1,hny⟩))).symm

end TopologyByExample.ClubDiagonal
