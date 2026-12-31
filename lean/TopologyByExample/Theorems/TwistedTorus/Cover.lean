/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Orbit
import Mathlib.Tactic.Linarith

/-!
# A regular covering of the torus bundle

A small sheet in the first factor keeps different base translates
apart. In the second factor distinct translates of a ball of radius
one half by the integer lattice are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric Topology Filter

variable {Γ ι U X : Type*} [Group Γ] [Fintype ι] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] {p : U → X} (ρ : Γ →* Equiv.Perm ι)

private theorem small_translation {n : Lattice ι} (h : ‖embed n‖ < 1) : n = 0 := by
  ext i
  have hi := (pi_norm_lt_iff (x := (embed n).val) zero_lt_one).mp h i
  rw [embed_apply, Real.norm_eq_abs, abs_lt] at hi
  have hj : (-1 : ℤ) < n.val i ∧ n.val i < 1 := by exact_mod_cast hi
  change n.val i = 0
  omega

private theorem disjoint_translates {x v : Plane ι} {n : Lattice ι}
    (hx : x ∈ ball v (1 / 2)) (hy : embed n + x ∈ ball v (1 / 2)) : n = 0 := by
  apply small_translation
  have ht := dist_triangle (embed n + x) v x
  rw [dist_comm v x, dist_eq_norm (embed n + x) x, add_sub_cancel_right] at ht
  linarith [mem_ball.mp hx, mem_ball.mp hy]

/-- For any regular cover of the base, quotienting the product with
the hyperplane gives a regular cover with the split deck group. -/
theorem cover (hp : IsQuotientCoveringMap p Γ) :
    IsQuotientCoveringMap (q ρ (U := U)) (Deck ρ) where
  toIsQuotientMap := q_quotient ρ
  continuous_const_smul := by
    have := hp.toContinuousConstSMul
    exact continuous_affine ρ
  apply_eq_iff_mem_orbit := q_eq ρ
  disjoint x := by
    obtain ⟨S, hs, hd⟩ := hp.disjoint x.1
    refine ⟨S ×ˢ ball x.2 (1 / 2), prod_mem_nhds hs (ball_mem_nhds _ (by norm_num)), ?_⟩
    rintro g ⟨_, ⟨⟨u,v⟩, ⟨hu,hv⟩, rfl⟩, h₁, h₂⟩
    have hg : g.right = 1 := hd _ ⟨_, ⟨u, hu, rfl⟩, h₁⟩
    change embed g.left.toAdd + permute (ρ g.right) v ∈ ball x.2 (1 / 2) at h₂
    rw [hg, map_one, permute_one] at h₂
    have hn := disjoint_translates hv h₂
    exact SemidirectProduct.ext (Multiplicative.toAdd.injective hn) hg

end TopologyByExample.TwistedTorus
