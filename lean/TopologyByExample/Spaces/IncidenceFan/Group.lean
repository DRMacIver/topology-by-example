/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceFan.Restriction
public import TopologyByExample.Spaces.IncidenceFan.Action
public import TopologyByExample.Spaces.IncidenceFan.Diagonal
public import TopologyByExample.Spaces.IncidenceFan.Compact
import all TopologyByExample.Spaces.IncidenceActions

/-!
# Homeomorphisms of the incidence fan

A homeomorphism is determined by the image of one leaf. Every translation
on the incidence space extends to the fan, so these are exactly the
translations of the Boolean square, with the tip fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IncidenceFan

open Space Spaces.Incidence

private theorem determine (x : X) :
    Function.Injective (fun f : Space ≃ₜ Space ↦ f (leaf x)) := by
  intro f g h
  obtain ⟨a, ha⟩ := shift_form model.sharp (restrict f)
  obtain ⟨b, hb⟩ := shift_form model.sharp (restrict g)
  have hx : restrict f x = restrict g x :=
    leaf.inj (by rw [← map_leaf, ← map_leaf]; exact h)
  have he : a = b := mul_right_cancel ((ha x).symm.trans (by rw [hx, hb]))
  have heq : restrict f = restrict g := Homeomorph.ext fun y ↦
    Point.ext ((ha y).trans (by rw [he, hb]))
  ext z
  cases z with
  | base x => rw [map_base, map_base, heq]
  | leaf x => rw [map_leaf, map_leaf, heq]
  | tip => rw [map_tip, map_tip]

/-- The image of a single leaf determines a homeomorphism. -/
theorem countableGroup : CountableHomeomorphismGroup Space := by
  have h : Function.Injective (fun f : Space ≃ₜ Space ↦ (restrict f ⟨1⟩).val) := by
    intro f g he
    apply determine ⟨1⟩
    dsimp only
    rw [map_leaf, map_leaf, Point.ext he]
  exact ⟨h.countable⟩

/-- The restrictions are translations on an abelian group. -/
theorem comm : AbelianHomeomorphismGroup Space := by
  refine ⟨fun f g ↦ ?_⟩
  have h := (model.comm mul_comm).out (restrict f) (restrict g)
  apply determine ⟨1⟩
  dsimp only
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, map_leaf, map_leaf, map_leaf, map_leaf]
  exact congrArg leaf (DFunLike.congr_fun h ⟨1⟩)

/-- Every homeomorphism has square the identity. -/
theorem torsionGroup : TorsionHomeomorphismGroup Space := by
  refine ⟨fun f ↦ ⟨2, by decide, ?_⟩⟩
  have hf : f.trans f = Homeomorph.refl Space := by
    apply determine ⟨1⟩
    dsimp only
    rw [Homeomorph.trans_apply, map_leaf, map_leaf, Homeomorph.refl_apply]
    obtain ⟨a, ha⟩ := shift_form model.sharp (restrict f)
    have hi : a⁻¹ = a := Prod.ext (neg_two a.1) (neg_two a.2)
    congr 1
    apply Point.ext
    have hh : a * a = 1 := by simpa only [hi] using inv_mul_cancel a
    rw [ha, ha, ← mul_assoc, hh, one_mul]
  exact funext fun z ↦ DFunLike.congr_fun hf z

/-- Every homeomorphism fixes the tip. -/
theorem fixed : HomeomorphismFixedPointProperty Space :=
  ⟨fun f ↦ ⟨tip, map_tip f⟩⟩

/-- The compact-open topology on the group is discrete. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let x : X := ⟨1⟩
  have hd : DiscreteTopology (Space ≃ₜ Space) := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro f
    have ho : IsOpen ({f (leaf x)} : Set Space) := by
      rw [map_leaf]
      exact ⟨by simp [preimage], by simp, by simp⟩
    have he : Continuous (fun g : Space ≃ₜ Space ↦ g (leaf x)) :=
      (continuous_eval_const (leaf x) (F := C(Space, Space))).comp
        (show Continuous (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) from
          continuous_induced_dom)
    have hm := ho.preimage he
    rwa [show (fun g : Space ≃ₜ Space ↦ g (leaf x)) ⁻¹' {f (leaf x)} = {f} by
      ext g; exact (determine x).eq_iff] at hm
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.IncidenceFan
