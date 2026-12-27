/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FibreBasis

/-!
# The first two calculations in the filtration

The first is the space of normalized base cochains with coefficients in
the fibre cohomology. Its differential is the ordinary cochain differential.
We obtain existence and uniqueness without constructing the higher pages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {p q : ℕ} {f : E ⟶ B} {C : Charts f X}
  {I : Type*} [Fintype I] {a b : Co E}

theorem EqF.differential (h : EqF f p p a b) : EqF f (p + 1) (p + 1) (d a) (d b) := by
  obtain ⟨v, _, hv⟩ := h
  refine ⟨_, hv, ?_⟩
  rw [map_add, map_add, d_d, add_zero, twice_zero]
  exact W.zero _ _

namespace FibreBasis

variable (G : FibreBasis C q I) {s t : I → Co B}

theorem combine_add (s t : I → Co B) :
    G.combine (s + t) = G.combine s + G.combine t := by
  simp only [combine, Pi.add_apply, map_add, LinearMap.add_apply, Finset.sum_add_distrib]

theorem combine_zero : G.combine 0 = 0 := by simp [combine]

theorem front_add (p : ℕ) (s t : I → Co B) :
    G.front p (s + t) = G.front p s + G.front p t := by
  funext x
  simp only [front, Pi.add_apply, add_smul, Finset.sum_add_distrib]

theorem front_inj (hs : ∀ i, Normal p (s i)) (ht : ∀ i, Normal p (t i))
    (he : G.front p s = G.front p t) : s = t := by
  have h := G.front_zero (t := s + t) (fun i ↦ (hs i).add (ht i))
    (by rw [front_add, he, twice_zero])
  exact funext fun i ↦ eq_of_sum_zero (h i)

/-- Leading cochain coefficients of a filtered cocycle. -/
theorem first (ha : Pure (p + q) a) (hw : W f p a) (hd : W f (p + 1) (d a)) :
    ∃ t, (∀ i, Normal p (t i)) ∧ EqF f p p a (G.combine t) := by
  obtain ⟨u, hu⟩ := Layer.exists_of_weight C hw hd
  obtain ⟨t, ht, he⟩ := G.realize (hu.degree ha)
  rw [← he] at hu
  exact ⟨t, ht, hu.eqF (G.layer ht)⟩

/-- If the coboundary starts at least two filtrations higher, the
leading base cochains are closed. -/
theorem second (ha : Pure (p + q) a) (hw : W f p a) (hd : W f (p + 2) (d a)) :
    ∃ t, (∀ i, Normal p (t i)) ∧ (∀ i, d (t i) = 0) ∧ EqF f p p a (G.combine t) := by
  obtain ⟨t, ht, he⟩ := G.first ha hw (hd.mono (by omega))
  have h₁ := (G.d_layer ht).unique ((Layer.higher C hd).congr he.differential)
  exact ⟨t, ht, G.front_zero (fun i ↦ (ht i).diff) h₁, he⟩

theorem first_zero (ht : ∀ i, Normal p (t i)) (he : EqF f p p (G.combine t) 0) :
    ∀ i, t i = 0 :=
  G.front_zero ht ((G.layer ht).unique ((Layer.higher C (W.zero _ _)).congr he.symm))

private theorem primitive_lower (ht : ∀ i, Normal (p + 1) (t i))
    (he : EqF f (p + 1) p (G.combine t) 0) :
    ∃ v, Pure (p + q) v ∧ W f p v ∧ W f (p + 2) (G.combine t + d v) := by
  obtain ⟨u, hu, he⟩ := he
  rw [add_zero] at he
  have e := he.on_part (p + q + 1)
  have h := (G.normal_combine ht).pure
  rw [show p + 1 + q = p + q + 1 by omega] at h
  rw [map_add, h.part_eq, part_d] at e
  exact ⟨_, pure_part _ _, hu.on_part _, e⟩

theorem second_zero_succ (ht : ∀ i, Normal (p + 1) (t i))
    (he : EqF f (p + 1) p (G.combine t) 0) :
    ∃ s : I → Co B, (∀ i, Normal p (s i)) ∧ t = fun i ↦ d (s i) := by
  obtain ⟨v, hv, hw, he'⟩ := G.primitive_lower ht he
  have hd : W f (p + 1) (d v) := by
    have h := (G.layer ht).weight.add (he'.mono (Nat.le_succ _))
    rwa [cancel_left] at h
  obtain ⟨s, hs, he''⟩ := G.first hv hw hd
  have hu : EqF f (p + 1) (p + 1) (G.combine t) (d v) :=
    EqF.uncancel (EqF.of_higher he')
  have h := ((G.layer ht).congr (hu.trans he''.differential)).unique (G.d_layer hs)
  exact ⟨s, hs, G.front_inj ht (fun i ↦ (hs i).diff) h⟩

/-- Vanishing in the second calculation forces all coefficient classes to vanish. -/
theorem second_zero (ht : ∀ i, Normal p (t i))
    (he : EqF f p (p - 1) (G.combine t) 0) : ∀ i, cl (t i) = 0 := by
  cases p with
  | zero => intro i; rw [G.first_zero ht he i, map_zero]
  | succ p =>
    obtain ⟨s, _, rfl⟩ := G.second_zero_succ ht he
    exact fun i ↦ cl_d _

end FibreBasis

end TopologyByExample.CellLike
