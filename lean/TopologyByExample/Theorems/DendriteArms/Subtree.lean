/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Directions

/-!
# Changing a dendrite by pruning subtrees

An embedding into a dendrite preserves and reflects betweenness. An entire
direction retained by a subdendrite retains its branches. If only a chain
of points in the direction is kept, it has no branches there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [DendriteC2.Tree X] [DendriteC2.Tree Y] {p x y : X}

/-- Continuous injections between dendrites preserve and reflect betweenness. -/
theorem arc_embedding {f : X → Y} (hf : Continuous f) (hi : Injective f) (p x y : X) :
    f p ∈ arcHull (f x) (f y) ↔ p ∈ arcHull x y := by
  by_cases he : x = y
  · subst y
    simp only [arcHull_self, mem_singleton_iff, hi.eq_iff]
  obtain ⟨g, hg⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ he
  rw [← range_eq_arcHull DendriteC2.Tree.noCircle g hg,
    ← range_eq_arcHull DendriteC2.Tree.noCircle (g.map hf) (hi.comp hg)]
  exact ⟨fun ⟨t, h⟩ ↦ ⟨t, hi h⟩, fun ⟨t, h⟩ ↦ ⟨t, congrArg f h⟩⟩

/-- Every ramification point remains a ramification point on embedding. -/
theorem branch_embedding {f : X → Y} (hf : Continuous f) (hi : Injective f)
    (hp : p ∈ branches X) : f p ∈ branches Y := by
  obtain ⟨z, hz, hpair⟩ := hp
  exact ⟨f ∘ z, fun i ↦ hi.ne (hz i), fun i j h ↦
    (arc_embedding hf hi _ _ _).mpr (hpair h)⟩

omit [DendriteC2.Tree X] in
/-- A point admits a simple arm if a direction avoids all branching. -/
theorem hasArm_iff (p : X) :
    HasArm p ↔ ∃ x, x ≠ p ∧ ∀ y ∈ side p x, y ∉ branches X := by
  constructor
  · rintro ⟨D, hd⟩
    obtain ⟨x, hx⟩ := D.nonempty
    refine ⟨x, Direction.ne hx, fun y hy hb ↦ hd ⟨y, ?_, hb⟩⟩
    rwa [Direction.eq_side hx]
  · rintro ⟨x, hx, h⟩
    exact ⟨dir hx, fun ⟨y, hy, hb⟩ ↦ h y hy hb⟩

private theorem map_arm (e : X ≃ₜ Y) (h : HasArm p) : HasArm (e p) := by
  obtain ⟨x, hx, hs⟩ := (hasArm_iff _).mp h
  apply (hasArm_iff _).mpr
  refine ⟨e x, e.injective.ne hx, fun y hy hb ↦ ?_⟩
  obtain ⟨z, rfl⟩ := e.surjective y
  exact hs z ((MonotoneOnto.of_homeomorph e).of_side hy) ((branch_homeomorph e z).mp hb)

/-- Existence of a simple direction is a homeomorphism invariant. -/
theorem hasArm_homeomorph (e : X ≃ₜ Y) (p : X) : HasArm (e p) ↔ HasArm p :=
  ⟨fun h ↦ by simpa using map_arm e.symm h, map_arm e⟩

variable {K : Set X} [DendriteC2.Tree K] {u v w : K}

/-- Betweenness in a subdendrite is the restriction of betweenness. -/
theorem arc_subtype (u v w : K) : u.val ∈ arcHull v.val w.val ↔ u ∈ arcHull v w :=
  arc_embedding continuous_subtypeVal Subtype.val_injective u v w

/-- Direction membership in a subdendrite is the restriction of the ambient relation. -/
theorem side_subtype (u v w : K) : u.val ∈ side v.val w.val ↔ u ∈ side v w := by
  rw [side_iff, side_iff, arc_subtype]

/-- An entire retained direction still branches at each of its old branch points. -/
theorem retained_branch {D : Direction u.val} (hv : v.val ∈ D.val) (hd : D.val ⊆ K)
    (hb : v.val ∈ branches X) : v ∈ branches K := by
  obtain ⟨a, b, ha, hb, hab, hua, hub⟩ := two_away hb u.val
  let x : K := ⟨a, hd (Direction.descendant hv hua)⟩
  let y : K := ⟨b, hd (Direction.descendant hv hub)⟩
  exact branch_of_three (a := u) (b := x) (c := y)
    (fun e ↦ Direction.ne hv (congrArg Subtype.val e.symm))
    (fun e ↦ ha (congrArg Subtype.val e)) (fun e ↦ hb (congrArg Subtype.val e))
    ((arc_subtype _ _ _).mp hua) ((arc_subtype _ _ _).mp hub) ((arc_subtype _ _ _).mp hab)

/-- A direction trimmed to part of an initial arc contains no remaining branch. -/
theorem trimmed_nonbranch {D : Direction u.val} (hv : v.val ∈ D.val)
    {t : X} (hd : ∀ x ∈ D.val, x ∈ K → x ∈ arcHull u.val t) : v ∉ branches K := by
  intro hb
  obtain ⟨a, b, ha, hb, hab, hua, hub⟩ := two_away hb u
  have hda := Direction.descendant hv ((arc_subtype _ _ _).mpr hua)
  have hdb := Direction.descendant hv ((arc_subtype _ _ _).mpr hub)
  have he := Under.chain (r := u.val) (z := t) (x := a.val) (y := b.val)
    (hd _ hda a.property) (hd _ hdb b.property)
  rcases he with he | he
  · exact ha (first_last ((arc_subtype a u b).mp he) hua hab).symm
  · rw [arcHull_comm] at hab
    exact hb (first_last ((arc_subtype b u a).mp he) hub hab).symm

private theorem side_in_dir {D : Direction p} (hq : x ∈ D.val) (hs : p ∉ side x y)
    {z} (hz : z ∈ side x y) : z ∈ D.val := by
  have he : x ∈ arcHull p y := by
    rw [arcHull_comm]
    exact by_contra fun hn ↦ hs (side_iff.mpr hn)
  exact Direction.descendant hq (DendriteC2.separates he hz)

/-- In a retained direction at a branch point, the simple-arm test is
unchanged at every point of the direction. -/
theorem retained_arm {D : Direction u.val} (hv : v.val ∈ D.val) (hd : D.val ⊆ K)
    (hu : u ∈ branches K) : HasArm v ↔ HasArm v.val := by
  rw [hasArm_iff, hasArm_iff]
  constructor
  · rintro ⟨x, hx, he⟩
    have hn : u.val ∉ side v.val x.val := fun h ↦ he u ((side_subtype _ _ _).mp h) hu
    refine ⟨x.val, fun e ↦ hx (Subtype.ext e), fun z hz hb ↦ ?_⟩
    have hzd := side_in_dir hv hn hz
    let w : K := ⟨z, hd hzd⟩
    exact he w ((side_subtype w _ _).mp hz) (retained_branch hzd hd hb)
  · rintro ⟨x, hx, he⟩
    have hbu := branch_embedding continuous_subtypeVal Subtype.val_injective hu
    have hn : u.val ∉ side v.val x := fun h ↦ he _ h hbu
    let w : K := ⟨x, hd (side_in_dir hv hn (side_self hx))⟩
    exact ⟨w, fun e ↦ hx (congrArg Subtype.val e), fun z hz hb ↦
      he z.val ((side_subtype _ _ _).mpr hz)
        (branch_embedding continuous_subtypeVal Subtype.val_injective hb)⟩

end TopologyByExample.DendriteArms
