/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreEmptyComponent
public import TopologyByExample.Spaces.WeakProductTranspositions
public import TopologyByExample.Theorems.WeakProductMeagre
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Fixed points of homeomorphisms of mixed weak powers

With infinitely many active positions the part on those coordinates
admits a nontrivial group law. Translation there moves every tuple.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [Group G] [TopologicalSpace G] {L : Set I}

theorem fixed_point_free [IsTopologicalGroup G] (h : L.Infinite) :
    ¬HomeomorphismFixedPointProperty (Mixed G L) := by
  let J := L ∪ (∅ : Set I)
  let e := separateParts J (base G L)
  obtain ⟨i, hi⟩ := h.nonempty
  have : Nontrivial (Part (base G L) J) :=
    (coord_surjective (b := fun k : J ↦ base G L k.val) ⟨i, .inl hi⟩).nontrivial
  have hgroup : AdmitsTopologicalGroupStructure (Part (base G L) J) :=
    large_part h finite_empty
  obtain ⟨_, _⟩ := hgroup.out
  obtain ⟨a, ha⟩ := exists_ne (1 : Part (base G L) J)
  let f := (Homeomorph.mulLeft a).prodCongr (Homeomorph.refl (Part (base G L) Jᶜ))
  intro hp
  obtain ⟨x, hx⟩ := hp.out ((e.trans f).trans e.symm)
  have he : f (e x) = e x := e.symm_apply_eq.mp hx
  exact ha (mul_right_cancel ((congrArg Prod.fst he).trans (one_mul (e x).1).symm))

variable [Nontrivial G] [PreconnectedSpace G]

theorem fixed_point (h : L.Finite) : HomeomorphismFixedPointProperty (Mixed G L) :=
  ⟨fun f ↦ ⟨emptyTuple G h, fixed_empty_tuple h f⟩⟩

theorem fixed_point_iff [IsTopologicalGroup G] :
    HomeomorphismFixedPointProperty (Mixed G L) ↔ L.Finite :=
  ⟨fun h ↦ Classical.byContradiction fun hi ↦ fixed_point_free hi h, fixed_point⟩

theorem not_open_orbits [Infinite I] (h : L.Finite) : ¬OpenOrbitsSpace (Mixed G L) := by
  intro ho
  have he : {y : Mixed G L | ∃ f : Mixed G L ≃ₜ Mixed G L, f (emptyTuple G h) = y} =
      {emptyTuple G h} := by
    ext y
    exact ⟨fun ⟨f, hf⟩ ↦ hf.symm.trans (fixed_empty_tuple h f),
      fun hy ↦ ⟨Homeomorph.refl _, (mem_singleton_iff.mp hy).symm⟩⟩
  have hu := ho.out (emptyTuple G h)
  rw [he] at hu
  exact no_isolated ⟨_, hu⟩

end TopologyByExample.WeakProduct.Switch
