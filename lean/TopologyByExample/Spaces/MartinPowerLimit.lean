/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerMaps

/-!
# Limiting homeomorphisms realise all the requested pairs

At each binary test the late terms agree with a map realising
any given pair. Hence the corresponding equation passes to the
limit even when the approximating sequence never realises it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Gauge

variable {Y L D E : Type} [TopologicalSpace Y] (G : Gauge Y L) {v : ℕ → G.Move}

theorem stable (h : ∀ n m, n ≤ m → G.Agree n (v n) (v m)) :
    G.tests.Stable (fun n ↦ (v n).map) :=
  fun j ↦ ⟨G.time j + 1, fun m hm x ↦ ((h _ m hm).1 j (Nat.lt_succ_self _) x).symm⟩

theorem matched [CompactSpace Y] (a b : D × E → Y) (R : Set (D × E))
    (h : (G.slot a b).Realizes R v) :
    ∃ f : Y ≃ₜ Y, (∀ p ∈ R, f (a p) = b p) ∧
      ∀ x, Tendsto (fun n ↦ (v n).map x) atTop (𝓝 (f x)) := by
  have hs : ∀ n m, n ≤ m → G.Agree n (v n) (v m) := h.1
  obtain ⟨f, hf⟩ := G.tests.homeomorphism (e := fun n ↦ (v n).map)
    (G.stable hs) (G.stable (v := fun n ↦ (v n).inv) fun n m hnm ↦ (hs n m hnm).inv)
  refine ⟨f, fun p hp ↦ ?_, hf⟩
  apply G.tests.injective
  funext j
  refine tendsto_nhds_unique (((G.tests.at_bit j).tendsto _).comp (hf (a p))) ?_
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop (G.time j)] with n hn
  obtain ⟨s, hs', he⟩ := h.2 p hp n
  change G.Agree n (v n) s at hs'
  change Gauge.Move.map (G := G) s (a p) = b p at he
  exact (congrArg (fun y ↦ G.tests.read y j) he.symm).trans (hs'.1 j hn (a p)).symm

end Gauge

end TopologyByExample.MartinPower
