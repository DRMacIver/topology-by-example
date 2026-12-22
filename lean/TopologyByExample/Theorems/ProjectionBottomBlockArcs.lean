/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomBlockMarks

/-!
# Lifting injective paths through finite fibres

An injective path downstairs lifts with any given endpoint values.
For two endpoints over the same point take a nonconstant injective
path and return over its trace on a disjoint sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection.Block

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem lift_arc (hf : IsInducing f) {a : Y → X} (ha : Function.RightInverse a f)
    {x y : X} {u v : Y} (hx : f x = u) (hy : f y = v)
    {p : Path u v} (hp : Function.Injective p) :
    ∃ q : Path x y, Function.Injective q ∧ (∀ t, f (q t) = p t) ∧
      ∀ t, t ≠ 0 → t ≠ 1 → q t = a (p t) := by
  classical
  let g (t : unitInterval) := if t = 0 then x else if t = 1 then y else a (p t)
  have eq (t : unitInterval) : f (g t) = p t := by
    unfold g
    split_ifs with h h
    · rw [hx, h, p.source]
    · rw [hy, h, p.target]
    exact ha _
  have hg : Continuous g := by
    rw [hf.continuous_iff, show f ∘ g = p from funext eq]
    exact p.continuous
  let q : Path x y := ⟨⟨g, hg⟩, by simp [g], by simp [g]⟩
  refine ⟨q, fun s t h ↦ hp ((eq s).symm.trans ((congrArg f h).trans (eq t))), eq, ?_⟩
  intro t ht ht'
  change g t = _
  simp [g, ht, ht']

private theorem two_sheets [InjectivelyPathConnectedSpace Y] [Nontrivial Y]
    (hf : IsInducing f) (a b : Y → X)
    (ha : Function.RightInverse a f) (hb : Function.RightInverse b f)
    (hne : ∀ y, a y ≠ b y) : InjectivelyPathConnectedSpace X := by
  constructor
  intro x y hxy
  by_cases h : f x = f y
  · obtain ⟨z, hz⟩ := exists_ne (f x)
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hz.symm
    obtain ⟨q, hq, he, hq'⟩ := lift_arc hf ha (rfl : f x = _) (ha z) hp
    obtain ⟨r, hr, he', hr'⟩ := lift_arc hf hb h.symm (ha z) hp
    refine ⟨q.trans r.symm, injective_trans hq (hr.comp unitInterval.symm_bijective.injective)
      (fun s t hst ↦ ?_)⟩
    have ht : s = unitInterval.symm t := hp
      ((he s).symm.trans ((congrArg f hst).trans (he' _)))
    have hs : q s = r s := hst.trans (congrArg r ht.symm)
    by_cases h₀ : s = 0
    · exact (hxy (by simpa [h₀] using hs)).elim
    by_cases h₁ : s = 1
    · rw [h₁, q.target]
    rw [hq' _ h₀ h₁, hr' _ h₀ h₁] at hs
    exact (hne _ hs).elim
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ h
  obtain ⟨q, hq, _⟩ := lift_arc hf ha (rfl : f x = _) (rfl : f y = _) hp
  exact ⟨q, hq⟩

private theorem distinct (x : Space) : sheet false x ≠ sheet true x := by
  intro h
  have : (0 : ℕ) = 1 := congrArg (fun z : Marked ↦ z.2.val) h
  contradiction

instance : Nontrivial Marked := ⟨_, _, distinct Space.hub⟩

instance : Nontrivial Space := ⟨Space.hub, Space.arm 0 0, by simp⟩

theorem marked_arcs : InjectivelyPathConnectedSpace Marked := by
  have := arcs
  exact two_sheets induces (sheet false) (sheet true) (proj_sheet _) (proj_sheet _) distinct

private theorem open_nontrivial {V : Set Space} (hv : IsOpen V) {x : Space} (hx : x ∈ V) :
    Nontrivial V := by
  by_contra! hs
  have he : V = {x} := Subset.antisymm (fun y hy ↦
    congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hx⟩)) (singleton_subset_iff.mpr hx)
  rw [he] at hv
  have he' := IsClopen.eq_univ ⟨isClosed_singleton, hv⟩ (singleton_nonempty _)
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set Space) from he'.symm ▸ mem_univ y)

theorem marked_local_arcs : LocallyInjectivelyPathConnectedSpace Marked := by
  have := local_arcs
  constructor
  intro x U hu hx
  obtain ⟨V, hv, rfl⟩ := induces.isOpen_iff.mp hu
  obtain ⟨W, hw, hxw, hs, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (proj x) V hv hx
  refine ⟨proj ⁻¹' W, hw.preimage induces.continuous, hxw, preimage_mono hs, ?_⟩
  have := open_nontrivial hw hxw
  let a (b : Bool) (z : W) : ↥(proj ⁻¹' W) := ⟨sheet b z.val, z.prop⟩
  exact two_sheets (induces.restrict (show MapsTo proj (proj ⁻¹' W) W from fun _ h ↦ h))
    (a false) (a true) (fun _ ↦ rfl) (fun _ ↦ rfl) (fun z h ↦ distinct z (congrArg Subtype.val h))

theorem extended_arcs : LocallyInjectivelyPathConnectedSpace (OpenExtension Marked) := by
  have := marked_arcs
  have := marked_local_arcs
  exact Bottom.extensionArcs

end TopologyByExample.IndependentProjection.Block
