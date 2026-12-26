/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
public import Mathlib.Basic.Finite.Sum

/-!
# Combining finite configurations in the Urysohn sphere

The cross distances between two labelled finite configurations need only satisfy the
triangle inequalities and the diameter bound. We allow coincident labels, using the
separation quotient to obtain an ordinary metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {U I J : Type} [MetricSpace U]

/-- Finite tuples are determined up to a global isometry by their distance matrix. -/
def FiniteHomogeneous (U : Type) [MetricSpace U] : Prop :=
  ∀ {I : Type} [Finite I] {a b : I → U},
    (∀ i j, dist (a i) (a j) = dist (b i) (b j)) → ∃ g : U ≃ᵢ U, ∀ i, g (a i) = b i

/-- Match two pairs of tuples, with the cross distances supplied separately. -/
theorem FiniteHomogeneous.match_pair (hh : FiniteHomogeneous U) [Finite I] [Finite J]
    {a a' : I → U} {b b' : J → U}
    (hl : ∀ i k, dist (a i) (a k) = dist (a' i) (a' k))
    (hr : ∀ j k, dist (b j) (b k) = dist (b' j) (b' k))
    (hm : ∀ i j, dist (a i) (b j) = dist (a' i) (b' j)) :
    ∃ g : U ≃ᵢ U, (∀ i, g (a i) = a' i) ∧ ∀ j, g (b j) = b' j := by
  have hd : ∀ x y, dist (Sum.elim a b x) (Sum.elim a b y) =
      dist (Sum.elim a' b' x) (Sum.elim a' b' y) := by
    rintro (i | j) (k | l)
    · exact hl i k
    · exact hm i l
    · exact (dist_comm _ _).trans ((hm k j).trans (dist_comm _ _))
    · exact hr j l
  obtain ⟨g, hg⟩ := hh hd
  exact ⟨g, fun i ↦ hg (.inl i), fun j ↦ hg (.inr j)⟩

/-- Triangle inequalities and diameter bound for the distances across two configurations. -/
structure CrossDistances (a : I → U) (b : J → U) (r : I → J → ℝ) : Prop where
  /-- The diameter does not exceed one. -/
  bound : ∀ i j, r i j ≤ 1
  /-- Each column is 1-Lipschitz. -/
  left : ∀ i k j, r i j ≤ dist (a i) (a k) + r k j
  /-- Each row is 1-Lipschitz. -/
  right : ∀ i j k, r i j ≤ dist (b j) (b k) + r i k
  /-- A detour through the second set cannot shorten distances in the first. -/
  left_sum : ∀ i k j, dist (a i) (a k) ≤ r i j + r k j
  /-- A detour through the first set cannot shorten distances in the second. -/
  right_sum : ∀ i j k, dist (b j) (b k) ≤ r i j + r i k

private noncomputable def sumDistance (a : I → U) (b : J → U) (r : I → J → ℝ) :
    I ⊕ J → I ⊕ J → ℝ
  | .inl i, .inl k => dist (a i) (a k)
  | .inr j, .inr l => dist (b j) (b l)
  | .inl i, .inr j => r i j
  | .inr j, .inl i => r i j

@[instance_reducible]
private noncomputable def CrossDistances.pseudo {a : I → U} {b : J → U} {r : I → J → ℝ}
    (h : CrossDistances a b r) : PseudoMetricSpace (I ⊕ J) where
  dist := sumDistance a b r
  dist_self := by
    rintro (i | j)
    · exact dist_self (a i)
    · exact dist_self (b j)
  dist_comm := by
    rintro (i | j) (k | l)
    · exact dist_comm (a i) (a k)
    · rfl
    · rfl
    · exact dist_comm (b j) (b l)
  dist_triangle := by
    rintro (i | j) (k | l) (m | n)
    · exact dist_triangle (a i) (a k) (a m)
    · exact h.left i k n
    · exact h.left_sum i m l
    · simpa only [sumDistance, add_comm, dist_comm (b l)] using h.right i n l
    · simpa only [sumDistance, add_comm, dist_comm (a k)] using h.left m k j
    · exact h.right_sum k j n
    · exact h.right m j l
    · exact dist_triangle (b j) (b l) (b n)

/-- Place the second configuration by a global isometry, keeping the first in place. -/
theorem Sphere.glue (h : Sphere U) [Finite I] [Finite J] {a : I → U} {b : J → U}
    {r : I → J → ℝ} (hr : CrossDistances a b r) :
    ∃ t : U ≃ᵢ U, ∀ i j, dist (a i) (t (b j)) = r i j := by
  let := hr.pseudo
  let V := SeparationQuotient (I ⊕ J)
  have hfin : Finite V := Finite.of_surjective _ SeparationQuotient.surjective_mk
  have hdiam : ∀ x y : V, dist x y ≤ 1 := by
    refine SeparationQuotient.surjective_mk.forall₂.mpr ?_
    rintro (i | j) (k | l)
    · exact h.2.2.1 (a i) (a k)
    · exact hr.bound i l
    · exact hr.bound k j
    · exact h.2.2.1 (b j) (b l)
  obtain ⟨e, he⟩ := h.2.2.2.2 V hfin hdiam
  let f := fun x : I ⊕ J ↦ e (SeparationQuotient.mk x)
  have hd (x y) : dist (f x) (f y) = sumDistance a b r x y := he.dist_eq _ _
  obtain ⟨p, hp⟩ := h.match_tuple (a := fun i ↦ f (.inl i)) (b := a)
    (fun i k ↦ hd (.inl i) (.inl k))
  obtain ⟨q, hq⟩ := h.match_tuple (a := b) (b := fun j ↦ f (.inr j))
    (fun j l ↦ (hd (.inr j) (.inr l)).symm)
  refine ⟨p * q, fun i j ↦ ?_⟩
  change dist (a i) (p (q (b j))) = _
  rw [← hp i, hq j, p.dist_eq]
  exact hd _ _

end TopologyByExample.Urysohn
