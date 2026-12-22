/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBranchSites
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import all TopologyByExample.Theorems.ArtinianBranchActions
import all TopologyByExample.Theorems.ArtinianMarkedMotionBranch

/-!
# Moving marked closed points in an unbounded extension

Put a branch at every marked closed point of a finite space.
The marked closed points retain their separation relations and each
becomes a cut point. This provides a witness to failure of
pseudonormality irrespective of the sizes of the unmarked fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open Branches InfiniteBase

universe u

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
  {P : X → Prop} {H D C A : Prop}

/-- Moving marks in which a marked closed point shares a generisation
with another closed point, and witnesses the cut test if needed. -/
structure ClosedMotion (P : X → Prop) (H D C : Prop) : Prop
    extends Marks P True True H D C where
  /-- A closed point that will remain a singleton even after erasing
  the marks at the isolated points. -/
  pair : ∃ x b c : X, x ⤳ b ∧ x ⤳ c ∧ IsClosed ({b} : Set X) ∧
    IsClosed ({c} : Set X) ∧ c ≠ b ∧ P b ∧ (C → ¬IsPreconnected ({b}ᶜ : Set X))

/-- The closed points carrying a mark. -/
abbrev Sites (P : X → Prop) := {x : X // IsClosed ({x} : Set X) ∧ P x}

/-- The unbounded extension with one branch at each marked closed point. -/
abbrev SiteExtension (P : X → Prop) (T : Type u) :=
  Branches (Subtype.val : Sites P → X) T

/-- The new joints and all points of the new branches are marked. -/
@[expose] def extendedMarks (P : X → Prop) : SiteExtension P T → Prop := branchMarks P

/-- Distinct closed points cannot be comparable. -/
theorem sites_incomparable (i j : Sites P) (h : i.val ⤳ j.val) : i = j :=
  Subtype.ext (show j.val = i.val from h.mem_closed i.property.1 (mem_singleton _)).symm

private theorem site_cut (i : Sites P) {y : X} (hy : y ≠ i.val) :
    ¬IsPreconnected ({old i.val}ᶜ : Set (SiteExtension P T)) := by
  let U := branch (Subtype.val : Sites P → X) T i
  let V := (insert (old i.val) U)ᶜ
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · have he : old ⁻¹' V = ({i.val} : Set X)ᶜ := by ext; simp [V, U]
      rw [he]
      exact i.property.1.isOpen_compl
    · intro j
      by_cases hj : j = i
      · subst j
        rw [show tip i ⁻¹' V = ∅ from by ext; simp [V, U]]
        exact isOpen_empty
      rw [show tip j ⁻¹' V = univ from by ext; simp [V, U, hj]]
      exact isOpen_univ
    · intro j
      simp only [V, U, mem_compl_iff, mem_insert_iff, old.injEq, old_not_branch,
        joint_branch, or_false]
      rintro h (he | he)
      · contradiction
      exact h (by rw [he])
    intro j t
    simp [V, U]
  intro hp
  obtain ⟨w, -, hw, h⟩ := hp U V (open_branch _) hv
    (fun z hz ↦ or_iff_not_imp_left.mpr fun hn ↦ not_or.mpr ⟨hz, hn⟩)
    ⟨joint i, by simp, by simp [U]⟩ ⟨old y, by simp [hy], by simp [V, U, hy]⟩
  exact h (Or.inr hw)

private theorem closed_old (x : X) :
    IsClosed ({old x} : Set (SiteExtension P T)) ↔ IsClosed ({x} : Set X) := by
  rw [← image_singleton, ← old_closed.isClosed_iff_image_isClosed]

private theorem closed_sites (ht : ¬HasClosedPoint T) (z : SiteExtension P T)
    (hz : IsClosed ({z} : Set (SiteExtension P T))) : ∃ x, z = old x ∧ IsClosed ({x} : Set X) := by
  cases z with
  | old x => exact ⟨x, rfl, (closed_old x).mp hz⟩
  | joint i =>
    have he : (old i.val : SiteExtension P T) = joint i :=
      (to_mark i).mem_closed hz (mem_singleton _)
    contradiction
  | tip i t => exact (tip_unbounded ht i t _ specializes_rfl hz).elim

private theorem move_sites (f : Motion P A True H D C) :
    ∃ e : SiteExtension P T ≃ₜ SiteExtension P T, e ≠ Homeomorph.refl _ ∧
      (∀ z, extendedMarks P (e z) ↔ extendedMarks P z) ∧
      ∀ z, extendedMarks P z → e z ≠ z := by
  obtain ⟨g, hg, hp, hm⟩ := f.move
  let s : Equiv.Perm (Sites P) := g.toEquiv.subtypeEquiv
    (fun x ↦ (and_congr (endpoint_image g x).2 (hp x)).symm)
  have hs (i : Sites P) : g i.val = (s i).val := rfl
  have hk := branch_equal (T := T) sites_incomparable g s hs
  refine ⟨Branches.action g s hs, ?_, ?_, fun z hz h ↦ hm _ hz ((hk z).2.mp h)⟩
  · intro he
    exact hg (Homeomorph.ext fun x ↦ (hk (old x)).2.mp (DFunLike.congr_fun he _))
  intro z
  exact (show P (project (Branches.action g s hs z)) ↔ P (project z) from
    by rw [(hk z).1, hp])

/-- A marked closed attachment point survives as a marked closed cut. -/
theorem extended_motion [PreconnectedSpace X] (f : Motion P A True H D C)
    (ht : ¬HasClosedPoint T) :
    ClosedMotion (extendedMarks (T := T) P) H D True := by
  obtain ⟨x, b, c, h₁, h₂, hb, hc, hn, hp⟩ := f.low
  let i : Sites P := ⟨b, hb, hp trivial⟩
  have hcut : ¬IsPreconnected ({old b}ᶜ : Set (SiteExtension P T)) := site_cut i hn
  obtain ⟨u, hu⟩ := f.omitted
  refine ⟨⟨⟨old u, hu⟩, move_sites f, ⟨joint i, open_joint _, ?_, fun _ ↦ hp trivial⟩,
    fun _ _ _ ↦ trivial, iff_of_true ⟨old b, (closed_old _).mpr hb, hp trivial⟩ trivial,
    ?_, ?_, iff_of_true ⟨Branches.preconnected, old b, hcut, hp trivial⟩ trivial⟩,
    old x, old b, old c, h₁.map old_closed.continuous, h₂.map old_closed.continuous,
    (closed_old _).mpr hb, (closed_old _).mpr hc, mt old.inj hn, hp trivial, fun _ ↦ hcut⟩
  · intro hj
    have he : (old i.val : SiteExtension P T) = joint i :=
      (to_mark i).mem_closed hj (mem_singleton _)
    contradiction
  · rw [← f.cwh]
    constructor
    · intro h x y z hx hz hy py hc pz
      exact old.inj (h (old x) _ _ (hx.map old_closed.continuous) (hz.map old_closed.continuous)
        ((closed_old _).mpr hy) py ((closed_old _).mpr hc) pz)
    intro h x y z hx hz hy py hc pz
    obtain ⟨b, rfl, hb⟩ := closed_sites ht y hy
    obtain ⟨d, rfl, hd⟩ := closed_sites ht z hc
    exact congrArg old (h (project x) b d (hx.map continuous_project) (hz.map continuous_project)
      hb py hd pz)
  rw [← f.kernel]
  constructor
  · exact fun h x hx ↦ h (old x) ((closed_old _).mpr hx)
  intro h z hz
  obtain ⟨x, rfl, hx⟩ := closed_sites ht z hz
  exact h x hx

end TopologyByExample.MarkedFibres.Moving
