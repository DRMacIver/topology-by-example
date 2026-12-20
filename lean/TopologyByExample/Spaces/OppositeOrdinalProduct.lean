/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Theorems.PairDensity
import Mathlib.Tactic.TypeStar

/-!
# Rigid products of two well-orders with opposite topologies

The points with linearly ordered closures distinguish the least level in
the upper-set factor. Their order recovers the lower-set coordinate.
Rigidity of the remaining fibres gives rigidity of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.OppositeOrdinalProduct

variable {A B : Type*} [LinearOrder A] [LinearOrder B] [TopologicalSpace A] [TopologicalSpace B]
  [Topology.IsLowerSet A] [Topology.IsUpperSet B] [NoMaxOrder A] [OrderBot B]

omit [NoMaxOrder A] [OrderBot B] in
private theorem spec {p q : A × B} : p ⤳ q ↔ p.1 ≤ q.1 ∧ q.2 ≤ p.2 := by
  rw [← Topology.IsLowerSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
  exact specializes_prod

private theorem level (p : A × B) :
    (∀ q r, p ⤳ q → p ⤳ r → q ⤳ r ∨ r ⤳ q) ↔ p.2 = ⊥ := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := exists_gt p.1
    rcases h (p.1, ⊥) (a, p.2) (spec.mpr ⟨le_rfl, bot_le⟩)
        (spec.mpr ⟨ha.le, le_rfl⟩) with h | h
    · exact bot_unique (spec.mp h).2
    · exact (ha.not_ge (spec.mp h).1).elim
  · intro hp q r hq hr
    have eq : q.2 = ⊥ := bot_unique ((spec.mp hq).2.trans_eq hp)
    have er : r.2 = ⊥ := bot_unique ((spec.mp hr).2.trans_eq hp)
    rcases le_total q.1 r.1 with h | h
    · exact .inl (spec.mpr ⟨h, er.symm ▸ bot_le⟩)
    · exact .inr (spec.mpr ⟨h, eq.symm ▸ bot_le⟩)

private theorem ground (f : A × B ≃ₜ A × B) (a : A) : (f (a, ⊥)).2 = ⊥ := by
  apply (level _).mp
  intro q r hq hr
  have h := (level ((a, ⊥) : A × B)).mpr rfl (f.symm q) (f.symm r)
    (by simpa using hq.map f.symm.continuous) (by simpa using hr.map f.symm.continuous)
  simpa using h.imp (fun t ↦ t.map f.continuous) (fun t ↦ t.map f.continuous)

variable [WellFoundedLT A] [WellFoundedLT B]

omit [WellFoundedLT B] in
private theorem fixes (f : A × B ≃ₜ A × B) (a : A) : f (a, ⊥) = (a, ⊥) := by
  have inc (g : A × B ≃ₜ A × B) (x : A) : x ≤ (g (x, ⊥)).1 := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra! h
      have t := ih (g (x, ⊥)).1 h
      have u := ((spec (p := g (x, ⊥)) (q := g ((g (x, ⊥)).1, ⊥))).mpr
        ⟨t, le_of_eq ((ground _ _).trans (ground _ _).symm)⟩).map g.symm.continuous
      simp only [Homeomorph.symm_apply_apply] at u
      exact h.not_ge (spec.mp u).1
  refine Prod.ext (le_antisymm ?_ (inc f a)) (ground f a)
  have t := inc f.symm (f (a, ⊥)).1
  rw [← show f (a, ⊥) = ((f (a, ⊥)).1, ⊥) from Prod.ext rfl (ground f a),
    Homeomorph.symm_apply_apply] at t
  exact t

omit [WellFoundedLT B] in
private theorem first (f : A × B ≃ₜ A × B) (p : A × B) : (f p).1 = p.1 := by
  have le (g : A × B ≃ₜ A × B) (q : A × B) : (g q).1 ≤ q.1 := by
    have t := ((spec (p := q) (q := (q.1, ⊥))).mpr ⟨le_rfl, bot_le⟩).map g.continuous
    rw [fixes] at t
    exact (spec.mp t).1
  exact le_antisymm (le f p) (by simpa using le f.symm (f p))

/-- The product of a lower well-order without a last point and an upper well-order is rigid. -/
theorem rigid : RigidSpace (A × B) := by
  have inc (g : A × B ≃ₜ A × B) (a : A) (b : B) : b ≤ (g (a, b)).2 := by
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      by_contra! h
      have u := ((spec (p := g (a, (g (a, b)).2)) (q := g (a, b))).mpr
        ⟨le_of_eq ((first _ _).trans (first g (a, b)).symm), ih _ h⟩).map g.symm.continuous
      simp only [Homeomorph.symm_apply_apply] at u
      exact h.not_ge (spec.mp u).2
  refine ⟨fun f ↦ Homeomorph.ext fun p ↦ Prod.ext (first f p)
    (le_antisymm ?_ (inc f p.1 p.2))⟩
  simpa using inc f.symm (f p).1 (f p).2

/-- A noncompact nonseparable rigid connected Alexandrov space. -/
theorem example_rigid : RigidSpace (LeftRay × UpperSetSupercontinuumOrdinal.Space) := by
  let := UpperSetSupercontinuumOrdinal.nonempty
  let : LinearOrder UpperSetSupercontinuumOrdinal.Space :=
    inferInstanceAs (LinearOrder (Order.succ Cardinal.continuum.{0}).ord.ToType)
  let : WellFoundedLT UpperSetSupercontinuumOrdinal.Space :=
    inferInstanceAs (WellFoundedLT (Order.succ Cardinal.continuum.{0}).ord.ToType)
  let : Bot UpperSetSupercontinuumOrdinal.Space :=
    ⟨WellFounded.min wellFounded_lt Set.univ Set.univ_nonempty⟩
  let : OrderBot UpperSetSupercontinuumOrdinal.Space :=
    ⟨fun x ↦ WellFoundedLT.min_le (Set.mem_univ x)⟩
  exact rigid

end TopologyByExample.OppositeOrdinalProduct
