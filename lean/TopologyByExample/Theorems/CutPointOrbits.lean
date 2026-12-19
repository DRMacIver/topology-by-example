/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.BiconnectedFiniteRemoval
import all TopologyByExample.Theorems.CutPointExamples
import Mathlib.Data.Fintype.Powerset
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Orbits in cut-point spaces

If every homeomorphism has finite order, a cut point cannot separate two points
of its own orbit. In a cut-point space, on the other hand, any finite colouring
admits three points of the same colour with one separating the other two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X]

section Periodic

variable [PreconnectedSpace X] [TorsionHomeomorphismGroup X] {p : X} {A B : Set X}

-- If e moves p into A, its inverse sends the entire opposite side, including p,
-- into A. Otherwise A would be forward invariant and p could never return.
private theorem opposite_side (hc : A ∪ B = {p}ᶜ) (hs : SeparatedPair A B)
    (e : X ≃ₜ X) (he : e p ∈ A) : e.symm '' insert p B ⊆ A := by
  have hd : Disjoint A B := hs.1.mono_right subset_closure
  have hp : p ∉ A := fun h ↦ (show p ∈ ({p} : Set X)ᶜ from hc ▸ Or.inl h) rfl
  have hpre := (isPreconnected_insert_of_separatedPair hc hs).image e.symm
    e.symm.continuous.continuousOn
  have hcov : e.symm '' insert p B ⊆ A ∪ B := by
    rw [hc]
    rintro _ ⟨x, hx, rfl⟩ (hx' : e.symm x = p)
    have hxA : x ∈ A := (e.symm_apply_eq.mp hx').symm ▸ he
    exact hx.elim (fun h ↦ hp (h ▸ hxA)) (disjoint_left.mp hd hxA)
  refine (subset_left_or_right_of_separatedPair hpre hcov hs).resolve_right fun hb ↦ ?_
  have hmap : MapsTo e A A := by
    intro x hx
    by_contra hn
    have hx' : e x ∈ insert p B := by
      by_cases h : e x = p
      · exact Or.inl h
      exact Or.inr ((show e x ∈ A ∪ B by rw [hc]; exact h).resolve_left hn)
    apply disjoint_left.mp hd hx
    simpa only [e.symm_apply_apply] using hb (mem_image_of_mem e.symm hx')
  obtain ⟨n, hn, hi⟩ := TorsionHomeomorphismGroup.out e
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have hm : (e : X → X)^[k + 1] p ∈ A := hmap.iterate k he
  exact hp (by simpa only [hi, id_eq] using hm)

/-- A cut point cannot separate two points in its own orbit if all homeomorphisms
have finite order. -/
theorem not_separated_in_orbit (hc : A ∪ B = {p}ᶜ) (hs : SeparatedPair A B)
    (g h : X ≃ₜ X) (hg : g p ∈ A) (hh : h p ∈ B) : False := by
  have h₁ : g.symm (h p) ∈ A :=
    opposite_side hc hs g hg (mem_image_of_mem _ (mem_insert_of_mem _ hh))
  have h₂ : h.symm (g p) ∈ B := opposite_side ((union_comm ..).trans hc) hs.symm h hh
    (mem_image_of_mem _ (mem_insert_of_mem _ hg))
  have h₃ : h.symm (g p) ∈ A :=
    opposite_side hc hs (h.trans g.symm) h₁ (mem_image_of_mem _ (mem_insert p B))
  exact disjoint_left.mp hs.1 h₃ (subset_closure h₂)

end Periodic

variable [CutPointSpace X]

/-- For any finite colouring, some cut point separates two points of its own colour. -/
theorem exists_monochromatic_cut {ι : Type*} [Finite ι] (q : X → ι) :
    ∃ (p : X) (A B : Set X), A ∪ B = {p}ᶜ ∧ SeparatedPair A B ∧
      (∃ x ∈ A, q p = q x) ∧ ∃ y ∈ B, q p = q y := by
  let b := Classical.arbitrary X
  let s (p : X) := Classical.choice (side_nonempty b p)
  let colours (p : X) := q '' (s p).far
  obtain ⟨a, -, hmin⟩ := Set.Finite.exists_minimalFor' colours univ (Set.toFinite _) univ_nonempty
  have same {z : X} (hz : z ∈ (s a).far) : colours a ⊆ colours z :=
    hmin (mem_univ z) (image_mono ((subset_insert _ _).trans ((s a).step (s z) hz)))
  obtain ⟨y, hy⟩ := (s a).far_nonempty
  obtain ⟨p, hp, hpy⟩ := same hy (mem_image_of_mem q hy)
  have ha : p ∈ (s a).far := (s a).step (s y) hy (Or.inr hp)
  obtain ⟨x, hx, hxy⟩ := same ha (mem_image_of_mem q hy)
  have hn : y ∉ insert p (s p).far := fun h ↦ (s y).self ((s y).step (s p) hp h)
  have hy' : y ∈ (s p).far ∪ (s p).near := by
    rw [(s p).cover]
    exact fun h ↦ hn (Or.inl h)
  exact ⟨p, _, _, (s p).cover, (s p).separated, ⟨x, hx, hpy.trans hxy.symm⟩,
    y, hy'.resolve_left (fun h ↦ hn (Or.inr h)), hpy⟩

/-- A cut-point space whose homeomorphisms all have finite order has infinitely many
homeomorphism orbits. -/
theorem not_finitelyManyOrbits_of_torsion [TorsionHomeomorphismGroup X] :
    ¬ FinitelyManyOrbitsSpace X := by
  intro h
  have := h.out
  obtain ⟨p, A, B, hc, hs, ⟨x, hx, hpx⟩, y, hy, hpy⟩ :=
    exists_monochromatic_cut (Quotient.mk (homeoOrbitSetoid X))
  obtain ⟨g, rfl⟩ := Quotient.exact hpx
  obtain ⟨f, rfl⟩ := Quotient.exact hpy
  exact not_separated_in_orbit hc hs g f hx hy

end TopologyByExample.CutPointSpace
