/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitHidden
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Doubling isolated fibres with all closed points marked

The complement of the moving set may consist entirely of nonclosed
points. When infinite, it still has a nonisolated member. This allows
an arbitrary infinite size away from the isolated and marked points
while retaining the D-space test of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] {P : X → Prop} {B H C : Prop}

/-- When every closed point is marked and infinitely many points are
omitted, double the isolated fibres and enlarge all other omitted fibres. -/
theorem Marks.small_isolated_all (f : Marks P False B H True C)
    (hi : {x | ¬P x}.Infinite) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      ¬HasIsolatedPoint Y ∧ (HasClosedPoint Y ↔ B) ∧ (CollectionwiseHausdorffSpace Y ↔ H) ∧
      (VanDouwenDSpace Y ↔ VanDouwenDSpace X) ∧ (HasCutPoint Y ↔ C) ∧
      ¬LocallyInjectivelyPathConnectedSpace Y ∧ (Conflict P → ¬PseudonormalSpace Y) ∧
      ¬HomeomorphismFixedPointProperty Y ∧
      (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) := by
  have h₂ : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨u, hu, hn⟩ := hi.exists_notMem_finite (finite_ends X)
  obtain ⟨Y, t, π, m, h, hs, hsmall, hlarge, hb⟩ :=
    three_sizes P (fun x ↦ IsOpen ({x} : Set X)) (h₂.trans_le hk)
  have hy := large h hk hb (hlarge u hu fun k ↦ hn (Or.inl k))
  obtain ⟨a, ha, hna, -⟩ := f.high
  obtain ⟨e, he, hp, hm⟩ := f.move
  have he' := invariant_sizes h hs hsmall hlarge e fun x ↦
    ⟨(hp x).symm, (endpoint_image e x).1.symm⟩
  refine ⟨Y, t, hy, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro ho
    obtain ⟨x, hx, hh⟩ := h.endpoints.1.mp ho
    exact f.opens x hx ((hs x).mp hh)
  · simpa only [h.endpoints.2, hs] using f.closed
  · simpa only [h.collectionwiseHausdorff_iff, hs] using f.cwh
  · have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ True :=
      iff_true_intro ((hs x).mpr (f.kernel.mpr trivial x hx))
    exact (dSpace_all h hc).trans (and_iff_right trivial)
  · simpa only [h.cut_iff, hs] using f.cuts
  · intro hl
    exact hna (h.local_paths_iff.mp hl a ha
      ((hsmall a (Or.inr ha)).trans_lt (h₂.trans aleph0_lt_continuum))).1
  · rintro ⟨x, y, z, hxy, hxz, hc, hw, hne⟩ hps
    exact hne (h.pseudonormal_iff.mp hps x y z hxy hxz hc
      fun w hyw ↦ ((hs w).mpr (hw w hyw)).trans_le one_le_aleph0)
  · intro hf
    obtain ⟨x, hx, hx'⟩ := h.hfpp_iff.mp hf e he'
    exact hm x ((hs x).mp hx') hx
  by_contra h'
  exact he (((h.trivial_stabilizer_iff hy.not_t0).mp h').1 e he')

end TopologyByExample.MarkedFibres.Moving
