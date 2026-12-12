/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeOrder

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
