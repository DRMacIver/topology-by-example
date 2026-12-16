/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle09`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.HeBlocks
section _Consolidated_001

/-!
# Extending the dcpo by a block

A new block has an internal order and prescribed upper sets among older
points. A directed subset either has a supremum in the block or reaches
a designated old point. We verify the common construction once for the three
kinds of blocks used in Zhengmao He's *A locally compact dcpo is not Scott sober*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.HeDcpo

open He

variable {J : Type} [PartialOrder J] {a : Rank} {h : J → ℚ} {A : J → Set HeDcpo}

/-- Sufficient data for a block of points at a fixed rank. -/
structure Plan (a : Rank) (h : J → ℚ) (A : J → Set HeDcpo) : Prop where
  code : Raw.FitsStage a J
  mono : Monotone h
  anti : Antitone A
  upper : ∀ i, IsUpperSet (A i)
  rank : ∀ i, ∀ y ∈ A i, y.rk < a
  height : ∀ i, ∀ y ∈ A i, h i ≤ y.ht
  trace : ∀ i (c : Coord), ∃ S : Finset (Letter c.2.2),
    S.card ≤ width (u (h i)) (weight c) ∧
    (∀ j ≥ i, h j = c.1 → Γ a c.2.1 c.2.2 ⊆ S) ∧
    ∀ y ∈ A i, y.ht = c.1 → Γ y.rk c.2.1 c.2.2 ⊆ S
  limit : ∀ D : Set J, D.Nonempty → DirectedOn (· ≤ ·) D →
    (∃ j, IsLUB D j ∧ (∀ w, (∀ i ∈ D, w ∈ A i) → w ∈ A j) ∧
      ∀ t < h j, ∃ i ∈ D, t < h i) ∨
    (∃ z : HeDcpo, (∀ j, ¬∀ i ∈ D, i ≤ j) ∧ (∀ i ∈ D, z ∈ A i) ∧
      (∀ w, (∀ i ∈ D, w ∈ A i) → z ≤ w) ∧ ∀ t < z.ht, ∃ i ∈ D, t < h i)

/-- The upper cones and labels of a copy of a block. -/
structure Copy (a : Rank) (h : J → ℚ) (A : J → Set HeDcpo) (x : J → HeDcpo) : Prop where
  injective : Function.Injective x
  rank : ∀ i, (x i).rk = a
  height : ∀ i, (x i).ht = h i
  up : ∀ i y, x i ≤ y ↔ (∃ j ≥ i, x j = y) ∨ y ∈ A i

private structure Rep (a : Rank) (h : J → ℚ) (A : J → Set HeDcpo) (x : J → Raw) :
    Prop where
  inj : Function.Injective x
  rank : ∀ i, (x i).rk = a
  height : ∀ i, (x i).ht = h i
  up : ∀ i y, y ∈ (x i).up ↔ (∃ j ≥ i, x j = y) ∨ y ∈ raw '' A i

namespace Rep

variable {x : J → Raw}

private theorem internal (b : Plan a h A) (e : Rep a h A x) {i j : J} :
    x j ∈ (x i).up ↔ i ≤ j := by
  rw [e.up]
  refine ⟨?_,fun hij ↦ Or.inl ⟨j,hij,rfl⟩⟩
  rintro (⟨k,hk,he⟩|⟨w,hw,he⟩)
  · exact (e.inj he) ▸ hk
  · have hwa : w.raw.rk < a := b.rank i w hw
    rw [he,e.rank] at hwa
    exact (lt_irrefl _ hwa).elim

private theorem external (_b : Plan a h A) (e : Rep a h A x) {w : HeDcpo} (hr : w.rk < a) {i : J} :
    w.raw ∈ (x i).up ↔ w ∈ A i := by
  rw [e.up]
  refine ⟨?_,fun hw ↦ Or.inr ⟨w,hw,rfl⟩⟩
  rintro (⟨j,_,he⟩|⟨y,hy,he⟩)
  · exact (hr.ne (show w.raw.rk = a from he ▸ e.rank j)).elim
  · exact (HeDcpo.ext he) ▸ hy

private theorem sup (b : Plan a h A) (e : Rep a h A x) (i : J)
    (D : Set Raw) (hne : D.Nonempty) (hall : ∀ y ∈ D, y ∈ (x i).up ∧ y.rk = (x i).rk)
    (hd : DirectedOn (fun y z ↦ z ∈ y.up) D) :
    ∃ z, (∀ y ∈ D, z ∈ y.up) ∧ (∀ w, (∀ y ∈ D, w ∈ y.up) → w ∈ z.up) ∧
      ∀ t < z.ht, ∃ y ∈ D, t < y.ht := by
  let F := x ⁻¹' D
  have rep (y) (hy : y ∈ D) : ∃ j ∈ F, x j = y := by
    rcases (e.up _ _).mp (hall y hy).1 with ⟨j,_,rfl⟩|⟨w,hw,rfl⟩
    · exact ⟨j,hy,rfl⟩
    · exact ((b.rank i w hw).ne ((hall _ hy).2.trans (e.rank i))).elim
  obtain ⟨y,hy⟩ := hne
  obtain ⟨j,hj,rfl⟩ := rep y hy
  have hdir : DirectedOn (· ≤ ·) F := by
    intro l hl k hk
    obtain ⟨z,hz,hlz,hkz⟩ := hd _ hl _ hk
    obtain ⟨r,hr,rfl⟩ := rep _ hz
    exact ⟨r,hr,(internal b e).mp hlz,(internal b e).mp hkz⟩
  have reach {t} (he : ∃ k ∈ F, t < h k) : ∃ y ∈ D, t < y.ht := by
    obtain ⟨k,hk,hkt⟩ := he
    exact ⟨x k,hk,(e.height k).symm ▸ hkt⟩
  rcases b.limit F ⟨j,hj⟩ hdir with ⟨l,hl,he,ht⟩|⟨z,hz,hu,he,ht⟩
  · refine ⟨x l, ?_, ?_, fun t htl ↦ reach (ht t (htl.trans_eq (e.height l)))⟩
    · intro y hy
      obtain ⟨k,hk,rfl⟩ := rep _ hy
      exact (internal b e).mpr (hl.1 hk)
    · intro w hw
      rcases (e.up _ _).mp (hw _ hj) with ⟨k,_,rfl⟩|⟨v,hv,rfl⟩
      · exact (internal b e).mpr (hl.2 fun m hm ↦ (internal b e).mp (hw _ hm))
      · exact (external b e (b.rank j v hv)).mpr
          (he v fun m hm ↦ (external b e (b.rank j v hv)).mp (hw _ hm))
  · refine ⟨z.raw, ?_, ?_, fun t htz ↦ reach (ht t htz)⟩
    · intro y hy
      obtain ⟨k,hk,rfl⟩ := rep _ hy
      exact (e.up _ _).mpr (Or.inr ⟨z,hu k hk,rfl⟩)
    · intro w hw
      rcases (e.up _ _).mp (hw _ hj) with ⟨k,_,rfl⟩|⟨v,hv,rfl⟩
      · exact (hz k fun m hm ↦ (internal b e).mp (hw _ hm)).elim
      · exact he v fun m hm ↦ (external b e (b.rank j v hv)).mp (hw _ hm)

private theorem valid (b : Plan a h A) (e : Rep a h A x) (i : J) : Good (x i) := by
  refine ⟨(internal b e).mpr le_rfl, ?_, ?_, ?_, ?_, ?_, sup b e i⟩
  · intro y hy hy'
    rcases (e.up _ _).mp hy with ⟨j,hij,rfl⟩|⟨w,hw,rfl⟩
    · exact congrArg x (hij.antisymm ((internal b e).mp hy'))
    · exact ((b.rank i w hw).not_ge ((e.rank i).ge.trans (w.safe.1.rank _ hy'))).elim
  · intro y hy z hz
    rcases (e.up _ _).mp hy with ⟨j,hij,rfl⟩|⟨w,hw,rfl⟩
    · rw [e.up] at hz ⊢
      rcases hz with ⟨k,hjk,rfl⟩|⟨w,hw,rfl⟩
      · exact Or.inl ⟨k,hij.trans hjk,rfl⟩
      · exact Or.inr ⟨w,b.anti hij hw,rfl⟩
    · let v : HeDcpo := ⟨z,w.safe.above hz⟩
      exact (e.up _ _).mpr (Or.inr ⟨v,b.upper i (show w ≤ v from hz) hw,rfl⟩)
  · intro y hy
    rw [e.rank]
    rcases (e.up _ _).mp hy with ⟨j,_,rfl⟩|⟨w,hw,rfl⟩
    · exact (e.rank j).le
    · exact (b.rank i w hw).le
  · intro y hy
    rw [e.height]
    rcases (e.up _ _).mp hy with ⟨j,hij,rfl⟩|⟨w,hw,rfl⟩
    · exact (b.mono hij).trans_eq (e.height j).symm
    · exact b.height i w hw
  · intro c
    obtain ⟨S,hs,hint,hext⟩ := b.trace i c
    rw [e.height]
    refine ⟨S,hs,fun y hy he ↦ ?_⟩
    rcases (e.up _ _).mp hy with ⟨j,hij,rfl⟩|⟨w,hw,rfl⟩
    · rw [e.rank]
      exact hint _ hij ((e.height j).symm.trans he)
    · exact hext w hw he

private theorem safe (b : Plan a h A) (e : Rep a h A x) (i : J) : Safe (x i) := by
  refine ⟨valid b e i, fun y hy ↦ ?_⟩
  rcases (e.up _ _).mp hy with ⟨j,_,rfl⟩|⟨w,_,rfl⟩
  · exact valid b e j
  · exact w.safe.1

end Rep

/-- All blocks satisfying the plan conditions occur in the dcpo. -/
theorem Plan.realizeTagged (b : Plan a h A) (g : Data) :
    ∃ x, Copy a h A x ∧ ∀ i, (x i).raw.info = g := by
  obtain ⟨z,hi,hz,hr,hh,hu⟩ := Raw.realize g a b.code h (· ≤ ·) (fun i ↦ raw '' A i) (by
    rintro i _ ⟨w,hw,rfl⟩
    exact b.rank i w hw)
  have e : Rep a h A z := ⟨hz,hr,hh,hu⟩
  let x := fun i ↦ (⟨z i,Rep.safe b e i⟩ : HeDcpo)
  refine ⟨x,⟨fun i j he ↦ hz (congrArg raw he),hr,hh,fun i y ↦ ?_⟩,hi⟩
  change y.raw ∈ (z i).up ↔ _
  rw [hu]
  constructor
  · rintro (⟨j,hj,he⟩|⟨w,hw,he⟩)
    · exact Or.inl ⟨j,hj,HeDcpo.ext he⟩
    · exact Or.inr ((HeDcpo.ext he) ▸ hw)
  · rintro (⟨j,hj,rfl⟩|hy)
    · exact Or.inl ⟨j,hj,rfl⟩
    · exact Or.inr ⟨y,hy,rfl⟩

/-- A copy with no restrictions on the name of the block. -/
theorem Plan.realize (b : Plan a h A) : ∃ x, Copy a h A x := by
  obtain ⟨x,hx,_⟩ := b.realizeTagged fun _ ↦ ∅
  exact ⟨x,hx⟩

end TopologyByExample.HeDcpo

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HeParameters
section _Consolidated_002

/-!
# Parameter points in He's dcpo

At any lower height, a prescribed upper set whose markers are contained
in an allowed array becomes the strict upper set of a point. This is
construction (I) in Zhengmao He's *A locally compact dcpo is not Scott sober*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.HeDcpo

open He

/-- A point with the indicated height, rank, and strict upper set. -/
structure Label (s : ℚ) (a : Rank) (E : Set HeDcpo) (x : HeDcpo) : Prop where
  height : x.ht = s
  rank : x.rk = a
  cone : ∀ y, x ≤ y ↔ x = y ∨ y ∈ E

/-- The conditions imposed on the external points. -/
structure Admits (s : ℚ) (g : Data) (E : Set HeDcpo) : Prop where
  upper : IsUpperSet E
  height : ∀ x ∈ E, s < x.ht
  fits : ∀ x ∈ E, ∀ i : Coord, x.ht = i.1 → Γ x.rk i.2.1 i.2.2 ⊆ g i

/-- A singleton block with prescribed upper set. -/
theorem label_exists {s : ℚ} {g : Data} (hg : Allowed s g)
    {E : Set HeDcpo} (he : Admits s g E) (a : Rank) (hr : ∀ x ∈ E, x.rk < a) :
    ∃ x, Label s a E x ∧ x.raw.info = g := by
  have hp : Plan a (fun _ : Unit ↦ s) (fun _ ↦ E) := by
    refine ⟨⟨fun _ ↦ (∅,0),fun _ _ _ ↦ Subsingleton.elim _ _, fun _ _ hx ↦ hx.elim⟩,
      monotone_const, antitone_const, fun _ ↦ he.upper, fun _ ↦ hr,
      fun _ x hx ↦ (he.height x hx).le, ?_, ?_⟩
    · intro _ i
      by_cases hi : s = i.1
      · refine ⟨Γ a i.2.1 i.2.2, (marker_le a i).trans (width_mono ?_ _),
          fun _ _ _ ↦ Finset.Subset.refl _, fun x hx h ↦ ?_⟩
        · linarith [ε_pos,p_low s,p_lt s]
        · exact ((he.height x hx).ne (hi.trans h.symm)).elim
      · exact ⟨g i,(hg i).trans (width_mono (p_lt s).le _),
          fun _ _ h ↦ (hi h).elim,fun x hx ↦ he.fits x hx i⟩
    · intro D hn _
      obtain ⟨j,hj⟩ := hn
      exact Or.inl ⟨j, ⟨fun i _ ↦ (Subsingleton.elim i j).le,fun _ h ↦ h hj⟩,
        fun _ h ↦ h j hj,fun _ ht ↦ ⟨j,hj,ht⟩⟩
  obtain ⟨p,hp,hi⟩ := hp.realizeTagged g
  refine ⟨p (),⟨hp.height _,hp.rank _,fun y ↦ ?_⟩,hi ()⟩
  rw [hp.up]
  refine or_congr ?_ Iff.rfl
  exact ⟨by rintro ⟨⟨⟩,_,he⟩; exact he,fun he ↦ ⟨(),le_rfl,he⟩⟩

/-- A parameter at height s. -/
@[ext] structure Param (s : ℚ) where
  /-- A bounding array. -/
  g : Data
  /-- The proposed strict upper set. -/
  E : Set HeDcpo
  /-- The width of the array is admissible. -/
  ok : Allowed s g
  /-- The strict upper set obeys the height and marker restrictions. -/
  good : Admits s g E

namespace Param

variable {s : ℚ}

/-- The rank of the parameter depends only on the bounding array. -/
def rank (v : Param s) := (bound v.ok).choose

/-- The order and height data are realized at the assigned rank. -/
theorem exists_point (v : Param s) : ∃ x, Label s v.rank v.E x ∧ x.raw.info = v.g :=
  label_exists v.ok v.good _ fun x hx ↦
    (bound v.ok).choose_spec x.rk x.ht (fun j k ↦ v.good.fits x hx (x.ht,j,k) rfl)

/-- Point of the dcpo attached to a parameter. -/
def x (v : Param s) := v.exists_point.choose

theorem label (v : Param s) : Label s v.rank v.E v.x := v.exists_point.choose_spec.1

theorem x_injective : Function.Injective (x (s := s)) := by
  intro v w he
  refine Param.ext (v.exists_point.choose_spec.2.symm.trans
    ((congrArg (fun y : HeDcpo ↦ y.raw.info) he).trans w.exists_point.choose_spec.2)) ?_
  have hh (q : Param s) (y) : y ∈ q.E ↔ q.x < y := by
    rw [lt_iff_le_and_ne, q.label.cone]
    exact ⟨fun hy ↦ ⟨Or.inr hy,fun h ↦ (q.good.height y hy).ne
      (q.label.height.symm.trans (congrArg ht h))⟩,fun h ↦ h.1.resolve_left h.2⟩
  ext y
  rw [hh, hh, he]

theorem rank_eq {v w : Param s} (he : v.g = w.g) : v.rank = w.rank := by
  cases v; cases w; simp only at he; subst_vars; rfl

/-- Every higher point can be the least member of the prescribed strict upper set. -/
theorem above (y : HeDcpo) (hy : s < y.ht) : ∃ v : Param s, v.E = Ici y := by
  choose g hg ht using y.cone
  have ok : Allowed s g :=
    fun i ↦ (hg i).trans (width_mono (gap hy).le _)
  exact ⟨⟨g,Ici y,ok,IsUpperSet.Ici y,fun _ hz ↦ hy.trans_le (ht_mono hz),
    fun z hz i ↦ ht i z hz⟩,rfl⟩

end Param

/-- At any height and rank there is a maximal point. -/
theorem maximal_point (s : ℚ) (a : Rank) : ∃ x, Label s a ∅ x := by
  obtain ⟨x,hx,_⟩ := label_exists (s := s) (g := fun _ ↦ ∅) (fun _ ↦ by simp)
    ⟨isUpperSet_empty, by simp, by simp⟩ a (by simp)
  exact ⟨x,hx⟩

end TopologyByExample.HeDcpo

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HeTopology
section _Consolidated_003

/-!
# The Scott topology on He's dcpo

We use the height calculation of Lemma 3.2 of Zhengmao He's
*A locally compact dcpo is not Scott sober* to obtain the candidate basic opens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.HeDcpo

open He

instance : TopologicalSpace HeDcpo where
  IsOpen U := IsUpperSet U ∧ ∀ D : Set HeDcpo, D.Nonempty → DirectedOn (· ≤ ·) D →
    ∀ x, IsLUB D x → x ∈ U → (D ∩ U).Nonempty
  isOpen_univ := ⟨isUpperSet_univ, fun _ hn _ _ _ _ ↦ by simpa⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1,fun D hn hd x hx h ↦ ?_⟩
    obtain ⟨y,hy,hyu⟩ := hu.2 D hn hd x hx h.1
    obtain ⟨z,hz,hzv⟩ := hv.2 D hn hd x hx h.2
    obtain ⟨w,hw,hyw,hzw⟩ := hd y hy z hz
    exact ⟨w,hw,hu.1 hyw hyu,hv.1 hzw hzv⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro x y hxy ⟨U,hu,hx⟩
      exact ⟨U,hu,(h _ hu).1 hxy hx⟩
    · rintro D hn hd x hx ⟨U,hu,hxU⟩
      obtain ⟨y,hy,hyU⟩ := (h _ hu).2 D hn hd x hx hxU
      exact ⟨y,hy,U,hu,hyU⟩

theorem open_not_le (z : HeDcpo) : IsOpen {x | ¬x ≤ z} := by
  refine ⟨fun _ _ h hn hz ↦ hn (h.trans hz),fun D _ _ x hx hn ↦ ?_⟩
  by_contra h
  exact hn (hx.2 fun y hy ↦ by_contra fun hn' ↦ h ⟨y,hy,hn'⟩)

theorem spec_iff {x y : HeDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ by_contra fun hn ↦ h _ (open_not_le y) hn (le_refl y),
    fun h _ ho hx ↦ ho.1 h hx⟩

instance : T0Space HeDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

private theorem lub {D : Set HeDcpo} {x : HeDcpo} :
    IsSpecLUB D x ↔ IsLUB D x := by
  unfold IsSpecLUB IsLUB IsLeast
  simp only [spec_iff, upperBounds, lowerBounds, mem_ofPred_eq]

private theorem dir {D : Set HeDcpo} : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
  simp only [DirectedOn, spec_iff]

instance : DSpace HeDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x,hx,_⟩ := complete D hn (dir.mp hd)
    refine ⟨x,lub.mpr hx,mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
    exact (ho.2 D hn (dir.mp hd) x hx hu).mono (inter_comm _ _).subset

instance : ScottTopologySpace HeDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      exact ⟨IsOpen.isSaturated ho, fun D hn hd x hx ↦ ho.2 D hn (dir.mp hd) x (lub.mp hx)⟩
    intro h
    exact ⟨fun x y hxy hx ↦ isSaturated_iff_forall_specLE.mp h.1 x hx y (spec_iff.mpr hxy),
      fun D hn hd x hx ↦ h.2 D hn (dir.mpr hd) x (lub.mpr hx)⟩

theorem open_height (t : ℚ) : IsOpen {x : HeDcpo | t < x.ht} := by
  refine ⟨fun _ _ h ht ↦ lt_of_lt_of_le ht (ht_mono h),fun D hn hd x hs hx ↦ ?_⟩
  obtain ⟨y,hy,h⟩ := complete D hn hd
  obtain rfl := hs.unique hy
  exact h t hx

/-- The points above a height threshold and below none of a finite list. -/
def W (t : ℚ) (F : Finset HeDcpo) := {x : HeDcpo | t < x.ht ∧ ∀ y ∈ F, ¬x ≤ y}

theorem open_W (t : ℚ) (F : Finset HeDcpo) : IsOpen (W t F) := by
  have he : W t F = {x : HeDcpo | t < x.ht} ∩ ⋂ y ∈ F, {x | ¬x ≤ y} := by
    ext; simp [W]
  rw [he]
  exact (open_height _).inter (isOpen_biInter_finset fun y _ ↦ open_not_le y)

end TopologyByExample.HeDcpo

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HeChain
section _Consolidated_004

/-!
# Chains at increasing heights

We use construction (III) of Zhengmao He's *A locally compact dcpo is not
Scott sober*. The chain points can have the same heights as their associated
parameter points, since the trace bound accommodates both markers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He

private theorem chain_plan (z : HeDcpo) {t : ℕ → ℚ} (ht : StrictMono t)
    (hl : ∀ n, t n < z.ht) (hu : Tendsto t atTop (𝓝 z.ht)) (v : ∀ n, Param (t n))
    (hv : ∀ n, (v n).E ⊆ Ici z) :
    ∃ a, Plan a t (fun n ↦ Ici z ∪ (fun j ↦ (v j).x) '' Ici n) := by
  let y := fun n ↦ (v n).x
  obtain ⟨a,ha⟩ := later fun n ↦ max z.rk (y n).rk
  have hy (j) : (y j).ht = t j := (v j).label.height
  have htail {w : HeDcpo} (hw : ∀ n, w ∈ Ici z ∪ y '' Ici n) : z ≤ w := by
    rcases hw 0 with h|⟨j,_,rfl⟩
    · exact h
    rcases hw (j+1) with h|⟨k,hk,he⟩
    · exact h
    have heq := ht.injective ((hy k).symm.trans ((congrArg HeDcpo.ht he).trans (hy j)))
    exact (Nat.not_succ_le_self _ (heq ▸ hk)).elim
  refine ⟨a,⟨fun n ↦ (∅,n),fun _ _ h ↦ (Prod.mk.inj h).2,fun _ _ h ↦ h.elim⟩,
    ht.monotone, fun i j hij ↦ union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr hij)),
    ?_, ?_, ?_, ?_, ?_⟩
  · rintro i w w' h (hw|⟨j,hj,rfl⟩)
    · exact Or.inl (le_trans hw h)
    rcases ((v j).label.cone _).mp h with rfl|he
    · exact Or.inr ⟨j,hj,rfl⟩
    exact Or.inl (hv j he)
  · rintro i w (hw|⟨j,_,rfl⟩)
    · exact (rk_anti hw).trans_lt (lt_of_le_of_lt (le_max_left _ _) (ha 0))
    · exact lt_of_le_of_lt (le_max_right _ _) (ha j)
  · rintro i w (hw|⟨j,hj,rfl⟩)
    · exact (hl i).le.trans (ht_mono hw)
    · exact (ht.monotone hj).trans_eq (hy j).symm
  · intro n c
    by_cases hc : ∃ j, t j = c.1
    · obtain ⟨j,hj⟩ := hc
      have hsize := (Finset.card_union_le (Γ a c.2.1 c.2.2) (Γ (y j).rk c.2.1 c.2.2)).trans
        (Nat.add_le_add (marker_le a c) (marker_le (y j).rk c))
      refine ⟨_, hsize.trans (le_trans ?_ (width_mono (p_lt (t n)).le _)),
        fun _ _ _ ↦ Finset.subset_union_left, ?_⟩
      · have := margin (t n) c
        omega
      rintro w (hw|⟨k,_,rfl⟩) he
      · exact ((hl j).not_ge (by rw [hj,← he]; exact ht_mono hw)).elim
      · obtain rfl := ht.injective ((hy k).symm.trans (he.trans hj.symm))
        exact Finset.subset_union_right
    · obtain ⟨S,hs,hb⟩ := z.cone c
      refine ⟨S, hs.trans (width_mono ((gap (hl n)).trans (p_lt _)).le _),
        fun j _ he ↦ (hc ⟨j,he⟩).elim, ?_⟩
      rintro w (hw|⟨k,_,rfl⟩) he
      · exact hb w hw he
      · exact (hc ⟨k,(hy k).symm.trans he⟩).elim
  · intro D hn _
    by_cases hb : BddAbove D
    · let m := sSup D
      have hm : IsGreatest D m := ⟨Nat.sSup_mem hn hb, fun _ h ↦ le_csSup hb h⟩
      exact Or.inl ⟨m,hm.isLUB,fun _ h ↦ h _ hm.1,fun _ h ↦ ⟨_,hm.1,h⟩⟩
    refine Or.inr ⟨z,fun j hj ↦ hb ⟨j,fun _ h ↦ hj _ h⟩,
      fun _ _ ↦ Or.inl (le_refl z),fun w hw ↦ htail ?_, ?_⟩
    · intro n
      obtain ⟨j,hj,hnj⟩ := not_bddAbove_iff.mp hb n
      exact (union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr hnj.le))) (hw j hj)
    · intro r hr
      obtain ⟨n,hn⟩ := eventually_atTop.mp ((tendsto_order.mp hu).1 r hr)
      obtain ⟨j,hj,hnj⟩ := not_bddAbove_iff.mp hb n
      exact ⟨j,hj,hn _ hnj.le⟩

/-- An open neighbourhood of z contains a whole level of parameter points whose
strict upper sets lie above z. -/
theorem lower_level {U : Set HeDcpo} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ s < z.ht, ∀ v : Param s, v.E ⊆ Ici z → v.x ∈ U := by
  by_contra! hbad
  obtain ⟨t,ht,hl,hu⟩ := exists_seq_strictMono_tendsto z.ht
  choose v hv hout using fun n ↦ hbad (t n) (hl n)
  obtain ⟨a,b⟩ := chain_plan z ht hl hu v hv
  obtain ⟨x,hx⟩ := b.realize
  have hm : Monotone x := fun i j hij ↦ (hx.up _ _).mpr (Or.inl ⟨j,hij,rfl⟩)
  have hd : DirectedOn (· ≤ ·) (range x) := by
    rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
    exact ⟨_,mem_range_self (max i j),hm (le_max_left _ _),hm (le_max_right _ _)⟩
  have hs : IsLUB (range x) z := by
    constructor
    · rintro _ ⟨i,rfl⟩
      exact (hx.up _ _).mpr (Or.inr (Or.inl (le_refl z)))
    · intro w hw
      have he : z.ht ≤ w.ht := by
        apply le_of_tendsto hu
        exact Eventually.of_forall fun i ↦ (hx.height i).symm.le.trans
          (ht_mono (hw (mem_range_self i)))
      rcases (hx.up _ _).mp (hw (mem_range_self 0)) with ⟨j,_,rfl⟩|hw'|⟨j,_,rfl⟩
      · exact ((hl j).not_ge (he.trans_eq (hx.height _))).elim
      · exact hw'
      · exact ((hl j).not_ge (he.trans_eq (v j).label.height)).elim
  obtain ⟨_,⟨i,rfl⟩,hi⟩ := ho.2 _ (range_nonempty _) hd _ hs hz
  exact hout i (ho.1 ((hx.up _ _).mpr
    (Or.inr (Or.inr ⟨i,le_refl i,rfl⟩))) hi)

end TopologyByExample.HeDcpo

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KModifiedHewittCorkscrew
section _Consolidated_005

/-!
# K-modified Hewitt condensed Bernstein–Niemytzki corkscrew

We construct a Urysohn, non-regular, strongly connected, locally path connected (hence arc
connected and locally arc connected), countably metacompact space
`TopologyByExample.KModifiedHewittCorkscrew.Space`.

Inside level `0` of copy `0` of the Hewitt condensation carrier `Point`, take the interior point
`basePt = (0, 0, (0, 2))` and the discrete sequence `seqSet = {(0, 0, (1 / (n + 2), 2)) | n : ℕ}`
converging to `basePt`. First form the regular, locally path connected Hewitt condensation `Base`
whose attachment map enumerates all ordered pairs of points *outside* `seqSet` (so no corkscrew
end is attached to any point of `seqSet`). Then refine the topology of `Base` by declaring
`seqSet` closed (`U` is open iff `U = V ∪ (W \ seqSet)` for `Base`-open `V, W`).

* Being finer than the regular Hausdorff space `Base`, `Space` is Urysohn (`T25Space`).
* `seqSet` is closed in `Space` and does not contain `basePt`, yet every pair of open
  neighbourhoods of `basePt` and `seqSet` meet near `seqPt n` for large `n`, so `Space` is not
  regular.
* Every corkscrew copy with index `i ≠ 0` misses `seqSet` completely and remains continuous into
  `Space`, so every continuous real function is constant on `Space \ seqSet`, and by density of
  `Space \ seqSet` constant on `Space`.
* On `Space \ {basePt}`, `seqSet` is already closed in `Base`, so the subspace topology agrees
  with `Base \ {basePt}` (yielding local path connectedness off `basePt` and countable
  metacompactness via `countablyMetacompactSpace_of_open_of_countablyCompact_compl`). At `basePt`,
  the path component in `W \ seqSet` stays open after adjoining the nearby points of `seqSet`,
  giving a neighbourhood base of open path-connected sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.KModifiedHewittCorkscrew

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)
open HewittCondensedBernsteinNiemytzki

/-! ### The converging sequence and off-sequence attachment map -/

/-- The `n`-th point `(1 / (n + 2), 2)` of the sequence in the Niemytzki plane converging to
`(0, 2)`. -/
def seqPt (n : ℕ) : Niemytzki :=
  Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2)

/-- The sequence `{(1 / (n + 2), 2) | n : ℕ}` inside the Niemytzki plane. -/
def seqNiemytzki : Set Niemytzki := range seqPt

/-- The sequence inside level `0` of copy `0` in `Point`. -/
def seqPoint : Set Point :=
  {x : Point | x.index = 0 ∧ x.level = 0 ∧ x.coord ∈ seqNiemytzki}

/-- Ordinary points outside `seqPoint`. -/
abbrev OffSeq := {x : Point // x ∉ seqPoint}

/-- `basePt` does not lie in `seqPoint`. -/
theorem basePt_notMem_seqPoint : basePt ∉ seqPoint := by
  rintro ⟨-, -, n, hn⟩
  have h1 := congrArg (fun p : Niemytzki ↦ p.toPlane.1) hn
  dsimp only [seqPt, basePt] at h1
  rw [Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
    Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at h1
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

/-- The complement of `seqPoint` still has cardinality continuum. -/
theorem cardinal_offSeq : #OffSeq = 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans cardinal_point.le
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #OffSeq := Cardinal.mk_le_of_injective
          (f := fun r : ℝ ↦
            (⟨⟨1, 0, Niemytzki.axisPt r⟩, fun h ↦ one_ne_zero h.1⟩ : OffSeq))
          fun r s h ↦ BernsteinNiemytzkiCorkscrew.axisPt_injective
            (congrArg (fun z : OffSeq ↦ z.val.coord) h)

/-- A fixed bijection enumerating ordered pairs of points outside `seqPoint` by `ℝ`. -/
noncomputable def pairsOffSeq : ℝ ≃ OffSeq × OffSeq :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_offSeq,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- The attachment map assigning every corkscrew's ends to points outside `seqPoint`. -/
noncomputable def attachOffSeq (i : ℝ) : Point × Point :=
  ((pairsOffSeq i).1.val, (pairsOffSeq i).2.val)

/-- The underlying regular condensed corkscrew before declaring `seqSet` closed. -/
abbrev Base := Condensed attachOffSeq

/-- The sequence `seqPoint` viewed as a subset of `Base`. -/
def seqSet : Set Base := {x : Base | x.toPoint ∈ seqPoint}

private theorem basePt_notMem_seqSet : (⟨basePt⟩ : Base) ∉ seqSet :=
  basePt_notMem_seqPoint

private theorem seqPt_slot (n : ℕ) : gluing.slot 0 (seqPt n) = 0 :=
  slot_of_pos_snd 0 (by
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num)]
    norm_num)

private theorem basePt_slot : gluing.slot 0 (Niemytzki.ofPlane (0, 2)) = 0 :=
  slot_of_pos_snd 0 (by rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)

private theorem copy_chart_seqPt (n : ℕ) :
    copy attachOffSeq 0 (gluing.chart 0 (seqPt n)) ∈ seqSet := by
  change (⟨0, gluing.slot 0 (seqPt n), seqPt n⟩ : Point) ∈ seqPoint
  rw [seqPt_slot]
  exact ⟨rfl, rfl, n, rfl⟩

private theorem copy_chart_basePt :
    copy attachOffSeq 0 (gluing.chart 0 (Niemytzki.ofPlane (0, 2))) = (⟨basePt⟩ : Base) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 (Niemytzki.ofPlane (0, 2)), Niemytzki.ofPlane (0, 2)⟩ : Point) = basePt
  rw [basePt_slot]
  rfl

private theorem copy_avoid_seqSet {i : ℝ} (hi : i ≠ 0) (t : BernsteinNiemytzkiCorkscrew.Space) :
    copy attachOffSeq i t ∉ seqSet := by
  cases t with
  | neg => exact (pairsOffSeq i).2.property
  | pos => exact (pairsOffSeq i).1.property
  | point k w => exact fun h ↦ hi h.1

private theorem isClosed_insert_seqNiemytzki :
    IsClosed (insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki) := by
  have htend : Tendsto seqPt atTop (𝓝 (Niemytzki.ofPlane (0, 2))) := by
    have hplane : Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ))
        atTop (𝓝 (0, 2)) := by
      refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
      have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      simpa only [Function.comp_def, one_div] using tendsto_inv_atTop_zero.comp h1
    have hcont : ContinuousAt Niemytzki.ofPlane (0, 2) :=
      Niemytzki.continuousAt_ofPlane (by norm_num)
    exact hcont.tendsto.comp hplane
  have hcomp : IsCompact (insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki) := by
    simpa [seqNiemytzki] using htend.isCompact_insert_range
  exact hcomp.isClosed

private theorem isClosed_insert_seqSet :
    IsClosed (insert (⟨basePt⟩ : Base) seqSet) := by
  have heq : insert (⟨basePt⟩ : Base) seqSet =
      (copy attachOffSeq 0 ∘ gluing.chart 0) ''
        insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki := by
    ext x
    constructor
    · rintro (rfl | hx)
      · exact ⟨Niemytzki.ofPlane (0, 2), mem_insert _ _, copy_chart_basePt⟩
      · obtain ⟨hi, hl, n, hn⟩ := hx
        refine ⟨seqPt n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
        apply Condensed.ext
        apply Point.ext
        · exact hi.symm
        · change gluing.slot 0 (seqPt n) = x.toPoint.level
          rw [seqPt_slot, hl]
        · exact hn
    · rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
      · exact Or.inl copy_chart_basePt
      · exact Or.inr (copy_chart_seqPt n)
  rw [heq]
  exact (closedEmbedding_chart 0 0).isClosedMap _ isClosed_insert_seqNiemytzki

/-! ### The K-modified space -/

/-- The K-modified Hewitt condensed Bernstein–Niemytzki corkscrew: the underlying set of `Base`
equipped with the finer topology in which `seqSet` is closed. -/
@[ext]
structure Space where
  /-- The underlying point of `Base`. -/
  toBase : Base

private theorem toBase_injective : Function.Injective Space.toBase :=
  fun _ _ h ↦ Space.ext h

noncomputable instance : TopologicalSpace Space where
  IsOpen U := ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
    Space.mk ⁻¹' U = V ∪ (W \ seqSet)
  isOpen_univ := ⟨univ, ∅, isOpen_univ, isOpen_empty, by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, he₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, he₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    rw [preimage_inter, he₁, he₂]
    ext x
    simp only [mem_inter_iff, mem_union, Set.mem_sdiff]
    tauto
  isOpen_sUnion S hS := by
    choose V W hV hW he using fun s : S ↦ hS s.val s.property
    refine ⟨⋃ s : S, V s, ⋃ s : S, W s, isOpen_iUnion hV, isOpen_iUnion hW, ?_⟩
    ext x
    simp only [mem_preimage, mem_sUnion, mem_union, Set.mem_sdiff, mem_iUnion]
    constructor
    · rintro ⟨s, hs, hx⟩
      have hx' : x ∈ V ⟨s, hs⟩ ∪ (W ⟨s, hs⟩ \ seqSet) := he ⟨s, hs⟩ ▸ hx
      rcases hx' with h | ⟨hw, hnot⟩
      · exact Or.inl ⟨⟨s, hs⟩, h⟩
      · exact Or.inr ⟨⟨⟨s, hs⟩, hw⟩, hnot⟩
    · rintro (⟨s, h⟩ | ⟨⟨s, hw⟩, hnot⟩)
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inl h
        exact ⟨s.val, s.property, hmem⟩
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inr ⟨hw, hnot⟩
        exact ⟨s.val, s.property, hmem⟩

instance : Nonempty Space := ⟨⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩⟩, ⟨⟨⟨0, 1, Niemytzki.axisPt 0⟩⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toBase.toPoint.level) h)⟩⟩

/-- Open sets in `Space` have the form `V ∪ (W \ seqSet)` for `Base`-open `V, W`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
      Space.mk ⁻¹' U = V ∪ (W \ seqSet) := Iff.rfl

/-- The identity map to `Base` is continuous (the K-modified topology is finer than `Base`). -/
theorem continuous_toBase : Continuous Space.toBase :=
  continuous_def.mpr fun V hV ↦ ⟨V, ∅, hV, isOpen_empty, by ext x; simp⟩

/-- The distinguished base point `(0, 0, (0, 2))` in `Space`. -/
noncomputable def origin : Space := ⟨⟨basePt⟩⟩

/-! ### Separation axioms: Urysohn and not regular -/

/-- Because the topology is finer than the regular Hausdorff space `Base`, `Space` is Urysohn. -/
theorem t25Space : T25Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.toBase ≠ y.toBase := fun h ↦ hxy (Space.ext h)
  have hdisj : Disjoint ((𝓝 x.toBase).lift' closure) ((𝓝 y.toBase).lift' closure) :=
    disjoint_lift'_closure_nhds.mpr hne
  exact (tendsto_lift'_closure_nhds continuous_toBase x).disjoint hdisj
    (tendsto_lift'_closure_nhds continuous_toBase y)

/-- `Space` is not regular: `Space.mk '' seqSet` is closed and excludes `origin`, yet every pair
of open neighbourhoods of `origin` and `Space.mk '' seqSet` intersect. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro hreg
  have hK_cl : IsClosed (Space.mk '' seqSet) := by
    rw [← isOpen_compl_iff]
    refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
    ext x
    simp
  have horigin_notMem : origin ∉ Space.mk '' seqSet := by
    rintro ⟨y, hy, heq⟩
    have hyeq : y = ⟨basePt⟩ := congrArg Space.toBase heq
    exact basePt_notMem_seqSet (hyeq ▸ hy)
  obtain ⟨C, hCnhds, hCcl, hCK⟩ :=
    exists_mem_nhds_isClosed_subset (hK_cl.isOpen_compl.mem_nhds horigin_notMem)
  obtain ⟨U, hUC, hUo, horiginU⟩ := mem_nhds_iff.mp hCnhds
  obtain ⟨V₁, V₂, hV₁, hV₂, hUeq⟩ := isOpen_iff.mp hUo
  obtain ⟨W₁, W₂, hW₁, hW₂, hVeq⟩ := isOpen_iff.mp hCcl.isOpen_compl
  have horigin_V : (⟨basePt⟩ : Base) ∈ V₁ ∪ V₂ := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hUeq ▸ horiginU
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hseq_W₁ : seqSet ⊆ W₁ := by
    intro y hy
    have hyC : Space.mk y ∈ Cᶜ := fun h ↦ hCK h ⟨y, hy, rfl⟩
    have hmem : y ∈ W₁ ∪ (W₂ \ seqSet) := hVeq ▸ hyC
    rcases hmem with h | ⟨-, hnot⟩
    · exact h
    · exact (hnot hy).elim
  let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  have hopen_V : IsOpen (φ ⁻¹' (V₁ ∪ V₂)) := (hV₁.union hV₂).preimage hφ_cont
  have hbase_mem : Niemytzki.ofPlane (0, 2) ∈ φ ⁻¹' (V₁ ∪ V₂) := by
    simpa [φ, copy_chart_basePt] using horigin_V
  have hplane_nhds : (Niemytzki.ofPlane ⁻¹' (φ ⁻¹' (V₁ ∪ V₂))) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds (hopen_V.mem_nhds hbase_mem)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hplane_nhds
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hdist_n : dist ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ) (0, 2) < ε := by
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, sub_zero,
      abs_of_pos (by positivity)]
    have hle : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) := by
      apply one_div_lt_one_div_of_lt (by positivity)
      linarith
    exact hle.trans hn
  have hn_in_V : φ (seqPt n) ∈ V₁ ∪ V₂ := hball hdist_n
  have hn_in_W₁ : φ (seqPt n) ∈ W₁ := hseq_W₁ (copy_chart_seqPt n)
  have hopen_both : IsOpen (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁)) :=
    ((hV₁.union hV₂).inter hW₁).preimage hφ_cont
  have hnhds_n : Niemytzki.ofPlane ⁻¹' (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁)) ∈
      𝓝 ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      (hopen_both.mem_nhds ⟨hn_in_V, hn_in_W₁⟩)
  obtain ⟨δ, hδ, hball_n⟩ := Metric.mem_nhds_iff.mp hnhds_n
  let q : Niemytzki := Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + δ / 2)
  have hq_dist : dist ((1 / ((n : ℝ) + 2), 2 + δ / 2) : ℝ × ℝ) (1 / ((n : ℝ) + 2), 2) < δ := by
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
    have hsub : 2 + δ / 2 - 2 = δ / 2 := by ring
    rw [hsub, abs_of_pos (half_pos hδ)]
    exact half_lt_self hδ
  have hq_mem : φ q ∈ (V₁ ∪ V₂) ∩ W₁ := hball_n hq_dist
  have hq_notSeq : φ q ∉ seqSet := by
    rintro ⟨-, -, m, hm⟩
    have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hm
    change (seqPt m).toPlane.2 = q.toPlane.2 at h2
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((m : ℝ) + 2), 2)) (by norm_num),
      Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2 + δ / 2)) (by linarith)] at h2
    linarith
  have hq_in_U : Space.mk (φ q) ∈ U := by
    change φ q ∈ Space.mk ⁻¹' U
    rw [hUeq]
    rcases hq_mem.1 with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hq_notSeq⟩
  have hq_in_V : Space.mk (φ q) ∈ Cᶜ := by
    change φ q ∈ Space.mk ⁻¹' Cᶜ
    rw [hVeq]
    exact Or.inl hq_mem.2
  exact hq_in_V (hUC hq_in_U)

/-! ### Strong connectedness -/

/-- Every corkscrew copy with index `i ≠ 0` avoids `seqSet` and is continuous into `Space`. -/
private theorem continuous_mk_copy {i : ℝ} (hi : i ≠ 0) :
    Continuous (fun t : BernsteinNiemytzkiCorkscrew.Space ↦ Space.mk (copy attachOffSeq i t)) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
  have heq : (fun t ↦ Space.mk (copy attachOffSeq i t)) ⁻¹' U =
      copy attachOffSeq i ⁻¹' (V ∪ W) := by
    ext t
    change copy attachOffSeq i t ∈ Space.mk ⁻¹' U ↔ copy attachOffSeq i t ∈ V ∪ W
    rw [hUeq]
    have hnot := copy_avoid_seqSet hi t
    simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
  rw [heq]
  exact (hV.union hW).preimage (continuous_copy i)

/-- `Space` is strongly connected: continuous real-valued functions are constant on `Space \ seqSet`
via the off-sequence corkscrew copies, and `Space \ seqSet` is dense in `Space`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  have hoff (u v : OffSeq) : f ⟨⟨u.val⟩⟩ = f ⟨⟨v.val⟩⟩ := by
    have hpair (a b : OffSeq) (hi : pairsOffSeq.symm (a, b) ≠ 0) :
        f ⟨⟨a.val⟩⟩ = f ⟨⟨b.val⟩⟩ := by
      let i := pairsOffSeq.symm (a, b)
      have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
        (f.comp ⟨fun t ↦ Space.mk (copy attachOffSeq i t), continuous_mk_copy hi⟩)
      change f ⟨copy attachOffSeq i .neg⟩ = f ⟨copy attachOffSeq i .pos⟩ at h
      simpa [i, copy, attachOffSeq] using h.symm
    by_cases h0 : pairsOffSeq.symm (u, v) ≠ 0
    · exact hpair u v h0
    · push Not at h0
      let S : Set ℝ := {0, u.val.index, v.val.index}
      have hex : ∃ r : ℝ, r ∉ S := by
        by_contra hall
        push Not at hall
        have huniv : S = univ := eq_univ_of_forall hall
        exact infinite_univ (huniv ▸ (by simp [S] : S.Finite))
      obtain ⟨r, hr⟩ := hex
      have hr0 : r ≠ 0 := fun h ↦ hr (by simp [S, h])
      have hru : r ≠ u.val.index := fun h ↦ hr (by simp [S, h])
      have hrv : r ≠ v.val.index := fun h ↦ hr (by simp [S, h])
      let w : OffSeq := ⟨⟨r, 0, Niemytzki.axisPt 0⟩, fun h ↦ hr0 h.1⟩
      have huw : pairsOffSeq.symm (u, w) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hrv (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.snd heq))
      have hwv : pairsOffSeq.symm (w, v) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hru (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.fst heq))
      exact (hpair u w huw).trans (hpair w v hwv)
  have hconst (z : Space) : f z = f origin := by
    by_cases hz : z.toBase ∈ seqSet
    · obtain ⟨hi, hl, n, hn⟩ := hz
      have hzeq : z = Space.mk (copy attachOffSeq 0 (gluing.chart 0 (seqPt n))) := by
        apply Space.ext
        apply Condensed.ext
        apply Point.ext
        · exact hi
        · change z.toBase.toPoint.level = gluing.slot 0 (seqPt n)
          rw [seqPt_slot, hl]
        · exact hn.symm
      let a (k : ℕ) : Space :=
        Space.mk (copy attachOffSeq 0 (gluing.chart 0
          (Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))))
      have ha_notSeq (k : ℕ) : (a k).toBase.toPoint ∉ seqPoint := by
        rintro ⟨-, -, m, hm⟩
        have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hm
        change (seqPt m).toPlane.2 =
          (Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1))).toPlane.2 at h2
        rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((m : ℝ) + 2), 2)) (by norm_num),
          Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))
            (by positivity)] at h2
        have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
        linarith
      have hfa (k : ℕ) : f (a k) = f origin :=
        hoff ⟨(a k).toBase.toPoint, ha_notSeq k⟩ ⟨basePt, basePt_notMem_seqPoint⟩
      have htend : Tendsto a atTop (𝓝 z) := by
        rw [tendsto_nhds]
        intro U hU hzU
        obtain ⟨V, W, hV, -, hUeq⟩ := isOpen_iff.mp hU
        have hz_seq : z.toBase ∈ seqSet := ⟨hi, hl, n, hn⟩
        have hzV : z.toBase ∈ V := by
          have hmem : z.toBase ∈ V ∪ (W \ seqSet) := hUeq ▸ hzU
          rcases hmem with h | ⟨-, hnot⟩
          · exact h
          · exact (hnot hz_seq).elim
        let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
        have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
        have hplane : Tendsto (fun k : ℕ ↦ ((1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)) : ℝ × ℝ))
            atTop (𝓝 (1 / ((n : ℝ) + 2), 2)) := by
          refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
          have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 1) atTop atTop :=
            tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
          have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) + 1 / ((k : ℝ) + 1)) atTop (𝓝 (2 + 0)) :=
            tendsto_const_nhds.add
              (by simpa only [Function.comp_def, one_div] using tendsto_inv_atTop_zero.comp h1)
          simpa using h2
        have htend_base : Tendsto (fun k ↦ (a k).toBase) atTop (𝓝 z.toBase) := by
          have hcont : ContinuousAt (φ ∘ Niemytzki.ofPlane) (1 / ((n : ℝ) + 2), 2) :=
            hφ_cont.continuousAt.comp (Niemytzki.continuousAt_ofPlane (by norm_num))
          have hzeq_base : φ (seqPt n) = z.toBase := congrArg Space.toBase hzeq.symm
          have hgoal : Tendsto (fun k : ℕ ↦ φ (Niemytzki.ofPlane
              (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))) atTop (𝓝 (φ (seqPt n))) :=
            hcont.tendsto.comp hplane
          rw [hzeq_base] at hgoal
          exact hgoal
        filter_upwards [htend_base.eventually (hV.mem_nhds hzV)] with k hk
        change (a k).toBase ∈ Space.mk ⁻¹' U
        rw [hUeq]
        exact Or.inl hk
      have hftend : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f z)) :=
        (f.continuous.tendsto z).comp htend
      have hftend' : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f origin)) := by
        simp [hfa]
      exact tendsto_nhds_unique hftend hftend'
    · exact hoff ⟨z.toBase.toPoint, hz⟩ ⟨basePt, basePt_notMem_seqPoint⟩
  exact (hconst x).trans (hconst y).symm

/-! ### Homeomorphism off the origin, countable metacompactness, and local path connectedness -/

/-- Off `origin`, `Space` is homeomorphic to `Base \ {⟨basePt⟩}`, because `seqSet` is already
closed in `Base \ {⟨basePt⟩}`. -/
noncomputable def complOriginHomeomorph :
    {x : Space // x ≠ origin} ≃ₜ {y : Base // y ≠ ⟨basePt⟩} where
  toFun x := ⟨x.val.toBase, fun h ↦ x.property (Space.ext h)⟩
  invFun y := ⟨⟨y.val⟩, fun h ↦ y.property (congrArg Space.toBase h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_toBase.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    refine continuous_induced_rng.mpr (continuous_def.mpr fun U hU ↦ ?_)
    obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
    rw [isOpen_induced_iff]
    refine ⟨V ∪ (W \ insert ⟨basePt⟩ seqSet),
      hV.union (hW.sdiff isClosed_insert_seqSet), ?_⟩
    ext ⟨y, hy⟩
    change y ∈ V ∪ (W \ insert ⟨basePt⟩ seqSet) ↔ y ∈ Space.mk ⁻¹' U
    rw [hUeq]
    simp only [mem_union, Set.mem_sdiff, mem_insert_iff, hy, false_or]

/-- `Space` is countably metacompact: the open complement of `{origin}` is homeomorphic to
`Base \ {⟨basePt⟩}` (countably metacompact) and its complement `{origin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ : T25Space Space := t25Space
  have hO : IsOpen ({origin}ᶜ : Set Space) := isOpen_compl_singleton
  have hcm : CountablyMetacompactSpace ({origin}ᶜ : Set Space) :=
    (Homeomorph.countablyMetacompactSpace_iff complOriginHomeomorph).mpr
      countablyMetacompactSpace_compl_basePt
  have hK : IsCountablyCompact ({origin}ᶜ : Set Space)ᶜ := by
    rw [compl_compl]
    exact isCompact_singleton.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

private theorem joinedIn_ball_sdiff_seq {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1)
    {p : Niemytzki} (hp : dist p.toPlane (0, 2) < r) (hp_not : p ∉ seqNiemytzki) :
    JoinedIn ({q : Niemytzki | dist q.toPlane (0, 2) < r} \ seqNiemytzki)
      (Niemytzki.ofPlane (0, 2)) p := by
  let U : Set Niemytzki := {q : Niemytzki | dist q.toPlane (0, 2) < r} \ seqNiemytzki
  have hseg (a b : ℝ × ℝ) (ha : dist a (0, 2) < r) (hb : dist b (0, 2) < r)
      (havoid : ∀ t : unitInterval,
        Niemytzki.ofPlane ((1 - (t : ℝ)) • a + (t : ℝ) • b) ∉ seqNiemytzki) :
      JoinedIn U (Niemytzki.ofPlane a) (Niemytzki.ofPlane b) := by
    let γfun : unitInterval → ℝ × ℝ := fun t ↦ (1 - (t : ℝ)) • a + (t : ℝ) • b
    have hball_t (t : unitInterval) : dist (γfun t) (0, 2) < r := by
      have hconv := convex_ball ((0 : ℝ), (2 : ℝ)) r
      exact hconv ha hb (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)
    have hpos_t (t : unitInterval) : 0 < (γfun t).2 := by
      have hd : dist (γfun t).2 (2 : ℝ) < r :=
        (max_lt_iff.mp (by simpa [Prod.dist_eq] using hball_t t)).2
      rw [Real.dist_eq, abs_lt] at hd
      linarith [hd.1]
    have hcont : Continuous (fun t : unitInterval ↦ Niemytzki.ofPlane (γfun t)) := by
      refine continuous_iff_continuousAt.mpr fun t ↦ ?_
      have hγ : Continuous γfun :=
        ((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
          (continuous_subtypeVal.smul continuous_const)
      exact (Niemytzki.continuousAt_ofPlane (hpos_t t)).comp hγ.continuousAt
    refine ⟨{
      toFun := fun t ↦ Niemytzki.ofPlane (γfun t)
      continuous_toFun := hcont
      source' := by simp [γfun]
      target' := by simp [γfun] }, fun t ↦ ?_⟩
    refine ⟨?_, havoid t⟩
    change dist (Niemytzki.ofPlane (γfun t)).toPlane (0, 2) < r
    rw [Niemytzki.toPlane_ofPlane (hpos_t t).le]
    exact hball_t t
  have hpeq : Niemytzki.ofPlane p.toPlane = p := Niemytzki.ofPlane_toPlane p
  rw [← hpeq]
  have h0 : dist ((0 : ℝ), (2 : ℝ)) (0, 2) < r := by simpa using hr0
  by_cases hcase : p.toPlane.2 ≠ 2 ∨ p.toPlane.1 ≤ 0
  · refine hseg (0, 2) p.toPlane h0 hp fun t ⟨n, hn⟩ ↦ ?_
    have hpos_y : 0 < ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane).2 := by
      have hd : dist ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane) (0, 2) < r :=
        convex_ball ((0 : ℝ), (2 : ℝ)) r h0 hp
          (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)
      have hd2 : dist ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane).2 (2 : ℝ) < r :=
        (max_lt_iff.mp (by simpa [Prod.dist_eq] using hd)).2
      rw [Real.dist_eq, abs_lt] at hd2
      linarith [hd2.1]
    have h1 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) hn
    have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hn
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
      Niemytzki.toPlane_ofPlane hpos_y.le] at h1 h2
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_zero,
      zero_add] at h1 h2
    have hnpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    rcases hcase with hy | hx
    · have ht0 : (t : ℝ) = 0 := by
        have : (t : ℝ) * (p.toPlane.2 - 2) = 0 := by linarith
        exact (mul_eq_zero.mp this).resolve_right (sub_ne_zero.mpr hy)
      rw [ht0, zero_mul] at h1
      linarith
    · have hle : (t : ℝ) * p.toPlane.1 ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos t.property.1 hx
      linarith
  · push Not at hcase
    obtain ⟨hy2, hxpos⟩ := hcase
    let mid : ℝ × ℝ := (0, 2 + r / 2)
    have hmid : dist mid (0, 2) < r := by
      rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
      have : 2 + r / 2 - 2 = r / 2 := by ring
      rw [this, abs_of_pos (half_pos hr0)]
      exact half_lt_self hr0
    have hseg1 : JoinedIn U (Niemytzki.ofPlane (0, 2)) (Niemytzki.ofPlane mid) := by
      refine hseg (0, 2) mid h0 hmid fun t ⟨n, hn⟩ ↦ ?_
      have hpos_y : 0 < ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • mid).2 := by
        simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul]
        have := t.property.1
        have := t.property.2
        nlinarith
      have h1 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) hn
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_ofPlane hpos_y.le] at h1
      simp only [mid, Prod.fst_add, Prod.smul_fst, smul_eq_mul, mul_zero, add_zero] at h1
      have hnpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    have hseg2 : JoinedIn U (Niemytzki.ofPlane mid) (Niemytzki.ofPlane p.toPlane) := by
      refine hseg mid p.toPlane hmid hp fun t ⟨n, hn⟩ ↦ ?_
      have hpos_y : 0 < ((1 - (t : ℝ)) • mid + (t : ℝ) • p.toPlane).2 := by
        simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul, hy2]
        have := t.property.1
        have := t.property.2
        nlinarith
      have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hn
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_ofPlane hpos_y.le] at h2
      simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul, hy2] at h2
      have ht1 : (t : ℝ) = 1 := by
        have : (1 - (t : ℝ)) * (r / 2) = 0 := by linarith
        have hsub0 : 1 - (t : ℝ) = 0 := (mul_eq_zero.mp this).resolve_right (half_pos hr0).ne'
        linarith
      have hpt : ((1 - (t : ℝ)) • mid + (t : ℝ) • p.toPlane) = p.toPlane := by
        simp [ht1]
      rw [hpt, hpeq] at hn
      exact hp_not ⟨n, hn⟩
    exact hseg1.trans hseg2

