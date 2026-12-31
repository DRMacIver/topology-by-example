/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Delivery
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Eliminating a prescribed quadruple of visits locally

In a tower of disjoint images of a chart ball, arrange that at least
one of three prescribed later iterates misses the designated planar set.
The change can be confined to the three target patches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] [CompactSpace X] {g : X ≃ₜ X}
  {e : Space → X} {D K U : Set X} {p : Space} {R ε : ℝ} {i j k : ℕ}

/-- No visit at all three prescribed positive times. -/
def Miss (g : X ≃ₜ X) (D : Set X) (i j k : ℕ) (x : X) : Prop :=
  (g ^ i) x ∉ D ∨ (g ^ j) x ∉ D ∨ (g ^ k) x ∉ D

theorem samples (he : IsOpenEmbedding e) (hk : IsCompact K) (hp : K ⊆ e '' {x | x 2 = 0})
    (hR : 0 < R) (hs : K ⊆ e '' ball p R)
    (hd : IsCompact D) (hD : Planar D)
    (hi : 0 < i) (hj : i < j) (hk' : j < k)
    (ht : Tower g (e '' ball p R) k)
    (hiU : MapsTo (g ^ i) (e '' ball p R) U)
    (hjU : MapsTo (g ^ j) (e '' ball p R) U)
    (hkU : MapsTo (g ^ k) (e '' ball p R) U)
    (hε : 0 < ε) :
    ∃ J : Isotopy X, Small J U ε ∧ ∀ x ∈ K, Miss (g.trans (J.map 1)) D i j k x := by
  have h₀ := half_pos (half_pos hε)
  obtain ⟨a, ha, ha'⟩ := carry (g ^ i) h₀
  obtain ⟨b, hb, hb'⟩ := carry (g ^ j) h₀
  obtain ⟨c, hc, hc'⟩ := carry (g ^ k) (half_pos hε)
  let δ := min a (min b c)
  have hδ : 0 < δ := lt_min ha (lt_min hb hc)
  have h₁ : δ ≤ a := min_le_left _ _
  have h₂ : δ ≤ b := (min_le_right _ _).trans (min_le_left _ _)
  have h₃ : δ ≤ c := (min_le_right _ _).trans (min_le_right _ _)
  have ho (n : ℕ) := hd.isClosed.isOpen_compl.preimage (g ^ n).continuous
  have hn (n : ℕ) := hD.dense.preimage (g ^ n).isOpenMap
  obtain ⟨A, B, C, hA, hB, hC, h⟩ :=
    triple he hk hp hR hs (ho i) (hn i) (ho j) (hn j) (ho k) (hn k) (half_pos hδ)
  have hF := ha' (hA.bound ((half_le_self hδ.le).trans h₁))
  have hG := hb' ((hA.double hB).bound h₂)
  have hH := hc' ((hB.double hC).bound h₃)
  have hJ := ((hF.mono hiU.image_subset).trans (hG.mono hjU.image_subset)).trans
    (hH.mono hkU.image_subset)
  refine ⟨_, hJ.bound (by linarith), fun x hx ↦ ?_⟩
  obtain ⟨ei, ej, ek⟩ := deliver ht hi hj hk' hA.support hB.support hF.support hG.support
    hH.support rfl rfl rfl (hs hx)
  unfold Miss
  rw [ei, ej, ek]
  exact h x hx

assert_standard_axioms samples

end TopologyByExample.FixedPointIndex.PlaneReturns
