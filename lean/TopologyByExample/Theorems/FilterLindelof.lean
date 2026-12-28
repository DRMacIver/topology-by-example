/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.Compactness.Lindelof

/-!
# Lindelöf products by refinement of countably complete filters

In each coordinate we ask for a countably complete refinement that
forces convergence of the projection after passage to any ultrafilter.
This suffices for products with a Lindelöf partner and for countable
products. The two criteria apply without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology
namespace TopologyByExample

/-- Refining along the first projection leaves the second projection free
to choose a cluster point in an arbitrary Lindelöf partner. -/
theorem lindelof_prod_of_refinement {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [LindelofSpace Y]
    (h : ∀ l : Filter (X × Y), l.NeBot → CountableInterFilter l →
      ∃ m : Filter (X × Y), m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
        ∀ u : Ultrafilter (X × Y), (u : Filter (X × Y)) ≤ m →
          ∃ x, Tendsto (fun z : X × Y ↦ z.1) u (𝓝 x)) :
    LindelofSpace (X × Y) := by
  constructor
  intro l hl hi _
  obtain ⟨m, hm, _, _, hc⟩ := h l hl hi
  obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map Prod.snd m)
  obtain ⟨u, hu, hu'⟩ := mapClusterPt_iff_ultrafilter.mp
    (show MapClusterPt y m Prod.snd from hy)
  obtain ⟨x, hx⟩ := hc u hu
  exact ⟨(x, y), trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hu.trans hm, tendsto_id'.mp (hx.prodMk_nhds hu')⟩⟩

/-- Successive refinements need only admit a common ultrafilter once every
coordinate has been treated. The final filter need not be countably complete. -/
theorem lindelof_pi_nat_of_refinement {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)]
    (h : ∀ (n : ℕ) (l : Filter (∀ i, B i)), l.NeBot → CountableInterFilter l →
      ∃ m : Filter (∀ i, B i), m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
        ∀ u : Ultrafilter (∀ i, B i), (u : Filter (∀ i, B i)) ≤ m →
          ∃ x, Tendsto (fun (z : ∀ i, B i) ↦ z n) u (𝓝 x)) :
    LindelofSpace (∀ n, B n) := by
  classical
  constructor
  intro l hl hi _
  let F := {m : Filter (∀ n, B n) // m.NeBot ∧ CountableInterFilter m}
  let step (n : ℕ) (m r : F) := r.val ≤ m.val ∧
    ∀ u : Ultrafilter (∀ i, B i), (u : Filter (∀ i, B i)) ≤ r.val →
      ∃ x, Tendsto (fun (z : ∀ i, B i) ↦ z n) u (𝓝 x)
  have hs (n : ℕ) (m : F) : ∃ r, step n m r := by
    obtain ⟨f, hf, hf', hf'', hc⟩ := h n m.val m.property.1 m.property.2
    exact ⟨⟨f, hf', hf''⟩, hf, hc⟩
  choose next hn using hs
  let f : ℕ → F := Nat.rec ⟨l, hl, hi⟩ next
  have hstep (n) : step n (f n) (f (n + 1)) := hn _ _
  have hd : Antitone (fun n ↦ (f n).val) := antitone_nat_of_succ_le fun n ↦ (hstep n).1
  have hb : NeBot (⨅ n, (f n).val) :=
    iInf_neBot_of_directed' hd.directed_ge fun n ↦ (f n).property.1
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hb
  have hle (n) : (u : Filter (∀ i, B i)) ≤ (f n).val := hu.trans (iInf_le _ n)
  choose x hx using fun n ↦ (hstep n).2 u (hle (n + 1))
  exact ⟨x, trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hle 0, tendsto_id'.mp (tendsto_pi_nhds.mpr hx)⟩⟩

end TopologyByExample
