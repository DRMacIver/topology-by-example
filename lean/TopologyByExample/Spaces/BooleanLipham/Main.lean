/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Dense
public import TopologyByExample.Spaces.BooleanLipham.Recursion
public import TopologyByExample.Spaces.BooleanLipham.Rigidity
public import TopologyByExample.Spaces.BooleanLipham.Size
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.BooleanWall.Existence

/-!
# A uniquely homogeneous biconnected Boolean group

Under cov(ℳ) = 𝔠 one group gives a positive answer to both existence
questions. Its only continuous injective self-maps are translations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

omit [AddCommGroup X] in
private theorem separates [PolishSpace X] (x y : X) (h : x ≠ y) :
    ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y := by
  let := metrizableSpaceMetric X
  refine ⟨fun z ↦ dist z x, continuous_id.dist continuous_const, ?_⟩
  change dist x x ≠ dist y x
  rw [dist_self]
  exact (dist_pos.mpr h.symm).ne

/-- The category hypothesis allows a biconnected group of exponent two.
Every continuous injection of this group into itself is a translation. -/
theorem exists_group (hm : meagreCoveringNumber = 𝔠) :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : AddCommGroup G), IsTopologicalAddGroup G ∧
      T2Space G ∧ Nontrivial G ∧ BiconnectedSpace G ∧ (∀ x : G, x + x = 0) ∧
      ¬HasDispersionPoint G ∧ UniquelyHomogeneousSpace G ∧ SeparableSpace G ∧ #G = 𝔠 ∧
      ∀ e : G → G, Injective e → Continuous e → ∀ x, e x = x + e 0 := by
  obtain ⟨Y,ag,t,tg,pol,cn,lc,g,h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := BooleanWall.exists_group
  have w : Wall g := ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩
  obtain ⟨d,m,hd,ht,hw⟩ := seed_exists w
  obtain ⟨D,hD,_,hb⟩ := exists_countable_basis Y
  obtain ⟨T,hs⟩ := tasks hd hD
  obtain ⟨p,hp⟩ := process_exists w hm hd hw hD T
  let G := built d p univ
  have hcard : #G = 𝔠 := hp.size w
  have : Infinite G := aleph0_le_mk_iff.mp (aleph0_lt_continuum.le.trans_eq hcard.symm)
  have hr (e : G → G) := hp.rigid w hs hb hd e
  refine ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    biconnected_of_trace w.cont separates (hp.trace w ht) (hp.rich w) (hp.connected hs hd),
    fun x ↦ Subtype.ext (twice_fun w x.val), ?_, ?_, separable hd p, hcard, hr⟩
  · intro h
    have : HomogeneousSpace G := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), add_sub_cancel x y⟩⟩
    exact not_subsingleton G PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton
  · exact VanMillProfile.uniquelyHomogeneous fun e ↦ ⟨e 0, hr e e.injective e.continuous⟩

end TopologyByExample.BooleanLipham