private theorem exists_pathConnected_nhds_origin {O : Set Space} (hO : IsOpen O)
    (hxO : origin ∈ O) : ∃ P ∈ 𝓝 origin, IsPathConnected P ∧ P ⊆ O := by
  let _ : LocallyPathConnectedSpace BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
  obtain ⟨V₁, V₂, hV₁, hV₂, hOeq⟩ := isOpen_iff.mp hO
  let W : Set Base := V₁ ∪ V₂
  have hW_open : IsOpen W := hV₁.union hV₂
  have hbase_W : (⟨basePt⟩ : Base) ∈ W := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hOeq ▸ hxO
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hW_sub : W \ seqSet ⊆ Space.mk ⁻¹' O := by
    rintro y ⟨h1 | h2, hnot⟩
    · exact hOeq ▸ Or.inl h1
    · exact hOeq ▸ Or.inr ⟨h2, hnot⟩
  let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  have hbase_nhds : Niemytzki.ofPlane ⁻¹' (φ ⁻¹' W) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      ((hW_open.preimage hφ_cont).mem_nhds (by simpa [φ, copy_chart_basePt] using hbase_W))
  obtain ⟨r₀, hr₀, hr₀sub⟩ := Metric.mem_nhds_iff.mp hbase_nhds
  let r : ℝ := min (r₀ / 2) (1 / 2)
  have hr_pos : 0 < r := lt_min (half_pos hr₀) (by norm_num)
  have hr_lt_r₀ : r < r₀ := (min_le_left _ _).trans_lt (half_lt_self hr₀)
  have hr_lt_one : r < 1 := (min_le_right _ _).trans_lt (by norm_num)
  let B_niem : Set Niemytzki := {p : Niemytzki | dist p.toPlane (0, 2) < r}
  have hB_open_niem : IsOpen B_niem :=
    isOpen_lt (Niemytzki.continuous_toPlane.dist continuous_const) continuous_const
  have hB_pos : ∀ p ∈ B_niem, 0 < p.toPlane.2 := by
    intro p hp
    have hd : dist p.toPlane.2 (2 : ℝ) < r :=
      (max_lt_iff.mp (by simpa [B_niem, Prod.dist_eq] using hp)).2
    rw [Real.dist_eq, abs_lt] at hd
    linarith [hd.1]
  have hB_disjH : Disjoint B_niem gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, Niemytzki.toPlane_axisPt] at hpos
    exact lt_irrefl 0 hpos
  have hB_disjK : Disjoint B_niem gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, Niemytzki.toPlane_axisPt] at hpos
    exact lt_irrefl 0 hpos
  have hB_W : ∀ p ∈ B_niem, φ p ∈ W := by
    intro p hp
    have hd : dist p.toPlane (0, 2) < r₀ := lt_trans hp hr_lt_r₀
    have hmem : φ (Niemytzki.ofPlane p.toPlane) ∈ W := hr₀sub hd
    simpa [Niemytzki.ofPlane_toPlane] using hmem
  let B_T : Set BernsteinNiemytzkiCorkscrew.Space := gluing.chart 0 '' B_niem
  have hBT_open : IsOpen B_T := gluing.isOpen_chart_image hB_open_niem hB_disjH hB_disjK 0
  let C : Set Base := {y : Base | JoinedIn (W \ seqSet) ⟨basePt⟩ y}
  let A_r : Set Base := {y : Base | y ∈ seqSet ∧ dist y.toPoint.coord.toPlane (0, 2) < r}
  let W₀ : Set Base := C ∪ A_r
  have hBT_sub : B_T ⊆ copy attachOffSeq 0 ⁻¹' W₀ := by
    rintro _ ⟨p, hp, rfl⟩
    by_cases hpseq : p ∈ seqNiemytzki
    · refine Or.inr ⟨?_, ?_⟩
      · obtain ⟨n, rfl⟩ := hpseq
        exact copy_chart_seqPt n
      · exact hp
    · refine Or.inl ?_
      have hjoin_n := joinedIn_ball_sdiff_seq hr_pos hr_lt_one hp hpseq
      have hjoin_b := hjoin_n.map hφ_cont.continuousOn
      have hsub : φ '' (B_niem \ seqNiemytzki) ⊆ W \ seqSet := by
        rintro _ ⟨q, ⟨hqB, hqnot⟩, rfl⟩
        refine ⟨hB_W q hqB, fun hqseq ↦ hqnot hqseq.2.2⟩
      have hres := hjoin_b.mono hsub
      change JoinedIn (W \ seqSet) ⟨basePt⟩ (φ p)
      simpa [φ, copy_chart_basePt] using hres
  have hW₀_open : IsOpen W₀ := by
    apply HewittCondensedBernsteinNiemytzki.isOpen_iff.mpr
    intro i
    apply isOpen_iff_mem_nhds.mpr
    intro w hw
    by_cases hi : i = 0
    · subst hi
      by_cases hwB : w ∈ B_T
      · exact mem_of_superset (hBT_open.mem_nhds hwB) hBT_sub
      · have hwC : copy attachOffSeq 0 w ∈ C := by
          rcases hw with hc | ha
          · exact hc
          · exfalso
            apply hwB
            cases w with
            | neg => exact ((pairsOffSeq 0).2.property ha.1).elim
            | pos => exact ((pairsOffSeq 0).1.property ha.1).elim
            | point k p =>
              obtain ⟨-, hl, hseq⟩ := ha.1
              change k = 0 at hl
              subst hl
              refine ⟨p, ha.2, ?_⟩
              change gluing.chart 0 p = DoubleJones.Space.point 0 p
              simp only [DoubleJones.Data.chart, DoubleJones.Space.point.injEq, and_true]
              exact slot_of_pos_snd 0 (hB_pos p ha.2)
        let E_T : Set BernsteinNiemytzkiCorkscrew.Space :=
          gluing.chart 0 '' insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki
        have hET_cl : IsClosed E_T :=
          (gluing.closedEmbedding_chart 0).isClosedMap _ isClosed_insert_seqNiemytzki
        have hseq_sub_ET : copy attachOffSeq 0 ⁻¹' seqSet ⊆ E_T := by
          intro t ht
          cases t with
          | neg => exact ((pairsOffSeq 0).2.property ht).elim
          | pos => exact ((pairsOffSeq 0).1.property ht).elim
          | point k p =>
            obtain ⟨-, hl, n, hn⟩ := ht
            change k = 0 at hl
            subst hl
            refine ⟨seqPt n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
            change gluing.chart 0 (seqPt n) = DoubleJones.Space.point 0 p
            simp only [DoubleJones.Data.chart, seqPt_slot, DoubleJones.Space.point.injEq,
              true_and]
            exact hn
        have hw_notET : w ∉ E_T := by
          rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
          · apply hwB
            refine ⟨Niemytzki.ofPlane (0, 2), ?_, rfl⟩
            change dist (Niemytzki.ofPlane (0, 2)).toPlane (0, 2) < r
            rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num), dist_self]
            exact hr_pos
          · exact hwC.target_mem.2 (copy_chart_seqPt n)
        have hopen_loc : IsOpen ((copy attachOffSeq 0 ⁻¹' W) \ E_T) :=
          (hW_open.preimage (continuous_copy 0)).sdiff hET_cl
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVsub⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp
            (hopen_loc.mem_nhds ⟨hwC.target_mem.1, hw_notET⟩)
        refine mem_of_superset hVnhds fun z hz ↦ Or.inl ?_
        have hjoin := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
        have hmap : JoinedIn (W \ seqSet) (copy attachOffSeq 0 w) (copy attachOffSeq 0 z) :=
          (hjoin.map (continuous_copy 0).continuousOn).mono
            (image_subset_iff.mpr fun u hu ↦
              ⟨(hVsub hu).1, fun huseq ↦ (hVsub hu).2 (hseq_sub_ET huseq)⟩)
        exact hwC.trans hmap
    · have hwC : copy attachOffSeq i w ∈ C := by
        rcases hw with hc | ha
        · exact hc
        · exact (copy_avoid_seqSet hi w ha.1).elim
      have hwW : copy attachOffSeq i w ∈ W := hwC.target_mem.1
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVW⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp
          ((hW_open.preimage (continuous_copy i)).mem_nhds hwW)
      refine mem_of_superset hVnhds fun z hz ↦ Or.inl ?_
      have hjoin := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
      have hmap : JoinedIn (W \ seqSet) (copy attachOffSeq i w) (copy attachOffSeq i z) :=
        (hjoin.map (continuous_copy i).continuousOn).mono
          (image_subset_iff.mpr fun u hu ↦ ⟨hVW hu, copy_avoid_seqSet hi u⟩)
      exact hwC.trans hmap
  have hW₀_diff : W₀ \ seqSet = C := by
    ext y
    constructor
    · rintro ⟨hc | ha, hnot⟩
      · exact hc
      · exact (hnot ha.1).elim
    · intro hc
      exact ⟨Or.inl hc, hc.target_mem.2⟩
  have hC_open : IsOpen (Space.mk '' C) := by
    refine ⟨∅, W₀, isOpen_empty, hW₀_open, ?_⟩
    ext y
    simp [hW₀_diff]
  have horigin_C : origin ∈ Space.mk '' C :=
    ⟨⟨basePt⟩, JoinedIn.refl ⟨hbase_W, basePt_notMem_seqSet⟩, rfl⟩
  have hC_pc : IsPathConnected (Space.mk '' C) := by
    refine ⟨origin, horigin_C, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨γ, hγ⟩ := hy
    have hcont_mk : Continuous (fun t : unitInterval ↦ Space.mk (γ t)) := by
      refine continuous_def.mpr fun S hS ↦ ?_
      obtain ⟨A₁, A₂, hA₁, hA₂, hSeq⟩ := isOpen_iff.mp hS
      have heq : (fun t : unitInterval ↦ Space.mk (γ t)) ⁻¹' S = γ ⁻¹' (A₁ ∪ A₂) := by
        ext t
        change γ t ∈ Space.mk ⁻¹' S ↔ γ t ∈ A₁ ∪ A₂
        rw [hSeq]
        have hnot : γ t ∉ seqSet := (hγ t).2
        simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
      rw [heq]
      exact (hA₁.union hA₂).preimage γ.continuous
    let δ : Path origin (Space.mk y) :=
      { toFun := fun t ↦ Space.mk (γ t)
        continuous_toFun := hcont_mk
        source' := by simp [origin]
        target' := by simp }
    refine ⟨δ, fun t ↦ ⟨γ t, ?_, rfl⟩⟩
    let γt : Path (⟨basePt⟩ : Base) (γ t) :=
      { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
        continuous_toFun := γ.continuous.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := by simp
        target' := by simp }
    exact ⟨γt, fun s ↦ hγ _⟩
  refine ⟨Space.mk '' C, hC_open.mem_nhds horigin_C, hC_pc, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hW_sub hy.target_mem

/-- `Space` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  let _ : T25Space Space := t25Space
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  by_cases hx0 : x ≠ origin
  · have hcompl_lpc : LocallyPathConnectedSpace {z : Base // z ≠ ⟨basePt⟩} :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
    let _ : LocallyPathConnectedSpace {z : Space // z ≠ origin} :=
      complOriginHomeomorph.symm.locallyPathConnectedSpace
    let x' : {z : Space // z ≠ origin} := ⟨x, hx0⟩
    have hO' : Subtype.val ⁻¹' O ∈ 𝓝 x' :=
      (hO.preimage continuous_subtypeVal).mem_nhds hxO
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x').mem_iff.mp hO'
    have hval_open : IsOpenEmbedding (Subtype.val : {z : Space // z ≠ origin} → Space) :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal
    refine ⟨Subtype.val '' V, hval_open.isOpenMap.image_mem_nhds hVnhds,
      hVpc.image continuous_subtypeVal, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hOU (hVO hz)
  · push Not at hx0
    subst hx0
    obtain ⟨P, hPnhds, hPpc, hPO⟩ := exists_pathConnected_nhds_origin hO hxO
    exact ⟨P, hPnhds, hPpc, hPO.trans hOU⟩

end TopologyByExample.KModifiedHewittCorkscrew

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OpcHewittCondensations
section _Consolidated_006

/-!
# One-point compactifications of Hewitt condensations

We take the Alexandroff one-point compactification `OnePoint X` of four strongly connected Hewitt
condensations:

1. `TopologyByExample.OpcHewittCondensedComb := OnePoint HewittCondensedComb`:
   compact, T₁, non-Hausdorff, strongly connected, arc connected, not locally connected.
2. `TopologyByExample.OpcHewittCondensedBernsteinCone := OnePoint HewittCondensedBernsteinCone`:
   compact, T₁, non-Hausdorff, strongly connected, arc connected, locally connected, not locally
   path connected.
3. `TopologyByExample.OpcHewittStarDoubledCircle := OnePoint HewittStarDoubledCircle`:
   compact, T₁, non-Hausdorff, strongly connected, arc connected, locally path connected, not
   locally arc connected.
4. `TopologyByExample.OpcHewittTelophase := OnePoint HewittTelophase`:
   compact, T₁, non-Hausdorff, strongly connected, path connected, locally arc connected, not arc
   connected.

The common geometric mechanism is that every level of every attached Bernstein–Niemytzki corkscrew
contains a closed embedded horizontal ray `[0, ∞) → Condensed B attach` (at height `y = 1` in the
Niemytzki plane). Consequently, no point with an attached corkscrew has a compact neighbourhood,
making `OnePoint (Condensed B attach)` non-Hausdorff and strongly connected, while every open
neighbourhood `U` of such a point contains an injective path into `OnePoint (Condensed B attach)`
reaching `∞` strictly inside that corkscrew copy.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint
open scoped unitInterval

namespace TopologyByExample

/-! ### General `OnePoint` lemmas -/

private theorem denseRange_coe_of_noncompact {X : Type*} [TopologicalSpace X]
    (hnc : ¬CompactSpace X) : DenseRange ((↑) : X → OnePoint X) := by
  rw [DenseRange, dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU⟩ := hUne
  cases z with
  | coe x => exact ⟨(x : OnePoint X), hzU, x, rfl⟩
  | infty =>
    have hcomp : IsCompact (((↑) : X → OnePoint X) ⁻¹' U)ᶜ :=
      ((OnePoint.isOpen_iff_of_mem hzU).mp hUo).2
    have hne : (((↑) : X → OnePoint X) ⁻¹' U).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      rw [hemp, compl_empty] at hcomp
      exact hnc (isCompact_univ_iff.mp hcomp)
    obtain ⟨x, hx⟩ := hne
    exact ⟨(x : OnePoint X), hx, x, rfl⟩

private theorem stronglyConnectedSpace_onePoint {X : Type*} [TopologicalSpace X]
    [StronglyConnectedSpace X] (hnc : ¬CompactSpace X) : StronglyConnectedSpace (OnePoint X) := by
  refine ⟨fun f x y ↦ ?_⟩
  have hdense := denseRange_coe_of_noncompact hnc
  by_cases hX : Nonempty X
  · obtain ⟨x₀⟩ := hX
    have heq : (f : OnePoint X → ℝ) = fun _ ↦ f (x₀ : OnePoint X) := by
      refine hdense.equalizer f.continuous continuous_const (funext fun a ↦ ?_)
      exact StronglyConnectedSpace.apply_eq_apply
        (f.comp ⟨(↑), OnePoint.continuous_coe⟩) a x₀
    exact (congrFun heq x).trans (congrFun heq y).symm
  · exfalso
    have : IsEmpty X := not_nonempty_iff.mp hX
    exact hnc inferInstance

private theorem locallyInjectivelyPathConnectedSpace_of_onePoint {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace (OnePoint X)] : LocallyInjectivelyPathConnectedSpace X
        := by
  refine ⟨fun x U hUo hxU ↦ ?_⟩
  have hU' : IsOpen (((↑) : X → OnePoint X) '' U) := OnePoint.isOpenEmbedding_coe.isOpenMap U hUo
  obtain ⟨V', hV'o, hxV', hV'sub, hV'arc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open (x : OnePoint X) _ hU' ⟨x, hxU, rfl⟩
  let V : Set X := ((↑) : X → OnePoint X) ⁻¹' V'
  have hVo : IsOpen V := hV'o.preimage OnePoint.continuous_coe
  have hxV : x ∈ V := hxV'
  have hVsub : V ⊆ U := fun y hy ↦ by
    obtain ⟨z, hzU, hzy⟩ := hV'sub hy
    exact (OnePoint.coe_injective hzy) ▸ hzU
  have hVarc : InjectivelyPathConnectedSpace V := by
    refine ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ hne ↦ ?_⟩
    have hne' : (⟨(a : OnePoint X), ha⟩ : V') ≠ ⟨(b : OnePoint X), hb⟩ := fun h ↦
      hne (Subtype.ext (OnePoint.coe_injective (congrArg Subtype.val h)))
    obtain ⟨p, hp_inj⟩ := hV'arc.exists_injective_path _ _ hne'
    have hmemU : ∀ t : unitInterval, (p t : OnePoint X) ∈ range ((↑) : X → OnePoint X) := by
      intro t
      obtain ⟨z, _, hz⟩ := hV'sub (p t).property
      exact ⟨z, hz⟩
    let qfun : unitInterval → V := fun t ↦
      ⟨(hmemU t).choose, by
        have hEq : ((hmemU t).choose : OnePoint X) = (p t : OnePoint X) := (hmemU t).choose_spec
        change ((hmemU t).choose : OnePoint X) ∈ V'
        rw [hEq]
        exact (p t).property⟩
    have hq_coe : ∀ t : unitInterval, ((qfun t : X) : OnePoint X) = (p t : OnePoint X) :=
      fun t ↦ (hmemU t).choose_spec
    have hq_cont : Continuous qfun := by
      rw [continuous_induced_rng]
      exact OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff.mpr
        (by simpa [Function.comp_def, hq_coe] using continuous_subtypeVal.comp p.continuous)
    refine ⟨{
      toFun := qfun
      continuous_toFun := hq_cont
      source' :=
        Subtype.ext (OnePoint.coe_injective ((hq_coe 0).trans (congrArg Subtype.val p.source)))
      target' :=
        Subtype.ext (OnePoint.coe_injective ((hq_coe 1).trans (congrArg Subtype.val p.target)))
    }, fun s t hst ↦ hp_inj (Subtype.ext ((hq_coe s).symm.trans
        ((congrArg (fun z : V ↦ ((z : X) : OnePoint X)) hst).trans (hq_coe t))))⟩
  exact ⟨V, hVo, hxV, hVsub, hVarc⟩

private theorem locallyPathConnectedSpace_onePoint {X : Type*} [TopologicalSpace X]
    [LocallyPathConnectedSpace X]
    (hinf : ∀ W : Set (OnePoint X), IsOpen W → (∞ : OnePoint X) ∈ W →
      ∃ V : Set (OnePoint X), IsOpen V ∧ (∞ : OnePoint X) ∈ V ∧ V ⊆ W ∧ IsPathConnected V) :
    LocallyPathConnectedSpace (OnePoint X) := by
  constructor
  intro z
  rw [hasBasis_self]
  intro U hU
  obtain ⟨W, hWU, hWo, hzW⟩ := mem_nhds_iff.mp hU
  cases z with
  | infty =>
    obtain ⟨V, hVo, hinfV, hVW, hVpc⟩ := hinf W hWo hzW
    exact ⟨V, hVo.mem_nhds hinfV, hVpc, hVW.trans hWU⟩
  | coe x =>
    have hWpre : IsOpen (((↑) : X → OnePoint X) ⁻¹' W) := hWo.preimage OnePoint.continuous_coe
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVsub⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp (hWpre.mem_nhds hzW)
    refine ⟨((↑) : X → OnePoint X) '' V, ?_, hVpc.image OnePoint.continuous_coe, ?_⟩
    · exact OnePoint.isOpenEmbedding_coe.isOpenMap.image_mem_nhds hVnhds
    · rintro _ ⟨y, hy, rfl⟩; exact hWU (hVsub hy)

private theorem locallyInjectivelyPathConnectedSpace_onePoint {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace X]
    (hinf : ∀ W : Set (OnePoint X), IsOpen W → (∞ : OnePoint X) ∈ W →
      ∃ V : Set (OnePoint X), IsOpen V ∧ (∞ : OnePoint X) ∈ V ∧ V ⊆ W ∧
          InjectivelyPathConnectedSpace V) :
    LocallyInjectivelyPathConnectedSpace (OnePoint X) := by
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  cases z with
  | infty => exact hinf U hUo hzU
  | coe x =>
    have hUpre : IsOpen (((↑) : X → OnePoint X) ⁻¹' U) := hUo.preimage OnePoint.continuous_coe
    obtain ⟨V, hVo, hxV, hVsub, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open x _ hUpre hzU
    refine ⟨((↑) : X → OnePoint X) '' V, OnePoint.isOpenEmbedding_coe.isOpenMap V hVo,
      ⟨x, hxV, rfl⟩, image_subset_iff.mpr hVsub, ?_⟩
    let e : V ≃ₜ ((↑) : X → OnePoint X) '' V :=
      (OnePoint.isOpenEmbedding_coe.isEmbedding.homeomorphImage V)
    exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mp hVarc

/-! ### Closed horizontal rays and arcs to `∞` in `OnePoint (Condensed B attach)` -/

namespace HewittBaseCondensation

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)

/-- Horizontal ray `[0, ∞) → Niemytzki` at height `y = 1`. -/
private def rayNiemytzki (r : Ici (0 : ℝ)) : Niemytzki :=
  Niemytzki.ofUpper ⟨(r.val, 1), zero_lt_one⟩

private theorem rayNiemytzki_injective : Function.Injective rayNiemytzki := by
  intro a b h
  have h1 := congrArg Niemytzki.toPlane h
  simp only [rayNiemytzki, Niemytzki.toPlane_ofUpper] at h1
  exact Subtype.ext (congrArg Prod.fst h1)

private theorem continuous_rayNiemytzki : Continuous rayNiemytzki :=
  Niemytzki.isOpenEmbedding_ofUpper.continuous.comp
    (Continuous.subtype_mk (continuous_subtypeVal.prodMk continuous_const) _)

private theorem isClosedEmbedding_rayNiemytzki : IsClosedEmbedding rayNiemytzki := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_rayNiemytzki
    rayNiemytzki_injective fun F hF ↦ ?_
  have hF' : IsClosed ((Subtype.val : Ici (0 : ℝ) → ℝ) '' F) :=
    isClosed_Ici.isClosedEmbedding_subtypeVal.isClosedMap F hF
  have hEq : rayNiemytzki '' F =
      Niemytzki.toPlane ⁻¹' (((Subtype.val : Ici (0 : ℝ) → ℝ) '' F) ×ˢ {(1 : ℝ)}) := by
    ext p
    simp only [mem_image, mem_preimage, mem_prod, mem_singleton_iff]
    constructor
    · rintro ⟨r, hrF, rfl⟩
      rw [rayNiemytzki, Niemytzki.toPlane_ofUpper]
      exact ⟨⟨r, hrF, rfl⟩, rfl⟩
    · rintro ⟨⟨r, hrF, hr1⟩, hp2⟩
      refine ⟨r, hrF, Niemytzki.toPlane_injective ?_⟩
      simp only [rayNiemytzki, Niemytzki.toPlane_ofUpper]
      exact Prod.ext hr1 hp2.symm
  rw [hEq]
  exact (hF'.prod isClosed_singleton).preimage Niemytzki.continuous_toPlane

/-- Closed embedded ray inside level `k` of `BernsteinNiemytzkiCorkscrew.Space`. -/
private def corkRaySpace (k : ℤ) (r : Ici (0 : ℝ)) : BernsteinNiemytzkiCorkscrew.Space :=
  gluing.chart k (rayNiemytzki r)

private theorem isClosedEmbedding_corkRaySpace (k : ℤ) : IsClosedEmbedding (corkRaySpace k) :=
  (gluing.closedEmbedding_chart k).comp isClosedEmbedding_rayNiemytzki

private theorem corkRaySpace_ne_tip (k : ℤ) (r : Ici (0 : ℝ)) (b : Bool) :
    corkRaySpace k r ≠ tip b := by
  cases b <;> intro h <;> cases h

/-- Closed embedded ray inside level `k` of corkscrew copy `i` in `Condensed B attach`. -/
private def corkRay {B : Type} (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B)
    (i : B ⊕ ℝ) (k : ℤ) (r : Ici (0 : ℝ)) : Condensed B attach :=
  copy attach i (corkRaySpace k r)

private theorem corkRay_injective {B : Type} {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}
    (i : B ⊕ ℝ) (k : ℤ) : Function.Injective (corkRay attach i k) := by
  intro a b h
  have hraw : RawPoint.cork i (gluing.slot k (rayNiemytzki a)) (rayNiemytzki a) =
      RawPoint.cork i (gluing.slot k (rayNiemytzki b)) (rayNiemytzki b) :=
    congrArg Condensed.toRaw h
  exact rayNiemytzki_injective (RawPoint.cork.inj hraw).2.2

private theorem isClosedEmbedding_corkRay {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} (i : B ⊕ ℝ) (k : ℤ) :
    IsClosedEmbedding (corkRay attach i k) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_copy (attach := attach) i).comp (isClosedEmbedding_corkRaySpace k).continuous)
    (corkRay_injective i k) fun F hF ↦ ?_
  rw [isClosed_iff]
  refine ⟨?_, fun j ↦ ?_⟩
  · have hemp : base attach ⁻¹' (corkRay attach i k '' F) = ∅ := by
      ext b
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro r _ h
      have hraw := congrArg Condensed.toRaw h
      cases hraw
    rw [hemp]; exact isClosed_empty
  · by_cases hij : j = i
    · subst hij
      have hcl : IsClosed (corkRaySpace k '' F) :=
        (isClosedEmbedding_corkRaySpace k).isClosedMap F hF
      have hfin : (copy attach j ⁻¹' (corkRay attach j k '' F) ∩
          ({DoubleJones.Space.neg, .pos} : Set BernsteinNiemytzkiCorkscrew.Space)).Finite :=
        (Set.finite_singleton _ |>.insert _).subset inter_subset_right
      have hEq : copy attach j ⁻¹' (corkRay attach j k '' F) =
          (corkRaySpace k '' F) ∪ (copy attach j ⁻¹' (corkRay attach j k '' F) ∩
            ({DoubleJones.Space.neg, .pos} : Set BernsteinNiemytzkiCorkscrew.Space)) := by
        ext z
        simp only [mem_preimage, mem_union, mem_inter_iff, mem_insert_iff, mem_singleton_iff]
        constructor
        · intro hz
          cases z with
          | neg => exact Or.inr ⟨hz, Or.inl rfl⟩
          | pos => exact Or.inr ⟨hz, Or.inr rfl⟩
          | point m y =>
            left
            obtain ⟨r, hrF, hrEq⟩ := hz
            have hraw := congrArg Condensed.toRaw hrEq
            obtain ⟨_, hs, hy⟩ := RawPoint.cork.inj hraw
            refine ⟨r, hrF, ?_⟩
            change DoubleJones.Space.point (gluing.slot k (rayNiemytzki r)) (rayNiemytzki r) =
              DoubleJones.Space.point m y
            rw [hs, hy]
        · rintro (⟨r, hrF, rfl⟩ | ⟨hz, _⟩)
          · exact ⟨r, hrF, rfl⟩
          · exact hz
      rw [hEq]
      exact hcl.union hfin.isClosed
    · apply Set.Finite.isClosed
      refine (Set.finite_singleton DoubleJones.Space.pos |>.insert DoubleJones.Space.neg).subset ?_
      rintro (_ | _ | ⟨m, y⟩) hz
      · exact Or.inl rfl
      · exact Or.inr rfl
      · obtain ⟨r, _, hrEq⟩ := hz
        have hraw := congrArg Condensed.toRaw hrEq
        exact (hij (RawPoint.cork.inj hraw).1.symm).elim

private theorem not_compactSpace_Ici_zero : ¬CompactSpace (Ici (0 : ℝ)) := by
  intro hc
  have hcomp : IsCompact (Ici (0 : ℝ)) := isCompact_iff_isCompact_univ.mpr isCompact_univ
  obtain ⟨B, hB⟩ := hcomp.bddAbove
  have : max B 0 + 1 ≤ B := hB (show (0 : ℝ) ≤ max B 0 + 1 by linarith [le_max_right B 0])
  linarith [le_max_left B 0]

private theorem not_compactSpace_condensed {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} : ¬CompactSpace (Condensed B attach) := fun _ ↦
  not_compactSpace_Ici_zero
    (isClosedEmbedding_corkRay (attach := attach) (.inr 0) 0).compactSpace

private theorem not_weaklyLocallyCompactSpace_of_anchor {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {x : Condensed B attach}
    {i : B ⊕ ℝ} {b : Bool} (hanch : anchor attach i b = x) :
    ¬WeaklyLocallyCompactSpace (Condensed B attach) := by
  intro hwlc
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds x
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hKnhds
  have hpre : IsOpen (copy attach i ⁻¹' U) := (isOpen_iff.mp hUo).2 i
  have htip : tip b ∈ copy attach i ⁻¹' U := by
    change anchor attach i b ∈ U; rwa [hanch]
  obtain ⟨N, hN⟩ : ∃ N : ℤ, ∀ y : Niemytzki, copy attach i (gluing.chart N y) ∈ U := by
    cases b with
    | false =>
      obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp hpre).2.1 htip
      exact ⟨N, fun y ↦ hN N le_rfl y⟩
    | true =>
      obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp hpre).2.2 htip
      exact ⟨N, fun y ↦ hN N le_rfl y⟩
  have hsub : range (corkRay attach i N) ⊆ K := by
    rintro _ ⟨r, rfl⟩
    exact hUK (hN (rayNiemytzki r))
  have hcomp_range : IsCompact (range (corkRay attach i N)) :=
    hKcomp.of_isClosed_subset (isClosedEmbedding_corkRay i N).isClosed_range hsub
  have hcomp_Ici : IsCompact (univ : Set (Ici (0 : ℝ))) := by
    have hpre_c := (isClosedEmbedding_corkRay (attach := attach) i N).isProperMap.isCompact_preimage
      hcomp_range
    simpa only [preimage_range] using hpre_c
  exact not_compactSpace_Ici_zero (isCompact_univ_iff.mp hcomp_Ici)

/-- An injective continuous path from `corkRay attach i M r₀` to `∞` along the horizontal ray at
level `M` of corkscrew `i`. -/
private def rayTailPath {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} (i : B ⊕ ℝ) (M : ℤ) (r₀ : Ici (0 : ℝ)) :
    Path (corkRay attach i M r₀ : OnePoint (Condensed B attach)) ∞ where
  toFun t :=
    if h : (t : ℝ) < 1 then
      (corkRay attach i M ⟨r₀.val + (t : ℝ) / (1 - (t : ℝ)),
        add_nonneg r₀.property (div_nonneg t.property.1 (sub_nonneg.mpr t.property.2))⟩ :
        OnePoint (Condensed B attach))
    else ∞
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : (t : ℝ) < 1
    · have hopen : IsOpen {s : unitInterval | (s : ℝ) < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      let g : {s : unitInterval // (s : ℝ) < 1} → Ici (0 : ℝ) := fun s ↦
        ⟨r₀.val + (s.val : ℝ) / (1 - (s.val : ℝ)),
          add_nonneg r₀.property (div_nonneg s.val.property.1 (sub_nonneg.mpr s.val.property.2))⟩
      have hg_cont : Continuous g := by
        refine Continuous.subtype_mk ?_ _
        refine continuous_const.add ((continuous_subtypeVal.comp continuous_subtypeVal).div
          (continuous_const.sub (continuous_subtypeVal.comp continuous_subtypeVal))
          fun s ↦ sub_ne_zero.mpr (ne_of_gt s.property))
      have hcont_on : ContinuousOn
          (fun s : unitInterval ↦ (corkRay attach i M
            ⟨r₀.val + (s : ℝ) / (1 - (s : ℝ)),
              add_nonneg r₀.property (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2))⟩ :
            OnePoint (Condensed B attach)))
          {s : unitInterval | (s : ℝ) < 1} :=
        continuousOn_iff_continuous_domRestrict.mpr
          ((OnePoint.continuous_coe.comp (isClosedEmbedding_corkRay i M).continuous).comp hg_cont)
      have hev : (fun s : unitInterval ↦ if h : (s : ℝ) < 1 then
          (corkRay attach i M ⟨r₀.val + (s : ℝ) / (1 - (s : ℝ)),
            add_nonneg r₀.property (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2))⟩ :
            OnePoint (Condensed B attach)) else ∞) =ᶠ[𝓝 t]
          (fun s : unitInterval ↦ (corkRay attach i M ⟨r₀.val + (s : ℝ) / (1 - (s : ℝ)),
            add_nonneg r₀.property (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2))⟩ :
            OnePoint (Condensed B attach))) := by
        filter_upwards [hopen.mem_nhds ht] with s hs
        simp [hs]
      exact (hcont_on.continuousAt (hopen.mem_nhds ht)).congr hev.symm
    · have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.mp ht)
      rw [ContinuousAt, tendsto_nhds]
      intro W hWo hmem
      have hinfW : (∞ : OnePoint (Condensed B attach)) ∈ W := by simpa [ht] using hmem
      have hKcomp : IsCompact (((↑) : Condensed B attach → OnePoint (Condensed B attach)) ⁻¹' W)ᶜ :=
        ((OnePoint.isOpen_iff_of_mem hinfW).mp hWo).2
      have hpre_comp : IsCompact (corkRay attach i M ⁻¹'
          (((↑) : Condensed B attach → OnePoint (Condensed B attach)) ⁻¹' W)ᶜ) :=
        (isClosedEmbedding_corkRay i M).isProperMap.isCompact_preimage hKcomp
      obtain ⟨Bmax, hBmax⟩ := (hpre_comp.image continuous_subtypeVal).bddAbove
      let M_b : ℝ := 2 * max Bmax 0 + 4
      have hMb_pos : 0 < M_b := by linarith [le_max_right Bmax 0]
      let U_t : Set unitInterval := {s : unitInterval | 1 - 1 / M_b < (s : ℝ)}
      have hUt_open : IsOpen U_t := isOpen_lt continuous_const continuous_subtypeVal
      have ht_mem : t ∈ U_t := by
        change 1 - 1 / M_b < (t : ℝ)
        rw [ht1]; linarith [one_div_pos.mpr hMb_pos]
      filter_upwards [hUt_open.mem_nhds ht_mem] with s hs
      by_cases hs1 : (s : ℝ) < 1
      · simp only [mem_preimage, hs1, ↓reduceDIte]
        by_contra hnotW
        have hmem_pre : (⟨r₀.val + (s : ℝ) / (1 - (s : ℝ)),
            add_nonneg r₀.property (div_nonneg s.property.1 (sub_nonneg.mpr s.property.2))⟩ :
            Ici (0 : ℝ)) ∈ corkRay attach i M ⁻¹'
              (((↑) : Condensed B attach → OnePoint (Condensed B attach)) ⁻¹' W)ᶜ := hnotW
        have hle : r₀.val + (s : ℝ) / (1 - (s : ℝ)) ≤ Bmax := hBmax ⟨_, hmem_pre, rfl⟩
        have h1ms_pos : 0 < 1 - (s : ℝ) := sub_pos.mpr hs1
        have h1ms_lt : 1 - (s : ℝ) < 1 / M_b := by linarith [show 1 - 1 / M_b < (s : ℝ) from hs]
        have hs_half : 1 / 2 < (s : ℝ) := by
          have : 1 / M_b < 1 / 2 :=
            one_div_lt_one_div_of_lt (by norm_num) (by linarith [le_max_right Bmax 0])
          linarith [show 1 - 1 / M_b < (s : ℝ) from hs]
        have hdiv_gt : M_b / 2 < (s : ℝ) / (1 - (s : ℝ)) := by
          rw [lt_div_iff₀ h1ms_pos]
          have h1 : (M_b / 2) * (1 - (s : ℝ)) < (M_b / 2) * (1 / M_b) :=
            mul_lt_mul_of_pos_left h1ms_lt (half_pos hMb_pos)
          have h2 : (M_b / 2) * (1 / M_b) = 1 / 2 := by field_simp [hMb_pos.ne']
          linarith
        have hMb_def : M_b = 2 * max Bmax 0 + 4 := rfl
        have hr₀_nonneg : (0 : ℝ) ≤ r₀.val := r₀.property
        linarith [hr₀_nonneg, le_max_left Bmax 0, hMb_def]
      · simp only [mem_preimage, hs1, ↓reduceDIte]
        exact hinfW
  source' := by simp
  target' := by simp

private theorem rayTailPath_injective {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} (i : B ⊕ ℝ) (M : ℤ) (r₀ : Ici (0 : ℝ)) :
    Function.Injective (rayTailPath (attach := attach) i M r₀) := by
  intro a b hab
  by_cases ha : (a : ℝ) < 1 <;> by_cases hb : (b : ℝ) < 1
  · simp only [rayTailPath, Path.coe_mk_mk, ha, hb, ↓reduceDIte] at hab
    have hval := congrArg Subtype.val (corkRay_injective i M (OnePoint.coe_injective hab))
    dsimp only at hval
    have hdiv : (a : ℝ) / (1 - (a : ℝ)) = (b : ℝ) / (1 - (b : ℝ)) := by linarith
    have ha1 : (1 - (a : ℝ)) ≠ 0 := (sub_pos.mpr ha).ne'
    have hb1 : (1 - (b : ℝ)) ≠ 0 := (sub_pos.mpr hb).ne'
    have hmul : (a : ℝ) * (1 - (b : ℝ)) = (b : ℝ) * (1 - (a : ℝ)) := by
      rwa [div_eq_div_iff ha1 hb1] at hdiv
    exact Subtype.ext (by linarith)
  · simp only [rayTailPath, Path.coe_mk_mk, ha, hb, ↓reduceDIte] at hab
    exact (OnePoint.coe_ne_infty _ hab).elim
  · simp only [rayTailPath, Path.coe_mk_mk, ha, hb, ↓reduceDIte] at hab
    exact (OnePoint.coe_ne_infty _ hab.symm).elim
  · exact Subtype.ext ((le_antisymm a.property.2 (not_lt.mp ha)).trans
      (le_antisymm b.property.2 (not_lt.mp hb)).symm)

private theorem trans_injective_of_disjoint_ray {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {x : Condensed B attach}
    {i : B ⊕ ℝ} {M : ℤ} {r₀ : Ici (0 : ℝ)} {V : Set BernsteinNiemytzkiCorkscrew.Space}
    (hcopy_injOn : InjOn (copy attach i) V) (hM : ∀ y : Niemytzki, gluing.chart M y ∈ V)
    {p₁ : Path (x : OnePoint (Condensed B attach))
      (corkRay attach i M r₀ : OnePoint (Condensed B attach))}
    (hp₁_inj : Function.Injective p₁)
    (hp₁_form : ∀ u : unitInterval, ∃ z ∈ V,
      p₁ u = (copy attach i z : OnePoint (Condensed B attach)) ∧
        (u ≠ 1 → z ∉ range (corkRaySpace M))) :
    Function.Injective (p₁.trans (rayTailPath i M r₀)) := by
  let p₂ := rayTailPath (attach := attach) i M r₀
  let γ := p₁.trans p₂
  have hcross : ∀ s t : unitInterval, (s : ℝ) ≤ 1 / 2 → 1 / 2 ≤ (t : ℝ) → γ s = γ t → s = t := by
    intro s t hs ht hst
    have hgs : γ s = p₁ ⟨2 * (s : ℝ), by linarith [s.property.1], by linarith⟩ := by
      simp only [γ, Path.trans_apply, hs, ↓reduceDIte]
    by_cases ht1 : (t : ℝ) = 1
    · have hgt : γ t = ∞ := by
        have : t = 1 := Subtype.ext ht1
        rw [this, γ.target]
      obtain ⟨z, _, hz, _⟩ := hp₁_form ⟨2 * (s : ℝ), by linarith [s.property.1], by linarith⟩
      rw [hgs, hz, hgt] at hst
      exact (OnePoint.coe_ne_infty _ hst).elim
    · have ht_lt1 : 2 * (t : ℝ) - 1 < 1 := by
        have : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 ht1
        linarith
      have hgt_eq : γ t = p₂ ⟨2 * (t : ℝ) - 1, by linarith, by linarith [t.property.2]⟩ := by
        by_cases hth : (t : ℝ) = 1 / 2
        · have h0 : (⟨2 * (t : ℝ) - 1, by linarith, by linarith [t.property.2]⟩ : unitInterval) =
              0 := Subtype.ext (by change 2 * (t : ℝ) - 1 = 0; linarith)
          rw [h0, p₂.source]
          have ht_le : (t : ℝ) ≤ 1 / 2 := hth.le
          simp only [γ, Path.trans_apply, ht_le, ↓reduceDIte]
          have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : unitInterval) = 1 :=
            Subtype.ext (by change 2 * (t : ℝ) = 1; linarith)
          rw [h1, p₁.target]
        · have hgt' : ¬(t : ℝ) ≤ 1 / 2 := not_le.mpr (lt_of_le_of_ne ht (Ne.symm hth))
          simp only [γ, Path.trans_apply, hgt', ↓reduceDIte]
      let u : unitInterval := ⟨2 * (s : ℝ), by linarith [s.property.1], by linarith⟩
      obtain ⟨z, hzV, hzu, hznot⟩ := hp₁_form u
      let r_t : Ici (0 : ℝ) := ⟨r₀.val + (2 * (t : ℝ) - 1) / (1 - (2 * (t : ℝ) - 1)),
        add_nonneg r₀.property (div_nonneg (by linarith) (by linarith))⟩
      have hgt_val : γ t = OnePoint.some (corkRay attach i M r_t) := by
        rw [hgt_eq]
        simp only [p₂, rayTailPath, Path.coe_mk_mk, ht_lt1, ↓reduceDIte, r_t]
      rw [hgs, hzu, hgt_val] at hst
      have hz_eq : z = corkRaySpace M r_t :=
        hcopy_injOn hzV (hM (rayNiemytzki r_t)) (OnePoint.coe_injective hst)
      have hu1 : u = 1 := by
        by_contra hne
        exact hznot hne ⟨r_t, hz_eq.symm⟩
      have hs_half : (s : ℝ) = 1 / 2 := by
        have : 2 * (s : ℝ) = 1 := congrArg Subtype.val hu1
        linarith
      have hr_eq : r_t = r₀ := by
        have h1 : OnePoint.some (corkRay attach i M r_t) =
            OnePoint.some (corkRay attach i M r₀) := by
          rw [← hst, ← hzu, hu1, p₁.target]
        exact corkRay_injective i M (OnePoint.coe_injective h1)
      have hdiv0 : (2 * (t : ℝ) - 1) / (1 - (2 * (t : ℝ) - 1)) = 0 := by
        have := congrArg Subtype.val hr_eq
        dsimp only [r_t] at this
        linarith
      have hnum0 : 2 * (t : ℝ) - 1 = 0 := (div_eq_zero_iff.mp hdiv0).resolve_right (by linarith)
      exact Subtype.ext (by linarith)
  intro a b hab
  by_cases ha : (a : ℝ) ≤ 1 / 2 <;> by_cases hb : (b : ℝ) ≤ 1 / 2
  · simp only [Path.trans_apply, ha, hb, ↓reduceDIte] at hab
    have h2 := congrArg Subtype.val (hp₁_inj hab)
    exact Subtype.ext (by linarith)
  · exact hcross a b ha (le_of_not_ge hb) hab
  · exact (hcross b a hb (le_of_not_ge ha) hab.symm).symm
  · simp only [Path.trans_apply, ha, hb, ↓reduceDIte] at hab
    have h2 := congrArg Subtype.val (rayTailPath_injective i M r₀ hab)
    exact Subtype.ext (by linarith)

/-- Core arc-to-infinity theorem for `OnePoint (Condensed B attach)`: given any open neighbourhood
`U` of a point `x` to which end `b` of corkscrew `i` is attached, there is an injective path from
`coe x` to `∞` whose intermediate points all lie strictly inside corkscrew `i` and inside `U`. -/
private theorem exists_arc_to_infty_in_cork {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {U : Set (Condensed B attach)} (hUo : IsOpen U)
    {x : Condensed B attach} (hxU : x ∈ U) {i : B ⊕ ℝ} {b : Bool}
    (hanch : anchor attach i b = x) :
    ∃ γ : Path (x : OnePoint (Condensed B attach)) ∞,
      Function.Injective γ ∧
      ∀ t : unitInterval, t ≠ 0 → t ≠ 1 →
        ∃ k y, γ t = ((⟨.cork i k y⟩ : Condensed B attach) : OnePoint (Condensed B attach)) ∧
          (⟨.cork i k y⟩ : Condensed B attach) ∈ U := by
  let S := BernsteinNiemytzkiCorkscrew.Space
  have hpre_open : IsOpen (copy attach i ⁻¹' U) := (isOpen_iff.mp hUo).2 i
  have htip_mem : tip b ∈ copy attach i ⁻¹' U := by change anchor attach i b ∈ U; rwa [hanch]
  let bad : Set S := insert (tip (!b)) {z : S | z ≠ tip b ∧ z ≠ tip (!b) ∧ copy attach i z = x}
  have hbad_fin : bad.Finite := by
    refine Set.Finite.insert (tip (!b)) ?_
    cases hx : x.toRaw with
    | base _ =>
      refine Set.finite_empty.subset fun z ⟨hne1, hne2, hz⟩ ↦ ?_
      cases z with
      | neg => cases b <;> [exact (hne1 rfl).elim; exact (hne2 rfl).elim]
      | pos => cases b <;> [exact (hne2 rfl).elim; exact (hne1 rfl).elim]
      | point k y =>
        have := congrArg Condensed.toRaw hz; rw [hx] at this; cases this
    | cork j k₀ y₀ =>
      refine (Set.finite_singleton (DoubleJones.Space.point k₀ y₀)).subset
        fun z ⟨hne1, hne2, hz⟩ ↦ ?_
      cases z with
      | neg => cases b <;> [exact (hne1 rfl).elim; exact (hne2 rfl).elim]
      | pos => cases b <;> [exact (hne2 rfl).elim; exact (hne1 rfl).elim]
      | point k y =>
        have hraw := congrArg Condensed.toRaw hz
        rw [hx] at hraw
        obtain ⟨_, hk, hy⟩ := RawPoint.cork.inj hraw
        subst hk; subst hy; rfl
  let O' : Set S := (copy attach i ⁻¹' U) \ bad
  have hO'_open : IsOpen O' := hpre_open.sdiff hbad_fin.isClosed
  have htip_O' : tip b ∈ O' := by
    refine ⟨htip_mem, ?_⟩
    rintro (h | ⟨hne, _⟩)
    · cases b <;> cases h
    · exact hne rfl
  have hcopy_injOn : InjOn (copy attach i) O' := by
    intro u hu v hv huv
    have hu_no : u ≠ tip (!b) := fun h ↦ hu.2 (Or.inl h)
    have hv_no : v ≠ tip (!b) := fun h ↦ hv.2 (Or.inl h)
    by_cases hub : u = tip b
    · subst hub
      by_contra hne
      exact hv.2 (Or.inr ⟨fun h ↦ hne h.symm, hv_no, huv.symm.trans hanch⟩)
    · by_cases hvb : v = tip b
      · subst hvb
        exact (hu.2 (Or.inr ⟨hub, hu_no, huv.trans hanch⟩)).elim
      · cases u with
        | neg => cases b <;> [exact (hub rfl).elim; exact (hu_no rfl).elim]
        | pos => cases b <;> [exact (hu_no rfl).elim; exact (hub rfl).elim]
        | point ku yu =>
          cases v with
          | neg => cases b <;> [exact (hvb rfl).elim; exact (hv_no rfl).elim]
          | pos => cases b <;> [exact (hv_no rfl).elim; exact (hvb rfl).elim]
          | point kv yv =>
            obtain ⟨_, hk, hy⟩ := RawPoint.cork.inj (congrArg Condensed.toRaw huv)
            subst hk; subst hy; rfl
  obtain ⟨V, hVo, htipV, hVO', hVarc⟩ :=
    BernsteinNiemytzkiCorkscrew.locallyInjectivelyPathConnectedSpace.exists_open
        (tip b) O' hO'_open htip_O'
  obtain ⟨M, hM⟩ : ∃ M : ℤ, ∀ y : Niemytzki, gluing.chart M y ∈ V := by
    cases b with
    | false =>
      obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp hVo).2.1 htipV
      exact ⟨N, fun y ↦ hN N le_rfl y⟩
    | true =>
      obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp hVo).2.2 htipV
      exact ⟨N, fun y ↦ hN N le_rfl y⟩
  let q₀ : S := corkRaySpace M ⟨0, le_rfl⟩
  have hq₀V : q₀ ∈ V := hM (rayNiemytzki ⟨0, le_rfl⟩)
  have htip_ne_q₀ : (⟨tip b, htipV⟩ : V) ≠ ⟨q₀, hq₀V⟩ := fun h ↦
    corkRaySpace_ne_tip M ⟨0, le_rfl⟩ b (congrArg Subtype.val h).symm
  obtain ⟨α, hα_inj⟩ := hVarc.exists_injective_path ⟨tip b, htipV⟩ ⟨q₀, hq₀V⟩ htip_ne_q₀
  let R : Set S := range (corkRaySpace M)
  have hR_closed : IsClosed R := (isClosedEmbedding_corkRaySpace M).isClosed_range
  let E : Set unitInterval := (fun t ↦ (α t : S)) ⁻¹' R
  have hE_closed : IsClosed E := hR_closed.preimage (continuous_subtypeVal.comp α.continuous)
  have h1E : (1 : unitInterval) ∈ E := by
    change (α 1 : S) ∈ R; rw [α.target]; exact ⟨⟨0, le_rfl⟩, rfl⟩
  have h0_notE : (0 : unitInterval) ∉ E := by
    change (α 0 : S) ∉ R; rw [α.source]
    rintro ⟨r, hr⟩; exact corkRaySpace_ne_tip M r b hr
  let t₀ : unitInterval := sInf E
  have ht₀_mem : t₀ ∈ E := hE_closed.csInf_mem ⟨1, h1E⟩ (OrderBot.bddBelow E)
  have ht₀_pos : (0 : ℝ) < (t₀ : ℝ) := by
    by_contra hle
    have h0 : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₀.property.1)
    exact h0_notE (h0 ▸ ht₀_mem)
  have ht₀_min : ∀ s : unitInterval, s < t₀ → (α s : S) ∉ R := fun s hs hmem ↦
    (not_le_of_gt hs) (csInf_le (OrderBot.bddBelow E) hmem)
  obtain ⟨r₀, hr₀⟩ := ht₀_mem
  have h_scale_mem (t : unitInterval) : (t : ℝ) * (t₀ : ℝ) ∈ Icc (0 : ℝ) 1 :=
    ⟨mul_nonneg t.property.1 t₀.property.1,
      (mul_le_mul_of_nonneg_right t.property.2 t₀.property.1).trans
        (by rw [one_mul]; exact t₀.property.2)⟩
  let p₁ : Path (x : OnePoint (Condensed B attach))
      (corkRay attach i M r₀ : OnePoint (Condensed B attach)) :=
    { toFun := fun t ↦ (copy attach i (α ⟨(t : ℝ) * (t₀ : ℝ), h_scale_mem t⟩) :
        OnePoint (Condensed B attach))
      continuous_toFun :=
        OnePoint.continuous_coe.comp ((continuous_copy (attach := attach) i).comp
          (continuous_subtypeVal.comp (α.continuous.comp
            (Continuous.subtype_mk (continuous_subtypeVal.mul continuous_const) _))))
      source' := by
        have h0 : (⟨(0 : ℝ) * (t₀ : ℝ), h_scale_mem 0⟩ : unitInterval) = 0 :=
          Subtype.ext (by simp)
        change OnePoint.some (copy attach i (α ⟨(0 : ℝ) * (t₀ : ℝ), h_scale_mem 0⟩)) =
          OnePoint.some x
        rw [h0, α.source]
        exact congrArg OnePoint.some hanch
      target' := by
        have h1 : (⟨(1 : ℝ) * (t₀ : ℝ), h_scale_mem 1⟩ : unitInterval) = t₀ :=
          Subtype.ext (by simp)
        change OnePoint.some (copy attach i (α ⟨(1 : ℝ) * (t₀ : ℝ), h_scale_mem 1⟩)) =
          OnePoint.some (corkRay attach i M r₀)
        rw [h1]
        exact congrArg (fun z : S ↦ OnePoint.some (copy attach i z)) hr₀.symm }
  have hp₁_inj : Function.Injective p₁ := by
    intro a b hab
    have hV := hcopy_injOn (hVO' (α _).property) (hVO' (α _).property) (OnePoint.coe_injective hab)
    have ht := congrArg Subtype.val (hα_inj (Subtype.ext hV))
    exact Subtype.ext (mul_right_cancel₀ ht₀_pos.ne' ht)
  have hγ_inj : Function.Injective (p₁.trans (rayTailPath i M r₀)) := by
    refine trans_injective_of_disjoint_ray (hcopy_injOn.mono hVO') hM hp₁_inj fun u ↦ ?_
    refine ⟨(α ⟨(u : ℝ) * (t₀ : ℝ), h_scale_mem u⟩ : S), (α _).property, rfl, fun hu1 ↦ ?_⟩
    have hlt : (⟨(u : ℝ) * (t₀ : ℝ), h_scale_mem u⟩ : unitInterval) < t₀ := by
      have hu_lt : (u : ℝ) < 1 := lt_of_le_of_ne u.property.2 (fun h ↦ hu1 (Subtype.ext h))
      apply Subtype.mk_lt_mk.mpr
      calc (u : ℝ) * (t₀ : ℝ) < 1 * (t₀ : ℝ) := mul_lt_mul_of_pos_right hu_lt ht₀_pos
        _ = (t₀ : ℝ) := one_mul _
    exact ht₀_min _ hlt
  refine ⟨p₁.trans (rayTailPath i M r₀), hγ_inj, fun t ht0 ht1 ↦ ?_⟩
  by_cases ht : (t : ℝ) ≤ 1 / 2
  · have hgt : (p₁.trans (rayTailPath i M r₀)) t =
        p₁ ⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ := by
      simp only [Path.trans_apply, ht, ↓reduceDIte]
    let s' : unitInterval := ⟨(2 * (t : ℝ)) * (t₀ : ℝ),
      h_scale_mem ⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩⟩
    have hs'_ne0 : s' ≠ 0 := by
      intro h
      have ht_pos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (fun h0 ↦ ht0 (Subtype.ext h0.symm))
      have : (2 * (t : ℝ)) * (t₀ : ℝ) = 0 := congrArg Subtype.val h
      nlinarith
    have hα_ne_tip : (α s' : S) ≠ tip b := fun h ↦
      hs'_ne0 (hα_inj (Subtype.ext (h.trans (congrArg Subtype.val α.source).symm)))
    have hα_O' : (α s' : S) ∈ O' := hVO' (α s').property
    have hα_ne_other : (α s' : S) ≠ tip (!b) := fun h ↦ hα_O'.2 (Or.inl h)
    cases hpt : (α s' : S) with
    | neg => cases b <;> [exact (hα_ne_tip hpt).elim; exact (hα_ne_other hpt).elim]
    | pos => cases b <;> [exact (hα_ne_other hpt).elim; exact (hα_ne_tip hpt).elim]
    | point k y =>
      refine ⟨k, y, ?_, ?_⟩
      · rw [hgt]; change OnePoint.some (copy attach i (α s')) = _; rw [hpt]; rfl
      · have : copy attach i (α s') ∈ U := hα_O'.1
        rwa [hpt] at this
  · have ht_lt1 : 2 * (t : ℝ) - 1 < 1 := by
      have : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h1 ↦ ht1 (Subtype.ext h1))
      linarith
    have hgt : (p₁.trans (rayTailPath i M r₀)) t =
        rayTailPath i M r₀ ⟨2 * (t : ℝ) - 1, by linarith, by linarith [t.property.2]⟩ := by
      simp only [Path.trans_apply, ht, ↓reduceDIte]
    let r_t : Ici (0 : ℝ) := ⟨r₀.val + (2 * (t : ℝ) - 1) / (1 - (2 * (t : ℝ) - 1)),
      add_nonneg r₀.property (div_nonneg (by linarith) (by linarith))⟩
    have hr_O' : corkRaySpace M r_t ∈ O' := hVO' (hM (rayNiemytzki r_t))
    cases hpt : corkRaySpace M r_t with
    | neg => exact (corkRaySpace_ne_tip M r_t false hpt).elim
    | pos => exact (corkRaySpace_ne_tip M r_t true hpt).elim
    | point k y =>
      refine ⟨k, y, ?_, ?_⟩
      · rw [hgt]
        simp only [rayTailPath, Path.coe_mk_mk, ht_lt1, ↓reduceDIte]
        change OnePoint.some (copy attach i (corkRaySpace M r_t)) = _
        rw [hpt]; rfl
      · have : copy attach i (corkRaySpace M r_t) ∈ U := hr_O'.1
        rwa [hpt] at this

/-- Concatenating two injective paths to `∞` whose interiors are disjoint yields an injective path
inside an open neighbourhood of `∞`. -/
private theorem exists_arc_in_nhds_infty_of_disjoint {X : Type*} [TopologicalSpace X]
    {V : Set (OnePoint X)} {a b : V}
    (γ₁ : Path (a : OnePoint X) ∞) (γ₂ : Path (b : OnePoint X) ∞)
    (h1_inj : Function.Injective γ₁) (h2_inj : Function.Injective γ₂)
    (h1_mem : ∀ t, γ₁ t ∈ V) (h2_mem : ∀ t, γ₂ t ∈ V)
    (hdisj : ∀ s t : unitInterval, s ≠ 1 → t ≠ 1 → γ₁ s ≠ γ₂ t) :
    ∃ p : Path a b, Function.Injective p := by
  have hinfV : (∞ : OnePoint X) ∈ V := by rw [← γ₁.target]; exact h1_mem 1
  let q₁ : Path a ⟨∞, hinfV⟩ :=
    { toFun := fun t ↦ ⟨γ₁ t, h1_mem t⟩
      continuous_toFun := γ₁.continuous.subtype_mk h1_mem
      source' := Subtype.ext γ₁.source
      target' := Subtype.ext γ₁.target }
  let q₂ : Path b ⟨∞, hinfV⟩ :=
    { toFun := fun t ↦ ⟨γ₂ t, h2_mem t⟩
      continuous_toFun := γ₂.continuous.subtype_mk h2_mem
      source' := Subtype.ext γ₂.source
      target' := Subtype.ext γ₂.target }
  refine ⟨q₁.trans q₂.symm, fun s t hst ↦ ?_⟩
  have hcross : ∀ u v : unitInterval, (u : ℝ) ≤ 1 / 2 → 1 / 2 ≤ (v : ℝ) →
      (q₁.trans q₂.symm) u = (q₁.trans q₂.symm) v → u = v := by
    intro u v hu hv huv
    have hqu : ((q₁.trans q₂.symm) u : OnePoint X) =
        γ₁ ⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ := by
      simp only [Path.trans_apply, hu, ↓reduceDIte, q₁, Path.coe_mk_mk]
    have hqv : ((q₁.trans q₂.symm) v : OnePoint X) =
        γ₂ (unitInterval.symm ⟨2 * (v : ℝ) - 1, by linarith, by linarith [v.property.2]⟩) := by
      by_cases hvh : (v : ℝ) = 1 / 2
      · have h0 : (⟨2 * (v : ℝ) - 1, by linarith, by linarith [v.property.2]⟩ : unitInterval) =
            0 := Subtype.ext (by change 2 * (v : ℝ) - 1 = 0; linarith)
        rw [h0, unitInterval.symm_zero, γ₂.target]
        have hv_le : (v : ℝ) ≤ 1 / 2 := hvh.le
        simp only [Path.trans_apply, hv_le, ↓reduceDIte, q₁, Path.coe_mk_mk]
        have h1 : (⟨2 * (v : ℝ), by linarith [v.property.1], by linarith⟩ : unitInterval) = 1 :=
          Subtype.ext (by change 2 * (v : ℝ) = 1; linarith)
        rw [h1, γ₁.target]
      · have hgt : ¬(v : ℝ) ≤ 1 / 2 := not_le.mpr (lt_of_le_of_ne hv (Ne.symm hvh))
        simp only [Path.trans_apply, hgt, ↓reduceDIte, Path.symm_apply, Function.comp_apply,
          q₂, Path.coe_mk_mk]
    have hEq := congrArg Subtype.val huv
    rw [hqu, hqv] at hEq
    by_cases hu1 : (u : ℝ) = 1 / 2
    · have h1 : (⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ : unitInterval) = 1 :=
        Subtype.ext (by change 2 * (u : ℝ) = 1; linarith)
      rw [h1, γ₁.target] at hEq
      have hsymm1 : unitInterval.symm ⟨2 * (v : ℝ) - 1, by linarith, by linarith [v.property.2]⟩ =
          1 := h2_inj (hEq.symm.trans γ₂.target.symm)
      have hv_val : 1 - (2 * (v : ℝ) - 1) = 1 := congrArg Subtype.val hsymm1
      exact Subtype.ext (by linarith)
    · have hs_ne1 : (⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ : unitInterval) ≠ 1 :=
        fun h ↦ hu1 (by have : 2 * (u : ℝ) = 1 := congrArg Subtype.val h; linarith)
      by_cases hv1 : (v : ℝ) = 1 / 2
      · have h0 : (⟨2 * (v : ℝ) - 1, by linarith, by linarith [v.property.2]⟩ : unitInterval) =
            0 := Subtype.ext (by change 2 * (v : ℝ) - 1 = 0; linarith)
        rw [h0, unitInterval.symm_zero, γ₂.target] at hEq
        exact (hs_ne1 (h1_inj (hEq.trans γ₁.target.symm))).elim
      · have ht_ne1 :
            unitInterval.symm ⟨2 * (v : ℝ) - 1, by linarith, by linarith [v.property.2]⟩ ≠ 1 := by
          intro h
          have : 1 - (2 * (v : ℝ) - 1) = 1 := congrArg Subtype.val h
          exact hv1 (by linarith)
        exact (hdisj _ _ hs_ne1 ht_ne1 hEq).elim
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
    have h2 := congrArg Subtype.val (h1_inj (congrArg Subtype.val hst))
    exact Subtype.ext (by linarith)
  · exact hcross s t hs (le_of_not_ge ht) hst
  · exact (hcross t s ht (le_of_not_ge hs) hst.symm).symm
  · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
    have hsymm_inj : Function.Injective unitInterval.symm :=
      Function.Involutive.injective unitInterval.symm_symm
    have h2 := congrArg Subtype.val (hsymm_inj (h2_inj (congrArg Subtype.val hst)))
    exact Subtype.ext (by linarith)

/-- Every point of `HewittBaseCondensation B` has a corkscrew `.pos` end attached to it. -/
private theorem exists_anchor_baseCondensation {B : Type} (x : HewittBaseCondensation B) :
    ∃ i : B ⊕ ℝ, anchor (pairs B) i true = x :=
  ⟨(pairs B).symm (x.toRaw, x.toRaw), Condensed.ext (by
    change ((pairs B) ((pairs B).symm (x.toRaw, x.toRaw))).1 = x.toRaw
    simp)⟩

end HewittBaseCondensation

open HewittBaseCondensation

/-! ### 1. `OpcHewittCondensedComb`: `OnePoint HewittCondensedComb` -/

/-- The one-point compactification of `HewittCondensedComb`: compact, T₁, non-Hausdorff, strongly
connected, arc connected, and not locally connected. -/
abbrev OpcHewittCondensedComb : Type := OnePoint HewittCondensedComb

namespace OpcHewittCondensedComb

/-- `OpcHewittCondensedComb` is nonempty. -/
theorem nonempty : Nonempty OpcHewittCondensedComb := inferInstance

/-- `OpcHewittCondensedComb` is nontrivial. -/
theorem nontrivial : Nontrivial OpcHewittCondensedComb :=
  ⟨⟨∞, (Classical.arbitrary HewittCondensedComb : OpcHewittCondensedComb),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `OpcHewittCondensedComb` is T₁. -/
theorem t1Space : T1Space OpcHewittCondensedComb :=
  t1Space_onePoint_iff.mpr HewittBaseCondensation.t1Space

/-- `OpcHewittCondensedComb` is compact. -/
theorem compactSpace : CompactSpace OpcHewittCondensedComb := inferInstance

/-- `OpcHewittCondensedComb` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space OpcHewittCondensedComb := by
  intro h
  have hwlc : WeaklyLocallyCompactSpace HewittCondensedComb := (t2Space_onePoint_iff.mp h).2
  let x₀ : HewittCondensedComb := Classical.arbitrary _
  obtain ⟨i, hi⟩ := exists_anchor_baseCondensation x₀
  exact not_weaklyLocallyCompactSpace_of_anchor hi hwlc

/-- `OpcHewittCondensedComb` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace OpcHewittCondensedComb :=
  stronglyConnectedSpace_onePoint not_compactSpace_condensed

/-- `OpcHewittCondensedComb` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpcHewittCondensedComb := by
  refine ⟨fun a b hne ↦ ?_⟩
  have hsymm_inj : Function.Injective unitInterval.symm :=
    Function.Involutive.injective unitInterval.symm_symm
  cases a using OnePoint.rec with
  | coe x =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨p, hp⟩ := HewittCondensedComb.injectivelyPathConnectedSpace.exists_injective_path x y
        (fun h ↦ hne (congrArg OnePoint.some h))
      exact ⟨p.map OnePoint.continuous_coe, OnePoint.coe_injective.comp hp⟩
    | infty =>
      obtain ⟨i, hi⟩ := exists_anchor_baseCondensation x
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ x) hi
      exact ⟨γ, hγ⟩
  | infty =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨i, hi⟩ := exists_anchor_baseCondensation y
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ y) hi
      exact ⟨γ.symm, hγ.comp hsymm_inj⟩
    | infty => exact (hne rfl).elim

/-- `OpcHewittCondensedComb` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace OpcHewittCondensedComb := fun _ ↦
  HewittCondensedComb.not_locallyConnectedSpace locallyConnectedSpace_of_onePoint

end OpcHewittCondensedComb

/-! ### 2. `OpcHewittCondensedBernsteinCone`: `OnePoint HewittCondensedBernsteinCone` -/

/-- The one-point compactification of `HewittCondensedBernsteinCone`: compact, T₁, non-Hausdorff,
strongly connected, arc connected, locally connected, and not locally path connected. -/
abbrev OpcHewittCondensedBernsteinCone : Type := OnePoint HewittCondensedBernsteinCone

namespace OpcHewittCondensedBernsteinCone

/-- `OpcHewittCondensedBernsteinCone` is nonempty. -/
theorem nonempty : Nonempty OpcHewittCondensedBernsteinCone := inferInstance

/-- `OpcHewittCondensedBernsteinCone` is nontrivial. -/
theorem nontrivial : Nontrivial OpcHewittCondensedBernsteinCone :=
  ⟨⟨∞, (Classical.arbitrary HewittCondensedBernsteinCone : OpcHewittCondensedBernsteinCone),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `OpcHewittCondensedBernsteinCone` is T₁. -/
theorem t1Space : T1Space OpcHewittCondensedBernsteinCone :=
  t1Space_onePoint_iff.mpr HewittBaseCondensation.t1Space

/-- `OpcHewittCondensedBernsteinCone` is compact. -/
theorem compactSpace : CompactSpace OpcHewittCondensedBernsteinCone := inferInstance

/-- `OpcHewittCondensedBernsteinCone` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space OpcHewittCondensedBernsteinCone := by
  intro h
  have hwlc : WeaklyLocallyCompactSpace HewittCondensedBernsteinCone :=
    (t2Space_onePoint_iff.mp h).2
  let x₀ : HewittCondensedBernsteinCone := Classical.arbitrary _
  obtain ⟨i, hi⟩ := exists_anchor_baseCondensation x₀
  exact not_weaklyLocallyCompactSpace_of_anchor hi hwlc

/-- `OpcHewittCondensedBernsteinCone` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace OpcHewittCondensedBernsteinCone :=
  stronglyConnectedSpace_onePoint not_compactSpace_condensed

/-- `OpcHewittCondensedBernsteinCone` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    OpcHewittCondensedBernsteinCone := by
  refine ⟨fun a b hne ↦ ?_⟩
  have hsymm_inj : Function.Injective unitInterval.symm :=
    Function.Involutive.injective unitInterval.symm_symm
  cases a using OnePoint.rec with
  | coe x =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨p, hp⟩ :=
          HewittCondensedBernsteinCone.injectivelyPathConnectedSpace.exists_injective_path x y
        (fun h ↦ hne (congrArg OnePoint.some h))
      exact ⟨p.map OnePoint.continuous_coe, OnePoint.coe_injective.comp hp⟩
    | infty =>
      obtain ⟨i, hi⟩ := exists_anchor_baseCondensation x
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ x) hi
      exact ⟨γ, hγ⟩
  | infty =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨i, hi⟩ := exists_anchor_baseCondensation y
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ y) hi
      exact ⟨γ.symm, hγ.comp hsymm_inj⟩
    | infty => exact (hne rfl).elim

/-- `OpcHewittCondensedBernsteinCone` is locally connected: every open neighbourhood of `∞` is
path connected (hence connected). -/
theorem locallyConnectedSpace : LocallyConnectedSpace OpcHewittCondensedBernsteinCone := by
  let _ : LocallyConnectedSpace HewittCondensedBernsteinCone :=
    HewittCondensedBernsteinCone.locallyConnectedSpace
  refine locallyConnectedSpace_onePoint
    (ι := {W : Set OpcHewittCondensedBernsteinCone // IsOpen W ∧ ∞ ∈ W})
    (p := fun _ ↦ True) (s := fun W ↦ W.val) ?_ (fun W _ ↦ ?_)
  · refine ⟨fun U ↦ ?_⟩
    rw [mem_nhds_iff]
    constructor
    · rintro ⟨W, hWU, hWo, hinfW⟩
      exact ⟨⟨W, hWo, hinfW⟩, trivial, hWU⟩
    · rintro ⟨⟨W, hWo, hinfW⟩, -, hWU⟩
      exact ⟨W, hWU, hWo, hinfW⟩
  · have hpc : IsPathConnected W.val := by
      refine ⟨∞, W.property.2, fun z hz ↦ ?_⟩
      cases z using OnePoint.rec with
      | infty => exact JoinedIn.refl W.property.2
      | coe x =>
        have hpre : IsOpen (((↑) : HewittCondensedBernsteinCone →
            OpcHewittCondensedBernsteinCone) ⁻¹' W.val) :=
          W.property.1.preimage OnePoint.continuous_coe
        obtain ⟨i, hi⟩ := exists_anchor_baseCondensation x
        obtain ⟨γ, -, hmem⟩ := exists_arc_to_infty_in_cork hpre hz hi
        refine ⟨γ.symm, fun t ↦ ?_⟩
        simp only [Path.symm_apply, Function.comp_apply]
        by_cases ht0 : unitInterval.symm t = 0
        · rw [ht0, γ.source]; exact hz
        · by_cases ht1 : unitInterval.symm t = 1
          · rw [ht1, γ.target]; exact W.property.2
          · obtain ⟨k, y, hEq, hyW⟩ := hmem (unitInterval.symm t) ht0 ht1
            rw [hEq]; exact hyW
    exact hpc.isConnected.isPreconnected

/-- `OpcHewittCondensedBernsteinCone` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace OpcHewittCondensedBernsteinCone := fun _ ↦
  HewittCondensedBernsteinCone.not_locallyPathConnectedSpace locallyPathConnectedSpace_of_onePoint

end OpcHewittCondensedBernsteinCone

/-! ### 3. `OpcHewittStarDoubledCircle`: `OnePoint HewittStarDoubledCircle` -/

/-- The one-point compactification of `HewittStarDoubledCircle`: compact, T₁, non-Hausdorff,
strongly connected, arc connected, locally path connected, and not locally arc connected. -/
abbrev OpcHewittStarDoubledCircle : Type := OnePoint HewittStarDoubledCircle

namespace OpcHewittStarDoubledCircle

private theorem exists_anchor_starDoubledCircle (x : HewittStarDoubledCircle) :
    ∃ i : CircleDoubledSequence ⊕ ℝ, ∃ b : Bool,
      anchor HewittStarDoubledCircle.starAttach i b = x := by
  by_cases hx : x = HewittStarDoubledCircle.anchorPt
  · subst hx
    exact ⟨.inr 0, false, rfl⟩
  · have hne : x.toRaw ≠ .base HewittStarDoubledCircle.anchorBase := fun h ↦ hx (Condensed.ext h)
    let i := HewittStarDoubledCircle.starEnum.symm (0, ⟨x.toRaw, hne⟩)
    refine ⟨i, true, Condensed.ext ?_⟩
    change (HewittStarDoubledCircle.starEnum i).2.val = x.toRaw
    simp [i]

/-- `OpcHewittStarDoubledCircle` is nonempty. -/
theorem nonempty : Nonempty OpcHewittStarDoubledCircle := inferInstance

/-- `OpcHewittStarDoubledCircle` is nontrivial. -/
theorem nontrivial : Nontrivial OpcHewittStarDoubledCircle :=
  ⟨⟨∞, (HewittStarDoubledCircle.anchorPt : OpcHewittStarDoubledCircle),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `OpcHewittStarDoubledCircle` is T₁. -/
theorem t1Space : T1Space OpcHewittStarDoubledCircle :=
  t1Space_onePoint_iff.mpr HewittStarDoubledCircle.t1Space

/-- `OpcHewittStarDoubledCircle` is compact. -/
theorem compactSpace : CompactSpace OpcHewittStarDoubledCircle := inferInstance

/-- `OpcHewittStarDoubledCircle` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space OpcHewittStarDoubledCircle := fun h ↦
  HewittStarDoubledCircle.not_t2Space (t2Space_onePoint_iff.mp h).1

/-- `OpcHewittStarDoubledCircle` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace OpcHewittStarDoubledCircle := by
  let _ := HewittStarDoubledCircle.stronglyConnectedSpace
  exact stronglyConnectedSpace_onePoint not_compactSpace_condensed

/-- `OpcHewittStarDoubledCircle` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpcHewittStarDoubledCircle
    := by
  refine ⟨fun a b hne ↦ ?_⟩
  have hsymm_inj : Function.Injective unitInterval.symm :=
    Function.Involutive.injective unitInterval.symm_symm
  cases a using OnePoint.rec with
  | coe x =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨p, hp⟩ := HewittStarDoubledCircle.injectivelyPathConnectedSpace.exists_injective_path
          x y
        (fun h ↦ hne (congrArg OnePoint.some h))
      exact ⟨p.map OnePoint.continuous_coe, OnePoint.coe_injective.comp hp⟩
    | infty =>
      obtain ⟨i, b, hi⟩ := exists_anchor_starDoubledCircle x
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ x) hi
      exact ⟨γ, hγ⟩
  | infty =>
    cases b using OnePoint.rec with
    | coe y =>
      obtain ⟨i, b, hi⟩ := exists_anchor_starDoubledCircle y
      obtain ⟨γ, hγ, _⟩ := exists_arc_to_infty_in_cork isOpen_univ (mem_univ y) hi
      exact ⟨γ.symm, hγ.comp hsymm_inj⟩
    | infty => exact (hne rfl).elim

/-- `OpcHewittStarDoubledCircle` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace OpcHewittStarDoubledCircle := by
  let _ := HewittStarDoubledCircle.locallyPathConnectedSpace
  refine locallyPathConnectedSpace_onePoint fun W hWo hinfW ↦ ⟨W, hWo, hinfW, subset_rfl, ?_⟩
  refine ⟨∞, hinfW, fun z hz ↦ ?_⟩
  cases z using OnePoint.rec with
  | infty => exact JoinedIn.refl hinfW
  | coe x =>
    have hpre : IsOpen (((↑) : HewittStarDoubledCircle → OpcHewittStarDoubledCircle) ⁻¹' W) :=
      hWo.preimage OnePoint.continuous_coe
    obtain ⟨i, b, hi⟩ := exists_anchor_starDoubledCircle x
    obtain ⟨γ, -, hmem⟩ := exists_arc_to_infty_in_cork hpre hz hi
    refine ⟨γ.symm, fun t ↦ ?_⟩
    simp only [Path.symm_apply, Function.comp_apply]
    by_cases ht0 : unitInterval.symm t = 0
    · rw [ht0, γ.source]; exact hz
    · by_cases ht1 : unitInterval.symm t = 1
      · rw [ht1, γ.target]; exact hinfW
      · obtain ⟨k, y, hEq, hyW⟩ := hmem (unitInterval.symm t) ht0 ht1
        rw [hEq]; exact hyW

/-- `OpcHewittStarDoubledCircle` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace :
    ¬LocallyInjectivelyPathConnectedSpace OpcHewittStarDoubledCircle := fun _ ↦
  HewittStarDoubledCircle.not_locallyInjectivelyPathConnectedSpace
      locallyInjectivelyPathConnectedSpace_of_onePoint

end OpcHewittStarDoubledCircle

/-! ### 4. `OpcHewittTelophase`: `OnePoint HewittTelophase` -/

/-- The one-point compactification of `HewittTelophase`: compact, T₁, non-Hausdorff, strongly
connected, path connected, locally arc connected, and not arc connected. -/
abbrev OpcHewittTelophase : Type := OnePoint HewittTelophase

namespace OpcHewittTelophase

open TelophaseBase (proj fromUnitInterval)
open HewittTelophase (starAttach starEnum anchorBase anchorPt)

/-- `OpcHewittTelophase` is nonempty. -/
theorem nonempty : Nonempty OpcHewittTelophase := inferInstance

/-- `OpcHewittTelophase` is nontrivial. -/
theorem nontrivial : Nontrivial OpcHewittTelophase :=
  ⟨⟨∞, (anchorPt : OpcHewittTelophase), (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `OpcHewittTelophase` is T₁. -/
theorem t1Space : T1Space OpcHewittTelophase :=
  t1Space_onePoint_iff.mpr HewittTelophase.t1Space

/-- `OpcHewittTelophase` is compact. -/
theorem compactSpace : CompactSpace OpcHewittTelophase := inferInstance

/-- `OpcHewittTelophase` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space OpcHewittTelophase := fun h ↦
  HewittTelophase.not_t2Space (t2Space_onePoint_iff.mp h).1

/-- `OpcHewittTelophase` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace OpcHewittTelophase := by
  let _ := HewittTelophase.stronglyConnectedSpace
  exact stronglyConnectedSpace_onePoint not_compactSpace_condensed

/-- `OpcHewittTelophase` is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace OpcHewittTelophase := by
  have hjoin_inf : Joined (anchorPt : OpcHewittTelophase) ∞ := by
    obtain ⟨γ, -, -⟩ := exists_arc_to_infty_in_cork (attach := starAttach) isOpen_univ
      (mem_univ anchorPt) (i := .inr 0) (b := false) rfl
    exact ⟨γ⟩
  have hjoin (z : OpcHewittTelophase) : Joined z ∞ := by
    cases z using OnePoint.rec with
    | infty => exact Joined.refl ∞
    | coe x =>
      exact ((HewittTelophase.pathPreconnectedSpace.joined x anchorPt).map
        OnePoint.continuous_coe).trans hjoin_inf
  exact ⟨fun a b ↦ (hjoin a).trans (hjoin b).symm⟩

private theorem exists_distinct_cork_anchors {x y : HewittTelophase} (hne : x ≠ y)
    (hxf : x ≠ base starAttach (.origin false)) (hxt : x ≠ base starAttach (.origin true))
    (hyf : y ≠ base starAttach (.origin false)) (hyt : y ≠ base starAttach (.origin true)) :
    ∃ (ix iy : TelophaseBase ⊕ ℝ) (bx by_ : Bool),
      ix ≠ iy ∧ anchor starAttach ix bx = x ∧ anchor starAttach iy by_ = y := by
  by_cases hxa : x = anchorPt
  · subst hxa
    have hya : y ≠ anchorPt := hne.symm
    let iy := starEnum.symm ⟨y.toRaw, fun h ↦ hyf (Condensed.ext h),
      fun h ↦ hyt (Condensed.ext h), fun h ↦ hya (Condensed.ext h)⟩
    have hiy_anch : anchor starAttach iy true = y := Condensed.ext (by
      change (starEnum iy).val = y.toRaw; simp [iy])
    obtain ⟨ix, hix⟩ : ∃ ix : TelophaseBase ⊕ ℝ, ix ≠ iy := by
      by_cases h0 : (Sum.inr (0 : ℝ) : TelophaseBase ⊕ ℝ) = iy
      · exact ⟨.inr 1, fun h ↦ zero_ne_one (Sum.inr.inj (h.trans h0.symm)).symm⟩
      · exact ⟨.inr 0, h0⟩
    exact ⟨ix, iy, false, true, hix, rfl, hiy_anch⟩
  · let ix := starEnum.symm ⟨x.toRaw, fun h ↦ hxf (Condensed.ext h),
      fun h ↦ hxt (Condensed.ext h), fun h ↦ hxa (Condensed.ext h)⟩
    have hix_anch : anchor starAttach ix true = x := Condensed.ext (by
      change (starEnum ix).val = x.toRaw; simp [ix])
    by_cases hya : y = anchorPt
    · subst hya
      obtain ⟨iy, hiy⟩ : ∃ iy : TelophaseBase ⊕ ℝ, iy ≠ ix := by
        by_cases h0 : (Sum.inr (0 : ℝ) : TelophaseBase ⊕ ℝ) = ix
        · exact ⟨.inr 1, fun h ↦ zero_ne_one (Sum.inr.inj (h.trans h0.symm)).symm⟩
        · exact ⟨.inr 0, h0⟩
      exact ⟨ix, iy, true, false, hiy.symm, hix_anch, rfl⟩
    · let iy := starEnum.symm ⟨y.toRaw, fun h ↦ hyf (Condensed.ext h),
        fun h ↦ hyt (Condensed.ext h), fun h ↦ hya (Condensed.ext h)⟩
      have hiy_anch : anchor starAttach iy true = y := Condensed.ext (by
        change (starEnum iy).val = y.toRaw; simp [iy])
      have hixy : ix ≠ iy := fun h ↦
        hne (hix_anch.symm.trans ((congrArg (fun i ↦ anchor starAttach i true) h).trans hiy_anch))
      exact ⟨ix, iy, true, true, hixy, hix_anch, hiy_anch⟩

/-- `OpcHewittTelophase` is locally arc connected: removing the two origins from any open
neighbourhood of `∞` leaves an open arc-connected neighbourhood of `∞`. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    OpcHewittTelophase := by
  let _ := HewittTelophase.locallyInjectivelyPathConnectedSpace
  refine locallyInjectivelyPathConnectedSpace_onePoint fun W hWo hinfW ↦ ?_
  let of : HewittTelophase := base starAttach (.origin false)
  let ot : HewittTelophase := base starAttach (.origin true)
  let V : Set OpcHewittTelophase := W \ {(of : OpcHewittTelophase), (ot : OpcHewittTelophase)}
  have hVo : IsOpen V := by
    let _ : T1Space OpcHewittTelophase := t1Space
    exact hWo.sdiff ((Set.finite_singleton _ |>.insert _).isClosed)
  have hinfV : (∞ : OpcHewittTelophase) ∈ V := by
    refine ⟨hinfW, ?_⟩
    rintro (h | h)
    · exact OnePoint.coe_ne_infty _ h.symm
    · exact OnePoint.coe_ne_infty _ h.symm
  have hVsub : V ⊆ W := sdiff_subset
  have hVpre : IsOpen (((↑) : HewittTelophase → OpcHewittTelophase) ⁻¹' V) :=
    hVo.preimage OnePoint.continuous_coe
  have hVarc : InjectivelyPathConnectedSpace V := by
    refine ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ hne ↦ ?_⟩
    have hne' : a ≠ b := fun h ↦ hne (Subtype.ext h)
    have hsymm_inj : Function.Injective unitInterval.symm :=
      Function.Involutive.injective unitInterval.symm_symm
    cases a using OnePoint.rec with
    | infty =>
      cases b using OnePoint.rec with
      | infty => exact (hne' rfl).elim
      | coe y =>
        have hyf : y ≠ of := fun h ↦ hb.2 (Or.inl (congrArg OnePoint.some h))
        have hyt : y ≠ ot := fun h ↦ hb.2 (Or.inr (congrArg OnePoint.some h))
        obtain ⟨iy, by_, hiy⟩ : ∃ iy by_, anchor starAttach iy by_ = y := by
          by_cases hya : y = anchorPt
          · subst hya; exact ⟨.inr 0, false, rfl⟩
          · let iy := starEnum.symm ⟨y.toRaw, fun h ↦ hyf (Condensed.ext h),
              fun h ↦ hyt (Condensed.ext h), fun h ↦ hya (Condensed.ext h)⟩
            exact ⟨iy, true, Condensed.ext (by change (starEnum iy).val = y.toRaw; simp [iy])⟩
        obtain ⟨γ, hγ_inj, hγ_mem⟩ := exists_arc_to_infty_in_cork hVpre hb hiy
        have hmemV : ∀ t, γ t ∈ V := fun t ↦ by
          by_cases ht0 : t = 0
          · rw [ht0, γ.source]; exact hb
          · by_cases ht1 : t = 1
            · rw [ht1, γ.target]; exact hinfV
            · obtain ⟨k, z, hEq, hzV⟩ := hγ_mem t ht0 ht1
              rw [hEq]; exact hzV
        let q : Path (⟨(y : OpcHewittTelophase), hb⟩ : V) (⟨∞, ha⟩ : V) :=
          { toFun := fun t ↦ ⟨γ t, hmemV t⟩
            continuous_toFun := γ.continuous.subtype_mk hmemV
            source' := Subtype.ext γ.source
            target' := Subtype.ext γ.target }
        exact ⟨q.symm, fun s t hst ↦ hsymm_inj (hγ_inj (congrArg Subtype.val hst))⟩
    | coe x =>
      have hxf : x ≠ of := fun h ↦ ha.2 (Or.inl (congrArg OnePoint.some h))
      have hxt : x ≠ ot := fun h ↦ ha.2 (Or.inr (congrArg OnePoint.some h))
      cases b using OnePoint.rec with
      | infty =>
        obtain ⟨ix, bx, hix⟩ : ∃ ix bx, anchor starAttach ix bx = x := by
          by_cases hxa : x = anchorPt
          · subst hxa; exact ⟨.inr 0, false, rfl⟩
          · let ix := starEnum.symm ⟨x.toRaw, fun h ↦ hxf (Condensed.ext h),
              fun h ↦ hxt (Condensed.ext h), fun h ↦ hxa (Condensed.ext h)⟩
            exact ⟨ix, true, Condensed.ext (by change (starEnum ix).val = x.toRaw; simp [ix])⟩
        obtain ⟨γ, hγ_inj, hγ_mem⟩ := exists_arc_to_infty_in_cork hVpre ha hix
        have hmemV : ∀ t, γ t ∈ V := fun t ↦ by
          by_cases ht0 : t = 0
          · rw [ht0, γ.source]; exact ha
          · by_cases ht1 : t = 1
            · rw [ht1, γ.target]; exact hinfV
            · obtain ⟨k, z, hEq, hzV⟩ := hγ_mem t ht0 ht1
              rw [hEq]; exact hzV
        exact ⟨{
          toFun := fun t ↦ ⟨γ t, hmemV t⟩
          continuous_toFun := γ.continuous.subtype_mk hmemV
          source' := Subtype.ext γ.source
          target' := Subtype.ext γ.target
        }, fun s t hst ↦ hγ_inj (congrArg Subtype.val hst)⟩
      | coe y =>
        have hxy : x ≠ y := fun h ↦ hne' (congrArg OnePoint.some h)
        have hyf : y ≠ of := fun h ↦ hb.2 (Or.inl (congrArg OnePoint.some h))
        have hyt : y ≠ ot := fun h ↦ hb.2 (Or.inr (congrArg OnePoint.some h))
        obtain ⟨ix, iy, bx, by_, hixy, hix, hiy⟩ :=
          exists_distinct_cork_anchors hxy hxf hxt hyf hyt
        obtain ⟨γ₁, h1_inj, h1_mem⟩ :=
          exists_arc_to_infty_in_cork (hVpre.sdiff isClosed_singleton) ⟨ha, hxy⟩ hix
        obtain ⟨γ₂, h2_inj, h2_mem⟩ :=
          exists_arc_to_infty_in_cork (hVpre.sdiff isClosed_singleton) ⟨hb, hxy.symm⟩ hiy
        refine exists_arc_in_nhds_infty_of_disjoint γ₁ γ₂ h1_inj h2_inj ?_ ?_ ?_
        · intro t
          by_cases ht0 : t = 0
          · rw [ht0, γ₁.source]; exact ha
          · by_cases ht1 : t = 1
            · rw [ht1, γ₁.target]; exact hinfV
            · obtain ⟨k, z, hEq, hz⟩ := h1_mem t ht0 ht1
              rw [hEq]; exact hz.1
        · intro t
          by_cases ht0 : t = 0
          · rw [ht0, γ₂.source]; exact hb
          · by_cases ht1 : t = 1
            · rw [ht1, γ₂.target]; exact hinfV
            · obtain ⟨k, z, hEq, hz⟩ := h2_mem t ht0 ht1
              rw [hEq]; exact hz.1
        · intro s t hs1 ht1 hEq
          by_cases hs0 : s = 0
          · rw [hs0, γ₁.source] at hEq
            by_cases ht0 : t = 0
            · rw [ht0, γ₂.source] at hEq; exact hne' hEq
            · obtain ⟨k, z, h2Eq, hz⟩ := h2_mem t ht0 ht1
              rw [h2Eq] at hEq
              exact hz.2 (OnePoint.coe_injective hEq.symm)
          · obtain ⟨k₁, z₁, h1Eq, hz₁⟩ := h1_mem s hs0 hs1
            rw [h1Eq] at hEq
            by_cases ht0 : t = 0
            · rw [ht0, γ₂.source] at hEq
              exact hz₁.2 (OnePoint.coe_injective hEq)
            · obtain ⟨k₂, z₂, h2Eq, _⟩ := h2_mem t ht0 ht1
              rw [h2Eq] at hEq
              have hraw := congrArg Condensed.toRaw (OnePoint.coe_injective hEq)
              exact hixy (RawPoint.cork.inj hraw).1
  exact ⟨V, hVo, hinfV, hVsub, hVarc⟩

/-! #### Cut-point obstruction proving `¬InjectivelyPathConnectedSpace OpcHewittTelophase` -/

private def starEndTail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_starEndTail (b : Bool) : IsOpen (starEndTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_starEndTail : Disjoint (starEndTail false) (starEndTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_starEndTail_iff (b c : Bool) : tip c ∈ starEndTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ starEndTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ starEndTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_starEndTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

private def starTailGrow (V : Set TelophaseBase) : Set HewittTelophase :=
  grow starAttach V (fun _ ↦ ∅) (fun _ c ↦ starEndTail c)

private theorem isOpen_starTailGrow {V : Set TelophaseBase} (hV : IsOpen V) :
    IsOpen (starTailGrow V) :=
  isOpen_grow (fun _ _ ↦ id) (fun _ b c ↦ tip_mem_starEndTail_iff b c)
    hV (fun _ ↦ isOpen_empty) (fun _ c ↦ isOpen_starEndTail c)

private theorem mem_starTailGrow_iff {V : Set TelophaseBase} {x : HewittTelophase} :
    x ∈ starTailGrow V ↔ ∃ b ∈ V, x ∈ starTailGrow {b} := by
  constructor
  · intro hx
    change Reached starAttach V (fun _ ↦ ∅) (fun _ c ↦ starEndTail c) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ hy => exact hy.elim
    | child i k y c _ hy ih =>
      obtain ⟨b, hbV, hbr⟩ := ih
      exact ⟨b, hbV, Reached.child i k y c hbr hy⟩
  · rintro ⟨b, hbV, hbr⟩
    exact grow_mono (singleton_subset_iff.mpr hbV) (fun _ ↦ subset_rfl) (fun _ _ ↦ subset_rfl) hbr

private theorem eq_of_mem_starTailGrow_singleton {b₁ b₂ : TelophaseBase} {x : HewittTelophase}
    (h₁ : x ∈ starTailGrow {b₁}) (h₂ : x ∈ starTailGrow {b₂}) : b₁ = b₂ := by
  change Reached starAttach {b₁} (fun _ ↦ ∅) (fun _ c ↦ starEndTail c) x at h₁
  induction h₁ with
  | baseSeed a ha =>
    have ha' : a = b₁ := mem_singleton_iff.mp ha
    subst ha'
    have hmem : a ∈ base starAttach ⁻¹' starTailGrow {b₂} := h₂
    unfold starTailGrow at hmem
    rw [preimage_base_grow] at hmem
    exact hmem
  | corkSeed _ _ _ hy => exact hy.elim
  | child i k y c _ hy ih =>
    have hpre : DoubleJones.Space.point k y ∈ copy starAttach i ⁻¹' starTailGrow {b₂} := h₂
    unfold starTailGrow at hpre
    rw [preimage_copy_grow (fun _ _ ↦ id) (fun _ b c ↦ tip_mem_starEndTail_iff b c)] at hpre
    rcases hpre with hyE | hmem
    · exact hyE.elim
    · simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨d, hd, hyd⟩ := hmem
      have hcd : c = d := by
        cases c <;> cases d
        · rfl
        · exact (disjoint_left.mp disjoint_starEndTail hy hyd).elim
        · exact (disjoint_left.mp disjoint_starEndTail hyd hy).elim
        · rfl
      subst hcd
      exact ih hd

private theorem starTailGrow_origin_eq_singleton (b : Bool) :
    starTailGrow {TelophaseBase.origin b} = {base starAttach (.origin b)} := by
  ext x
  constructor
  · intro hx
    change Reached starAttach {TelophaseBase.origin b} (fun _ ↦ ∅)
      (fun _ c ↦ starEndTail c) x at hx
    induction hx with
    | baseSeed a ha => rw [mem_singleton_iff.mp ha]; rfl
    | corkSeed _ _ _ hy => exact hy.elim
    | child i k y c _ _ ih =>
      exfalso
      cases c with
      | false =>
        have hEq : base starAttach anchorBase = base starAttach (.origin b) := ih
        have := base_injective hEq
        cases this
      | true =>
        have hEq : (⟨(starEnum i).val⟩ : HewittTelophase) = base starAttach (.origin b) := ih
        have hraw : (starEnum i).val = .base (.origin b) := congrArg Condensed.toRaw hEq
        cases b
        · exact (starEnum i).property.1 hraw
        · exact (starEnum i).property.2.1 hraw
  · rintro rfl
    exact Reached.baseSeed (TelophaseBase.origin b) rfl

private theorem isOpen_starTailGrow_singleton_sdiff {b₀ : TelophaseBase}
    (hb₀ : b₀ ≠ anchorBase) :
    IsOpen (starTailGrow {b₀} \ {base starAttach b₀}) := by
  classical
  rw [isOpen_iff]
  refine ⟨?_, fun i ↦ ?_⟩
  · have : base starAttach ⁻¹' (starTailGrow {b₀} \ {base starAttach b₀}) = ∅ := by
      rw [preimage_sdiff]
      unfold starTailGrow
      rw [preimage_base_grow]
      ext a; simp [base_injective.eq_iff]
    rw [this]; exact isOpen_empty
  · have hpre_grow : copy starAttach i ⁻¹' starTailGrow {b₀} =
        if anchor starAttach i true ∈ starTailGrow {b₀} then starEndTail true else ∅ := by
      unfold starTailGrow
      rw [preimage_copy_grow (fun _ _ ↦ id) (fun _ b c ↦ tip_mem_starEndTail_iff b c)]
      have hfalse : anchor starAttach i false ∉ grow starAttach {b₀} (fun _ ↦ ∅)
          (fun _ c ↦ starEndTail c) := by
        intro h
        have hEq : anchorBase ∈ base starAttach ⁻¹' grow starAttach {b₀} (fun _ ↦ ∅)
            (fun _ c ↦ starEndTail c) := h
        rw [preimage_base_grow] at hEq
        exact hb₀ (mem_singleton_iff.mp hEq).symm
      ext t
      simp only [mem_union, mem_empty_iff_false, false_or, mem_iUnion, exists_prop]
      split_ifs with htrue
      · constructor
        · rintro ⟨c, hc, htc⟩
          cases c
          · exact (hfalse hc).elim
          · exact htc
        · intro ht; exact ⟨true, htrue, ht⟩
      · constructor
        · rintro ⟨c, hc, _⟩
          cases c
          · exact (hfalse hc).elim
          · exact (htrue hc).elim
        · exact False.elim
    have hpre_pt : copy starAttach i ⁻¹' {base starAttach b₀} =
        if anchor starAttach i true = base starAttach b₀ then {DoubleJones.Space.pos} else ∅ := by
      ext t
      cases t with
      | neg =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, fun h ↦ by cases h⟩
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, False.elim⟩
      | pos =>
        change anchor starAttach i true = base starAttach b₀ ↔ _
        split_ifs with hEq <;> simp [hEq]
      | point k y =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · intro h; cases h
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · exact False.elim
    rw [preimage_sdiff, hpre_grow, hpre_pt]
    split_ifs
    · exact (isOpen_starEndTail true).sdiff isClosed_singleton
    · exact (isOpen_starEndTail true).sdiff isClosed_empty
    · exact isOpen_empty.sdiff isClosed_singleton
    · exact isOpen_empty.sdiff isClosed_empty

private theorem exists_hit_pos_of_origin_to_gt (b : Bool)
    {γ : unitInterval → OpcHewittTelophase} (hγ_cont : Continuous γ)
    {a c : unitInterval} (hac : a ≤ c)
    (hγ_in : ∀ t ∈ Icc a c,
      γ t ∈ ((↑) : HewittTelophase → OpcHewittTelophase) ''
        starTailGrow {y : TelophaseBase | (proj y : ℝ) < 1 / 2 ∧ y ≠ .origin (!b)})
    {s : Ioc (0 : ℝ) 1} (hs_lt : s.val < 1 / 2)
    {p₁ p₂ : TelophaseBase}
    (hp₁_reach : γ a ∈ ((↑) : HewittTelophase → OpcHewittTelophase) '' starTailGrow {p₁})
    (hp₂_reach : γ c ∈ ((↑) : HewittTelophase → OpcHewittTelophase) '' starTailGrow {p₂})
    (hcross : ((proj p₁ : ℝ) < s.val ∧ s.val < (proj p₂ : ℝ)) ∨
      (s.val < (proj p₁ : ℝ) ∧ (proj p₂ : ℝ) < s.val)) :
    ∃ t ∈ Ioo a c, γ t = (base starAttach (.pos s) : OpcHewittTelophase) := by
  let U_b : Set TelophaseBase := {y | (proj y : ℝ) < 1 / 2 ∧ y ≠ .origin (!b)}
  let L : Set TelophaseBase := {y | (proj y : ℝ) < s.val ∧ y ≠ .origin (!b)}
  let R : Set TelophaseBase := {y | s.val < (proj y : ℝ) ∧ (proj y : ℝ) < 1 / 2}
  have hL_open : IsOpen L :=
    (isOpen_lt (continuous_subtypeVal.comp TelophaseBase.continuous_proj) continuous_const).inter
      isOpen_compl_singleton
  have hR_open : IsOpen R :=
    (isOpen_lt continuous_const (continuous_subtypeVal.comp TelophaseBase.continuous_proj)).inter
      (isOpen_lt (continuous_subtypeVal.comp TelophaseBase.continuous_proj) continuous_const)
  have hs_ne_anchor : TelophaseBase.pos s ≠ anchorBase := fun hEq ↦ by
    have : s.val = 1 := congrArg Subtype.val (TelophaseBase.pos.inj hEq)
    linarith
  let coeMap : HewittTelophase → OpcHewittTelophase := (↑)
  let O_L : Set OpcHewittTelophase := coeMap '' starTailGrow L
  let O_R : Set OpcHewittTelophase := coeMap '' starTailGrow R
  let O_C : Set OpcHewittTelophase :=
    coeMap '' (starTailGrow {.pos s} \ {base starAttach (.pos s)})
  have hOL_open : IsOpen O_L :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_starTailGrow hL_open)
  have hOR_open : IsOpen O_R :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_starTailGrow hR_open)
  have hOC_open : IsOpen O_C :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_starTailGrow_singleton_sdiff hs_ne_anchor)
  by_contra hno
  push Not at hno
  obtain ⟨xa, hxa_r, hxa_eq⟩ := hp₁_reach
  obtain ⟨xc, hxc_r, hxc_eq⟩ := hp₂_reach
  have hp₁U : p₁ ∈ U_b := by
    obtain ⟨x, hx, hxe⟩ := hγ_in a (left_mem_Icc.mpr hac)
    have hxx : xa = x := OnePoint.coe_injective (hxa_eq.trans hxe.symm)
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp (hxx ▸ hx)
    exact (eq_of_mem_starTailGrow_singleton hxa_r hqr) ▸ hqU
  have hp₂U : p₂ ∈ U_b := by
    obtain ⟨x, hx, hxe⟩ := hγ_in c (right_mem_Icc.mpr hac)
    have hxx : xc = x := OnePoint.coe_injective (hxc_eq.trans hxe.symm)
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp (hxx ▸ hx)
    exact (eq_of_mem_starTailGrow_singleton hxc_r hqr) ▸ hqU
  have hne_all : ∀ t ∈ Icc a c, γ t ≠ (base starAttach (.pos s) : OpcHewittTelophase) := by
    intro t ht hEq
    have hta : t ≠ a := by
      intro h; subst h
      have hx_eq : xa = base starAttach (.pos s) := OnePoint.coe_injective (hxa_eq.trans hEq)
      have heq := eq_of_mem_starTailGrow_singleton hxa_r (hx_eq ▸ Reached.baseSeed _ rfl)
      have : (proj p₁ : ℝ) = s.val := by simp [heq, proj]
      rcases hcross with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith
    have htc : t ≠ c := by
      intro h; subst h
      have hx_eq : xc = base starAttach (.pos s) := OnePoint.coe_injective (hxc_eq.trans hEq)
      have heq := eq_of_mem_starTailGrow_singleton hxc_r (hx_eq ▸ Reached.baseSeed _ rfl)
      have : (proj p₂ : ℝ) = s.val := by simp [heq, proj]
      rcases hcross with ⟨_, h2⟩ | ⟨_, h2⟩ <;> linarith
    exact hno t ⟨lt_of_le_of_ne ht.1 hta.symm, lt_of_le_of_ne ht.2 htc⟩ hEq
  have hpart : ∀ t ∈ Icc a c, γ t ∈ O_L ∨ γ t ∈ O_R ∪ O_C := by
    intro t ht
    obtain ⟨x, hx, hxe⟩ := hγ_in t ht
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp hx
    rcases lt_trichotomy (proj q : ℝ) s.val with hlt | heq | hgt
    · exact Or.inl ⟨x, mem_starTailGrow_iff.mpr ⟨q, ⟨hlt, hqU.2⟩, hqr⟩, hxe⟩
    · right; right
      have hq_eq : q = .pos s := by
        cases q with
        | origin _ => exact (s.property.1.ne heq).elim
        | pos u => exact congrArg TelophaseBase.pos (Subtype.ext heq)
      exact ⟨x, ⟨hq_eq ▸ hqr, fun h ↦ hne_all t ht (hxe.symm.trans (congrArg coeMap h))⟩, hxe⟩
    · exact Or.inr (Or.inl ⟨x, mem_starTailGrow_iff.mpr ⟨q, ⟨hgt, hqU.1⟩, hqr⟩, hxe⟩)
  have hdisj : Disjoint (γ ⁻¹' O_L) (γ ⁻¹' (O_R ∪ O_C)) := by
    rw [Set.disjoint_left]
    intro t ⟨x₁, hx₁, hx₁e⟩ htRC
    obtain ⟨q₁, hq₁, hr₁⟩ := mem_starTailGrow_iff.mp hx₁
    rcases htRC with ⟨x₂, hx₂, hx₂e⟩ | ⟨x₂, hx₂, hx₂e⟩
    · have hxx : x₁ = x₂ := OnePoint.coe_injective (hx₁e.trans hx₂e.symm)
      obtain ⟨q₂, hq₂, hr₂⟩ := mem_starTailGrow_iff.mp (hxx ▸ hx₂)
      have heq := eq_of_mem_starTailGrow_singleton hr₁ hr₂
      subst heq; linarith [hq₁.1, hq₂.1]
    · have hxx : x₁ = x₂ := OnePoint.coe_injective (hx₁e.trans hx₂e.symm)
      have heq := eq_of_mem_starTailGrow_singleton hr₁ (hxx ▸ hx₂.1)
      subst heq; exact lt_irrefl s.val hq₁.1
  have hne1 : (Icc a c ∩ γ ⁻¹' O_L).Nonempty := by
    rcases hcross with ⟨h1, _⟩ | ⟨_, h2⟩
    · exact ⟨a, left_mem_Icc.mpr hac, xa,
        mem_starTailGrow_iff.mpr ⟨p₁, ⟨h1, hp₁U.2⟩, hxa_r⟩, hxa_eq⟩
    · exact ⟨c, right_mem_Icc.mpr hac, xc,
        mem_starTailGrow_iff.mpr ⟨p₂, ⟨h2, hp₂U.2⟩, hxc_r⟩, hxc_eq⟩
  have hne2 : (Icc a c ∩ γ ⁻¹' (O_R ∪ O_C)).Nonempty := by
    rcases hcross with ⟨_, h2⟩ | ⟨h1, _⟩
    · exact ⟨c, right_mem_Icc.mpr hac, Or.inl ⟨xc,
        mem_starTailGrow_iff.mpr ⟨p₂, ⟨h2, hp₂U.1⟩, hxc_r⟩, hxc_eq⟩⟩
    · exact ⟨a, left_mem_Icc.mpr hac, Or.inl ⟨xa,
        mem_starTailGrow_iff.mpr ⟨p₁, ⟨h1, hp₁U.1⟩, hxa_r⟩, hxa_eq⟩⟩
  obtain ⟨t, -, ht1, ht2⟩ := isPreconnected_Icc (a := a) (b := c)
    (γ ⁻¹' O_L) (γ ⁻¹' (O_R ∪ O_C))
    (hOL_open.preimage hγ_cont) ((hOR_open.union hOC_open).preimage hγ_cont)
    (fun t ht ↦ hpart t ht) hne1 hne2
  exact hdisj.le_bot ⟨ht1, ht2⟩

/-- `OpcHewittTelophase` is not arc connected: no injective path joins the two origins. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace OpcHewittTelophase := by
  intro hArc
  have hne : (base starAttach (.origin false) : OpcHewittTelophase) ≠
      (base starAttach (.origin true) : OpcHewittTelophase) := fun h ↦ by
    have := base_injective (OnePoint.coe_injective h)
    cases this
  obtain ⟨γ, hγ_inj⟩ := hArc.exists_injective_path _ _ hne
  let U_f : Set TelophaseBase := {y | (proj y : ℝ) < 1 / 2 ∧ y ≠ .origin true}
  let U_t : Set TelophaseBase := {y | (proj y : ℝ) < 1 / 2 ∧ y ≠ .origin false}
  have hUf_open : IsOpen U_f :=
    (isOpen_lt (continuous_subtypeVal.comp TelophaseBase.continuous_proj) continuous_const).inter
      isOpen_compl_singleton
  have hUt_open : IsOpen U_t :=
    (isOpen_lt (continuous_subtypeVal.comp TelophaseBase.continuous_proj) continuous_const).inter
      isOpen_compl_singleton
  let coeMap : HewittTelophase → OpcHewittTelophase := (↑)
  let W_f : Set OpcHewittTelophase := coeMap '' starTailGrow U_f
  let W_t : Set OpcHewittTelophase := coeMap '' starTailGrow U_t
  have hWf_open : IsOpen W_f :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_starTailGrow hUf_open)
  have hWt_open : IsOpen W_t :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_starTailGrow hUt_open)
  have h0Wf : (0 : unitInterval) ∈ γ ⁻¹' W_f := by
    rw [mem_preimage, γ.source]
    exact ⟨_, Reached.baseSeed (.origin false) ⟨by norm_num [proj], fun h ↦ by cases h⟩, rfl⟩
  have h1Wt : (1 : unitInterval) ∈ γ ⁻¹' W_t := by
    rw [mem_preimage, γ.target]
    exact ⟨_, Reached.baseSeed (.origin true) ⟨by norm_num [proj], fun h ↦ by cases h⟩, rfl⟩
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.mp (hWf_open.preimage γ.continuous) 0 h0Wf
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp (hWt_open.preimage γ.continuous) 1 h1Wt
  let d₁ : ℝ := min (ε₁ / 2) (1 / 4)
  let d₂ : ℝ := min (ε₂ / 2) (1 / 4)
  have hd₁_pos : 0 < d₁ := lt_min (half_pos hε₁) (by norm_num)
  have hd₂_pos : 0 < d₂ := lt_min (half_pos hε₂) (by norm_num)
  have hd₁_le : d₁ ≤ 1 / 4 := min_le_right _ _
  have hd₂_le : d₂ ≤ 1 / 4 := min_le_right _ _
  let t₁ : unitInterval := ⟨d₁, hd₁_pos.le, by linarith⟩
  let t₂ : unitInterval := ⟨1 - d₂, by linarith, by linarith⟩
  have hIcc₁ : ∀ t ∈ Icc (0 : unitInterval) t₁, γ t ∈ W_f := fun t ht ↦ by
    apply hball₁
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    have h0 : ((0 : unitInterval) : ℝ) = 0 := rfl
    rw [h0, sub_zero, abs_of_nonneg t.property.1]
    exact lt_of_le_of_lt ht.2 ((min_le_left _ _).trans_lt (half_lt_self hε₁))
  have hIcc₂ : ∀ t ∈ Icc t₂ (1 : unitInterval), γ t ∈ W_t := fun t ht ↦ by
    apply hball₂
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
    rw [h1, abs_of_nonpos (sub_nonpos.mpr t.property.2)]
    have hle : -((t : ℝ) - 1) ≤ d₂ := by linarith [show 1 - d₂ ≤ (t : ℝ) from ht.1]
    exact lt_of_le_of_lt hle ((min_le_left _ _).trans_lt (half_lt_self hε₂))
  obtain ⟨x₁, hx₁, hx₁e⟩ := hIcc₁ t₁ (right_mem_Icc.mpr t₁.property.1)
  obtain ⟨x₂, hx₂, hx₂e⟩ := hIcc₂ t₂ (left_mem_Icc.mpr t₂.property.2)
  obtain ⟨p₁, hp₁U, hp₁r⟩ := mem_starTailGrow_iff.mp hx₁
  obtain ⟨p₂, hp₂U, hp₂r⟩ := mem_starTailGrow_iff.mp hx₂
  have hp₁_pos : 0 < (proj p₁ : ℝ) := by
    cases p₁ with
    | origin c =>
      cases c
      · rw [starTailGrow_origin_eq_singleton false] at hp₁r
        have ht₁0 : t₁ = 0 := hγ_inj (hx₁e.symm.trans ((congrArg coeMap hp₁r).trans γ.source.symm))
        exact (hd₁_pos.ne' (congrArg Subtype.val ht₁0)).elim
      · exact (hp₁U.2 rfl).elim
    | pos u => exact u.property.1
  have hp₂_pos : 0 < (proj p₂ : ℝ) := by
    cases p₂ with
    | origin c =>
      cases c
      · exact (hp₂U.2 rfl).elim
      · rw [starTailGrow_origin_eq_singleton true] at hp₂r
        have ht₂1 : t₂ = 1 := hγ_inj (hx₂e.symm.trans ((congrArg coeMap hp₂r).trans γ.target.symm))
        have hval : 1 - d₂ = 1 := congrArg Subtype.val ht₂1
        linarith
    | pos u => exact u.property.1
  let sval : ℝ := min (proj p₁ : ℝ) (proj p₂ : ℝ) / 2
  have hs_pos : 0 < sval := half_pos (lt_min hp₁_pos hp₂_pos)
  have hs_lt₁ : sval < (proj p₁ : ℝ) :=
    lt_of_lt_of_le (half_lt_self (lt_min hp₁_pos hp₂_pos)) (min_le_left _ _)
  have hs_lt₂ : sval < (proj p₂ : ℝ) :=
    lt_of_lt_of_le (half_lt_self (lt_min hp₁_pos hp₂_pos)) (min_le_right _ _)
  have hs_half : sval < 1 / 2 := hs_lt₁.trans hp₁U.1
  let s : Ioc (0 : ℝ) 1 := ⟨sval, hs_pos, by linarith⟩
  have h0r : γ 0 ∈ coeMap '' starTailGrow {.origin false} := by
    rw [γ.source]; exact ⟨_, Reached.baseSeed _ rfl, rfl⟩
  have h1r : γ 1 ∈ coeMap '' starTailGrow {.origin true} := by
    rw [γ.target]; exact ⟨_, Reached.baseSeed _ rfl, rfl⟩
  obtain ⟨a₁, ha₁, hγ₁⟩ := exists_hit_pos_of_origin_to_gt false γ.continuous t₁.property.1
    hIcc₁ (s := s) hs_half (p₁ := .origin false) (p₂ := p₁) h0r ⟨x₁, hp₁r, hx₁e⟩
    (Or.inl ⟨by simpa [proj] using hs_pos, hs_lt₁⟩)
  obtain ⟨a₂, ha₂, hγ₂⟩ := exists_hit_pos_of_origin_to_gt true γ.continuous t₂.property.2
    hIcc₂ (s := s) hs_half (p₁ := p₂) (p₂ := .origin true) ⟨x₂, hp₂r, hx₂e⟩ h1r
    (Or.inr ⟨hs_lt₂, by simpa [proj] using hs_pos⟩)
  have ha_lt : a₁ < a₂ := by
    have ht12 : t₁ < t₂ := Subtype.mk_lt_mk.mpr (by linarith)
    exact (ha₁.2.trans ht12).trans ha₂.1
  exact ha_lt.ne (hγ_inj (hγ₁.trans hγ₂.symm))

end OpcHewittTelophase

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SplitOriginHewittCorkscrew
section _Consolidated_007

/-!
# Split-origin Hewitt condensed Bernstein–Niemytzki corkscrew

We construct a Hausdorff, non-Urysohn, strongly connected, locally path connected (hence arc
connected and locally arc connected), countably metacompact space
`TopologyByExample.SplitOriginHewittCorkscrew.Space`.

Starting from `HewittCondensedBernsteinNiemytzki.Space`, delete the single interior point
`basePt = (0, 0, (0, 2))` in level `0` of copy `0`, and adjoin two new points `posOrigin` and
`negOrigin`. A subset `U` is open if its trace on the punctured space is open, `posOrigin ∈ U`
implies the open first-quadrant box `(0, ε) × (2, 2 + ε)` (in level `0` of copy `0`) lies in `U`
for some `0 < ε ≤ 1 / 2`, and `negOrigin ∈ U` implies the open fourth-quadrant box
`(0, ε) × (2 - ε, 2)` lies in `U` for some `0 < ε ≤ 1 / 2`.

* Disjoint open neighbourhoods of `posOrigin` and `negOrigin` are grown in the base condensed
  corkscrew from the two disjoint open quadrant boxes using `grow`, giving `T2Space`.
* Any open neighbourhoods of `posOrigin` and `negOrigin` contain quadrant boxes sharing the open
  horizontal segment `(0, min ε η) × {2}` in their closures, so `Space` is not Urysohn.
* The punctured space embeds as an open dense strongly connected subspace, so `Space` is strongly
  connected; since its complement `{posOrigin, negOrigin}` is finite, `Space` is countably
  metacompact by `countablyMetacompactSpace_of_open_of_countablyCompact_compl`.
* Radial segments inside the quadrant boxes join `posOrigin` and `negOrigin` to nearby points,
  making path components of open sets open and yielding `LocallyPathConnectedSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitOriginHewittCorkscrew

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)
open HewittCondensedBernsteinNiemytzki

/-- The base Hewitt condensed Bernstein–Niemytzki corkscrew with `basePt` removed. -/
abbrev Punctured := {x : HewittCondensedBernsteinNiemytzki.Space // x ≠ ⟨basePt⟩}

/-- The closed chart embedding of the Niemytzki plane as level `0` of copy `0`. -/
def chartBase (p : Niemytzki) : HewittCondensedBernsteinNiemytzki.Space :=
  copy pairs 0 (gluing.chart 0 p)

private theorem continuous_chartBase : Continuous chartBase :=
  (closedEmbedding_chart 0 0).continuous

private theorem chartBase_basePt :
    chartBase (Niemytzki.ofPlane (0, 2)) =
      (⟨basePt⟩ : HewittCondensedBernsteinNiemytzki.Space) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 (Niemytzki.ofPlane (0, 2)), Niemytzki.ofPlane (0, 2)⟩ : Point) = basePt
  rw [slot_of_pos_snd 0 (by rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)]
  rfl

private theorem chartBase_ne_basePt {p : Niemytzki} (hp : p.toPlane.1 ≠ 0) :
    chartBase p ≠ ⟨basePt⟩ := by
  intro h
  have hcoord : p = Niemytzki.ofPlane (0, 2) :=
    congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.coord) h
  rw [hcoord, Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at hp
  exact hp rfl

/-- The open first-quadrant box `(0, ε) × (2, 2 + ε)` in the Niemytzki plane. -/
def quadPosNiem (ε : ℝ) : Set Niemytzki :=
  {p | 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 < p.toPlane.2 ∧ p.toPlane.2 < 2 + ε}

/-- The open fourth-quadrant box `(0, ε) × (2 - ε, 2)` in the Niemytzki plane. -/
def quadNegNiem (ε : ℝ) : Set Niemytzki :=
  {p | 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 - ε < p.toPlane.2 ∧ p.toPlane.2 < 2}

/-- The first-quadrant box transferred to `Punctured`. -/
def quadPos (ε : ℝ) : Set Punctured :=
  {z | z.val ∈ chartBase '' quadPosNiem ε}

/-- The fourth-quadrant box transferred to `Punctured`. -/
def quadNeg (ε : ℝ) : Set Punctured :=
  {z | z.val ∈ chartBase '' quadNegNiem ε}

private theorem quadPos_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadPos ε₁ ⊆ quadPos ε₂ := by
  rintro z ⟨p, ⟨h1, h2, h3, h4⟩, hpz⟩
  exact ⟨p, ⟨h1, h2.trans_le h, h3, h4.trans_le (by linarith)⟩, hpz⟩

private theorem quadNeg_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadNeg ε₁ ⊆ quadNeg ε₂ := by
  rintro z ⟨p, ⟨h1, h2, h3, h4⟩, hpz⟩
  exact ⟨p, ⟨h1, h2.trans_le h, by linarith, h4⟩, hpz⟩

/-- Carrier of the split-origin Hewitt condensed corkscrew: `Punctured` together with two
replacement origins `posOrigin` and `negOrigin`. -/
inductive Space
  | old (x : Punctured)
  | posOrigin
  | negOrigin

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.old ⁻¹' U) ∧
    (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
    (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, ?_, ?_⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.1 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.1 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadPos_mono (min_le_left _ _)).trans hs₁)
        ((quadPos_mono (min_le_right _ _)).trans hs₂)
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.2 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.2 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadNeg_mono (min_le_left _ _)).trans hs₁)
        ((quadNeg_mono (min_le_right _ _)).trans hs₂)
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1, ?_, ?_⟩
    · rintro ⟨U, hU, hpos⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.1 hpos
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩
    · rintro ⟨U, hU, hneg⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.2 hneg
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩

instance : Nonempty Space := ⟨Space.posOrigin⟩

instance : Nontrivial Space := ⟨⟨Space.posOrigin, Space.negOrigin, by intro h; cases h⟩⟩

/-- Characterisation of open sets in `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔
      IsOpen (Space.old ⁻¹' U) ∧
      (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
      (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U) :=
  Iff.rfl

/-- The punctured condensed corkscrew embeds as an open subspace of `Space`. -/
theorem isOpenEmbedding_old : IsOpenEmbedding Space.old := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).1
  · intro x y h
    cases h
    rfl
  · intro V hV
    refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
    · convert hV
      ext x
      simp
    · rintro ⟨x, -, hx⟩
      cases hx
    · rintro ⟨x, -, hx⟩
      cases hx

/-! ### Hausdorffness and failure of Urysohn -/

private theorem exists_disjoint_open_quadrants :
    ∃ V₁ V₂ : Set HewittCondensedBernsteinNiemytzki.Space,
      IsOpen V₁ ∧ IsOpen V₂ ∧ Disjoint V₁ V₂ ∧
      chartBase '' quadPosNiem (1 / 2) ⊆ V₁ ∧
      chartBase '' quadNegNiem (1 / 2) ⊆ V₂ := by
  classical
  let E_niem : Set Niemytzki :=
    {p | 0 ≤ p.toPlane.1 ∧ p.toPlane.1 ≤ 1 / 2 ∧ 3 / 2 ≤ p.toPlane.2 ∧ p.toPlane.2 ≤ 5 / 2}
  have hE_cl_niem : IsClosed E_niem :=
    (isClosed_le continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isClosed_le (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isClosed_le continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isClosed_le (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  let E : Set BernsteinNiemytzkiCorkscrew.Space := gluing.chart 0 '' E_niem
  have hE_cl : IsClosed E := (gluing.closedEmbedding_chart 0).isClosedMap _ hE_cl_niem
  have htip_notE (b : Bool) : tip b ∉ E := by
    rintro ⟨p, -, hp⟩
    cases b <;> cases hp
  obtain ⟨L, R, hL, hR, hLtip, hRtip, hLR⟩ :=
    t2_separation (show tip false ≠ tip true by intro h; cases h)
  let tail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space := (if b then R else L) \ E
  have htail_open (b : Bool) : IsOpen (tail b) := by
    cases b <;> simp [tail, hL.sdiff hE_cl, hR.sdiff hE_cl]
  have htail_tip (b c : Bool) : tip c ∈ tail b ↔ c = b := by
    cases b <;> cases c
    · simp [tail, hLtip, htip_notE false]
    · exact ⟨fun h ↦ (disjoint_left.mp hLR h.1 hRtip).elim, by simp⟩
    · exact ⟨fun h ↦ (disjoint_left.mp hLR hLtip h.1).elim, by simp⟩
    · simp [tail, hRtip, htip_notE true]
  have htail_unique {b c : Bool} {t : BernsteinNiemytzkiCorkscrew.Space}
      (hb : t ∈ tail b) (hc : t ∈ tail c) : b = c := by
    cases b <;> cases c
    · rfl
    · exact (disjoint_left.mp hLR hb.1 hc.1).elim
    · exact (disjoint_left.mp hLR hc.1 hb.1).elim
    · rfl
  have hpos_open_niem : IsOpen (quadPosNiem (1 / 2)) :=
    (isOpen_lt continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isOpen_lt (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isOpen_lt continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isOpen_lt (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  have hneg_open_niem : IsOpen (quadNegNiem (1 / 2)) :=
    (isOpen_lt continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isOpen_lt (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isOpen_lt continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isOpen_lt (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  have hpos_disjH : Disjoint (quadPosNiem (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hpos_disjK : Disjoint (quadPosNiem (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hneg_disjH : Disjoint (quadNegNiem (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 - 1 / 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hneg_disjK : Disjoint (quadNegNiem (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 - 1 / 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  let S₁ (i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadPosNiem (1 / 2) else ∅
  let S₂ (i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadNegNiem (1 / 2) else ∅
  have hS₁_sub_E (i : ℝ) : S₁ i ⊆ E := by
    dsimp [S₁]
    split
    · rintro _ ⟨p, ⟨h1, h2, h3, h4⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, by linarith, by linarith⟩, rfl⟩
    · exact empty_subset _
  have hS₂_sub_E (i : ℝ) : S₂ i ⊆ E := by
    dsimp [S₂]
    split
    · rintro _ ⟨p, ⟨h1, h2, h3, h4⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, by linarith, by linarith⟩, rfl⟩
    · exact empty_subset _
  have hS₁_open (i : ℝ) : IsOpen (S₁ i) := by
    dsimp [S₁]
    split
    · exact gluing.isOpen_chart_image hpos_open_niem hpos_disjH hpos_disjK 0
    · exact isOpen_empty
  have hS₂_open (i : ℝ) : IsOpen (S₂ i) := by
    dsimp [S₂]
    split
    · exact gluing.isOpen_chart_image hneg_open_niem hneg_disjH hneg_disjK 0
    · exact isOpen_empty
  have hS₁_notip (i : ℝ) (b : Bool) : tip b ∉ S₁ i :=
    fun h ↦ htip_notE b (hS₁_sub_E i h)
  have hS₂_notip (i : ℝ) (b : Bool) : tip b ∉ S₂ i :=
    fun h ↦ htip_notE b (hS₂_sub_E i h)
  let V₁ := grow pairs S₁ (fun _ ↦ tail)
  let V₂ := grow pairs S₂ (fun _ ↦ tail)
  refine ⟨V₁, V₂,
    isOpen_grow hS₁_notip (fun _ ↦ htail_tip) hS₁_open (fun _ ↦ htail_open),
    isOpen_grow hS₂_notip (fun _ ↦ htail_tip) hS₂_open (fun _ ↦ htail_open), ?_, ?_, ?_⟩
  · refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
    change Reached pairs S₁ (fun _ ↦ tail) z at hz₁
    induction hz₁ with
    | seed z hs₁ =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ =>
        have hi : z.toPoint.index = 0 := by
          by_contra hne
          simp [S₁, hne] at hs₁
        simp only [S₁, S₂, hi, ↓reduceIte] at hs₁ hs₂
        obtain ⟨p₁, hp₁, hpeq₁⟩ := hs₁
        obtain ⟨p₂, hp₂, hpeq₂⟩ := hs₂
        have hpeq : p₁ = p₂ :=
          (DoubleJones.Space.point.inj (hpeq₁.trans hpeq₂.symm)).2
        subst hpeq
        linarith [hp₁.2.2.1, hp₂.2.2.2]
      | child _ b _ ht => exact ht.2 (hS₁_sub_E _ hs₁)
    | child z b _ ht ih =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ => exact ht.2 (hS₂_sub_E _ hs₂)
      | child _ c hc ht' =>
        obtain rfl := htail_unique ht ht'
        exact ih hc
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₁ 0
    simp only [S₁, ↓reduceIte]
    exact ⟨p, hp, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₂ 0
    simp only [S₂, ↓reduceIte]
    exact ⟨p, hp, rfl⟩

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep_origin_old (b : Bool) (z : Punctured) :
      ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧
        (if b then Space.posOrigin else Space.negOrigin) ∈ U ∧
        Space.old z ∈ V ∧ Disjoint U V := by
    obtain ⟨U₀, V₀, hU₀, hV₀, hbaseU₀, hzV₀, hdisj⟩ := t2_separation z.property.symm
    have hnhds : Niemytzki.ofPlane ⁻¹' (chartBase ⁻¹' U₀) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
      (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
        ((hU₀.preimage continuous_chartBase).mem_nhds
          (by simpa [chartBase_basePt] using hbaseU₀))
    obtain ⟨ε₀, hε₀, hball⟩ := Metric.mem_nhds_iff.mp hnhds
    let ε : ℝ := min (ε₀ / 2) (1 / 2)
    have hε_pos : 0 < ε := lt_min (half_pos hε₀) (by norm_num)
    have hε_le : ε ≤ 1 / 2 := min_le_right _ _
    have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
    let U : Set Space :=
      insert (if b then Space.posOrigin else Space.negOrigin)
        (Space.old '' (Subtype.val ⁻¹' U₀))
    let V : Set Space := Space.old '' (Subtype.val ⁻¹' V₀)
    have hU_open : IsOpen U := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · have heq : Space.old ⁻¹' U = Subtype.val ⁻¹' U₀ := by
          ext w
          cases b <;> simp [U]
        rw [heq]
        exact hU₀.preimage continuous_subtypeVal
      · intro hpos
        cases b
        · simp [U] at hpos
        · refine ⟨ε, hε_pos, hε_le, ?_⟩
          rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
          have hd : dist p.toPlane (0, 2) < ε₀ := by
            rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos h1,
              abs_of_pos (by linarith)]
            exact ⟨h2.trans hε_lt, by linarith⟩
          have hpU₀ : chartBase p ∈ U₀ := by
            simpa [Niemytzki.ofPlane_toPlane] using hball hd
          have hmem : w.val ∈ U₀ := hpw ▸ hpU₀
          exact Or.inr ⟨w, hmem, rfl⟩
      · intro hneg
        cases b
        · refine ⟨ε, hε_pos, hε_le, ?_⟩
          rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
          have hd : dist p.toPlane (0, 2) < ε₀ := by
            rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos h1,
              abs_of_neg (by linarith)]
            exact ⟨h2.trans hε_lt, by linarith⟩
          have hpU₀ : chartBase p ∈ U₀ := by
            simpa [Niemytzki.ofPlane_toPlane] using hball hd
          have hmem : w.val ∈ U₀ := hpw ▸ hpU₀
          exact Or.inr ⟨w, hmem, rfl⟩
        · simp [U] at hneg
    have hV_open : IsOpen V :=
      isOpenEmbedding_old.isOpenMap _ (hV₀.preimage continuous_subtypeVal)
    refine ⟨U, V, hU_open, hV_open, mem_insert _ _, ⟨z, hzV₀, rfl⟩, ?_⟩
    refine disjoint_left.mpr fun w hwU hwV ↦ ?_
    obtain ⟨v, hv, rfl⟩ := hwV
    rcases hwU with h | ⟨u, hu, huw⟩
    · cases b <;> cases h
    · cases huw
      exact disjoint_left.mp hdisj hu hv
  cases x with
  | old x =>
    cases y with
    | old y =>
      have hne : x ≠ y := fun h ↦ hxy (congrArg Space.old h)
      obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hne
      refine ⟨Space.old '' U, Space.old '' V,
        isOpenEmbedding_old.isOpenMap _ hU, isOpenEmbedding_old.isOpenMap _ hV,
        ⟨x, hxU, rfl⟩, ⟨y, hyV, rfl⟩,
        disjoint_image_of_injective isOpenEmbedding_old.injective hd⟩
    | posOrigin =>
      obtain ⟨U, V, hU, hV, hposU, hxV, hd⟩ := hsep_origin_old true x
      exact ⟨V, U, hV, hU, hxV, hposU, hd.symm⟩
    | negOrigin =>
      obtain ⟨U, V, hU, hV, hnegU, hxV, hd⟩ := hsep_origin_old false x
      exact ⟨V, U, hV, hU, hxV, hnegU, hd.symm⟩
  | posOrigin =>
    cases y with
    | old y => exact hsep_origin_old true y
    | posOrigin => exact (hxy rfl).elim
    | negOrigin =>
      obtain ⟨V₁, V₂, hV₁, hV₂, hd, hQ₁, hQ₂⟩ := exists_disjoint_open_quadrants
      let U₁ : Set Space := insert Space.posOrigin (Space.old '' (Subtype.val ⁻¹' V₁))
      let U₂ : Set Space := insert Space.negOrigin (Space.old '' (Subtype.val ⁻¹' V₂))
      have hU₁ : IsOpen U₁ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₁ = Subtype.val ⁻¹' V₁ := by ext w; simp [U₁]
          rw [heq]
          exact hV₁.preimage continuous_subtypeVal
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₁ hw, rfl⟩⟩
        · intro h
          simp [U₁] at h
      have hU₂ : IsOpen U₂ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₂ = Subtype.val ⁻¹' V₂ := by ext w; simp [U₂]
          rw [heq]
          exact hV₂.preimage continuous_subtypeVal
        · intro h
          simp [U₂] at h
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₂ hw, rfl⟩⟩
      refine ⟨U₁, U₂, hU₁, hU₂, mem_insert _ _, mem_insert _ _, ?_⟩
      refine disjoint_left.mpr fun w hw₁ hw₂ ↦ ?_
      rcases hw₁ with rfl | ⟨u, hu, rfl⟩
      · rcases hw₂ with h | ⟨v, -, hv⟩
        · cases h
        · cases hv
      · rcases hw₂ with h | ⟨v, hv, huv⟩
        · cases h
        · cases huv
          exact disjoint_left.mp hd hu hv
  | negOrigin =>
    cases y with
    | old y => exact hsep_origin_old false y
    | posOrigin =>
      obtain ⟨V₁, V₂, hV₁, hV₂, hd, hQ₁, hQ₂⟩ := exists_disjoint_open_quadrants
      let U₁ : Set Space := insert Space.posOrigin (Space.old '' (Subtype.val ⁻¹' V₁))
      let U₂ : Set Space := insert Space.negOrigin (Space.old '' (Subtype.val ⁻¹' V₂))
      have hU₁ : IsOpen U₁ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₁ = Subtype.val ⁻¹' V₁ := by ext w; simp [U₁]
          rw [heq]
          exact hV₁.preimage continuous_subtypeVal
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₁ hw, rfl⟩⟩
        · intro h
          simp [U₁] at h
      have hU₂ : IsOpen U₂ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₂ = Subtype.val ⁻¹' V₂ := by ext w; simp [U₂]
          rw [heq]
          exact hV₂.preimage continuous_subtypeVal
        · intro h
          simp [U₂] at h
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₂ hw, rfl⟩⟩
      refine ⟨U₂, U₁, hU₂, hU₁, mem_insert _ _, mem_insert _ _, ?_⟩
      refine disjoint_left.mpr fun w hw₂ hw₁ ↦ ?_
      rcases hw₁ with rfl | ⟨u, hu, rfl⟩
      · rcases hw₂ with h | ⟨v, -, hv⟩
        · cases h
        · cases hv
      · rcases hw₂ with h | ⟨v, hv, huv⟩
        · cases h
        · cases huv
          exact disjoint_left.mp hd hu hv
    | negOrigin => exact (hxy rfl).elim

/-- `Space` is not Urysohn: every pair of open neighbourhoods of `posOrigin` and `negOrigin`
have closures meeting along the horizontal segment `(0, min ε η) × {2}` in level `0` of copy
`0`. -/
theorem not_urysohnSpace : ¬T25Space Space := by
  intro h25
  have hdisj := disjoint_lift'_closure_nhds.mpr (show Space.posOrigin ≠ Space.negOrigin by
    intro h; cases h)
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hA, B, hB, hAB⟩ := hdisj
  obtain ⟨U, hU, hUcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hA
  obtain ⟨V, hV, hVcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hB
  obtain ⟨U₀, hU₀U, hU₀o, hposU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨V₀, hV₀V, hV₀o, hnegV₀⟩ := mem_nhds_iff.mp hV
  obtain ⟨ε, hε, hleε, hQpos⟩ := (isOpen_iff.mp hU₀o).2.1 hposU₀
  obtain ⟨η, hη, -, hQneg⟩ := (isOpen_iff.mp hV₀o).2.2 hnegV₀
  let m : ℝ := min ε η
  have hm : 0 < m := lt_min hε hη
  have hme : m ≤ ε := min_le_left _ _
  have hmn : m ≤ η := min_le_right _ _
  have hm_half : m ≤ 1 / 2 := hme.trans hleε
  let x₀ : ℝ := m / 2
  have hx₀_pos : 0 < x₀ := half_pos hm
  have hx₀_lt_m : x₀ < m := half_lt_self hm
  have hz_ne : chartBase (Niemytzki.ofPlane (x₀, 2)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2)) (by norm_num)]
      exact hx₀_pos.ne')
  let z : Space := Space.old ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩
  have hcl_pos : z ∈ closure U₀ := by
    let seq (k : ℕ) : Punctured :=
      ⟨chartBase (Niemytzki.ofPlane (x₀, 2 + m / ((k : ℝ) + 2))),
        chartBase_ne_basePt (by
          rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2 + m / ((k : ℝ) + 2))) (by positivity)]
          exact hx₀_pos.ne')⟩
    have hmem (k : ℕ) : Space.old (seq k) ∈ U₀ := by
      apply hQpos
      refine ⟨Niemytzki.ofPlane (x₀, 2 + m / ((k : ℝ) + 2)), ?_, rfl⟩
      have hpos_y : 0 ≤ 2 + m / ((k : ℝ) + 2) := by positivity
      have hdiv_pos : 0 < m / ((k : ℝ) + 2) := by positivity
      have hdiv_lt : m / ((k : ℝ) + 2) < m := div_lt_self hm (by linarith)
      have htp := Niemytzki.toPlane_ofPlane (q := (x₀, 2 + m / ((k : ℝ) + 2))) hpos_y
      change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
        2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + ε
      rw [htp]
      exact ⟨hx₀_pos, hx₀_lt_m.trans_le hme, by linarith, by linarith⟩
    have htend_plane : Tendsto (fun k : ℕ ↦ ((x₀, 2 + m / ((k : ℝ) + 2)) : ℝ × ℝ))
        atTop (𝓝 (x₀, 2)) := by
      refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
      have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) + m / ((k : ℝ) + 2)) atTop (𝓝 (2 + 0)) :=
        tendsto_const_nhds.add (tendsto_const_nhds.div_atTop h1)
      simpa using h2
    have htend_H : Tendsto (fun k : ℕ ↦ (seq k).val) atTop
        (𝓝 (chartBase (Niemytzki.ofPlane (x₀, 2)))) :=
      (continuous_chartBase.continuousAt.comp
        (Niemytzki.continuousAt_ofPlane (by norm_num))).tendsto.comp htend_plane
    have htend_P : Tendsto seq atTop (𝓝 ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩) :=
      tendsto_subtype_rng.mpr htend_H
    have htend_S : Tendsto (fun k ↦ Space.old (seq k)) atTop (𝓝 z) :=
      (isOpenEmbedding_old.continuous.tendsto _).comp htend_P
    exact mem_closure_of_tendsto htend_S (Eventually.of_forall hmem)
  have hcl_neg : z ∈ closure V₀ := by
    let seq (k : ℕ) : Punctured :=
      ⟨chartBase (Niemytzki.ofPlane (x₀, 2 - m / ((k : ℝ) + 2))),
        chartBase_ne_basePt (by
          have hle1 : m / ((k : ℝ) + 2) ≤ 1 := by
            have hk : (1 : ℝ) ≤ (k : ℝ) + 2 := by linarith
            exact (div_le_self hm.le hk).trans (by linarith)
          rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2 - m / ((k : ℝ) + 2))) (by linarith)]
          exact hx₀_pos.ne')⟩
    have hmem (k : ℕ) : Space.old (seq k) ∈ V₀ := by
      apply hQneg
      refine ⟨Niemytzki.ofPlane (x₀, 2 - m / ((k : ℝ) + 2)), ?_, rfl⟩
      have hdiv_pos : 0 < m / ((k : ℝ) + 2) := by positivity
      have hdiv_lt : m / ((k : ℝ) + 2) < m := div_lt_self hm (by linarith)
      have hpos_y : 0 ≤ 2 - m / ((k : ℝ) + 2) := by linarith
      have htp := Niemytzki.toPlane_ofPlane (q := (x₀, 2 - m / ((k : ℝ) + 2))) hpos_y
      change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < η ∧
        2 - η < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
      rw [htp]
      exact ⟨hx₀_pos, hx₀_lt_m.trans_le hmn, by linarith, by linarith⟩
    have htend_plane : Tendsto (fun k : ℕ ↦ ((x₀, 2 - m / ((k : ℝ) + 2)) : ℝ × ℝ))
        atTop (𝓝 (x₀, 2)) := by
      refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
      have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) - m / ((k : ℝ) + 2)) atTop (𝓝 (2 - 0)) :=
        tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop h1)
      simpa using h2
    have htend_H : Tendsto (fun k : ℕ ↦ (seq k).val) atTop
        (𝓝 (chartBase (Niemytzki.ofPlane (x₀, 2)))) :=
      (continuous_chartBase.continuousAt.comp
        (Niemytzki.continuousAt_ofPlane (by norm_num))).tendsto.comp htend_plane
    have htend_P : Tendsto seq atTop (𝓝 ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩) :=
      tendsto_subtype_rng.mpr htend_H
    have htend_S : Tendsto (fun k ↦ Space.old (seq k)) atTop (𝓝 z) :=
      (isOpenEmbedding_old.continuous.tendsto _).comp htend_P
    exact mem_closure_of_tendsto htend_S (Eventually.of_forall hmem)
  have hzA : z ∈ A := hUcl (closure_mono hU₀U hcl_pos)
  have hzB : z ∈ B := hVcl (closure_mono hV₀V hcl_neg)
  exact disjoint_left.mp hAB hzA hzB

/-! ### Strong connectedness, countable metacompactness, and local path connectedness -/

/-- `range Space.old` is dense in `Space`. -/
theorem denseRange_old : DenseRange Space.old := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨w, hwU⟩ := hne
  cases w with
  | old z => exact ⟨Space.old z, hwU, z, rfl⟩
  | posOrigin =>
    obtain ⟨ε, hε, -, hQ⟩ := (isOpen_iff.mp hU).2.1 hwU
    let p := Niemytzki.ofPlane (ε / 2, 2 + ε / 2)
    have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith)]
      exact (half_pos hε).ne')
    let z : Punctured := ⟨chartBase p, hp_ne⟩
    have hzQ : z ∈ quadPos ε := by
      refine ⟨p, ?_, rfl⟩
      have htp := Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith)
      change 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 < p.toPlane.2 ∧ p.toPlane.2 < 2 + ε
      dsimp only [p]
      rw [htp]
      exact ⟨half_pos hε, half_lt_self hε, by linarith, by linarith⟩
    exact ⟨Space.old z, hQ hzQ, z, rfl⟩
  | negOrigin =>
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hU).2.2 hwU
    let p := Niemytzki.ofPlane (ε / 2, 2 - ε / 2)
    have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith)]
      exact (half_pos hε).ne')
    let z : Punctured := ⟨chartBase p, hp_ne⟩
    have hzQ : z ∈ quadNeg ε := by
      refine ⟨p, ?_, rfl⟩
      have htp := Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith)
      change 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 - ε < p.toPlane.2 ∧ p.toPlane.2 < 2
      dsimp only [p]
      rw [htp]
      exact ⟨half_pos hε, half_lt_self hε, by linarith, by linarith⟩
    exact ⟨Space.old z, hQ hzQ, z, rfl⟩

/-- `Space` is strongly connected: `Punctured` is strongly connected and embeds densely via
`Space.old`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let _ : StronglyConnectedSpace Punctured := stronglyConnectedSpace_compl_basePt
  have hnon : Nonempty Punctured :=
    ⟨⟨⟨⟨1, 0, Niemytzki.axisPt 0⟩⟩, fun h ↦ one_ne_zero (congrArg (fun z ↦ z.toPoint.index) h)⟩⟩
  obtain ⟨z₀⟩ := hnon
  let c : ℝ := f (Space.old z₀)
  have hconst_old : ∀ z : Punctured, f (Space.old z) = c := fun z ↦
    StronglyConnectedSpace.apply_eq_apply
      (f.comp ⟨Space.old, isOpenEmbedding_old.continuous⟩) z z₀
  have hconst_all : f = ContinuousMap.const Space c := by
    ext w
    have hfun : (f : Space → ℝ) = fun _ ↦ c :=
      denseRange_old.equalizer f.continuous continuous_const (funext hconst_old)
    exact congrFun hfun w
  rw [hconst_all]
  rfl

/-- `Space` is countably metacompact: `range Space.old` is an open countably metacompact subspace
whose complement `{posOrigin, negOrigin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  have hO : IsOpen (range Space.old) := isOpenEmbedding_old.isOpen_range
  have hcm : CountablyMetacompactSpace (range Space.old) :=
    (Homeomorph.countablyMetacompactSpace_iff
      isOpenEmbedding_old.isEmbedding.toHomeomorph).mp countablyMetacompactSpace_compl_basePt
  have hcompl : (range Space.old)ᶜ = {Space.posOrigin, Space.negOrigin} := by
    ext w
    cases w <;> simp
  have hK : IsCountablyCompact (range Space.old)ᶜ := by
    rw [hcompl]
    exact (show ({Space.posOrigin, Space.negOrigin} : Set Space).Finite by simp).isCompact
      |>.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

private theorem joinedIn_posOrigin_quadPos {O : Set Space}
    {ε : ℝ} (hQ : quadPos ε ⊆ Space.old ⁻¹' O) (hposO : Space.posOrigin ∈ O)
    {z : Punctured} (hz : z ∈ quadPos ε) : JoinedIn O Space.posOrigin (Space.old z) := by
  obtain ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩ := hz
  let x : ℝ := p.toPlane.1
  let y : ℝ := p.toPlane.2 - 2
  have hx0 : 0 < x := h1
  have hy0 : 0 < y := by dsimp [y]; linarith
  have hpt_ne (t : unitInterval) (ht : 0 < (t : ℝ)) :
      chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      have hy_nonneg : 0 ≤ 2 + (t : ℝ) * y := by positivity
      rw [Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 + (t : ℝ) * y)) hy_nonneg]
      exact (mul_pos ht hx0).ne')
  let γfun (t : unitInterval) : Space :=
    if ht : 0 < (t : ℝ) then
      Space.old ⟨chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y)), hpt_ne t ht⟩
    else Space.posOrigin
  have hγ_cont : Continuous γfun := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    by_cases ht : 0 < (t : ℝ)
    · have hopen_I : IsOpen ({s : unitInterval | 0 < (s : ℝ)}) :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hcont_on : ContinuousOn γfun {s : unitInterval | 0 < (s : ℝ)} := by
        refine continuousOn_iff_continuous_domRestrict.mpr ?_
        have hplane : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (((s.val : ℝ) * x, 2 + (s.val : ℝ) * y) : ℝ × ℝ)) :=
          ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const).prodMk
            (continuous_const.add
              ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const))
        have hniem : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)) := by
          refine continuous_iff_continuousAt.mpr fun s ↦ ?_
          have hpos_y : 0 < 2 + (s.val : ℝ) * y := by
            have := s.property
            positivity
          exact (Niemytzki.continuousAt_ofPlane hpos_y).comp hplane.continuousAt
        have hP : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ : Punctured)) :=
          (continuous_chartBase.comp hniem).subtype_mk _
        have heq : Set.domRestrict {s : unitInterval | 0 < (s : ℝ)} γfun =
            fun s ↦ Space.old ⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ := by
          funext s
          change γfun s.val = _
          dsimp only [γfun]
          split_ifs with h
          · rfl
          · exact (h s.property).elim
        rw [heq]
        exact isOpenEmbedding_old.continuous.comp hP
      exact hcont_on.continuousAt (hopen_I.mem_nhds ht)
    · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
      have hγt : γfun t = Space.posOrigin := by
        dsimp only [γfun]
        split_ifs
        rfl
      rw [ContinuousAt, hγt, tendsto_nhds]
      intro W hW hposW
      obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.1 hposW
      let c : ℝ := min (δ / x) (δ / y)
      have hc : 0 < c := lt_min (div_pos hδ hx0) (div_pos hδ hy0)
      have hopen_small : IsOpen ({s : unitInterval | (s : ℝ) < c}) :=
        isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen_small.mem_nhds (show (t : ℝ) < c by rw [ht0]; exact hc)] with s hs
      change γfun s ∈ W
      dsimp only [γfun]
      split_ifs with hs0
      · apply hQW
        refine ⟨Niemytzki.ofPlane ((s : ℝ) * x, 2 + (s : ℝ) * y), ?_, rfl⟩
        have hy_nonneg : 0 ≤ 2 + (s : ℝ) * y := by positivity
        have htp := Niemytzki.toPlane_ofPlane (q := ((s : ℝ) * x, 2 + (s : ℝ) * y)) hy_nonneg
        change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < δ ∧
          2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + δ
        rw [htp]
        have hsx : (s : ℝ) * x < δ := (lt_div_iff₀ hx0).mp (hs.trans_le (min_le_left _ _))
        have hsy : (s : ℝ) * y < δ := (lt_div_iff₀ hy0).mp (hs.trans_le (min_le_right _ _))
        exact ⟨mul_pos hs0 hx0, hsx, by linarith [mul_pos hs0 hy0], by linarith⟩
      · exact hposW
  let γ : Path Space.posOrigin (Space.old z) :=
    { toFun := γfun
      continuous_toFun := hγ_cont
      source' := by
        dsimp only [γfun]
        split_ifs with h
        · simp at h
        · rfl
      target' := by
        dsimp only [γfun]
        split_ifs with h
        · congr 1
          apply Subtype.ext
          change chartBase (Niemytzki.ofPlane (1 * x, 2 + 1 * y)) = z.val
          rw [one_mul, one_mul]
          have hpeq : Niemytzki.ofPlane (x, 2 + y) = p := by
            have : (x, 2 + y) = p.toPlane := Prod.ext rfl (by dsimp [y]; ring)
            rw [this, Niemytzki.ofPlane_toPlane]
          rw [hpeq]
          exact hpw
        · simp at h }
  refine ⟨γ, fun t ↦ ?_⟩
  change γfun t ∈ O
  dsimp only [γfun]
  split_ifs with ht
  · apply hQ
    refine ⟨Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y), ?_, rfl⟩
    have hy_nonneg : 0 ≤ 2 + (t : ℝ) * y := by positivity
    have htp := Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 + (t : ℝ) * y)) hy_nonneg
    change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
      2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + ε
    rw [htp]
    have htx : (t : ℝ) * x < ε := (mul_le_of_le_one_left hx0.le t.property.2).trans_lt h2
    have hty : (t : ℝ) * y < ε := by
      have hy_lt : y < ε := by dsimp [y]; linarith
      exact (mul_le_of_le_one_left hy0.le t.property.2).trans_lt hy_lt
    exact ⟨mul_pos ht hx0, htx, by linarith [mul_pos ht hy0], by linarith⟩
  · exact hposO

private theorem joinedIn_negOrigin_quadNeg {O : Set Space}
    {ε : ℝ} (hle : ε ≤ 1 / 2) (hQ : quadNeg ε ⊆ Space.old ⁻¹' O)
    (hnegO : Space.negOrigin ∈ O) {z : Punctured} (hz : z ∈ quadNeg ε) :
    JoinedIn O Space.negOrigin (Space.old z) := by
  obtain ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩ := hz
  let x : ℝ := p.toPlane.1
  let y : ℝ := 2 - p.toPlane.2
  have hx0 : 0 < x := h1
  have hy0 : 0 < y := by dsimp [y]; linarith
  have hy_lt : y < ε := by dsimp [y]; linarith
  have hy_nonneg (t : unitInterval) : 0 < 2 - (t : ℝ) * y := by
    have hty : (t : ℝ) * y ≤ y := mul_le_of_le_one_left hy0.le t.property.2
    linarith
  have hpt_ne (t : unitInterval) (ht : 0 < (t : ℝ)) :
      chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 - (t : ℝ) * y)) (hy_nonneg t).le]
      exact (mul_pos ht hx0).ne')
  let γfun (t : unitInterval) : Space :=
    if ht : 0 < (t : ℝ) then
      Space.old ⟨chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y)), hpt_ne t ht⟩
    else Space.negOrigin
  have hγ_cont : Continuous γfun := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    by_cases ht : 0 < (t : ℝ)
    · have hopen_I : IsOpen ({s : unitInterval | 0 < (s : ℝ)}) :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hcont_on : ContinuousOn γfun {s : unitInterval | 0 < (s : ℝ)} := by
        refine continuousOn_iff_continuous_domRestrict.mpr ?_
        have hplane : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (((s.val : ℝ) * x, 2 - (s.val : ℝ) * y) : ℝ × ℝ)) :=
          ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const).prodMk
            (continuous_const.sub
              ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const))
        have hniem : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)) := by
          refine continuous_iff_continuousAt.mpr fun s ↦ ?_
          exact (Niemytzki.continuousAt_ofPlane (hy_nonneg s.val)).comp hplane.continuousAt
        have hP : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ : Punctured)) :=
          (continuous_chartBase.comp hniem).subtype_mk _
        have heq : Set.domRestrict {s : unitInterval | 0 < (s : ℝ)} γfun =
            fun s ↦ Space.old ⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ := by
          funext s
          change γfun s.val = _
          dsimp only [γfun]
          split_ifs with h
          · rfl
          · exact (h s.property).elim
        rw [heq]
        exact isOpenEmbedding_old.continuous.comp hP
      exact hcont_on.continuousAt (hopen_I.mem_nhds ht)
    · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
      have hγt : γfun t = Space.negOrigin := by
        dsimp only [γfun]
        split_ifs
        rfl
      rw [ContinuousAt, hγt, tendsto_nhds]
      intro W hW hnegW
      obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.2 hnegW
      let c : ℝ := min (δ / x) (δ / y)
      have hc : 0 < c := lt_min (div_pos hδ hx0) (div_pos hδ hy0)
      have hopen_small : IsOpen ({s : unitInterval | (s : ℝ) < c}) :=
        isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen_small.mem_nhds (show (t : ℝ) < c by rw [ht0]; exact hc)] with s hs
      change γfun s ∈ W
      dsimp only [γfun]
      split_ifs with hs0
      · apply hQW
        refine ⟨Niemytzki.ofPlane ((s : ℝ) * x, 2 - (s : ℝ) * y), ?_, rfl⟩
        have htp := Niemytzki.toPlane_ofPlane (q := ((s : ℝ) * x, 2 - (s : ℝ) * y))
          (hy_nonneg s).le
        change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < δ ∧
          2 - δ < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
        rw [htp]
        have hsx : (s : ℝ) * x < δ := (lt_div_iff₀ hx0).mp (hs.trans_le (min_le_left _ _))
        have hsy : (s : ℝ) * y < δ := (lt_div_iff₀ hy0).mp (hs.trans_le (min_le_right _ _))
        exact ⟨mul_pos hs0 hx0, hsx, by linarith, by linarith [mul_pos hs0 hy0]⟩
      · exact hnegW
  let γ : Path Space.negOrigin (Space.old z) :=
    { toFun := γfun
      continuous_toFun := hγ_cont
      source' := by
        dsimp only [γfun]
        split_ifs with h
        · simp at h
        · rfl
      target' := by
        dsimp only [γfun]
        split_ifs with h
        · congr 1
          apply Subtype.ext
          change chartBase (Niemytzki.ofPlane (1 * x, 2 - 1 * y)) = z.val
          rw [one_mul, one_mul]
          have hpeq : Niemytzki.ofPlane (x, 2 - y) = p := by
            have : (x, 2 - y) = p.toPlane := Prod.ext rfl (by dsimp [y]; ring)
            rw [this, Niemytzki.ofPlane_toPlane]
          rw [hpeq]
          exact hpw
        · simp at h }
  refine ⟨γ, fun t ↦ ?_⟩
  change γfun t ∈ O
  dsimp only [γfun]
  split_ifs with ht
  · apply hQ
    refine ⟨Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y), ?_, rfl⟩
    have htp := Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 - (t : ℝ) * y))
      (hy_nonneg t).le
    change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
      2 - ε < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
    rw [htp]
    have htx : (t : ℝ) * x < ε := (mul_le_of_le_one_left hx0.le t.property.2).trans_lt h2
    have hty : (t : ℝ) * y < ε := (mul_le_of_le_one_left hy0.le t.property.2).trans_lt hy_lt
    exact ⟨mul_pos ht hx0, htx, by linarith, by linarith [mul_pos ht hy0]⟩
  · exact hnegO

/-- `Space` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  let _ : T2Space Space := t2Space
  let _ : LocallyPathConnectedSpace Punctured :=
    isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  cases x with
  | old z =>
    have hO' : Space.old ⁻¹' O ∈ 𝓝 z := (hO.preimage isOpenEmbedding_old.continuous).mem_nhds hxO
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp hO'
    refine ⟨Space.old '' V, isOpenEmbedding_old.isOpenMap.image_mem_nhds hVnhds,
      hVpc.image isOpenEmbedding_old.continuous, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hOU (hVO hw)
  | posOrigin =>
    let O' : Set Space := O \ {Space.negOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hposO' : Space.posOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.1 hposO'
    let C : Set Space := {w | JoinedIn O' Space.posOrigin w}
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := hz.target_mem
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO'⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset hVnhds fun w hw ↦ ?_
        have hjoin := hVpc.joinedIn z (mem_of_mem_nhds hVnhds) w hw
        have hmap : JoinedIn O' (Space.old z) (Space.old w) :=
          (hjoin.map isOpenEmbedding_old.continuous.continuousOn).mono (image_subset_iff.mpr hVO')
        exact hz.trans hmap
      · intro _
        exact ⟨ε, hε, hle, fun z hz ↦ joinedIn_posOrigin_quadPos hQ hposO' hz⟩
      · intro hnegC
        exact (hnegC.target_mem.2 rfl).elim
    have hposC : Space.posOrigin ∈ C := JoinedIn.refl hposO'
    have hC_pc : IsPathConnected C := by
      refine ⟨Space.posOrigin, hposC, fun w hw ↦ ?_⟩
      obtain ⟨γ, hγ⟩ := hw
      refine ⟨γ, fun t ↦ ?_⟩
      let δ : Path Space.posOrigin (γ t) :=
        { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
          continuous_toFun := γ.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by simp
          target' := by simp }
      exact ⟨δ, fun s ↦ hγ _⟩
    exact ⟨C, hC_open.mem_nhds hposC, hC_pc, fun w hw ↦ hOU hw.target_mem.1⟩
  | negOrigin =>
    let O' : Set Space := O \ {Space.posOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hnegO' : Space.negOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.2 hnegO'
    let C : Set Space := {w | JoinedIn O' Space.negOrigin w}
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := hz.target_mem
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO'⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset hVnhds fun w hw ↦ ?_
        have hjoin := hVpc.joinedIn z (mem_of_mem_nhds hVnhds) w hw
        have hmap : JoinedIn O' (Space.old z) (Space.old w) :=
          (hjoin.map isOpenEmbedding_old.continuous.continuousOn).mono (image_subset_iff.mpr hVO')
        exact hz.trans hmap
      · intro hposC
        exact (hposC.target_mem.2 rfl).elim
      · intro _
        exact ⟨ε, hε, hle, fun z hz ↦ joinedIn_negOrigin_quadNeg hle hQ hnegO' hz⟩
    have hnegC : Space.negOrigin ∈ C := JoinedIn.refl hnegO'
    have hC_pc : IsPathConnected C := by
      refine ⟨Space.negOrigin, hnegC, fun w hw ↦ ?_⟩
      obtain ⟨γ, hγ⟩ := hw
      refine ⟨γ, fun t ↦ ?_⟩
      let δ : Path Space.negOrigin (γ t) :=
        { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
          continuous_toFun := γ.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by simp
          target' := by simp }
      exact ⟨δ, fun s ↦ hγ _⟩
    exact ⟨C, hC_open.mem_nhds hnegC, hC_pc, fun w hw ↦ hOU hw.target_mem.1⟩

end TopologyByExample.SplitOriginHewittCorkscrew

end

end _Consolidated_007
