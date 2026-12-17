/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
public import TopologyByExample.Spaces.HeOrder
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Spaces.HeCompact`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Spaces.HeFan
section _Consolidated_004

/-!
# Directed suprema at one height

The block in construction (II) of Zhengmao He's *A locally compact dcpo
is not Scott sober* is indexed by proper subsets of the old points to
exclude. Its finite subsets approximate the target point from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.HeDcpo

open He

/-- The conditions permitting a common block for a family of points at one height. -/
structure Fan (z : HeDcpo) (Y : Set HeDcpo) (a : Rank) : Prop where
  same : ∀ y ∈ Y, y.ht = z.ht
  outside : ∀ y ∈ Y, ¬z ≤ y
  earlier : ∀ y ∈ insert z Y, y.rk < a
  avoid : ∀ F : Finset HeDcpo, (∀ w ∈ F, ¬z ≤ w) → ∃ y ∈ Y, ∀ w ∈ F, ¬y ≤ w
  bound : ∀ i : Coord, ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u z.ht) (weight i) ∧
    (z.ht = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧
    ∀ y ∈ insert z Y, ∀ w ≥ y, w.ht = i.1 → Γ w.rk i.2.1 i.2.2 ⊆ S

namespace Fan

variable {z : HeDcpo} {Y : Set HeDcpo} {a : Rank}

private def T (z : HeDcpo) (Y : Set HeDcpo) :=
  {w | (∃ y ∈ Y, y ≤ w) ∧ ¬z ≤ w}

private abbrev J (z : HeDcpo) (Y : Set HeDcpo) := Iio (T z Y)

private def extSet (z : HeDcpo) (Y : Set HeDcpo) (K : Set HeDcpo) : Set HeDcpo :=
  {w | z ≤ w ∨ ∀ F : Finset HeDcpo, (F : Set HeDcpo) ⊆ K →
    ∃ y ∈ Y, y ≤ w ∧ ∀ x ∈ F, ¬y ≤ x}

private theorem above {w : HeDcpo} {K : Set HeDcpo} (hw : w ∈ extSet z Y K) :
    ∃ y ∈ insert z Y, y ≤ w := by
  rcases hw with h|h
  · exact ⟨z,mem_insert _ _,h⟩
  obtain ⟨y,hy,hy',_⟩ := h ∅ (by simp)
  exact ⟨y,Or.inr hy,hy'⟩

private theorem endpt {w : HeDcpo} (hw : w ∈ extSet z Y (T z Y)) : z ≤ w := by
  rcases hw with h|h
  · exact h
  by_contra hn
  obtain ⟨y,hy,hyw,_⟩ := h ∅ (by simp)
  have hmem : w ∈ T z Y := ⟨⟨y,hy,hyw⟩,hn⟩
  obtain ⟨_,_,he,hn'⟩ := h {w} (by simpa)
  exact hn' _ (Finset.mem_singleton_self _) he

private theorem many (b : Fan z Y a) : (T z Y).Infinite := by
  intro ht
  obtain ⟨y,hy,hh⟩ := b.avoid ht.toFinset (fun w hw ↦
    (show w ∈ T z Y from ht.mem_toFinset.mp hw).2)
  have hmem : y ∈ T z Y := ⟨⟨y,hy,le_rfl⟩,b.outside _ hy⟩
  exact hh y (ht.mem_toFinset.mpr hmem) le_rfl

private theorem plan (b : Fan z Y a) :
    Plan a (fun _ : J z Y ↦ z.ht) (fun K ↦ extSet z Y K.val) := by
  classical
  refine ⟨?_,monotone_const,?_,?_,?_,?_,?_,?_⟩
  · refine ⟨fun K ↦ (raw '' K.val,0),?_,?_⟩
    · intro K L he
      exact Subtype.ext ((Set.image_injective.mpr (fun _ _ h ↦ HeDcpo.ext h))
        (Prod.mk.inj he).1)
    · rintro K _ ⟨w,hw,rfl⟩
      obtain ⟨y,hy,hyw⟩ := (show w ∈ T z Y from (mem_Iio.mp K.property).le hw).1
      exact (rk_anti hyw).trans_lt (b.earlier y (Or.inr hy))
  · intro K L h w hw
    exact Or.imp_right (fun h' F hf ↦ h' F (hf.trans h)) hw
  · intro K w v hw h
    rcases h with h|h
    · exact Or.inl (h.trans hw)
    exact Or.inr fun F hf ↦ by
      obtain ⟨y,hy,hwy,he⟩ := h F hf
      exact ⟨y,hy,hwy.trans hw,he⟩
  · intro K w hw
    obtain ⟨y,hy,hyw⟩ := above hw
    exact (rk_anti hyw).trans_lt (b.earlier y hy)
  · intro K w hw
    obtain ⟨y,hy,hyw⟩ := above hw
    rcases hy with rfl|hy
    · exact ht_mono hyw
    · exact (b.same y hy).ge.trans (ht_mono hyw)
  · intro K i
    obtain ⟨S,hs,hg,h⟩ := b.bound i
    refine ⟨S,hs,fun _ _ ↦ hg,fun w hw ↦ ?_⟩
    obtain ⟨y,hy,hyw⟩ := above hw
    exact h y hy w hyw
  intro D hn hd
  let L : Set HeDcpo := ⋃ K ∈ D, K.val
  have hL : L ⊆ T z Y := iUnion₂_subset fun K _ ↦ (mem_Iio.mp K.property).le
  have sub (K) (hk : K ∈ D) : K.val ⊆ L :=
    fun _ h ↦ mem_iUnion₂.mpr ⟨K,hk,h⟩
  have hfin (F : Finset HeDcpo) (hf : (F : Set HeDcpo) ⊆ L) :
      ∃ K ∈ D, (F : Set HeDcpo) ⊆ K.val := by
    induction F using Finset.induction_on with
    | empty => exact hn.imp fun _ h ↦ ⟨h, by simp⟩
    | @insert w F _ ih =>
      rw [Finset.coe_insert, insert_subset_iff] at hf
      obtain ⟨K,hk,hw⟩ := mem_iUnion₂.mp hf.1
      obtain ⟨M,hm,hf'⟩ := ih hf.2
      obtain ⟨N,hn,hkn,hmn⟩ := hd K hk M hm
      exact ⟨N,hn,by rw [Finset.coe_insert]; exact insert_subset (hkn hw) (hf'.trans hmn)⟩
  have hlim (w) (hw : ∀ K ∈ D, w ∈ extSet z Y K.val) : w ∈ extSet z Y L := by
    by_cases h : z ≤ w
    · exact Or.inl h
    refine Or.inr fun F hf ↦ ?_
    obtain ⟨K,hk,hsub⟩ := hfin F hf
    exact (Or.resolve_left (hw K hk) h) F hsub
  have hh (t) (ht : t < z.ht) : ∃ _ ∈ D, t < z.ht := hn.imp fun _ h ↦ ⟨h,ht⟩
  rcases hL.eq_or_lt with h|h
  · refine Or.inr ⟨z,fun K hk ↦ ?_,fun _ _ ↦ Or.inl le_rfl,
      fun w hw ↦ endpt (h ▸ hlim w hw),hh⟩
    have hsub : L ⊆ K.val := iUnion₂_subset fun M hm ↦ hk M hm
    exact (mem_Iio.mp K.property).not_ge (h ▸ hsub)
  · exact Or.inl ⟨⟨L,h⟩, ⟨fun K hk ↦ sub K hk, fun _ hk ↦
      iUnion₂_subset fun M hm ↦ hk hm⟩,hlim,hh⟩

/-- Every Scott neighbourhood of the target meets the family. -/
theorem hits (b : Fan z Y a) {U : Set HeDcpo} (ho : IsOpen U) (hz : z ∈ U) :
    ∃ y ∈ Y, y ∈ U := by
  classical
  obtain ⟨x,hx⟩ := (plan b).realize
  let D := {K : J z Y | K.val.Finite}
  have mk {F : Set HeDcpo} (hf : F.Finite) (hs : F ⊆ T z Y) : F ∈ J z Y :=
    lt_of_le_of_ne hs (fun h ↦ many b (h ▸ hf))
  have hn : D.Nonempty := ⟨⟨∅,mk finite_empty (empty_subset _)⟩,finite_empty⟩
  have hd : DirectedOn (· ≤ ·) (x '' D) := by
    rintro _ ⟨K,hK,rfl⟩ _ ⟨L,hL,rfl⟩
    have hfin : (K.val ∪ L.val).Finite := Set.Finite.union hK hL
    let M : J z Y := ⟨_,mk hfin (union_subset (mem_Iio.mp K.property).le
      (mem_Iio.mp L.property).le)⟩
    exact ⟨x M, mem_image_of_mem _ (show M ∈ D from hfin),
      (hx.up _ _).mpr (Or.inl ⟨M,subset_union_left,rfl⟩),
      (hx.up _ _).mpr (Or.inl ⟨M,subset_union_right,rfl⟩)⟩
  have hs : IsLUB (x '' D) z := by
    constructor
    · rintro _ ⟨K,_,rfl⟩
      exact (hx.up _ _).mpr (Or.inr (Or.inl le_rfl))
    · intro w hw
      obtain ⟨K,hk⟩ := hn
      by_contra hzw
      have outside (L : J z Y) (hl : L ∈ D) (he : w ∈ extSet z Y L.val) : False := by
        obtain ⟨y,hy,hyw,_⟩ := he.resolve_left hzw ∅ (by simp)
        have hmem : w ∈ T z Y := ⟨⟨y,hy,hyw⟩,hzw⟩
        let M : J z Y := ⟨{w},mk (finite_singleton _) (singleton_subset_iff.mpr hmem)⟩
        have hum := hw (mem_image_of_mem x (show M ∈ D from finite_singleton _))
        rcases (hx.up _ _).mp hum with ⟨j,_,rfl⟩|he'
        · exact ((plan b).rank _ _ he).ne (hx.rank j)
        · obtain ⟨_,_,hle,hmiss⟩ := he'.resolve_left hzw {w} (by simp [M])
          exact hmiss _ (Finset.mem_singleton_self _) hle
      rcases (hx.up _ _).mp (hw (mem_image_of_mem x hk)) with ⟨j,_,rfl⟩|he
      · have hsub : T z Y ⊆ j.val := by
          intro v hv
          let M : J z Y := ⟨{v},mk (finite_singleton _) (singleton_subset_iff.mpr hv)⟩
          have hum := hw (mem_image_of_mem x (show M ∈ D from finite_singleton _))
          rcases (hx.up _ _).mp hum with ⟨l,hml,heq⟩|he'
          · obtain rfl := hx.injective heq
            exact (show M.val ⊆ _ from hml) (mem_singleton _)
          exact (outside M (finite_singleton _) he').elim
        exact (mem_Iio.mp j.property).not_ge hsub
      · exact outside K hk he
  obtain ⟨_,⟨K,hk,rfl⟩,hi⟩ := ho.2 _ (hn.image x) hd z hs hz
  have hf : K.val.Finite := hk
  obtain ⟨y,hy,hh⟩ := b.avoid hf.toFinset (fun w hw ↦
    (show w ∈ T z Y from (mem_Iio.mp K.property).le (hf.mem_toFinset.mp hw)).2)
  refine ⟨y,hy,ho.1 ((hx.up _ _).mpr (Or.inr (Or.inr ?_))) hi⟩
  exact fun _ h ↦ ⟨y,hy,le_rfl,fun w hw ↦ hh w (hf.mem_toFinset.mpr (h hw))⟩

end Fan

end TopologyByExample.HeDcpo

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.HeLimits
section _Consolidated_005

/-!
# Limits of families of parameter points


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


namespace Param

variable {s : ℚ} {α : Type} (f : Ultrafilter α)

/-- An ultrafilter picks out a unique value at every coordinate. -/
theorem array_choice (g : α → Data) : ∃ h : Data, ∀ i, ∀ᶠ r in (f : Filter α), g r i = h i := by
  have he (i : Coord) : ∃ S, ∀ᶠ r in (f : Filter α), g r i = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  exact ⟨fun i ↦ (he i).choose,fun i ↦ (he i).choose_spec⟩

variable (v : α → Param s)

/-- Limits may be taken coordinatewise on arrays and on upper sets. -/
theorem exists_lim : ∃ w : Param s, (∀ i, ∀ᶠ r in (f : Filter α), (v r).g i = w.g i) ∧
    ∀ y, y ∈ w.E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E := by
  obtain ⟨g,hg⟩ := array_choice f (fun r ↦ (v r).g)
  refine ⟨⟨g,{y | ∀ᶠ r in (f : Filter α), y ∈ (v r).E},?_,?_,?_,?_⟩,hg,fun _ ↦ Iff.rfl⟩
  · intro i
    obtain ⟨r,hr⟩ := (hg i).exists
    rw [← hr]
    exact (v r).ok i
  · intro x y hxy hx
    exact Eventually.mono hx fun r hr ↦ (v r).good.upper hxy hr
  · intro y hy
    obtain ⟨r,hr⟩ := Eventually.exists hy
    exact (v r).good.height y hr
  · intro y hy i hi
    obtain ⟨r,hr,hr'⟩ := (Eventually.and hy (hg i)).exists
    rw [← hr']
    exact (v r).good.fits y hr i hi

/-- The parameter obtained by taking coordinatewise limits. -/
def lim := (exists_lim f v).choose

theorem lim_g (i) : ∀ᶠ r in (f : Filter α), (v r).g i = (lim f v).g i :=
  (exists_lim f v).choose_spec.1 i

theorem lim_E (y) : y ∈ (lim f v).E ↔ ∀ᶠ r in (f : Filter α), y ∈ (v r).E :=
  (exists_lim f v).choose_spec.2 y

theorem lim_agree (y) : ∀ᶠ r in (f : Filter α), (y ∈ (v r).E ↔ y ∈ (lim f v).E) := by
  by_cases h : y ∈ (lim f v).E
  · exact ((lim_E f v _).mp h).mono fun _ hr ↦ iff_of_true hr h
  · exact (Ultrafilter.eventually_not.mpr (mt (lim_E f v _).mpr h)).mono fun _ hr ↦
      iff_of_false hr h

theorem avoid (y) (hy : ¬(lim f v).x ≤ y) : ∀ᶠ r in (f : Filter α), ¬(v r).x ≤ y := by
  apply Ultrafilter.eventually_not.mpr
  intro he
  simp only [fun q : Param s ↦ q.label.cone, Ultrafilter.eventually_or] at he
  rcases he with h|h
  · obtain ⟨q,rfl⟩ := h.exists
    have hh := h.mono fun _ hr ↦ x_injective hr
    have hq : lim f v = v q := by
      apply Param.ext
      · funext i
        obtain ⟨r,hr,h'⟩ := ((lim_g f v i).and hh).exists
        rw [← hr,h']
      · ext w
        obtain ⟨r,hr,h'⟩ := ((lim_agree f v w).and hh).exists
        rw [← hr,h']
    exact hy (congrArg x hq).le
  exact hy (((lim f v).label.cone y).mpr (Or.inr ((lim_E f v _).mpr h)))


/-- Information contributing to the marker bounds at coordinate i. -/
def mask (q : Param s) (i : Coord) : Finset (Letter i.2.2) :=
  if s = i.1 then Γ q.rank i.2.1 i.2.2 else q.g i

theorem mask_bound (q : Param s) (i) : (q.mask i).card ≤ width (p s) (weight i) := by
  unfold mask
  split
  · exact (marker_le _ i).trans (by have := margin s i; omega)
  exact q.ok i

theorem mask_cone (q : Param s) (i : Coord) (w) (hw : q.x ≤ w) (he : w.ht = i.1) :
    Γ w.rk i.2.1 i.2.2 ⊆ q.mask i := by
  rcases (q.label.cone w).mp hw with rfl|h
  · rw [mask, ite_eq_left (q.label.height.symm.trans he),q.label.rank]
  · rw [mask, ite_eq_right (fun e ↦ (q.good.height w h).ne (e.trans he.symm))]
    exact q.good.fits w h i he

/-- Under a common marker bound, any open neighbourhood of the limit must meet the
family. -/
theorem hits {a : Rank} (ha : (lim f v).rank < a) (hr : ∀ r, (v r).rank < a)
    (h : ∀ i : Coord, ∃ S : Finset (Letter i.2.2), S.card ≤ width (u s) (weight i) ∧
      (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧ (lim f v).mask i ⊆ S ∧ ∀ r, (v r).mask i ⊆ S)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  by_contra! hbad
  have b : Fan (lim f v).x (range (fun r ↦ (v r).x)) a := by
    constructor
    · rintro _ ⟨r,rfl⟩
      exact (v r).label.height.trans (lim f v).label.height.symm
    · rintro _ ⟨r,rfl⟩ he
      exact hbad r (ho.1 he hz)
    · rintro _ (rfl|⟨r,rfl⟩)
      · exact (lim f v).label.rank.trans_lt ha
      exact (v r).label.rank.trans_lt (hr r)
    · intro F hF
      have he : ∀ᶠ r in (f : Filter α), ∀ w ∈ (F : Set HeDcpo), ¬(v r).x ≤ w :=
        (eventually_all_finite F.finite_toSet).mpr fun w hw ↦ avoid f v w (hF w hw)
      obtain ⟨r,hr'⟩ := he.exists
      exact ⟨_,mem_range_self r,hr'⟩
    · intro i
      rw [(lim f v).label.height]
      obtain ⟨S,hS,ha',hw,hv⟩ := h i
      refine ⟨S,hS,ha',?_⟩
      rintro _ (rfl|⟨r,rfl⟩) y hy he
      · exact ((lim f v).mask_cone i y hy he).trans hw
      exact ((v r).mask_cone i y hy he).trans (hv r)
  obtain ⟨_,⟨r,rfl⟩,h'⟩ := b.hits ho hz
  exact hbad r h'


/-- At the parameter height we can budget for the new block, the limiting rank and
one further rank at once. At other heights we need only the array of the limit. -/
theorem base (w : Param s) (a b : Rank) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (p s) (weight i) ∧ (s = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧
      w.mask i ⊆ S ∧ (s = i.1 → Γ b i.2.1 i.2.2 ⊆ S) := by
  by_cases he : s = i.1
  · let m := fun r ↦ Γ r i.2.1 i.2.2
    refine ⟨m a ∪ (m w.rank ∪ m b),?_,fun _ ↦ Finset.subset_union_left,?_,
      fun _ ↦ Finset.subset_union_right.trans Finset.subset_union_right⟩
    · apply (Finset.card_union_le _ _).trans
      apply (add_le_add le_rfl (Finset.card_union_le _ _)).trans
      have ha : (m a).card ≤ _ := marker_le a i
      have hw : (m w.rank).card ≤ _ := marker_le w.rank i
      have hb : (m b).card ≤ _ := marker_le b i
      have := margin s i
      omega
    · rw [mask,ite_eq_left he]
      exact Finset.subset_union_left.trans Finset.subset_union_right
  exact ⟨w.mask i,w.mask_bound i,fun h ↦ (he h).elim,Finset.Subset.refl _,fun h ↦ (he h).elim⟩

theorem fixed_hits (hg : ∀ r, (v r).g = (lim f v).g)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim f v).x ∈ U) : ∃ r, (v r).x ∈ U := by
  obtain ⟨a,ha⟩ := later fun _ ↦ (lim f v).rank
  apply hits f v (ha 0) (fun r ↦ (rank_eq (hg r)).trans_lt (ha 0)) _ ho hz
  intro i
  obtain ⟨S,hS,hm,hw,_⟩ := (lim f v).base a a i
  refine ⟨S,hS.trans (width_mono (p_lt s).le _),hm,hw,fun r ↦ ?_⟩
  simpa only [mask, hg r, rank_eq (hg r)] using hw

end Param

end TopologyByExample.HeDcpo

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.HeDiagonal
section _Consolidated_006

/-!
# A diagonal argument for compactness of the parameter space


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


namespace Param

variable {s : ℚ}

private def budget (s : ℚ) (i : Coord) := width (u s - p s) (weight i) - 1

private theorem budget_small (s : ℚ) (n : ℕ) : {i | budget s i ≤ n}.Finite := by
  have hp := sub_pos.mpr (p_lt s)
  obtain ⟨m,hm⟩ := exists_nat_gt (((n : ℝ) + 2) / (u s - p s))
  apply (finite_weight m).subset
  intro i hi
  change weight i ≤ m
  by_contra! h
  have he : n + 2 ≤ ⌊(u s - p s) * weight i⌋₊ := by
    apply Nat.le_floor
    push_cast
    rw [mul_comm]
    exact ((div_lt_iff₀ hp).mp hm).le.trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h.le) hp.le)
  change 2 ^ ⌊(u s - p s) * weight i⌋₊ - 1 ≤ n at hi
  have := @Nat.lt_two_pow_self ⌊(u s - p s) * weight i⌋₊
  omega

private theorem budget_large (s : ℚ) (i : Coord) :
    (budget s i + 1) * width (p s) (weight i) ≤ width (u s) (weight i) := by
  have hp : 0 ≤ p s := by linarith [p_low s, ε_pos]
  have h := width_mul (sub_nonneg.mpr (p_lt s).le) hp (weight i)
  rw [sub_add_cancel] at h
  apply le_trans _ h
  apply Nat.mul_le_mul_right
  exact (Nat.sub_add_cancel (show 1 ≤ width (u s - p s) (weight i) by
    exact Nat.one_le_two_pow)).le

private def seqFilter := Ultrafilter.of (atTop : Filter ℕ)

private theorem seq_hits (v : ℕ → Param s)
    (hc : ∀ i, ∀ n ≥ budget s i, (v n).mask i = (v (budget s i)).mask i)
    {U : Set HeDcpo} (ho : IsOpen U) (hz : (lim seqFilter v).x ∈ U) :
    ∃ r, (v r).x ∈ U := by
  let w := lim seqFilter v
  obtain ⟨a,ha⟩ := later fun n ↦ max w.rank (v n).rank
  apply hits seqFilter v ((le_max_left _ _).trans_lt (ha 0))
    (fun n ↦ (le_max_right _ _).trans_lt (ha n)) _ ho hz
  intro i
  let k := budget s i
  obtain ⟨S,hS,hm,hw,hk⟩ := w.base a (v k).rank i
  have hsub : (v k).mask i ⊆ S := by
    by_cases hi : s = i.1
    · rw [mask,ite_eq_left hi]
      exact hk hi
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter v i).and
      ((eventually_ge_atTop k).filter_mono (Ultrafilter.of_le _))).exists
    rw [← hc i n he, mask, ite_eq_right hi,hn]
    simpa only [w,mask,ite_eq_right hi] using hw
  let D := (Finset.range k).biUnion fun n ↦ (v n).mask i
  refine ⟨D ∪ S,?_,fun e ↦ (hm e).trans Finset.subset_union_right,
    hw.trans Finset.subset_union_right,fun n ↦ ?_⟩
  · have hd : D.card ≤ k * width (p s) (weight i) := by
      apply Finset.card_biUnion_le.trans
      apply le_trans (Finset.sum_le_sum (fun n _ ↦ (v n).mask_bound i))
      simp
    apply (Finset.card_union_le _ _).trans
    apply (add_le_add hd hS).trans
    rw [← Nat.succ_mul]
    exact budget_large s i
  · rcases lt_or_ge n k with h|h
    · exact Finset.Subset.trans (fun _ hx ↦
        Finset.mem_biUnion.mpr ⟨n,Finset.mem_range.mpr h,hx⟩) Finset.subset_union_left
    rw [hc i n h]
    exact hsub.trans Finset.subset_union_right


variable {α : Type} (f : Ultrafilter α) (v : α → Param s)

private theorem approximate {U : Set HeDcpo} (ho : IsOpen U)
    (hbad : ∀ᶠ r in (f : Filter α), (v r).x ∉ U) (F : Finset HeDcpo) :
    ∃ q : Param s, q.g = (lim f v).g ∧ q.x ∉ U ∧
      ∀ y ∈ F, (y ∈ q.E ↔ y ∈ (lim f v).E) := by
  obtain ⟨m,hm⟩ := array_choice f (fun r ↦ (v r).mask)
  have hf := (eventually_all_finite F.finite_toSet).mpr fun y _ ↦ lim_agree f v y
  have hex (n : ℕ) := ((hbad.and hf).and
    ((eventually_all_finite (budget_small s n)).mpr fun i _ ↦
      (hm i).and (lim_g f v i))).exists
  choose r hr hr' using hex
  let q := fun n ↦ v (r n)
  refine ⟨lim seqFilter q,?_,?_,?_⟩
  · funext i
    obtain ⟨n,hn,he⟩ := ((lim_g seqFilter q i).and
      ((eventually_ge_atTop (budget s i)).filter_mono (Ultrafilter.of_le _))).exists
    exact hn.symm.trans (hr' n i he).2
  · intro h
    obtain ⟨n,hn⟩ := seq_hits q (fun i n he ↦
      (hr' n i he).1.trans (hr' _ i (le_refl (budget s i))).1.symm) ho h
    exact (hr n).1 hn
  · intro y hy
    obtain ⟨n,hn⟩ := (lim_agree seqFilter q y).exists
    exact hn.symm.trans ((hr n).2 y hy)

/-- The point assigned to the limiting parameter is a limit in the Scott topology. -/
theorem tendsto_x : Tendsto (fun r ↦ (v r).x) (f : Filter α) (𝓝 (lim f v).x) := by
  refine tendsto_nhds.mpr fun U ho hz ↦ ?_
  by_contra hn
  have hb : ∀ᶠ r in (f : Filter α), (v r).x ∉ U := Ultrafilter.eventually_not.mpr hn
  choose q hg hout he using approximate f v ho hb
  let μ := Ultrafilter.of (atTop : Filter (Finset HeDcpo))
  have heq : lim μ q = lim f v := by
    apply Param.ext
    · funext i
      obtain ⟨F,hF⟩ := (lim_g μ q i).exists
      rw [← hF,hg]
    · ext y
      obtain ⟨F,hF,hF'⟩ := ((lim_agree μ q y).and
        ((eventually_ge_atTop ({y} : Finset HeDcpo)).filter_mono (Ultrafilter.of_le _))).exists
      exact hF.symm.trans (he F y (hF' (Finset.mem_singleton_self _)))
  obtain ⟨F,hF⟩ := fixed_hits μ q (fun F ↦ by rw [heq,hg]) ho (heq.symm ▸ hz)
  exact hout F hF

end Param

end TopologyByExample.HeDcpo

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.HeChain
section _Consolidated_007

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
end _Consolidated_007

-- Source: TopologyByExample.Spaces.HeCompact
section _Consolidated_008

/-!
# Local compactness of He's dcpo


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


/-- The saturation of the points at a given parameter level avoiding a finite
set in their strict upper sets. -/
def K (s : ℚ) (F : Finset HeDcpo) := {y : HeDcpo |
  ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y}

theorem compact_K (s : ℚ) (F : Finset HeDcpo) : IsCompact (K s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ y in (f : Filter HeDcpo), y ∈ K s F := hf
  obtain ⟨_,v₀,_⟩ := he.exists
  let : Nonempty (Param s) := ⟨v₀⟩
  have hex (y) (hy : y ∈ K s F) : ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y := hy
  choose! v hv hv' using hex
  refine ⟨(Param.lim f v).x, ⟨Param.lim f v,?_,le_rfl⟩,?_⟩
  · intro w hw h
    obtain ⟨y,hy,hy'⟩ := (he.and ((Param.lim_E f v w).mp h)).exists
    exact hv y hy w hw hy'
  · change Tendsto id (f : Filter HeDcpo) _
    refine tendsto_nhds.mpr fun U ho hz ↦ ?_
    have ht := (Param.tendsto_x f v).eventually (ho.eventually_mem hz)
    exact (he.and ht).mono fun y hy ↦ ho.1 (hv' y hy.1) hy.2

theorem W_subset_K (s : ℚ) (F : Finset HeDcpo) : W s F ⊆ K s F := by
  intro y hy
  obtain ⟨v,hv⟩ := Param.above y hy.1
  exact ⟨v,fun w hw he ↦ hy.2 w hw (hv ▸ he : w ∈ Ici y),
    (v.label.cone y).mpr (Or.inr (hv.symm ▸ self_mem_Ici))⟩

/-- Finite exclusions suffice to put a compact neighbourhood inside a given open
neighbourhood. -/
theorem basis {U : Set HeDcpo} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ s F, z ∈ W s F ∧ K s F ⊆ U := by
  classical
  obtain ⟨s,hs,hsub⟩ := lower_level ho hz
  let A := {y | ¬z ≤ y}
  by_contra! hn
  have hex (F : Finset A) : ∃ v : Param s, (∀ w ∈ F, w.val ∉ v.E) ∧ v.x ∉ U := by
    have hw : z ∈ W s (F.image Subtype.val) := by
      refine ⟨hs,fun w hw ↦ ?_⟩
      obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hw
      exact y.property
    obtain ⟨y,⟨v,hv,hy⟩,hy'⟩ := not_subset.mp (hn s _ hw)
    exact ⟨v,fun w h ↦ hv w (Finset.mem_image_of_mem _ h),fun hu ↦ hy' (ho.1 hy hu)⟩
  choose v hv hv' using hex
  let f := Ultrafilter.of (atTop : Filter (Finset A))
  have he : (Param.lim f v).E ⊆ Ici z := by
    intro w hw
    by_contra h
    let y : A := ⟨w,h⟩
    obtain ⟨F,hF,hF'⟩ := (((Param.lim_E f v w).mp hw).and
      ((eventually_ge_atTop ({y} : Finset A)).filter_mono (Ultrafilter.of_le _))).exists
    exact hv F y (hF' (Finset.mem_singleton_self _)) hF
  obtain ⟨F,hF⟩ := ((Param.tendsto_x f v).eventually
    (ho.eventually_mem (hsub _ he))).exists
  exact hv' F hF

instance : LocallyCompactSpace HeDcpo where
  local_compact_nhds z U hu := by
    obtain ⟨V,hv,ho,hz⟩ := mem_nhds_iff.mp hu
    obtain ⟨s,F,hw,hk⟩ := basis ho hz
    exact ⟨K s F,mem_of_superset ((open_W s F).mem_nhds hw) (W_subset_K s F),
      hk.trans hv,compact_K s F⟩

end TopologyByExample.HeDcpo

end
end _Consolidated_008
