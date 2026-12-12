/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeBlocks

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
