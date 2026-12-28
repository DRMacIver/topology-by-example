/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestRefinement

/-!
# Metacompactness of finite test spaces

Only finitely many finite prescriptions are possible at a given row.
An identifying prescription can occur there for at most one tip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem finite_at {h : D.Y → Finset D.I} (hh : ∀ y, D.Identifies y (h y))
    (k : D.Y → ℕ) (x : D.Space) :
    {y | x ∈ D.patch y (h y) (k y)}.Finite := by
  classical
  cases x with
  | tip z =>
    exact (finite_singleton z).subset (fun y hy ↦ (show z = y from hy).symm)
  | row r =>
    have ht : MapsTo h {y | row r ∈ D.patch y (h y) (k y)}
        ↑(r.graph.image Prod.fst).powerset := by
      intro y hy
      refine Finset.mem_powerset.mpr fun i hi ↦ ?_
      exact Finset.mem_image.mpr ⟨_, hy.2 i hi, rfl⟩
    apply Finite.of_injOn ht _ (Finset.finite_toSet _)
    intro y hy z hz he
    by_contra hn
    obtain ⟨i, hi, hne⟩ := hh y z hn
    exact hne (r.functional i _ _ (hy.2 i hi) (hz.2 i (he ▸ hi)))

theorem fill_finite {P : D.Y → Set D.Space} (x : D.Space)
    (h : {y | x ∈ P y}.Finite) : {v : D.fill P | x ∈ (v : Set D.Space)}.Finite := by
  refine Finite.of_injOn (f := Subtype.val) ?_ Subtype.val_injective.injOn
    ((h.image P).insert {x})
  rintro ⟨_, ⟨y, rfl⟩ | ⟨z, _, rfl⟩⟩ hx
  · exact Or.inr ⟨y, hx, rfl⟩
  obtain rfl : x = z := hx
  exact Or.inl rfl

theorem metacompact : MetacompactSpace D.Space := by
  refine ⟨fun U hu hc ↦ ?_⟩
  obtain ⟨h, k, he⟩ := D.refine_cover hu hc fun _ ↦ ∅
  obtain ⟨ho, hm, hs⟩ := D.fill_cover hc (fun y ↦ D.patch_open y (h y) (k y))
    (fun y ↦ D.mem_patch _ _ _) (fun y ↦ (he y).2.2)
  exact ⟨_, ho, hm, fun x ↦ D.fill_finite x (D.finite_at (fun y ↦ (he y).2.1) k x), hs⟩

end TopologyByExample.FiniteTests.Data
