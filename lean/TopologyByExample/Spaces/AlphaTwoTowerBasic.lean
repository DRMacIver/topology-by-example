/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairBoolean
public import TopologyByExample.Theorems.CpTargetProducts
public import TopologyByExample.Theorems.PolishSpacesExamples
import all TopologyByExample.Theorems.GammaPairBoolean

/-!
# Okunev's Boolean group over a γ-set

A finite list of values is realized by a finite-coordinate function,
so the group is dense in the full compact product. On a γ-set the
group and every countable power are strictly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha.TowerGroup

open GammaPair SelectionPrinciples OpenProblems.Solutions.OkunevProduct

variable {B : Set Bits}

/-- Every element has order dividing two. -/
theorem boolean (f : Hgrp B) : f + f = 0 := by
  refine Subtype.ext (funext fun b ↦ ?_)
  exact (by decide : ∀ z : ZMod 2, z + z = 0) (f.val b)

/-- Pointwise addition makes this a topological group. -/
theorem group (B : Set Bits) : AdmitsTopologicalGroupStructure (Hgrp B) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- Every assignment of values on a finite set extends to a group element. -/
theorem dense (B : Set Bits) : Dense (Hgrp B : Set (B → ZMod 2)) := by
  classical
  intro f
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨s, hs⟩ := exists_finset_of_mem_nhds hu
  let P := (s.filter fun b ↦ f b = 1).image Subtype.val
  let Q := (s.filter fun b ↦ f b = 0).image Subtype.val
  obtain ⟨N, S, hp, hq⟩ := exists_cyl (P := P) (Q := Q) fun x hx hx' ↦ by
    obtain ⟨p, hP, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨q, hQ, he⟩ := Finset.mem_image.mp hx'
    obtain rfl := (Subtype.ext he : q = p)
    exact one_ne_zero ((Finset.mem_filter.mp hP).2.symm.trans (Finset.mem_filter.mp hQ).2)
  let g (x : Bits) : ZMod 2 := if x ∈ cyl N S then 1 else 0
  have hg : g ∈ LC := by
    refine ⟨N, fun x y h ↦ ?_⟩
    have he : (fun k : Fin N ↦ x k) = fun k : Fin N ↦ y k := funext fun k ↦ h _ k.isLt
    have hi : x ∈ cyl N S ↔ y ∈ cyl N S := by
      change (fun k : Fin N ↦ x k) ∈ S ↔ (fun k : Fin N ↦ y k) ∈ S
      rw [he]
    simp only [g, hi]
  refine ⟨resB B g, hs _ (fun b hb ↦ ?_), AddSubgroup.mem_map_of_mem _ hg⟩
  change g b.val = f b
  rcases (by decide : ∀ z : ZMod 2, z = 0 ∨ z = 1) (f b) with h | h
  · have hx := hq _ (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hb, h⟩))
    exact (ite_eq_right hx).trans h.symm
  have hx := hp _ (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hb, h⟩))
  exact (ite_eq_left hx).trans h.symm

/-- The topology is induced by the space of continuous two-valued functions. -/
theorem induced (B : Set Bits) :
    ∃ f : Hgrp B → PointwiseFunctionSpace B (ZMod 2), IsEmbedding f := by
  let e (f : Hgrp B) : PointwiseFunctionSpace B (ZMod 2) := ⟨⟨f.val, continuous_member f⟩⟩
  exact ⟨e, PointwiseFunctionSpace.isEmbedding_toFun.isInducing.of_comp_iff.mp
    IsInducing.subtypeVal, fun g h he ↦ Subtype.ext (congrArg PointwiseFunctionSpace.toFun he)⟩

/-- Strict selection for the group over a γ-set. -/
theorem strict (hB : GerlitsNagy B) : StrictlyFrechetUrysohn (Hgrp B) := by
  obtain ⟨f, hf⟩ := induced B
  have : Develop.Developable (ZMod 2) := Develop.metric
  exact (PointwiseFunctionSpace.strict_of_gerlitsNagy hB).inducing hf.isInducing

/-- The same assertion holds on every countable power. -/
theorem strict_power (hB : GerlitsNagy B) (ι : Type*) [Countable ι] :
    StrictlyFrechetUrysohn (ι → Hgrp B) := by
  obtain ⟨f, hf⟩ := induced B
  have : Develop.Developable (ZMod 2) := Develop.metric
  exact (PointwiseFunctionSpace.strict_pi_of_gerlitsNagy (Y := fun _ : ι ↦ ZMod 2)
    hB).inducing (IsEmbedding.piMap fun _ : ι ↦ hf).isInducing

end TopologyByExample.Alpha.TowerGroup
