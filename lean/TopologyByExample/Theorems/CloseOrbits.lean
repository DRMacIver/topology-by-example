/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExpandingFamilies
public import TopologyByExample.Theorems.OrbitShadowing
public import TopologyByExample.Theorems.OpenIterates
import TopologyByExample.Theorems.StableBoundedOrbits

/-!
# Matching orbits of two nearby systems

A bound on the distance between two forward orbits defines a
closed relation. Expansion of one iterate ensures uniqueness of
the match. A uniform estimate for the first few steps lets us
deduce existence by shadowing for that iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Function

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {f g : X → X}
  {A B : Set X} {x y z : X} {δ r q : ℝ} {p : ℕ}

/-- Two orbits remain within the prescribed distance at all times. -/
def CloseOrbits (f g : X → X) (δ : ℝ) (x y : X) : Prop :=
  ∀ n : ℕ, dist (f^[n] x) (g^[n] y) ≤ δ

/-- Symmetry with respect to exchanging the two dynamics. -/
theorem CloseOrbits.symm (h : CloseOrbits f g δ x y) : CloseOrbits g f δ y x :=
  fun n ↦ (dist_comm _ _).trans_le (h n)

/-- Advancing both orbits preserves the relation. -/
theorem CloseOrbits.map (h : CloseOrbits f g δ x y) : CloseOrbits f g δ (f x) (g y) :=
  fun n ↦ h (n + 1)

/-- The proximity condition is closed even with varying parameters. -/
theorem isClosed_closeOrbits {P Z : Type*} [TopologicalSpace P] [TopologicalSpace Z]
    {F : P → X → X} (hf : Continuous (uncurry F)) {a b : Z → P} {u v : Z → X}
    (ha : Continuous a) (hb : Continuous b) (hu : Continuous u) (hv : Continuous v) (δ : ℝ) :
    IsClosed {w | CloseOrbits (F (a w)) (F (b w)) δ (u w) (v w)} := by
  simp only [CloseOrbits, ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_le
    (((continuous_iterate_family hf n).comp (ha.prodMk hu)).dist
      ((continuous_iterate_family hf n).comp (hb.prodMk hv))) continuous_const

/-- Expansion through twice the matching radius forces uniqueness
of the orbit following a prescribed one. -/
theorem CloseOrbits.unique (hy : CloseOrbits f g δ x y) (hz : CloseOrbits f g δ x z)
    (hi : MapsTo g B B) (hyb : y ∈ B) (hq : 1 < q)
    (h : ∀ b ∈ B, ∀ w, dist w b ≤ δ + δ →
      q * dist w b ≤ dist (g^[p] w) (g^[p] b)) : y = z := by
  have hd (n : ℕ) : dist ((g^[p])^[n] z) ((g^[p])^[n] y) ≤ δ + δ := by
    rw [← iterate_mul]
    exact (dist_triangle _ (f^[p * n] x) _).trans (add_le_add (hz.symm _) (hy _))
  exact (eq_of_dist_bounded_of_expansion hq hd fun n ↦
    h _ (((hi.iterate p).iterate n) hyb) _ (hd n)).symm

/-- Control of a whole orbit follows from control at multiples of
a positive period and control of each intermediate block. -/
theorem CloseOrbits.of_iterate (hp : 0 < p) (hi : MapsTo f A A) (hx : x ∈ A)
    (h : CloseOrbits (f^[p]) (g^[p]) r x y)
    (hs : ∀ a ∈ A, ∀ b, dist b a ≤ r →
      ∀ j < p, dist (f^[j] a) (g^[j] b) ≤ δ) :
    CloseOrbits f g δ x y := by
  intro n
  have hn := h (n / p)
  rw [← iterate_mul, ← iterate_mul] at hn
  conv_lhs =>
    rw [← Nat.mod_add_div n p, iterate_add_apply, iterate_add_apply]
  exact hs _ (hi.iterate _ hx) _ ((dist_comm _ _).trans_le hn) _ (Nat.mod_lt n hp)

/-- A quantitative comparison of two systems. The second map
expands around the first invariant set and its own invariant set
lies close enough to supply the terminal points of all finite lifts. -/
theorem exists_closeOrbits [ProperSpace X] (hp : 0 < p)
    (hg : Continuous g) (ho : IsOpenMap g) (hi : MapsTo f A A)
    (hk : IsCompact B) (hb : g ⁻¹' B = B) (hx : x ∈ A) (hr : 0 < r) (hq : 1 < q)
    (hc : ∀ w : X, IsPreconnected (ball w (q * r)))
    (hn : ∀ a ∈ A, ∃ b ∈ B, dist b a ≤ r)
    (he : ∀ a ∈ A, dist (f^[p] a) (g^[p] a) < q * r - r)
    (hex : ∀ a ∈ A, ∀ b, dist b a = r → q * r ≤ dist (g^[p] b) (g^[p] a))
    (hs : ∀ a ∈ A, ∀ b, dist b a ≤ r →
      ∀ j < p, dist (f^[j] a) (g^[j] b) ≤ δ) :
    ∃ y ∈ B, CloseOrbits f g δ x y := by
  have ha (n : ℕ) := (hi.iterate p).iterate n hx
  obtain ⟨y, hy, h⟩ := exists_shadowing_orbit (s := fun n ↦ (f^[p])^[n] x)
    (hg.iterate p) (isOpenMap_iterate ho p) hk (preimage_iterate_of_preimage_eq hb p).subset
    hr (lt_mul_of_one_lt_left hr hq) hc (fun n ↦ hn _ (ha n))
    (fun n ↦ by rw [iterate_succ_apply']; exact he _ (ha n))
    (fun n ↦ hex _ (ha n))
  exact ⟨y, hy, CloseOrbits.of_iterate hp hi hx (CloseOrbits.symm h) hs⟩

end TopologyByExample
