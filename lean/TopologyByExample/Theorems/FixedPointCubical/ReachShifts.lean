/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Approach
public import TopologyByExample.Theorems.FixedPointCubical.Concatenate
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Linarith

/-!
# Connecting shifts over a compact interval

Reachability up to a given time is locally constant. Use any constant
good shift on a short interval, and interpolate to the required shift
near the terminal time of each extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

private theorem good_near (hk : IsCompact K) (hd : Sparse D) (hβ : 0 < β)
    (h₀ : Good K (J '' D) β l p) (x : ℝ) :
    ∃ q, ∀ᶠ y in 𝓝 x, Good K (J '' D) β y q ∧ (y = l → q = p) := by
  have hc := (hd.compact.image J.continuous).isClosed
  by_cases he : x = l
  · subst x
    exact ⟨p, (h₀.eventually hk.isClosed hc).mono fun _ h ↦ ⟨h, fun _ ↦ rfl⟩⟩
  obtain ⟨q, hq⟩ := good_exists K J hd hβ x
  refine ⟨q, ?_⟩
  filter_upwards [hq.eventually hk.isClosed hc, eventually_ne_nhds he] with y hy hn
  exact ⟨hy, fun h ↦ (hn h).elim⟩

/-- Join any two good endpoint choices, with control on all intermediate times. -/
theorem Link.between (hk : IsCompact K) (hd : Sparse D) (ho : IsOpen O)
    (hs : Buffer K O β) (hβ : 0 < β) (hl : l < r)
    (ha : Good K (J '' D) β l p) (hb : Good K (J '' D) β r q) :
    Link K (J '' D) O β l r p q := by
  let R (x : ℝ) := ∀ y ∈ Ioc l x, ∀ z, Good K (J '' D) β y z →
    Link K (J '' D) O β l y p z
  have h₀ : R l := fun _ h ↦ (h.1.not_ge h.2).elim
  suffices R l → R r from this h₀ r ⟨hl, le_rfl⟩ _ hb
  refine isPreconnected_Icc.induction₂' (s := Icc l r)
    (fun x y ↦ R x → R y) ?_ (fun _ _ _ _ _ _ h h' ↦ h' ∘ h)
    ⟨le_rfl, hl.le⟩ ⟨hl.le, le_rfl⟩
  intro x hx
  obtain ⟨d, hnear⟩ := good_near hk hd hβ ha x
  obtain ⟨δ, hδ, hh⟩ := Metric.eventually_nhds_iff.mp hnear
  have move (u v : ℝ) (hu : l ≤ u) (hu' : dist u x < δ) (hv : dist v x < δ)
      (huR : R u) : R v := by
    intro z hz w hw
    rcases le_or_gt z u with h | h
    · exact huR _ ⟨hz.1, h⟩ _ hw
    have h₁ : Link K (J '' D) O β l u p d := by
      rcases hu.eq_or_lt with e | h'
      · rw [← e, (hh hu').2 e.symm]
        exact .constant hβ le_rfl fun t ht ↦ (ht.2.antisymm ht.1).symm ▸ ha
      exact huR _ ⟨h', le_rfl⟩ _ (hh hu').1
    refine h₁.trans (Link.step hk hd ho hs hβ h ?_ hw)
    intro t ht
    apply (hh ?_).1
    rw [Real.dist_eq, abs_lt] at hu' hv ⊢
    constructor <;> linarith [ht.1, ht.2, hz.2]
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds x hδ)]
    with y hy hy'
  have hxx := (dist_self x).trans_lt hδ
  exact ⟨move x y hx.1 hxx hy', move y x hy.1 hy' hxx⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
