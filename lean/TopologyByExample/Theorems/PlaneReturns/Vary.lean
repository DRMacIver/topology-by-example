/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Local
public import TopologyByExample.Theorems.PlaneReturns.Triple
import Mathlib.Topology.UniformSpace.CompactConvergence
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Varying the endpoint of an isotopy

The first finitely many iterates vary continuously with the supported
isotopy and the input point. An arbitrarily small postcomposition
yields a nearby isotopy in the same parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {U K : Set X}

/-- The new map after a correction supported in an open region. -/
def changed (f : X ≃ₜ X) (H : Isotopy.supportedIn U) : X ≃ₜ X :=
  f.trans (H.val.map 1)

variable [CompactSpace X] {f : X ≃ₜ X} {H : Isotopy.supportedIn U}

theorem continuous_power (f : X ≃ₜ X) (U : Set X) (n : ℕ) :
    Continuous fun p : Isotopy.supportedIn U × X ↦ (changed f p.1 ^ n) p.2 := by
  induction n with
  | zero => simp only [pow_zero, Homeomorph.one_apply]; exact continuous_snd
  | succ n ih =>
    simp only [pow_succ', Homeomorph.mul_apply]
    have he : Continuous fun p : Isotopy.supportedIn U × X ↦ p.1.val :=
      continuous_subtypeVal.comp continuous_fst
    exact (Isotopy.isometry_evaluations.continuous.comp he).fst.eval
      (continuous_const.prodMk (f.continuous.comp ih))

theorem vary {P : (X ≃ₜ X) → Prop}
    (h : ∀ ε > 0, ∃ J : Isotopy X, Small J U ε ∧ P ((changed f H).trans (J.map 1))) :
    H ∈ closure {G : Isotopy.supportedIn U | P (changed f G)} := by
  refine Metric.mem_closure_iff.mpr fun r hr ↦ ?_
  obtain ⟨δ, hd, hs⟩ := H.val.postcompose_small hr
  obtain ⟨J, hj, hp⟩ := h δ hd
  refine ⟨⟨H.val.trans J, Isotopy.trans_mem_supportedIn H.property hj.support⟩, hp, ?_⟩
  rw [dist_comm]
  exact hs _ hj.near

theorem stable {P : Isotopy.supportedIn U → X → Prop}
    (ho : IsOpen {p : Isotopy.supportedIn U × X | P p.1 p.2})
    (hk : IsCompact K) {x : X} (hx : P H x) :
    ∃ S ∈ 𝓝[K] x, IsCompact S ∧ closure {G | ∀ y ∈ S, P G y} ∈ 𝓝 H := by
  obtain ⟨A, ha, B, hb, h⟩ := mem_nhds_prod_iff.mp
    (ho.mem_nhds (show (H, x) ∈ _ from hx))
  obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp hb
  refine ⟨K ∩ closedBall x r, inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (closedBall_mem_nhds _ hr)), hk.inter_right isClosed_closedBall,
    mem_of_superset ha (fun G hg ↦ subset_closure ?_)⟩
  exact fun y hy ↦ h (show (G, y) ∈ _ from ⟨hg, hsub hy.2⟩)

end TopologyByExample.FixedPointIndex.PlaneReturns
